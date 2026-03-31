-- Load original script
local scriptContent = game:HttpGet("https://raw.githubusercontent.com/catwljz/rpzz/refs/heads/main/infinity-slide.txt")
pcall(function()
    loadstring(scriptContent)()
end)

-- UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 150, 0, 80)
Frame.Position = UDim2.new(0.05, 0, 0.4, 0)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Active = true
Frame.Draggable = true

local Toggle = Instance.new("TextButton")
Toggle.Parent = Frame
Toggle.Size = UDim2.new(1, -10, 0, 40)
Toggle.Position = UDim2.new(0, 5, 0, 20)
Toggle.Text = "Slide: OFF"
Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Toggle.TextColor3 = Color3.new(1,1,1)

local active = false

Toggle.MouseButton1Click:Connect(function()
    active = not active
    
    if active then
        Toggle.Text = "Slide: ON"
        Toggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        if _G.Slide then
            _G.Slide(true)
        end
    else
        Toggle.Text = "Slide: OFF"
        Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        if _G.Slide then
            _G.Slide(false)
        end
    end
end)
