--[[
    YARZY MUSIC V1 - CINEMATIC EDITION
    Features: Advanced Audio Player, Dynamic Text Loading Animations, Premium Custom UI Layout
    Created by: Yarzy
--]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local localPlayer = Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui")

ScreenGui.Name = "YarzyMusicGui"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Global Image Asset Reference Verbatim: c7472bd113b02a63c3acb6f01244f8e1.jpg
local ImageAssetID = "rbxassetid://14224726590"

-- Setup Sound Object Locally
local BackgroundSound = Instance.new("Sound")
BackgroundSound.Name = "YarzyMusicSound"
BackgroundSound.Volume = 2
BackgroundSound.Looped = true
BackgroundSound.Parent = localPlayer.Character or localPlayer:WaitForChild("Character")

localPlayer.CharacterAdded:Connect(function(char)
    BackgroundSound.Parent = char
end)

----------------------------------------------------
-- 1. STARTING EXECUTE UI (INITIAL LAYER)
----------------------------------------------------
local StartFrame = Instance.new("Frame")
StartFrame.Name = "StartFrame"
StartFrame.Size = UDim2.new(0, 400, 0, 300)
StartFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
StartFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
StartFrame.BorderSizePixel = 0
StartFrame.Active = true
StartFrame.Draggable = true
StartFrame.ZIndex = 10
StartFrame.Parent = ScreenGui

local StartCorner = Instance.new("UICorner")
StartCorner.CornerRadius = UDim.new(0, 16)
StartCorner.Parent = StartFrame

-- Verbatim image asset implementation for c7472bd113b02a63c3acb6f01244f8e1.jpg
local StartImage = Instance.new("ImageLabel")
StartImage.Size = UDim2.new(1, 0, 1, 0)
StartImage.Image = ImageAssetID
StartImage.ScaleType = Enum.ScaleType.Crop
StartImage.ZIndex = 11
StartImage.Parent = StartFrame

local ImageCorner = Instance.new("UICorner")
ImageCorner.CornerRadius = UDim.new(0, 16)
ImageCorner.Parent = StartImage

local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Name = "ExecuteBtn"
ExecuteBtn.Size = UDim2.new(0, 180, 0, 45)
ExecuteBtn.Position = UDim2.new(0.5, -90, 0.8, 0)
ExecuteBtn.Text = "Execute"
ExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 50)
ExecuteBtn.Font = Enum.Font.FredokaOne
ExecuteBtn.TextSize = 20
ExecuteBtn.ZIndex = 12
ExecuteBtn.Parent = StartFrame

local ExCorner = Instance.new("UICorner")
ExCorner.CornerRadius = UDim.new(0, 10)
ExCorner.Parent = ExecuteBtn

----------------------------------------------------
-- 2. CINEMATIC LOADING SCREEN & PROGRESS ENGINE
----------------------------------------------------
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Size = UDim2.new(0, 400, 0, 300)
LoadingFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Visible = false
LoadingFrame.ZIndex = 20
LoadingFrame.Parent = ScreenGui

local LoadCorner = Instance.new("UICorner")
LoadCorner.CornerRadius = UDim.new(0, 16)
LoadCorner.Parent = LoadingFrame

-- Loading screen background image
local LoadImage = Instance.new("ImageLabel")
LoadImage.Size = UDim2.new(1, 0, 1, 0)
LoadImage.Image = ImageAssetID
LoadImage.ImageTransparency = 0.5
LoadImage.ScaleType = Enum.ScaleType.Crop
LoadImage.ZIndex = 21
LoadImage.Parent = LoadingFrame

local LoadImageCorner = Instance.new("UICorner")
LoadImageCorner.CornerRadius = UDim.new(0, 16)
LoadImageCorner.Parent = LoadImage

-- Dynamic Animated Text Label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 40)
StatusLabel.Position = UDim2.new(0, 0, 0.65, -45)
StatusLabel.Text = "Welcome To Yarzy Music v1"
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
StatusLabel.Font = Enum.Font.FredokaOne
StatusLabel.TextSize = 22
StatusLabel.BackgroundTransparency = 1
StatusLabel.ZIndex = 22
StatusLabel.Parent = LoadingFrame

-- Loading Bar Background Line
local ProgressBarBG = Instance.new("Frame")
ProgressBarBG.Size = UDim2.new(0, 300, 0, 8)
ProgressBarBG.Position = UDim2.new(0.5, -150, 0.75, 0)
ProgressBarBG.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ProgressBarBG.BorderSizePixel = 0
ProgressBarBG.ZIndex = 22
ProgressBarBG.Parent = LoadingFrame

local BarBGCorn = Instance.new("UICorner")
BarBGCorn.CornerRadius = UDim.new(0, 4)
BarBGCorn.Parent = ProgressBarBG

-- Active Progress Fill Line
local ProgressBarFill = Instance.new("Frame")
ProgressBarFill.Size = UDim2.new(0, 0, 1, 0)
ProgressBarFill.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
ProgressBarFill.BorderSizePixel = 0
ProgressBarFill.ZIndex = 23
ProgressBarFill.Parent = ProgressBarBG

local BarFillCorn = Instance.new("UICorner")
BarFillCorn.CornerRadius = UDim.new(0, 4)
BarFillCorn.Parent = ProgressBarFill

----------------------------------------------------
-- 3. MAIN BOOMBOX INTERFACE LAYOUT
----------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 220)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.ZIndex = 30
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 0, 80)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- Interface Internal Background Graphic
local MainBGImage = Instance.new("ImageLabel")
MainBGImage.Size = UDim2.new(1, 0, 1, 0)
MainBGImage.Image = ImageAssetID
MainBGImage.ImageTransparency = 0.75
MainBGImage.ScaleType = Enum.ScaleType.Crop
MainBGImage.ZIndex = 31
MainBGImage.Parent = MainFrame

local MainBGCorner = Instance.new("UICorner")
MainBGCorner.CornerRadius = UDim.new(0, 14)
MainBGCorner.Parent = MainBGImage

local TitleBar = Instance.new("TextLabel")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.Text = "🎵 YARZY MUSIC V1 🎵"
TitleBar.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TitleBar.Font = Enum.Font.FredokaOne
TitleBar.TextSize = 16
TitleBar.ZIndex = 32
TitleBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 14)
TopCorner.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(160, 0, 0)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 16
CloseBtn.ZIndex = 33
CloseBtn.Parent = MainFrame
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local AudioInput = Instance.new("TextBox")
AudioInput.Size = UDim2.new(0, 280, 0, 40)
AudioInput.Position = UDim2.new(0, 20, 0, 60)
AudioInput.PlaceholderText = "Enter Roblox Sound ID Here..."
AudioInput.Text = ""
AudioInput.TextColor3 = Color3.fromRGB(255, 255, 255)
AudioInput.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
AudioInput.Font = Enum.Font.SourceSansBold
AudioInput.TextSize = 16
AudioInput.ZIndex = 32
AudioInput.Parent = MainFrame

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 8)
BoxCorner.Parent = AudioInput

local PlayBtn = Instance.new("TextButton")
local StopBtn = Instance.new("TextButton")

local function styleControlBtn(btn, text, pos, color)
    btn.Size = UDim2.new(0, 135, 0, 36)
    btn.Position = pos
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = color
    btn.Font = Enum.Font.FredokaOne
    btn.TextSize = 14
    btn.ZIndex = 32
    btn.Parent = MainFrame
    local bCorn = Instance.new("UICorner")
    bCorn.CornerRadius = UDim.new(0, 6)
    bCorn.Parent = btn
end

styleControlBtn(PlayBtn, "▶️ Play Music", UDim2.new(0, 20, 0, 115), Color3.fromRGB(0, 140, 50))
styleControlBtn(StopBtn, "⏹️ Stop Music", UDim2.new(0, 165, 0, 115), Color3.fromRGB(160, 0, 30))

local CreditLabel = Instance.new("TextLabel")
CreditLabel.Size = UDim2.new(1, 0, 0, 20)
CreditLabel.Position = UDim2.new(0, 0, 1, -25)
CreditLabel.Text = "Created by: Yarzy"
CreditLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
CreditLabel.Font = Enum.Font.SourceSansBold
CreditLabel.TextSize = 13
CreditLabel.BackgroundTransparency = 1
CreditLabel.ZIndex = 32
CreditLabel.Parent = MainFrame

----------------------------------------------------
-- 4. SYSTEM INTERACTIONS & SEQUENTIAL ANIMATION LOGIC
----------------------------------------------------
ExecuteBtn.MouseButton1Click:Connect(function()
    StartFrame.Visible = false
    LoadingFrame.Visible = true
    
    -- Segment 1: Welcome To Yarzy Music World
    StatusLabel.Text = "Welcome To Yarzy Music World"
    ProgressBarFill:TweenSize(UDim2.new(0.25, 0, 1, 0), "Out", "Linear", 1.5)
    task.wait(1.5)
    
    -- Segment 2: Listen With Peace
    StatusLabel.Text = "Listen With Peace"
    ProgressBarFill:TweenSize(UDim2.new(0.55, 0, 1, 0), "Out", "Linear", 1.5)
    task.wait(1.5)
    
    -- Segment 3: It's Going Smooth
    StatusLabel.Text = "It's Going Smooth"
    ProgressBarFill:TweenSize(UDim2.new(0.8, 0, 1, 0), "Out", "Linear", 1.2)
    task.wait(1.2)
    
    -- Segment 4: Toh Moja mila 🧦
    StatusLabel.Text = "Toh Moja mila 🧦"
    ProgressBarFill:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Linear", 1)
    task.wait(1.2)
    
    -- Launch Dashboard Terminal
    LoadingFrame.Visible = false
    MainFrame.Visible = true
end)

PlayBtn.MouseButton1Click:Connect(function()
    local soundId = tonumber(AudioInput.Text)
    if soundId then
        BackgroundSound.SoundId = "rbxassetid://" .. soundId
        BackgroundSound:Play()
        PlayBtn.Text = "⚡ Playing..."
        task.wait(1)
        PlayBtn.Text = "▶️ Play Music"
    else
        AudioInput.Text = ""
        AudioInput.PlaceholderText = "Invalid ID! Numbers Only."
    end
end)

StopBtn.MouseButton1Click:Connect(function()
    BackgroundSound:Stop()
    StopBtn.Text = "🛑 Stopped"
    task.wait(1)
    StopBtn.Text = "⏹️ Stop Music"
end)
