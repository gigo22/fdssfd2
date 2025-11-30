local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local XENO = {}
XENO.WalkSpeed = 16
XENO.GlowEnabled = false
XENO.GlowColor = Color3.new(1, 1, 1)
XENO.GradientEnabled = false
XENO.GradientColor1 = Color3.new(1, 0, 0)
XENO.GradientColor2 = Color3.new(0, 0, 1)
XENO.GradientMode = "Pulse"
XENO.SpinnerEnabled = false
XENO.SpinnerSpeed = 10
XENO.ParkourEnabled = false
XENO.MenuVisible = true

local glowParts = {}
local spinnerConnection
local platformConnection
local gradientTime = 0

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XENOGui"
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 500)
MainFrame.Position = UDim2.new(0, 50, 0, 50)
MainFrame.BackgroundColor3 = Color3.new(0.9, 0.9, 0.9)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

local DropShadow = Instance.new("ImageLabel")
DropShadow.Name = "DropShadow"
DropShadow.Image = "rbxassetid://6014261993"
DropShadow.ImageColor3 = Color3.new(0, 0, 0)
DropShadow.ImageTransparency = 0.8
DropShadow.ScaleType = Enum.ScaleType.Slice
DropShadow.SliceCenter = Rect.new(49, 49, 450, 450)
DropShadow.Size = UDim2.new(1, 44, 1, 44)
DropShadow.Position = UDim2.new(0, -22, 0, -22)
DropShadow.BackgroundTransparency = 1
DropShadow.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.new(0.7, 0.7, 0.7)
Title.TextColor3 = Color3.new(0.2, 0.2, 0.2)
Title.Text = "TikTok @chebobro"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = MainFrame

local UICorner2 = Instance.new("UICorner")
UICorner2.CornerRadius = UDim.new(0, 15)
UICorner2.Parent = Title

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Name = "ScrollFrame"
ScrollFrame.Size = UDim2.new(1, 0, 1, -50)
ScrollFrame.Position = UDim2.new(0, 0, 0, 50)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.new(0.6, 0.6, 0.6)
ScrollFrame.Parent = MainFrame

local WalkSpeedSection = Instance.new("Frame")
WalkSpeedSection.Name = "WalkSpeedSection"
WalkSpeedSection.Size = UDim2.new(1, -20, 0, 80)
WalkSpeedSection.Position = UDim2.new(0, 10, 0, 10)
WalkSpeedSection.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
WalkSpeedSection.BorderSizePixel = 0
WalkSpeedSection.Parent = ScrollFrame

local UICorner3 = Instance.new("UICorner")
UICorner3.CornerRadius = UDim.new(0, 10)
UICorner3.Parent = WalkSpeedSection

local WalkSpeedLabel = Instance.new("TextLabel")
WalkSpeedLabel.Name = "WalkSpeedLabel"
WalkSpeedLabel.Size = UDim2.new(1, 0, 0, 30)
WalkSpeedLabel.Position = UDim2.new(0, 0, 0, 0)
WalkSpeedLabel.BackgroundTransparency = 1
WalkSpeedLabel.TextColor3 = Color3.new(0.2, 0.2, 0.2)
WalkSpeedLabel.Text = "WalkSpeed: 16"
WalkSpeedLabel.Font = Enum.Font.Gotham
WalkSpeedLabel.TextSize = 14
WalkSpeedLabel.Parent = WalkSpeedSection

local WalkSpeedSlider = Instance.new("TextBox")
WalkSpeedSlider.Name = "WalkSpeedSlider"
WalkSpeedSlider.Size = UDim2.new(1, -20, 0, 30)
WalkSpeedSlider.Position = UDim2.new(0, 10, 0, 40)
WalkSpeedSlider.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
WalkSpeedSlider.TextColor3 = Color3.new(0.2, 0.2, 0.2)
WalkSpeedSlider.PlaceholderColor3 = Color3.new(0.5, 0.5, 0.5)
WalkSpeedSlider.Text = "16"
WalkSpeedSlider.Font = Enum.Font.Gotham
WalkSpeedSlider.TextSize = 14
WalkSpeedSlider.Parent = WalkSpeedSection

local UICorner4 = Instance.new("UICorner")
UICorner4.CornerRadius = UDim.new(0, 5)
UICorner4.Parent = WalkSpeedSlider

local GlowSection = Instance.new("Frame")
GlowSection.Name = "GlowSection"
GlowSection.Size = UDim2.new(1, -20, 0, 200)
GlowSection.Position = UDim2.new(0, 10, 0, 100)
GlowSection.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
GlowSection.BorderSizePixel = 0
GlowSection.Parent = ScrollFrame

local UICorner5 = Instance.new("UICorner")
UICorner5.CornerRadius = UDim.new(0, 10)
UICorner5.Parent = GlowSection

local GlowToggle = Instance.new("TextButton")
GlowToggle.Name = "GlowToggle"
GlowToggle.Size = UDim2.new(1, -20, 0, 30)
GlowToggle.Position = UDim2.new(0, 10, 0, 10)
GlowToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
GlowToggle.TextColor3 = Color3.new(1, 1, 1)
GlowToggle.Text = "Glow Player: OFF"
GlowToggle.Font = Enum.Font.Gotham
GlowToggle.TextSize = 14
GlowToggle.Parent = GlowSection

local UICorner6 = Instance.new("UICorner")
UICorner6.CornerRadius = UDim.new(0, 5)
UICorner6.Parent = GlowToggle

local ColorPicker = Instance.new("TextButton")
ColorPicker.Name = "ColorPicker"
ColorPicker.Size = UDim2.new(1, -20, 0, 30)
ColorPicker.Position = UDim2.new(0, 10, 0, 50)
ColorPicker.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
ColorPicker.TextColor3 = Color3.new(0.2, 0.2, 0.2)
ColorPicker.Text = "Pick Glow Color"
ColorPicker.Font = Enum.Font.Gotham
ColorPicker.TextSize = 14
ColorPicker.Parent = GlowSection

local UICorner7 = Instance.new("UICorner")
UICorner7.CornerRadius = UDim.new(0, 5)
UICorner7.Parent = ColorPicker

local GradientToggle = Instance.new("TextButton")
GradientToggle.Name = "GradientToggle"
GradientToggle.Size = UDim2.new(1, -20, 0, 30)
GradientToggle.Position = UDim2.new(0, 10, 0, 90)
GradientToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
GradientToggle.TextColor3 = Color3.new(1, 1, 1)
GradientToggle.Text = "Gradient: OFF"
GradientToggle.Font = Enum.Font.Gotham
GradientToggle.TextSize = 14
GradientToggle.Parent = GlowSection

local UICorner8 = Instance.new("UICorner")
UICorner8.CornerRadius = UDim.new(0, 5)
UICorner8.Parent = GradientToggle

local GradientColor1 = Instance.new("TextButton")
GradientColor1.Name = "GradientColor1"
GradientColor1.Size = UDim2.new(0.48, -5, 0, 30)
GradientColor1.Position = UDim2.new(0, 10, 0, 130)
GradientColor1.BackgroundColor3 = XENO.GradientColor1
GradientColor1.TextColor3 = Color3.new(1, 1, 1)
GradientColor1.Text = "Color 1"
GradientColor1.Font = Enum.Font.Gotham
GradientColor1.TextSize = 12
GradientColor1.Parent = GlowSection

local UICorner9 = Instance.new("UICorner")
UICorner9.CornerRadius = UDim.new(0, 5)
UICorner9.Parent = GradientColor1

local GradientColor2 = Instance.new("TextButton")
GradientColor2.Name = "GradientColor2"
GradientColor2.Size = UDim2.new(0.48, -5, 0, 30)
GradientColor2.Position = UDim2.new(0.52, 5, 0, 130)
GradientColor2.BackgroundColor3 = XENO.GradientColor2
GradientColor2.TextColor3 = Color3.new(1, 1, 1)
GradientColor2.Text = "Color 2"
GradientColor2.Font = Enum.Font.Gotham
GradientColor2.TextSize = 12
GradientColor2.Parent = GlowSection

local UICorner10 = Instance.new("UICorner")
UICorner10.CornerRadius = UDim.new(0, 5)
UICorner10.Parent = GradientColor2

local GradientMode = Instance.new("TextButton")
GradientMode.Name = "GradientMode"
GradientMode.Size = UDim2.new(1, -20, 0, 30)
GradientMode.Position = UDim2.new(0, 10, 0, 170)
GradientMode.BackgroundColor3 = Color3.new(0.7, 0.7, 0.8)
GradientMode.TextColor3 = Color3.new(0.2, 0.2, 0.2)
GradientMode.Text = "Gradient Mode: Pulse"
GradientMode.Font = Enum.Font.Gotham
GradientMode.TextSize = 14
GradientMode.Parent = GlowSection

local UICorner11 = Instance.new("UICorner")
UICorner11.CornerRadius = UDim.new(0, 5)
UICorner11.Parent = GradientMode

local SpinnerSection = Instance.new("Frame")
SpinnerSection.Name = "SpinnerSection"
SpinnerSection.Size = UDim2.new(1, -20, 0, 80)
SpinnerSection.Position = UDim2.new(0, 10, 0, 310)
SpinnerSection.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
SpinnerSection.BorderSizePixel = 0
SpinnerSection.Parent = ScrollFrame

local UICorner12 = Instance.new("UICorner")
UICorner12.CornerRadius = UDim.new(0, 10)
UICorner12.Parent = SpinnerSection

local SpinnerToggle = Instance.new("TextButton")
SpinnerToggle.Name = "SpinnerToggle"
SpinnerToggle.Size = UDim2.new(1, -20, 0, 30)
SpinnerToggle.Position = UDim2.new(0, 10, 0, 10)
SpinnerToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
SpinnerToggle.TextColor3 = Color3.new(1, 1, 1)
SpinnerToggle.Text = "360 Spinner: OFF"
SpinnerToggle.Font = Enum.Font.Gotham
SpinnerToggle.TextSize = 14
SpinnerToggle.Parent = SpinnerSection

local UICorner13 = Instance.new("UICorner")
UICorner13.CornerRadius = UDim.new(0, 5)
UICorner13.Parent = SpinnerToggle

local SpinnerSpeedBox = Instance.new("TextBox")
SpinnerSpeedBox.Name = "SpinnerSpeedBox"
SpinnerSpeedBox.Size = UDim2.new(1, -20, 0, 30)
SpinnerSpeedBox.Position = UDim2.new(0, 10, 0, 50)
SpinnerSpeedBox.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
SpinnerSpeedBox.TextColor3 = Color3.new(0.2, 0.2, 0.2)
SpinnerSpeedBox.Text = "10"
SpinnerSpeedBox.Font = Enum.Font.Gotham
SpinnerSpeedBox.TextSize = 14
SpinnerSpeedBox.Parent = SpinnerSection

local UICorner14 = Instance.new("UICorner")
UICorner14.CornerRadius = UDim.new(0, 5)
UICorner14.Parent = SpinnerSpeedBox

local ParkourSection = Instance.new("Frame")
ParkourSection.Name = "ParkourSection"
ParkourSection.Size = UDim2.new(1, -20, 0, 50)
ParkourSection.Position = UDim2.new(0, 10, 0, 400)
ParkourSection.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
ParkourSection.BorderSizePixel = 0
ParkourSection.Parent = ScrollFrame

local UICorner15 = Instance.new("UICorner")
UICorner15.CornerRadius = UDim.new(0, 10)
UICorner15.Parent = ParkourSection

local ParkourToggle = Instance.new("TextButton")
ParkourToggle.Name = "ParkourToggle"
ParkourToggle.Size = UDim2.new(1, -20, 1, -10)
ParkourToggle.Position = UDim2.new(0, 10, 0, 5)
ParkourToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
ParkourToggle.TextColor3 = Color3.new(1, 1, 1)
ParkourToggle.Text = "Parkour Key H: OFF"
ParkourToggle.Font = Enum.Font.Gotham
ParkourToggle.TextSize = 14
ParkourToggle.Parent = ParkourSection

local UICorner16 = Instance.new("UICorner")
UICorner16.CornerRadius = UDim.new(0, 5)
UICorner16.Parent = ParkourToggle

local TeleportSection = Instance.new("Frame")
TeleportSection.Name = "TeleportSection"
TeleportSection.Size = UDim2.new(1, -20, 0, 50)
TeleportSection.Position = UDim2.new(0, 10, 0, 460)
TeleportSection.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
TeleportSection.BorderSizePixel = 0
TeleportSection.Parent = ScrollFrame

local UICorner17 = Instance.new("UICorner")
UICorner17.CornerRadius = UDim.new(0, 10)
UICorner17.Parent = TeleportSection

local TeleportButton = Instance.new("TextButton")
TeleportButton.Name = "TeleportButton"
TeleportButton.Size = UDim2.new(1, -20, 1, -10)
TeleportButton.Position = UDim2.new(0, 10, 0, 5)
TeleportButton.BackgroundColor3 = Color3.new(0.4, 0.6, 0.9)
TeleportButton.TextColor3 = Color3.new(1, 1, 1)
TeleportButton.Text = "Teleport to Player"
TeleportButton.Font = Enum.Font.Gotham
TeleportButton.TextSize = 14
TeleportButton.Parent = TeleportSection

local UICorner18 = Instance.new("UICorner")
UICorner18.CornerRadius = UDim.new(0, 5)
UICorner18.Parent = TeleportButton

local InfoSection = Instance.new("Frame")
InfoSection.Name = "InfoSection"
InfoSection.Size = UDim2.new(1, -20, 0, 80)
InfoSection.Position = UDim2.new(0, 10, 0, 520)
InfoSection.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
InfoSection.BorderSizePixel = 0
InfoSection.Parent = ScrollFrame

local UICorner19 = Instance.new("UICorner")
UICorner19.CornerRadius = UDim.new(0, 10)
UICorner19.Parent = InfoSection

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Name = "InfoLabel"
InfoLabel.Size = UDim2.new(1, -20, 1, -20)
InfoLabel.Position = UDim2.new(0, 10, 0, 10)
InfoLabel.BackgroundTransparency = 1
InfoLabel.TextColor3 = Color3.new(0.8, 0.2, 0.2)
InfoLabel.Text = "СКРИПТ СВОРАЧИВАЕТСЯ НА КЛАВИШУ K eng."
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextSize = 12
InfoLabel.TextWrapped = true
InfoLabel.Parent = InfoSection

ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 620)

-- Функция для создания цветовой палитры
local function createColorPicker(currentColor, callback)
    local ColorPickerGUI = Instance.new("ScreenGui")
    ColorPickerGUI.Name = "ColorPickerGUI"
    ColorPickerGUI.Parent = ScreenGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 300, 0, 350)
    MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
    MainFrame.BackgroundColor3 = Color3.new(0.9, 0.9, 0.9)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ColorPickerGUI
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = MainFrame
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Position = UDim2.new(0, 0, 0, 0)
    Title.BackgroundColor3 = Color3.new(0.7, 0.7, 0.7)
    Title.TextColor3 = Color3.new(0.2, 0.2, 0.2)
    Title.Text = "Color Picker"
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 16
    Title.Parent = MainFrame
    
    local UICorner2 = Instance.new("UICorner")
    UICorner2.CornerRadius = UDim.new(0, 10)
    UICorner2.Parent = Title
    
    local ColorPreview = Instance.new("Frame")
    ColorPreview.Size = UDim2.new(0.8, 0, 0, 50)
    ColorPreview.Position = UDim2.new(0.1, 0, 0, 50)
    ColorPreview.BackgroundColor3 = currentColor
    ColorPreview.BorderSizePixel = 0
    ColorPreview.Parent = MainFrame
    
    local UICorner3 = Instance.new("UICorner")
    UICorner3.CornerRadius = UDim.new(0, 5)
    UICorner3.Parent = ColorPreview
    
    -- RGB слайдеры
    local RSliderFrame = Instance.new("Frame")
    RSliderFrame.Size = UDim2.new(0.8, 0, 0, 30)
    RSliderFrame.Position = UDim2.new(0.1, 0, 0, 120)
    RSliderFrame.BackgroundTransparency = 1
    RSliderFrame.Parent = MainFrame
    
    local RLabel = Instance.new("TextLabel")
    RLabel.Size = UDim2.new(0, 20, 1, 0)
    RLabel.Position = UDim2.new(0, 0, 0, 0)
    RLabel.BackgroundTransparency = 1
    RLabel.TextColor3 = Color3.new(1, 0, 0)
    RLabel.Text = "R"
    RLabel.Font = Enum.Font.GothamBold
    RLabel.TextSize = 14
    RLabel.Parent = RSliderFrame
    
    local RSlider = Instance.new("TextBox")
    RSlider.Size = UDim2.new(1, -30, 1, 0)
    RSlider.Position = UDim2.new(0, 25, 0, 0)
    RSlider.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
    RSlider.TextColor3 = Color3.new(0.2, 0.2, 0.2)
    RSlider.Text = tostring(math.floor(currentColor.R * 255))
    RSlider.Font = Enum.Font.Gotham
    RSlider.TextSize = 12
    RSlider.Parent = RSliderFrame
    
    local UICorner4 = Instance.new("UICorner")
    UICorner4.CornerRadius = UDim.new(0, 5)
    UICorner4.Parent = RSlider
    
    local GSliderFrame = Instance.new("Frame")
    GSliderFrame.Size = UDim2.new(0.8, 0, 0, 30)
    GSliderFrame.Position = UDim2.new(0.1, 0, 0, 160)
    GSliderFrame.BackgroundTransparency = 1
    GSliderFrame.Parent = MainFrame
    
    local GLabel = Instance.new("TextLabel")
    GLabel.Size = UDim2.new(0, 20, 1, 0)
    GLabel.Position = UDim2.new(0, 0, 0, 0)
    GLabel.BackgroundTransparency = 1
    GLabel.TextColor3 = Color3.new(0, 1, 0)
    GLabel.Text = "G"
    GLabel.Font = Enum.Font.GothamBold
    GLabel.TextSize = 14
    GLabel.Parent = GSliderFrame
    
    local GSlider = Instance.new("TextBox")
    GSlider.Size = UDim2.new(1, -30, 1, 0)
    GSlider.Position = UDim2.new(0, 25, 0, 0)
    GSlider.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
    GSlider.TextColor3 = Color3.new(0.2, 0.2, 0.2)
    GSlider.Text = tostring(math.floor(currentColor.G * 255))
    GSlider.Font = Enum.Font.Gotham
    GSlider.TextSize = 12
    GSlider.Parent = GSliderFrame
    
    local UICorner5 = Instance.new("UICorner")
    UICorner5.CornerRadius = UDim.new(0, 5)
    UICorner5.Parent = GSlider
    
    local BSliderFrame = Instance.new("Frame")
    BSliderFrame.Size = UDim2.new(0.8, 0, 0, 30)
    BSliderFrame.Position = UDim2.new(0.1, 0, 0, 200)
    BSliderFrame.BackgroundTransparency = 1
    BSliderFrame.Parent = MainFrame
    
    local BLabel = Instance.new("TextLabel")
    BLabel.Size = UDim2.new(0, 20, 1, 0)
    BLabel.Position = UDim2.new(0, 0, 0, 0)
    BLabel.BackgroundTransparency = 1
    BLabel.TextColor3 = Color3.new(0, 0, 1)
    BLabel.Text = "B"
    BLabel.Font = Enum.Font.GothamBold
    BLabel.TextSize = 14
    BLabel.Parent = BSliderFrame
    
    local BSlider = Instance.new("TextBox")
    BSlider.Size = UDim2.new(1, -30, 1, 0)
    BSlider.Position = UDim2.new(0, 25, 0, 0)
    BSlider.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
    BSlider.TextColor3 = Color3.new(0.2, 0.2, 0.2)
    BSlider.Text = tostring(math.floor(currentColor.B * 255))
    BSlider.Font = Enum.Font.Gotham
    BSlider.TextSize = 12
    BSlider.Parent = BSliderFrame
    
    local UICorner6 = Instance.new("UICorner")
    UICorner6.CornerRadius = UDim.new(0, 5)
    UICorner6.Parent = BSlider
    
    -- Кнопки
    local ApplyButton = Instance.new("TextButton")
    ApplyButton.Size = UDim2.new(0.35, 0, 0, 30)
    ApplyButton.Position = UDim2.new(0.1, 0, 0, 250)
    ApplyButton.BackgroundColor3 = Color3.new(0.4, 0.8, 0.4)
    ApplyButton.TextColor3 = Color3.new(1, 1, 1)
    ApplyButton.Text = "Apply"
    ApplyButton.Font = Enum.Font.Gotham
    ApplyButton.TextSize = 14
    ApplyButton.Parent = MainFrame
    
    local UICorner7 = Instance.new("UICorner")
    UICorner7.CornerRadius = UDim.new(0, 5)
    UICorner7.Parent = ApplyButton
    
    local CancelButton = Instance.new("TextButton")
    CancelButton.Size = UDim2.new(0.35, 0, 0, 30)
    CancelButton.Position = UDim2.new(0.55, 0, 0, 250)
    CancelButton.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
    CancelButton.TextColor3 = Color3.new(1, 1, 1)
    CancelButton.Text = "Cancel"
    CancelButton.Font = Enum.Font.Gotham
    CancelButton.TextSize = 14
    CancelButton.Parent = MainFrame
    
    local UICorner8 = Instance.new("UICorner")
    UICorner8.CornerRadius = UDim.new(0, 5)
    UICorner8.Parent = CancelButton
    
    local function updateColor()
        local r = math.clamp(tonumber(RSlider.Text) or 0, 0, 255) / 255
        local g = math.clamp(tonumber(GSlider.Text) or 0, 0, 255) / 255
        local b = math.clamp(tonumber(BSlider.Text) or 0, 0, 255) / 255
        local newColor = Color3.new(r, g, b)
        ColorPreview.BackgroundColor3 = newColor
        return newColor
    end
    
    RSlider.FocusLost:Connect(function()
        updateColor()
    end)
    
    GSlider.FocusLost:Connect(function()
        updateColor()
    end)
    
    BSlider.FocusLost:Connect(function()
        updateColor()
    end)
    
    ApplyButton.MouseButton1Click:Connect(function()
        local newColor = updateColor()
        callback(newColor)
        ColorPickerGUI:Destroy()
    end)
    
    CancelButton.MouseButton1Click:Connect(function()
        ColorPickerGUI:Destroy()
    end)
end

-- Функции
local function updateWalkSpeed()
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = XENO.WalkSpeed
    end
end

local function createGlow(player)
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            for _, part in pairs(character:GetChildren()) do
                if part:IsA("BasePart") and not glowParts[part] then
                    local highlight = Instance.new("Highlight")
                    highlight.Name = "XENOGlow"
                    highlight.Adornee = part
                    highlight.Parent = character
                    highlight.FillColor = XENO.GlowColor
                    highlight.OutlineColor = XENO.GlowColor
                    glowParts[part] = highlight
                end
            end
        end
    end
end

local function removeGlow(player)
    local character = player.Character
    if character then
        for part, highlight in pairs(glowParts) do
            if highlight and highlight.Parent then
                highlight:Destroy()
            end
        end
        glowParts = {}
    end
end

local function updateGlowColors()
    if XENO.GradientEnabled then
        gradientTime = gradientTime + 0.02
        
        local lerpValue
        if XENO.GradientMode == "Pulse" then
            lerpValue = (math.sin(gradientTime) + 1) / 2
        elseif XENO.GradientMode == "Rainbow" then
            local hue = gradientTime % 1
            local currentColor = Color3.fromHSV(hue, 1, 1)
            for _, highlight in pairs(glowParts) do
                if highlight and highlight.Parent then
                    highlight.FillColor = currentColor
                    highlight.OutlineColor = currentColor
                end
            end
            return
        elseif XENO.GradientMode == "FastPulse" then
            lerpValue = (math.sin(gradientTime * 3) + 1) / 2
        else
            lerpValue = (math.sin(gradientTime) + 1) / 2
        end
        
        if XENO.GradientMode ~= "Rainbow" then
            local currentColor = XENO.GradientColor1:Lerp(XENO.GradientColor2, lerpValue)
            for _, highlight in pairs(glowParts) do
                if highlight and highlight.Parent then
                    highlight.FillColor = currentColor
                    highlight.OutlineColor = currentColor
                end
            end
        end
    else
        for _, highlight in pairs(glowParts) do
            if highlight and highlight.Parent then
                highlight.FillColor = XENO.GlowColor
                highlight.OutlineColor = XENO.GlowColor
            end
        end
    end
end

local function startSpinner()
    if spinnerConnection then
        spinnerConnection:Disconnect()
    end
    
    spinnerConnection = RunService.Heartbeat:Connect(function()
        if XENO.SpinnerEnabled and LocalPlayer.Character then
            local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(XENO.SpinnerSpeed), 0)
            end
        end
    end)
end

local function stopSpinner()
    if spinnerConnection then
        spinnerConnection:Disconnect()
        spinnerConnection = nil
    end
end

local function createPlatform()
    if LocalPlayer.Character then
        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local platform = Instance.new("Part")
            platform.Name = "XENOPlatform"
            platform.Size = Vector3.new(4, 1, 4)
            platform.Position = root.Position - Vector3.new(0, 3, 0)
            platform.Anchored = true
            platform.CanCollide = true
            platform.Material = Enum.Material.Neon
            platform.BrickColor = BrickColor.new("Bright blue")
            platform.Parent = workspace
            
            game:GetService("Debris"):AddItem(platform, 0.1)
        end
    end
end

local function showTeleportGUI()
    local TeleportGUI = Instance.new("ScreenGui")
    TeleportGUI.Name = "TeleportGUI"
    TeleportGUI.Parent = ScreenGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 300, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
    MainFrame.BackgroundColor3 = Color3.new(0.9, 0.9, 0.9)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = TeleportGUI
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = MainFrame
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Position = UDim2.new(0, 0, 0, 0)
    Title.BackgroundColor3 = Color3.new(0.7, 0.7, 0.7)
    Title.TextColor3 = Color3.new(0.2, 0.2, 0.2)
    Title.Text = "Teleport to Player"
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 16
    Title.Parent = MainFrame
    
    local UICorner2 = Instance.new("UICorner")
    UICorner2.CornerRadius = UDim.new(0, 10)
    UICorner2.Parent = Title
    
    local ScrollFrame = Instance.new("ScrollingFrame")
    ScrollFrame.Size = UDim2.new(1, -20, 1, -60)
    ScrollFrame.Position = UDim2.new(0, 10, 0, 50)
    ScrollFrame.BackgroundTransparency = 1
    ScrollFrame.ScrollBarThickness = 5
    ScrollFrame.ScrollBarImageColor3 = Color3.new(0.6, 0.6, 0.6)
    ScrollFrame.Parent = MainFrame
    
    local CloseButton = Instance.new("TextButton")
    CloseButton.Size = UDim2.new(0, 100, 0, 30)
    CloseButton.Position = UDim2.new(0.5, -50, 1, -40)
    CloseButton.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
    CloseButton.TextColor3 = Color3.new(1, 1, 1)
    CloseButton.Text = "Close"
    CloseButton.Font = Enum.Font.Gotham
    CloseButton.TextSize = 14
    CloseButton.Parent = MainFrame
    
    local UICorner3 = Instance.new("UICorner")
    UICorner3.CornerRadius = UDim.new(0, 5)
    UICorner3.Parent = CloseButton
    
    local players = Players:GetPlayers()
    local yOffset = 0
    
    for _, player in pairs(players) do
        if player ~= LocalPlayer then
            local PlayerButton = Instance.new("TextButton")
            PlayerButton.Size = UDim2.new(1, 0, 0, 30)
            PlayerButton.Position = UDim2.new(0, 0, 0, yOffset)
            PlayerButton.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
            PlayerButton.TextColor3 = Color3.new(0.2, 0.2, 0.2)
            PlayerButton.Text = player.Name
            PlayerButton.Font = Enum.Font.Gotham
            PlayerButton.TextSize = 14
            PlayerButton.Parent = ScrollFrame
            
            local UICorner4 = Instance.new("UICorner")
            UICorner4.CornerRadius = UDim.new(0, 5)
            UICorner4.Parent = PlayerButton
            
            PlayerButton.MouseButton1Click:Connect(function()
                local targetChar = player.Character
                local localChar = LocalPlayer.Character
                if targetChar and localChar then
                    local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
                    local localRoot = localChar:FindFirstChild("HumanoidRootPart")
                    if targetRoot and localRoot then
                        localRoot.CFrame = targetRoot.CFrame
                    end
                end
                TeleportGUI:Destroy()
            end)
            
            yOffset = yOffset + 35
        end
    end
    
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset)
    
    CloseButton.MouseButton1Click:Connect(function()
        TeleportGUI:Destroy()
    end)
end

-- Обработчики событий
WalkSpeedSlider.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local speed = tonumber(WalkSpeedSlider.Text)
        if speed and speed >= 0 and speed <= 100 then
            XENO.WalkSpeed = speed
            WalkSpeedLabel.Text = "WalkSpeed: " .. speed
            updateWalkSpeed()
        else
            WalkSpeedSlider.Text = tostring(XENO.WalkSpeed)
        end
    end
end)

GlowToggle.MouseButton1Click:Connect(function()
    XENO.GlowEnabled = not XENO.GlowEnabled
    if XENO.GlowEnabled then
        GlowToggle.BackgroundColor3 = Color3.new(0.4, 0.8, 0.4)
        GlowToggle.Text = "Glow Player: ON"
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                createGlow(player)
            end
        end
    else
        GlowToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
        GlowToggle.Text = "Glow Player: OFF"
        for _, player in pairs(Players:GetPlayers()) do
            removeGlow(player)
        end
    end
end)

ColorPicker.MouseButton1Click:Connect(function()
    createColorPicker(XENO.GlowColor, function(newColor)
        XENO.GlowColor = newColor
        updateGlowColors()
    end)
end)

GradientToggle.MouseButton1Click:Connect(function()
    XENO.GradientEnabled = not XENO.GradientEnabled
    if XENO.GradientEnabled then
        GradientToggle.BackgroundColor3 = Color3.new(0.4, 0.8, 0.4)
        GradientToggle.Text = "Gradient: ON"
    else
        GradientToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
        GradientToggle.Text = "Gradient: OFF"
        updateGlowColors()
    end
end)

GradientColor1.MouseButton1Click:Connect(function()
    createColorPicker(XENO.GradientColor1, function(newColor)
        XENO.GradientColor1 = newColor
        GradientColor1.BackgroundColor3 = newColor
        updateGlowColors()
    end)
end)

GradientColor2.MouseButton1Click:Connect(function()
    createColorPicker(XENO.GradientColor2, function(newColor)
        XENO.GradientColor2 = newColor
        GradientColor2.BackgroundColor3 = newColor
        updateGlowColors()
    end)
end)

GradientMode.MouseButton1Click:Connect(function()
    if XENO.GradientMode == "Pulse" then
        XENO.GradientMode = "Rainbow"
        GradientMode.Text = "Gradient Mode: Rainbow"
        GradientMode.BackgroundColor3 = Color3.new(0.8, 0.7, 0.9)
    elseif XENO.GradientMode == "Rainbow" then
        XENO.GradientMode = "FastPulse"
        GradientMode.Text = "Gradient Mode: Fast Pulse"
        GradientMode.BackgroundColor3 = Color3.new(0.9, 0.8, 0.7)
    else
        XENO.GradientMode = "Pulse"
        GradientMode.Text = "Gradient Mode: Pulse"
        GradientMode.BackgroundColor3 = Color3.new(0.7, 0.7, 0.8)
    end
end)

SpinnerToggle.MouseButton1Click:Connect(function()
    XENO.SpinnerEnabled = not XENO.SpinnerEnabled
    if XENO.SpinnerEnabled then
        SpinnerToggle.BackgroundColor3 = Color3.new(0.4, 0.8, 0.4)
        SpinnerToggle.Text = "360 Spinner: ON"
        startSpinner()
    else
        SpinnerToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
        SpinnerToggle.Text = "360 Spinner: OFF"
        stopSpinner()
    end
end)

SpinnerSpeedBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local speed = tonumber(SpinnerSpeedBox.Text)
        if speed and speed >= 0 and speed <= 100 then
            XENO.SpinnerSpeed = speed
        else
            SpinnerSpeedBox.Text = tostring(XENO.SpinnerSpeed)
        end
    end
end)

ParkourToggle.MouseButton1Click:Connect(function()
    XENO.ParkourEnabled = not XENO.ParkourEnabled
    if XENO.ParkourEnabled then
        ParkourToggle.BackgroundColor3 = Color3.new(0.4, 0.8, 0.4)
        ParkourToggle.Text = "Parkour Key H: ON"
    else
        ParkourToggle.BackgroundColor3 = Color3.new(0.9, 0.4, 0.4)
        ParkourToggle.Text = "Parkour Key H: OFF"
        if platformConnection then
            platformConnection:Disconnect()
            platformConnection = nil
        end
    end
end)

TeleportButton.MouseButton1Click:Connect(showTeleportGUI)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.K then
        XENO.MenuVisible = not XENO.MenuVisible
        MainFrame.Visible = XENO.MenuVisible
    end
    
    if XENO.ParkourEnabled and input.KeyCode == Enum.KeyCode.H then
        createPlatform()
        if not platformConnection then
            platformConnection = RunService.Heartbeat:Connect(function()
                if UserInputService:IsKeyDown(Enum.KeyCode.H) then
                    createPlatform()
                else
                    platformConnection:Disconnect()
                    platformConnection = nil
                end
            end)
        end
    end
end)

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        if XENO.GlowEnabled then
            wait(1)
            createGlow(player)
        end
    end)
end)

for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        player.CharacterAdded:Connect(function(character)
            if XENO.GlowEnabled then
                wait(1)
                createGlow(player)
            end
        end)
    end
end

LocalPlayer.CharacterAdded:Connect(function(character)
    wait(1)
    updateWalkSpeed()
end)

if LocalPlayer.Character then
    updateWalkSpeed()
end

RunService.Heartbeat:Connect(function()
    if XENO.GlowEnabled then
        updateGlowColors()
    end
end)
