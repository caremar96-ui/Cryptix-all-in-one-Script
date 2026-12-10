--[[
    ██████╗ ██████╗  ██████╗      ██╗███████╗ ██████╗████████╗    ██╗  ██╗██╗  ██╗████████╗
    ██╔══██╗██╔══██╗██╔═══██╗     ██║██╔════╝██╔════╝╚══██╔══╝    ██║ ██╔╝██║ ██╔╝╚══██╔══╝
    ██████╔╝██████╔╝██║   ██║     ██║█████╗  ██║        ██║       █████╔╝ █████╔╝    ██║   
    ██╔═══╝ ██╔══██╗██║   ██║██   ██║██╔══╝  ██║        ██║       ██╔═██╗ ██╔═██╗    ██║   
    ██║     ██║  ██║╚██████╔╝╚█████╔╝███████╗╚██████╗   ██║       ██║  ██╗██║  ██╗   ██║   
    ╚═╝     ╚═╝  ╚═╝ ╚═════╝  ╚════╝ ╚══════╝ ╚═════╝   ╚═╝       ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝                                                                      

    Project KKT - Rivals Unified Loader
]]--

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

-- URLs
local URLs = {
    KKT = "https://raw.githubusercontent.com/KKT-Dev/KKT-Script-Files/refs/heads/main/files/KKT%20Rivals%20Hub%20Loader?t=" .. os.time(),
    Kicia = "https://raw.githubusercontent.com/farsrsam8-gif/kiciaskid/refs/heads/main/kicia%20skid.lua",
    Imshrak = "https://raw.githubusercontent.com/imshrak/rivals/refs/heads/main/main"
}

-- Load function
local function loadModule(url)
    local success, err = pcall(function()
        loadstring(game:HttpGet(url))()
    end)
    return success, err
end

-- UI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ProjectKKT_Unified"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 260)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -130)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 6)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "PROJECT KKT // RIVALS"
Title.TextColor3 = Color3.fromRGB(160, 100, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = MainFrame

local function createButton(name, text, yPos)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0.85, 0, 0, 32)
    btn.Position = UDim2.new(0.075, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.Text = text
    btn.Parent = MainFrame
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 4)
    c.Parent = btn
    
    return btn
end

-- Individual Loaders
local btnKKT = createButton("BtnKKT", "Load KKT Rivals Hub", 50)
local btnKicia = createButton("BtnKicia", "Load Kicia Skid", 90)
local btnImshrak = createButton("BtnImshrak", "Load Imshrak Main", 130)

btnKKT.MouseButton1Click:Connect(function()
    btnKKT.Text = "Injecting KKT..."
    loadModule(URLs.KKT)
    task.wait(1)
    btnKKT.Text = "KKT Loaded."
end)

btnKicia.MouseButton1Click:Connect(function()
    btnKicia.Text = "Injecting Kicia..."
    loadModule(URLs.Kicia)
    task.wait(1)
    btnKicia.Text = "Kicia Loaded."
end)

btnImshrak.MouseButton1Click:Connect(function()
    btnImshrak.Text = "Injecting Imshrak..."
    loadModule(URLs.Imshrak)
    task.wait(1)
    btnImshrak.Text = "Imshrak Loaded."
end)

-- Execute All Button
local btnAll = Instance.new("TextButton")
btnAll.Size = UDim2.new(0.85, 0, 0, 42)
btnAll.Position = UDim2.new(0.075, 0, 0, 185)
btnAll.BackgroundColor3 = Color3.fromRGB(80, 40, 200)
btnAll.TextColor3 = Color3.fromRGB(255, 255, 255)
btnAll.Font = Enum.Font.GothamBold
btnAll.TextSize = 14
btnAll.Text = "EXECUTE ALL"
btnAll.Parent = MainFrame

local c3 = Instance.new("UICorner")
c3.CornerRadius = UDim.new(0, 4)
c3.Parent = btnAll

btnAll.MouseButton1Click:Connect(function()
    btnAll.Text = "Executing Sequence..."
    
    loadModule(URLs.KKT)
    task.wait(1)
    
    loadModule(URLs.Kicia)
    task.wait(1)
    
    loadModule(URLs.Imshrak)
    task.wait(1)
    
    btnAll.Text = "Sequence Complete."
    task.wait(2)
    btnAll.Text = "EXECUTE ALL"
end)

-- Dragging Logic
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
