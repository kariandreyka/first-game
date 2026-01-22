# Copilot Instructions for This Godot Game Project

## Project Overview
- This is a 2D Godot game project (Godot 4.x) with a modular structure: each entity (player, gun, bullet, mob, etc.) has its own `.gd` script and `.tscn` scene.
- The main gameplay loop involves the player, mobs (enemies), and shooting mechanics. The gun fires bullets and spawns muzzle flashes at a defined `ShootingPoint`.
- The root scene appears to be `Survivors_game.tscn` with main logic in `survivors_game.gd`.

## Key Patterns & Conventions
- **Entity Structure:**
  - Each entity (e.g., player, mob, bullet, gun) is defined by a `.tscn` scene and a corresponding `.gd` script.
  - Example: `player.tscn` + `player.gd`, `mob.tscn` + `mob.gd`, `gun.tscn` + `gun.gd`.
- **Node Access:**
  - Uses Godot's `%NodeName` shorthand for accessing child nodes (e.g., `%ShootingPoint`).
  - Example: `muzzle_flash.global_position = %ShootingPoint.global_position` in `gun.gd`.
- **Instantiation:**
  - Scenes are instantiated with `preload().instantiate()` and added to the scene tree at runtime.
  - Example: Bullets and muzzle flashes are spawned in `gun.gd:shoot()`.
- **Signals & Timers:**
  - Shooting is triggered by a timer (`_on_timer_timeout` calls `shoot()` in `gun.gd`).

## Addons & Editor Extensions
- The `addons/colorpicker_presets` directory contains a GDQuest ColorPicker Presets addon for Godot Editor, not for runtime gameplay. It adds color palettes to the editor's ColorPicker.
- To enable, use Godot's Project Settings > Plugins.

## Developer Workflows
- **No explicit build/test scripts** are present; standard Godot Editor workflows apply:
  - Open the project in Godot Editor (`project.godot`).
  - Run the main scene (`Survivors_game.tscn`) to test gameplay.
- **No custom CLI or automation** is required for development.

## Project-Specific Notes
- **File Naming:**
  - Lowercase, snake_case for files and directories.
  - Scene/script pairs are always named identically (e.g., `mob.tscn`/`mob.gd`).
- **Extensibility:**
  - To add new entities, create a new `.tscn` and `.gd` pair following the existing pattern.
- **External Assets:**
  - Art assets are organized by entity or feature (e.g., `characters/`, `pistol/`, `trees/`).

## Examples
- To spawn a bullet from the gun:
  - Use the `shoot()` method in `gun.gd`, which instantiates and positions both the bullet and muzzle flash at `%ShootingPoint`.
- To add a new mob:
  - Create `characters/new_mob/new_mob.tscn` and `characters/new_mob/new_mob.gd`.

## References
- Main gameplay: `survivors_game.gd`, `player.gd`, `gun.gd`, `mob.gd`
- Addon: `addons/colorpicker_presets/`

---

For more details, inspect the corresponding `.gd` and `.tscn` files for each entity. Follow the established scene/script pairing and node access patterns for consistency.
