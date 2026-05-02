-- [[ RIVALS ULTIMATE - FORCE EXECUTE VERSION ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Hapus UI lama jika ada biar ga bentrok
local oldUI = LocalPlayer.PlayerGui:FindFirstChild("RivalsFinalSystem")
if oldUI then oldUI:Destroy() end

local Config = {
    SilentAim = false,
    ESP = false,
    HideFOV = false,
    FOVSize = 100,
}

-- FOV Circle (Tetap di tengah, warna Oren)
local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false
FOVCircle.Thickness = 2
FOVCircle.Color = Color3.fromRGB(255, 165, 0)
FOVCircle.Transparency = 1
FOVCircle.Filled = false

-- UI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RivalsFinalSystem"
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.ResetOnSpawn = false

-- Icon Launcher (Kotak Kecil)
local Launcher = Instance.new("ImageButton", ScreenGui)
Launcher.Size = UDim2.new(0, 40, 0, 40)
Launcher.Position = UDim2.new(0.02, 0, 0.2, 0)
Launcher.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Launcher.BorderColor3 = Color3.fromRGB(255, 165, 0)
Launcher.BorderSizePixel = 2

local LText = Instance.new("TextLabel", Launcher)
LText.Size = UDim2.new(1, 0, 1, 0)
LText.Text = "▣"
LText.TextColor3 = Color3.fromRGB(255, 165, 0)
LText.BackgroundTransparency = 1
LText.TextSize = 25

-- Main Menu
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 240, 0, 340)
Main.Position = UDim2.new(0.5, -120, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main.BorderColor3 = Color3.fromRGB(150, 0, 0)
Main.BorderSizePixel = 2
Main.Visible = false
Main.Active = true
Main.Draggable = true

local Header = Instance.new("TextLabel", Main)
Header.Size = UDim2.new(1, 0, 0, 35)
Header.Text = "JN HH RIVALS V4"
Header.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
Header.TextColor3 = Color3.fromRGB(255, 255, 255)
Header.Font = Enum.Font.GothamBold

local function CreateBtn(txt, y, key)
    local b = Instance.new("TextButton", Main)
    b.Size = UDim2.new(0.9, 0, 0, 40)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.SourceSansBold
    b.TextSize = 16
    
    local function Update()
        b.Text = txt .. (Config[key] and " (ON)" or " (OFF)")
        b.BackgroundColor3 = Config[key] and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(40, 40, 40)
    end
    
    b.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        Update()
    end)
    Update()
end

CreateBtn("Silent Aim", 50, "SilentAim")
CreateBtn("Enemy ESP", 100, "ESP")
CreateBtn("Hide FOV", 150, "HideFOV")

-- Input FOV Manual
local Info = Instance.new("TextLabel", Main)
Info.Size = UDim2.new(1, 0, 0, 20)
Info.Position = UDim2.new(0, 0, 0, 200)
Info.Text = "SET FOV (0-400):"
Info.TextColor3 = Color3.fromRGB(255, 165, 0)
Info.BackgroundTransparency = 1

local Box = Instance.new("TextBox", Main)
Box.Size = UDim2.new(0.8, 0, 0, 30)
Box.Position = UDim2.new(0.1, 0, 0, 225)
Box.Text = "100"
Box.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Box.TextColor3 = Color3.fromRGB(255, 255, 255)

Box.FocusLost:Connect(function()
    local n = tonumber(Box.Text)
    Config.FOVSize = math.clamp(n or 100, 0, 400)
    Box.Text = tostring(Config.FOVSize)
end)

Launcher.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

RunService.RenderStepped:Connect(function()
    local isVisible = Config.SilentAim and not Config.HideFOV
    FOVCircle.Visible = isVisible
    if isVisible then
        FOVCircle.Radius = Config.FOVSize
        FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    end
    
    if Config.ESP then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Team ~= LocalPlayer.Team then
                local h = p.Character:FindFirstChild("Highlight_JN") or Instance.new("Highlight", p.Character)
                h.Name = "Highlight_JN"
                h.FillColor = Color3.fromRGB(255, 0, 0)
                h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            end
        end
    end
end)
