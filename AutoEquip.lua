-- ==============================
-- NEKO HUB - VIDEO SPEED EDITION
-- ==============================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- 既存のGUIを削除（再実行用）
if CoreGui:FindFirstChild("NekoVideoSpeedEquip") then
    CoreGui.NekoVideoSpeedEquip:Destroy()
end

-- UI作成: 水色・デカめサイズ (180x80)
local gui = Instance.new("ScreenGui")
gui.Name = "NekoVideoSpeedEquip"
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 180, 0, 80) 
frame.Position = UDim2.new(0, 10, 0, 60) 
frame.BackgroundColor3 = Color3.fromRGB(50, 200, 255) -- みずいろ
frame.BackgroundTransparency = 0.25
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 2.5

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, 0, 1, 0)
btn.BackgroundTransparency = 1
btn.Text = "AUTO EQUIP: OFF"
btn.TextScaled = true
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.SourceSansBold
btn.Parent = frame

-- ループ処理（動画のリズム再現）
local active = false
local toolName = "Bat" -- アイテム名

btn.MouseButton1Click:Connect(function()
    active = not active
    btn.Text = active and "AUTO EQUIP: ON" or "AUTO EQUIP: OFF"
    btn.TextColor3 = active and Color3.fromRGB(0, 80, 120) or Color3.fromRGB(255, 255, 255)
end)

task.spawn(function()
    while true do
        if active then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChild("Humanoid")
            local backpack = LocalPlayer.Backpack
            
            if hum then
                -- 持つ (Equip)
                local tool = backpack:FindFirstChild(toolName)
                if tool then
                    hum:EquipTool(tool)
                    task.wait(0.12) -- 動画の「持つ」時間
                end
                
                -- 外す (Unequip)
                if char:FindFirstChild(toolName) then
                    hum:UnequipTools()
                    task.wait(0.08) -- 動画のリズム間隔
                end
            else
                task.wait(0.5)
            end
        else
            task.wait(0.5)
        end
    end
end)

print("Neko Hub: Video Speed Equip Loaded!")
