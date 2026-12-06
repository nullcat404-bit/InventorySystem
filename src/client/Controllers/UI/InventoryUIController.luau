--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")

local Knit = require(ReplicatedStorage.Packages.Knit)
local Trove = require(ReplicatedStorage.Packages.Trove)
local InventoryConfig = require(ReplicatedStorage.Config.Data.InventoryConfig)

local InventorySlotClass = require(Players.LocalPlayer.PlayerScripts.Classes.InventorySlot)
local SoundUtils = require(ReplicatedStorage.Modules.Utils.SoundUtils)

local InventoryUIController = {
    Name = "InventoryUIController",
    _systemTrove = Trove.new(),
    _inventoryTrove = Trove.new(),
}

type InventoryUIController = typeof(InventoryUIController)

local InventoryGui: ScreenGui
local MainFrame: Frame
local ScrollingFrame: ScrollingFrame
local ItemTemplate: ImageButton
local OpenInventoryButton: ImageButton
local ActionMenu: Frame

local SelectedUUID: string? = nil

function InventoryUIController.ToggleInventory(self: InventoryUIController)
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        SoundUtils.PlaySound("rbxassetid://6895079853", 0.5) 
    else
        ActionMenu.Visible = false
        SoundUtils.PlaySound("rbxassetid://6895079853", 0.4) 
    end
end

function InventoryUIController.RenderInventory(self: InventoryUIController, inventory: {InventoryConfig.UserItem})
    self._inventoryTrove:Clean()
    
    for _, itemData in ipairs(inventory) do
        local slot = InventorySlotClass.new(ItemTemplate, itemData, ScrollingFrame)
        
        slot:BindClick(ActionMenu, function(uuid)
            SelectedUUID = uuid
            SoundUtils.PlaySound("rbxassetid://6895079853", 0.6)
        end)
        
        self._inventoryTrove:Add(slot)
    end
end

function InventoryUIController.KnitStart(self: InventoryUIController)
    local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    
    InventoryGui = playerGui:WaitForChild("InventoryGui") :: ScreenGui
    MainFrame = InventoryGui:WaitForChild("MainFrame") :: Frame
    ScrollingFrame = MainFrame:WaitForChild("ScrollingFrame") :: ScrollingFrame
    OpenInventoryButton = InventoryGui:WaitForChild("OpenInventoryButton") :: ImageButton
    
    -- ARQUITECTURA MODULAR: Cargamos la plantilla directamente desde ReplicatedStorage.Assets.UI
    local assetsFolder = ReplicatedStorage:WaitForChild("Assets")
    local uiAssets = assetsFolder:WaitForChild("UI")
    ItemTemplate = uiAssets:WaitForChild("ItemTemplate") :: ImageButton
    
    -- Buscamos el ActionMenu dentro de MainFrame y lo reparentamos a InventoryGui
    ActionMenu = MainFrame:WaitForChild("ActionMenu") :: Frame
    ActionMenu.Parent = InventoryGui
    ActionMenu.Visible = false

    local InventoryService = Knit.GetService("InventoryService")

    self._systemTrove:Connect(OpenInventoryButton.MouseButton1Click, function()
        self:ToggleInventory()
    end)

    self._systemTrove:Connect(ScrollingFrame.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            ActionMenu.Visible = false
        end
    end)

    local equipButton = ActionMenu:WaitForChild("EquipButton") :: TextButton
    self._systemTrove:Connect(equipButton.MouseButton1Click, function()
        if SelectedUUID then
            InventoryService:ToggleEquip(SelectedUUID)
            ActionMenu.Visible = false
            SoundUtils.PlaySound("rbxassetid://6895079853", 0.8)
        end
    end)

    local dropButton = ActionMenu:WaitForChild("DropButton") :: TextButton
    self._systemTrove:Connect(dropButton.MouseButton1Click, function()
        if SelectedUUID then
            InventoryService:DropItem(SelectedUUID, 1)
            ActionMenu.Visible = false
            SoundUtils.PlaySound("rbxassetid://6895079853", 0.7)
        end
    end)
    
    InventoryService:GetInventory():andThen(function(inv)
        self:RenderInventory(inv)
    end)
    
    InventoryService.InventoryUpdated:Connect(function(inv)
        self:RenderInventory(inv)
    end)
end

Knit.CreateController(InventoryUIController)
return InventoryUIController