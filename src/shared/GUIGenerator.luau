--!strict
--[=[
    GUIGenerator
    Instrucciones:
    1. Copia todo este código.
    2. Pégalo en la "Barra de Comandos" (Command Bar) de Roblox Studio y presiona Enter.
    3. Generará el ScreenGui en StarterGui y la plantilla ItemTemplate modular en ReplicatedStorage.Assets.UI.
]=]

local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function GenerateInventoryUI()
    -- Garantizar que exista la jerarquía modular de Assets/UI
    local assetsFolder = ReplicatedStorage:FindFirstChild("Assets") or Instance.new("Folder")
    assetsFolder.Name = "Assets"
    assetsFolder.Parent = ReplicatedStorage
    
    local uiFolder = assetsFolder:FindFirstChild("UI") or Instance.new("Folder")
    uiFolder.Name = "UI"
    uiFolder.Parent = assetsFolder

    -- Eliminar versión anterior si existe en StarterGui
    if StarterGui:FindFirstChild("InventoryGui") then
        StarterGui.InventoryGui:Destroy()
    end
    
    -- Eliminar plantilla anterior de Assets/UI si existe
    if uiFolder:FindFirstChild("ItemTemplate") then
        uiFolder.ItemTemplate:Destroy()
    end

    local sg = Instance.new("ScreenGui")
    sg.Name = "InventoryGui"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- MAIN FRAME
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 450, 0, 500)
    mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    mainFrame.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
    mainFrame.Visible = false
    mainFrame.Parent = sg
    
    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0.03, 0)
    mainCorner.Parent = mainFrame
    
    local title = Instance.new("TextLabel")
    title.Name = "TitleLabel"
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundTransparency = 1
    title.Text = "INVENTORY"
    title.TextColor3 = Color3.fromRGB(230, 230, 230)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 20
    title.Parent = mainFrame
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Name = "ScrollingFrame"
    scroll.Size = UDim2.new(1, -30, 1, -70)
    scroll.Position = UDim2.new(0, 15, 0, 60)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 8
    scroll.Parent = mainFrame
    
    local grid = Instance.new("UIGridLayout")
    grid.CellSize = UDim2.new(0, 130, 0, 130)
    grid.CellPadding = UDim2.new(0, 10, 0, 10)
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    grid.Parent = scroll
    
    -- BOTÓN LATERAL PARA ABRIR
    local openBtn = Instance.new("ImageButton")
    openBtn.Name = "OpenInventoryButton"
    openBtn.Size = UDim2.new(0, 60, 0, 60)
    openBtn.Position = UDim2.new(1, -20, 0.5, 0)
    openBtn.AnchorPoint = Vector2.new(1, 0.5)
    openBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    openBtn.Image = "rbxassetid://6071569420"
    openBtn.Parent = sg

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0.2, 0)
    btnCorner.Parent = openBtn
    
    -- PLANTILLA DE OBJETO MODULAR (Almacenada en ReplicatedStorage.Assets.UI)
    local template = Instance.new("ImageButton")
    template.Name = "ItemTemplate"
    template.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    template.AutoButtonColor = true
    template.Parent = uiFolder
    
    local templateCorner = Instance.new("UICorner")
    templateCorner.CornerRadius = UDim.new(0.05, 0)
    templateCorner.Parent = template
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "ItemNameLabel"
    nameLabel.Size = UDim2.new(1, 0, 0.25, 0)
    nameLabel.Position = UDim2.new(0, 0, 0.75, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = "Item Name"
    nameLabel.TextColor3 = Color3.fromRGB(250, 250, 250)
    nameLabel.Font = Enum.Font.GothamMedium
    nameLabel.TextScaled = true
    nameLabel.Parent = template
    
    local amountLabel = Instance.new("TextLabel")
    amountLabel.Name = "AmountLabel"
    amountLabel.Size = UDim2.new(0, 35, 0, 20)
    amountLabel.Position = UDim2.new(1, -40, 0, 5)
    amountLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    amountLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    amountLabel.Text = "x1"
    amountLabel.Font = Enum.Font.GothamBold
    amountLabel.TextSize = 12
    amountLabel.Parent = template
    
    local amtCorner = Instance.new("UICorner")
    amtCorner.CornerRadius = UDim.new(0.3, 0)
    amtCorner.Parent = amountLabel

    local equippedStroke = Instance.new("UIStroke")
    equippedStroke.Name = "EquippedStroke"
    equippedStroke.Color = Color3.fromRGB(80, 255, 80)
    equippedStroke.Thickness = 4
    equippedStroke.Enabled = false
    equippedStroke.Parent = template

    -- MENÚ DE ACCIÓN (Equipar/Comer/Tirar)
    local actionMenu = Instance.new("Frame")
    actionMenu.Name = "ActionMenu"
    actionMenu.Size = UDim2.new(0, 120, 0, 80)
    actionMenu.Position = UDim2.new(0.5, 0, 0.5, 0)
    actionMenu.AnchorPoint = Vector2.new(0.5, 0.5)
    actionMenu.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    actionMenu.Visible = false
    actionMenu.ZIndex = 10
    actionMenu.Parent = mainFrame

    local amCorner = Instance.new("UICorner")
    amCorner.CornerRadius = UDim.new(0.1, 0)
    amCorner.Parent = actionMenu

    local equipBtn = Instance.new("TextButton")
    equipBtn.Name = "EquipButton"
    equipBtn.Size = UDim2.new(1, 0, 0.5, 0)
    equipBtn.BackgroundTransparency = 1
    equipBtn.Text = "Equip"
    equipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    equipBtn.Font = Enum.Font.GothamMedium
    equipBtn.TextSize = 16
    equipBtn.Parent = actionMenu

    local dropBtn = Instance.new("TextButton")
    dropBtn.Name = "DropButton"
    dropBtn.Size = UDim2.new(1, 0, 0.5, 0)
    dropBtn.Position = UDim2.new(0, 0, 0.5, 0)
    dropBtn.BackgroundTransparency = 1
    dropBtn.Text = "Drop"
    dropBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    dropBtn.Font = Enum.Font.GothamMedium
    dropBtn.TextSize = 16
    dropBtn.Parent = actionMenu
    
    sg.Parent = StarterGui
    print("¡GUI e ItemTemplate modular generados con éxito!")
end

GenerateInventoryUI()