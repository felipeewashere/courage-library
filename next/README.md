# Courage UI v2 (LibraryNext, the reworked copy)

This folder is the working copy of `Library/`. Nothing ships from it: release bundles keep loading `Library/` until this one
is approved and replaces it. Build and install it apart (`node LibraryNext/build.mjs --install` fills the executor folder
`CourageUINext/`), then either run `loadstring(readfile("CourageUINext/Example.lua"))()` (the Live tab shows the new
pieces) or run any hub build after `getgenv().CourageNextUI = true` (Template/Core/Hub.lua reads this copy then).

What is new compared with `Library/`:

| | |
|---|---|
| Check box toggles | `Library.ToggleStyle = "Checkbox"` (default) or `"Switch"`; `Library:SetToggleStyle(style)` rebuilds the toggles that exist. |
| Wide groupbox | `Tab:AddWideGroupbox(name, icon)` (also on a sub tab): as wide as the page, above the two columns, starts open, not draggable. |
| Table | `Box:AddTable(idx, { Columns, Height, Empty, Loading, OnClick })`, `:SetRows(rows)`, `:SetLoading`, `:SetBusy(id, text)`, `:Select(id)`. See the header of `src/Elements/Table.lua`. |
| Banner | `Box:AddBanner({ Image, Title, Subtitle, Icon, Art, Color, Height })`, `:Set({...})`. See `src/Elements/Banner.lua`. |
| Ordered multi dropdown | `Ordered = true` on a multi dropdown: `option.Order` is the list in the order ticked, the open list numbers the ticked rows, `option:SetOrder(list)` restores a saved order (configs save a set, so the order is the script's to keep). |

It has not been run in the game yet. `Template/tools/script-ui/prelude.luau` (the fake Roblox environment) runs the bundle,
`Example.lua` and STAND OUT's sniper tab without errors; how it looks and feels is unchecked.

The rest of this file is the README of `Library/`.

---

# Courage UI v2

A Roblox UI library built around groupboxes, with the same style of API as Linoria and Obsidian. It ships as one file: `dist/CourageUI.lua`.

## Use

```lua
local Library = loadstring(game:HttpGet("<raw link to dist/CourageUI.lua>"))()
local Window = Library:CreateWindow({ Title = "Courage Hub", Footer = "Game name" })

local Tab = Window:AddTab("Main", "house")              -- Lucide icon name, asset id, or rbxassetid://
local Box = Tab:AddLeftGroupbox("Farming", "zap")

Box:AddToggle("AutoFarm", { Text = "Auto Farm", Default = false, Callback = function(on) end })
    :AddKeyPicker("AutoFarmKey", { Default = "F", SyncToggleState = true })
Box:AddSlider("Delay", { Text = "Farm Delay", Default = 0.5, Min = 0, Max = 2, Rounding = 1, Suffix = "s" })
Box:AddDropdown("Mode", { Text = "Farm Mode", Values = { "Nearest", "Strongest" }, Default = 1 })

print(Library.Toggles.AutoFarm.Value)
Library.Options.Delay:SetValue(1)
```

`Example.lua` shows every element.

## What is in it

| Area | Members |
|---|---|
| Window | `Library:CreateWindow`, `Window:AddTab(name, icon)`, `Window:AddDialog`, `Library:Toggle`, `Library:Unload` |
| Tabs | `AddLeftGroupbox`, `AddRightGroupbox`, `AddLeftTabbox`, `AddRightTabbox`, `AddSubTab` |
| Elements | `AddToggle`, `AddButton` (and `:AddButton` for a second one on the row), `AddLabel`, `AddDivider`, `AddSlider`, `AddDropdown` (single, multi, searchable, player and team lists), `AddInput`, `AddDependencyBox` |
| Addons on a toggle or label | `:AddKeyPicker` (Toggle / Hold / Always), `:AddColorPicker` (with optional transparency) |
| Outside the window | `Library:Notify`, `Library:SetWatermark` / `SetWatermarkVisibility`, `Library:SetKeybindMenuVisible`, tooltips (`Tooltip = "..."` on any element) |
| Themes | `Library.ThemeManager`: 12 built-in themes, custom colours, fonts, saved custom themes |
| Configs | `Library.SaveManager`: create, load, overwrite, delete, autoload |

Tabs named `UI Settings`, `Settings` or `Profile` (or added with `Footer = true`) become the small icons under the sidebar divider.

The menu key is Right Shift. A draggable pill (logo, name, moving sound wave) opens and closes the menu on every device; set `Library.ShowToggleButton = "Mobile"` to keep it to touch devices, or `false` to hide it.

## Build

```
node Library/build.mjs              bundle src/ + addons/ into dist/CourageUI.lua (minified)
node Library/build.mjs --readable   keep line breaks, for debugging
node Library/build.mjs --install    also copy the bundle, Example.lua and assets/ into the Potassium workspace (CourageUI/)
```

Then run `loadstring(readfile("CourageUI/Example.lua"))()` in the executor.

## Layout

```
src/Init.lua        entry: creates the Library table and the screen layers, loads the modules
src/Util.lua        instance creation bound to the theme, tweens, input helpers
src/Theme.lua       schemes and the registry that repaints on a theme change
src/Assets.lua      PNG cache (assets/) and Lucide icons
src/Window.lua      window, sidebar, tabs, sub tabs, search, dialog, open / close
src/Container.lua   groupbox, tabbox, dependency box and the Add* methods
src/Elements/       one file per element
src/Hud.lua         notifications, tooltip, watermark, key bind menu, toggle pill
src/Cat.lua         the small cat that sits on the window, chases the pointer and naps (CreateWindow({ Cat = false }) turns it off)
addons/             ThemeManager.lua, SaveManager.lua
assets/             logo and cat sprite sheet (assets/cat/body.png is cut from the Higgsfield sheets by tools/slice_cat.py)
```

## Before publishing

- `src/Assets.lua` has `BaseUrl` pointing at a repository that does not exist yet. Set it to the raw `assets/` folder of the new repository. Until then images are only found in the executor's `CourageUI/assets/` folder (what `--install` fills).
