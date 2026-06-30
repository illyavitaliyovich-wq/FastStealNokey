-- Script Cola | Mobile Optimized
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local hrp = nil
local noclipEnabled = false
local noclipConnection = nil

local function SetupCharacter()
    local char = player.Character or player.CharacterAdded:Wait()
    hrp = char:WaitForChild("HumanoidRootPart")
end
SetupCharacter()
player.CharacterAdded:Connect(SetupCharacter)

-- ==================== ФУНКЦИИ ====================

local function FindDelivery()
    local plots = workspace:FindFirstChild("Plots")
    if not plots then return nil end
    for _, plot in pairs(plots:GetChildren()) do
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
            local yourBase = sign:FindFirstChild("YourBase")
            if yourBase and yourBase.Enabled then
                local hitbox = plot:FindFirstChild("DeliveryHitbox")
                if hitbox then return hitbox end
            end
        end
    end
    return nil
end

local function FastSteal()
    if not hrp then return end
    local originalPos = hrp.CFrame
    local originalCamType = camera.CameraType
    local originalCamCFrame = camera.CFrame

    camera.CameraType = Enum.CameraType.Scriptable

    local hitbox = FindDelivery()
    if hitbox then
        hrp.CFrame = hitbox.CFrame * CFrame.new(0, -2.5, 0)
        task.wait(0.1)
    end

    hrp.CFrame = originalPos
    camera.CFrame = originalCamCFrame
    camera.CameraType = originalCamType
end

local function TPForward() if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0,0,-9) end end
local function TPUp() if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0,70,0) end end
local function TPDown() if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0,-60,0) end end

local function ToggleNoclip()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        noclipConnection = RunService.Stepped:Connect(function()
            if hrp and hrp.Parent then
                for _, part in pairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        if noclipConnection then noclipConnection:Disconnect() end
    end
end

local function Invisible()
    loadstring(game:HttpGet("https://pastebin.com/raw/Ai5WqH8N", true))()
end

-- ==================== GUI (Mobile Optimized) ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ScriptCola"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 250, 0, 340)
Frame.Position = UDim2.new(0.5, -125, 0.4, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = Frame

-- Title Bar (только за него можно двигать)
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TitleBar.Parent = Frame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 16)
TitleCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "Script Cola"
Title.TextColor3 = Color3.fromRGB(0, 180, 255)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold
Title.Parent = TitleBar

-- Drag только по TitleBar
local dragging = false
local dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

TitleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Кнопки
local functions = {
    {text = "Fast Steal", func = FastSteal},
    {text = "TP Forward", func = TPForward},
    {text = "TP Up", func = TPUp},
    {text = "TP Down", func = TPDown},
    {text = "Noclip", func = ToggleNoclip},
    {text = "Invisible", func = Invisible},
}

for i, v in ipairs(functions) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0, 45)
    btn.Position = UDim2.new(0.075, 0, 0.18 + (i-1)*0.115, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    btn.Text = v.text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 18
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = Frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(v.func)
end

print("✅ Script Cola (Mobile Optimized) загружен!")
