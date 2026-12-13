
--========================================
--          NEXUS HUB v1.0
--           DARK PURPLE
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- COLORS
local Purple = Color3.fromRGB(145, 71, 255)
local Dark = Color3.fromRGB(16, 16, 21)
local Panel = Color3.fromRGB(25, 25, 33)
local White = Color3.fromRGB(245, 245, 250)
local Gray = Color3.fromRGB(150, 150, 165)

-- CLEANUP
local old = PlayerGui:FindFirstChild("NEXUS_HUB")
if old then old:Destroy() end

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "NEXUS_HUB"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(620, 410)
Main.Position = UDim2.new(0.5, -310, 0.5, -205)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 14)

local Border = Instance.new("UIStroke")
Border.Color = Purple
Border.Thickness = 1.5
Border.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 58)
Header.BackgroundColor3 = Panel
Header.BorderSizePixel = 0
Header.Parent = Main

Instance.new("UICorner", Header).CornerRadius =
    UDim.new(0, 14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.fromOffset(20, 0)
Title.BackgroundTransparency = 1
Title.Text = "NEXUS HUB"
Title.TextColor3 = Purple
Title.Font = Enum.Font.GothamBold
Title.TextSize = 23
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Version = Instance.new("TextLabel")
Version.Size = UDim2.fromOffset(70, 20)
Version.Position = UDim2.new(1, -150, 0, 19)
Version.BackgroundTransparency = 1
Version.Text = "v1.0"
Version.TextColor3 = Gray
Version.Font = Enum.Font.Gotham
Version.TextSize = 12
Version.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 35)
Close.Position = UDim2.new(1, -45, 0, 11)
Close.BackgroundColor3 = Color3.fromRGB(65, 35, 85)
Close.Text = "×"
Close.TextColor3 = White
Close.Font = Enum.Font.GothamBold
Close.TextSize = 23
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 8)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(12, 70)
Sidebar.Size = UDim2.fromOffset(150, 328)
Sidebar.BackgroundColor3 = Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0, 10)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 8)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 10)
SidePadding.PaddingLeft = UDim.new(0, 9)
SidePadding.PaddingRight = UDim.new(0, 9)
SidePadding.Parent = Sidebar

-- CONTENT
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(175, 70)
Content.Size = UDim2.fromOffset(433, 328)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Purple
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.Parent = Main

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 9)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingBottom = UDim.new(0, 10)
ContentPadding.Parent = Content

-- HELPERS
local function Clear()
    for _, item in ipairs(Content:GetChildren()) do
        if item:IsA("GuiObject") and
            item ~= ContentLayout and
            item ~= ContentPadding then
            item:Destroy()
        end
    end
end

local function Label(text)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -8, 0, 40)
    item.BackgroundColor3 = Panel
    item.Text = "   " .. text
    item.TextColor3 = White
    item.TextSize = 14
    item.Font = Enum.Font.GothamBold
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Parent = Content

    Instance.new("UICorner", item).CornerRadius =
        UDim.new(0, 8)

    return item
end

local function Button(text, callback)
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -8, 0, 42)
    item.BackgroundColor3 = Panel
    item.Text = text
    item.TextColor3 = White
    item.TextSize = 14
    item.Font = Enum.Font.GothamMedium
    item.Parent = Content

    Instance.new("UICorner", item).CornerRadius =
        UDim.new(0, 8)

    item.MouseEnter:Connect(function()
        TweenService:Create(item,
            TweenInfo.new(0.15),
            {BackgroundColor3 = Color3.fromRGB(48, 35, 65)}
        ):Play()
    end)

    item.MouseLeave:Connect(function()
        TweenService:Create(item,
            TweenInfo.new(0.15),
            {BackgroundColor3 = Panel}
        ):Play()
    end)

    item.MouseButton1Click:Connect(callback)

    return item
end

local function Toggle(text, callback)
    local enabled = false

    local item = Button(text .. "     OFF", function()
        enabled = not enabled

        item.Text = text ..
            (enabled and "     ON" or "     OFF")

        callback(enabled)
    end)

    return item
end

-- CHARACTER
local function GetCharacter()
    local character = Player.Character
    if not character then return end

    local humanoid =
        character:FindFirstChildOfClass("Humanoid")

    local root =
        character:FindFirstChild("HumanoidRootPart")

    return character, humanoid, root
end

-- PAGE SYSTEM
local function ShowPage(page)
    Clear()

    Label("NEXUS HUB  /  " .. page)

    if page == "Home" then

        Label("Welcome, " .. Player.DisplayName)
        Label("Universal Interface")
        Label("Version 1.0")
        Label("Dark Purple Edition")

        Button("Reset Character", function()
            local _, humanoid = GetCharacter()
            if humanoid then humanoid.Health = 0 end
        end)

    elseif page == "Player" then

        Label("PLAYER SETTINGS")

        Button("WalkSpeed: 16 / 24 / 32", function()
            local _, humanoid = GetCharacter()
            if humanoid then
                local speed = humanoid.WalkSpeed
                if speed == 16 then
                    humanoid.WalkSpeed = 24
                elseif speed == 24 then
                    humanoid.WalkSpeed = 32
                else
                    humanoid.WalkSpeed = 16
                end
            end
        end)

        Toggle("Infinite Jump", function(enabled)
            _G.NexusInfiniteJump = enabled
        end)

        Button("Normal Speed", function()
            local _, humanoid = GetCharacter()
            if humanoid then humanoid.WalkSpeed = 16 end
        end)

    elseif page == "Visuals" then

        Label("VISUAL SETTINGS")
        Label("Interface customization")

        Toggle("Show player list", function(enabled)
            _G.NexusShowPlayers = enabled
        end)

    elseif page == "Teleport" then

        Label("POSITION SETTINGS")

        Button("Save Position", function()
            local _, _, root = GetCharacter()
            if root then
                _G.NexusPosition = root.CFrame
            end
        end)

        Button("Return to Saved Position", function()
            local _, _, root = GetCharacter()
            if root and _G.NexusPosition then
                root.CFrame = _G.NexusPosition
            end
        end)

    elseif page == "Server" then

        Label("SERVER INFORMATION")
        Label("Place ID: " .. game.PlaceId)
        Label("Job ID: " .. game.JobId)
        Label("Players: " .. #Players:GetPlayers())

        Button("Refresh Information", function()
            ShowPage("Server")
        end)

    elseif page == "Settings" then

        Label("HUB SETTINGS")

        Button("Hide Hub", function()
            Main.Visible = false
        end)

        Button("Destroy Hub", function()
            Gui:Destroy()
        end)

        Label("NEXUS HUB v1.0")
        Label("Created with Luau")
    end
end

-- SIDEBAR BUTTONS
local Pages = {
    "Home",
    "Player",
    "Visuals",
    "Teleport",
    "Server",
    "Settings"
}

for index, page in ipairs(Pages) do
    local item = Instance.new("TextButton")
    item.LayoutOrder = index
    item.Size = UDim2.new(1, 0, 0, 40)
    item.BackgroundColor3 = Panel
    item.Text = page
    item.TextColor3 = White
    item.TextSize = 13
    item.Font = Enum.Font.GothamMedium
    item.Parent = Sidebar

    Instance.new("UICorner", item).CornerRadius =
        UDim.new(0, 7)

    item.MouseButton1Click:Connect(function()
        ShowPage(page)
    end)
end

-- INFINITE JUMP
UIS.JumpRequest:Connect(function()
    if _G.NexusInfiniteJump then
        local _, humanoid = GetCharacter()
        if humanoid then
            humanoid:ChangeState(
                Enum.HumanoidStateType.Jumping
            )
        end
    end
end)

-- DRAG WINDOW
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

-- OPEN HUB AGAIN
local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(100, 38)
Open.Position = UDim2.new(0, 15, 0.5, 0)
Open.BackgroundColor3 = Purple
Open.Text = "NEXUS"
Open.TextColor3 = White
Open.Font = Enum.Font.GothamBold
Open.TextSize = 14
Open.Visible = false
Open.Parent = Gui

Instance.new("UICorner", Open).CornerRadius =
    UDim.new(0, 9)

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- Hide button behavior
local settingsPage = ShowPage

-- HOME
ShowPage("Home")

print("[NEXUS HUB] Loaded successfully!")
