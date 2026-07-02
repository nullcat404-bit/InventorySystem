--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContextActionService = game:GetService("ContextActionService")

local Knit = require(ReplicatedStorage.Packages.Knit)

local InputController = {
    Name = "InputController",
}

export type InputController = typeof(InputController)

function InputController.KnitStart(self: InputController)
    local InventoryUIController = Knit.GetController("InventoryUIController")
    
    -- Vincula las teclas Tab y ` (Backquote) para abrir el inventario
    ContextActionService:BindAction("ToggleInventory", function(actionName, inputState, inputObject)
        if inputState == Enum.UserInputState.Begin then
            InventoryUIController:ToggleInventory()
        end
        return Enum.ContextActionResult.Pass
    end, false, Enum.KeyCode.Tab, Enum.KeyCode.Backquote)
end

Knit.CreateController(InputController)
return InputController