--[[ 
    Kill Event Hijacker V15 🇸🇾
    الوظيفة: البحث عن أحداث القتل البرمجية في الماب وتفعيلها لقتل الجميع
]]

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")

-- تنظيف القوائم القديمة
if pgui:FindFirstChild("KillMasterV15") then pgui.KillMasterV15:Destroy() end

local sg = Instance.new("ScreenGui", pgui)
sg.Name = "KillMasterV15"
sg.ResetOnSpawn = false

-- 1. وظيفة البحث عن ريموت القتل وتفعيله
local function triggerKillRemotes()
    local foundCount = 0
    -- مسح شامل لكل الريموتات في اللعبة
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            local n = v.Name:lower()
            -- البحث عن الكلمات المفتاحic التي يستخدمها المطورون عادةً
            if n:find("kill") or n:find("die") or n:find("death") or n:find("damage") or n:find("hit") then
                pcall(function()
                    -- محاولة تفعيل الريموت على كل اللاعبين
                    for _, target in pairs(Players:GetPlayers()) do
                        if target ~= lp then
                            -- تجربة إرسال الطلب بعدة صيغ (Target, Damage, etc.)
                            v:FireServer(target) 
                            v:FireServer(target.Character)
                            v:FireServer(target.Character.Humanoid, 100)
                        end
                    end
                    foundCount = foundCount + 1
                end)
            end
        end
    end
    return foundCount
end

-- 2. تصميم الواجهة
local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 260, 0, 180)
main.Position = UDim2.new(0.5, -130, 0.5, -90)
main.BackgroundColor3 = Color3.fromRGB(20, 0, 0) -- لون أحمر غامق
main.Active = true; main.Draggable = true
Instance.new("UICorner", main)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40); title.Text = "صياد ريموتات القتل 💀"; title.TextColor3 = Color3.new(1, 1, 1); title.BackgroundTransparency = 1; title.Font = Enum.Font.GothamBold

local btnKill = Instance.new("TextButton", main)
btnKill.Size = UDim2.new(0.9, 0, 0, 50); btnKill.Position = UDim2.new(0.05, 0, 0.35, 0)
btnKill.Text = "تفعيل قتل الجميع (Kill All) 🔥"; btnKill.BackgroundColor3 = Color3.fromRGB(150, 0, 0); btnKill.TextColor3 = Color3.new(1, 1, 1)
btnKill.Font = Enum.Font.GothamBold
Instance.new("UICorner", btnKill)

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 30); status.Position = UDim2.new(0, 0, 0.75, 0)
status.Text = "جاهز لفحص الريموتات..."; status.TextColor3 = Color3.new(1, 1, 1); status.BackgroundTransparency = 1

local toggle = Instance.new("TextButton", sg)
toggle.Size = UDim2.new(0, 50, 0, 50); toggle.Position = UDim2.new(0, 10, 0.5, -25); toggle.Text = "💀"; toggle.BackgroundColor3 = Color3.fromRGB(40, 0, 0); toggle.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)

-- الربط
toggle.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

btnKill.MouseButton1Click:Connect(function()
    status.Text = "جاري البحث عن ثغرات القتل..."
    local res = triggerKillRemotes()
    if res > 0 then
        status.Text = "✅ تم تفعيل " .. res .. " ريموت قتل!"
    else
        status.Text = "❌ لم يتم العثور على ريموتات مفتوحة"
    end
end)
