# Inventory System

A server-authoritative inventory for Roblox with stacking, drops and equippable tools.

<!-- TODO: add a GIF or video here -->

## Features

- `Inventory`, `Item` and `EquippableItem` classes on the server; the client only asks.
- Items defined in one config: category, rarity and max stack size.
- Pick up, drop into the world and equip or unequip tools.
- Custom inventory UI that replaces the default backpack (Tab or ` to open).
- Notifications for pickups and actions.
- Saved with ProfileStore.

## Structure

```
src/
  server/Classes/    Inventory, Item, EquippableItem
  server/Services/   InventoryService, DropService, DataService
  client/            InventoryUIController, InventorySlot, DroppedItemComponent
  shared/Config/     InventoryConfig, ItemVisuals
```

## Tech

- Typed Luau
- [Knit](https://github.com/Sleitnick/Knit) services and controllers
- [ProfileStore](https://github.com/MadStudioRoblox/ProfileStore) for player data
- [Rojo](https://rojo.space) and [Wally](https://wally.run) for the project and packages

## Running it

You need [Rokit](https://github.com/rojo-rbx/rokit) to install the toolchain (Rojo and Wally).

```bash
rokit install
wally install
rojo build -o InventorySystem.rbxl
rojo serve
```

Open `InventorySystem.rbxl` in Roblox Studio and connect the Rojo plugin.
