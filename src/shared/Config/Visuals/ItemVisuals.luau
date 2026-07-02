local ItemVisuals = {}

ItemVisuals.rarityColors = {
    Common = Color3.fromRGB(200, 200, 200),
    Rare = Color3.fromRGB(0, 150, 255),
    Epic = Color3.fromRGB(148, 0, 211),
    Legendary = Color3.fromRGB(255, 200, 0),
}

ItemVisuals.items = {
    ["Stick"] = {
        displayName = "Wooden Stick",
        description = "A simple stick. Useful for crafting.",
        modelName = "Stick",
        icon = "", 
    },
    ["WoodenSword"] = {
        displayName = "Wooden Sword",
        description = "A basic training sword.",
        modelName = "WoodenSword",
        icon = "",
    },
    ["ClassicSword"] = {
        displayName = "Classic Sword",
        description = "A reliable relic.",
        modelName = "ClassicSword",
        icon = "",
    },
    ["Hammer"] = {
        displayName = "Hammer",
        description = "Heavy construction tool.",
        modelName = "Hammer",
        icon = "",
    },
    ["Apple"] = {
        displayName = "Fresh Apple",
        description = "Restores a small amount of health.",
        modelName = "Apple", -- Asegúrate de que el modelo en Assets se llame exactamente así
        icon = "",
    },
}

return ItemVisuals