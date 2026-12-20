# Myanmar Wild Life — The Last Frontier

An offline-first, low-end Android 3D open-world game prototype built with Godot 4 and GDScript.

## Phase 1: Green Valley prototype

This first milestone establishes:
- Godot project configuration using the Compatibility renderer.
- A small procedural countryside test area.
- A controllable third-person player with gravity, jumping and camera orbit.
- Keyboard input mappings for desktop testing.
- A clean separation from the existing downloader and novel projects in the repository.

## Open the project

Open this folder in Godot 4.3 or a compatible Godot 4 release:

`game/project.godot`

Run the main scene. Desktop controls:
- WASD / arrow keys: move
- Space: jump
- Mouse: orbit camera
- Escape: release mouse capture

## Mobile target

The project is configured for the Compatibility renderer as a starting point for older Android devices. Android export still requires a matching Godot export template and Android build toolchain. No APK is included in this milestone.

## Performance principles

Keep the first target conservative: small active world area, simple materials, limited real-time shadows, low-poly meshes, and no always-online services. Expand the world only after profiling on the target phone.

## Roadmap

1. Green Valley movement prototype.
2. Touch HUD, interaction system, and local save/load.
3. NPC dialogue, animal behavior, and mission data.
4. Inventory, shops, farming, fishing, and crafting.
5. Region streaming, vehicles, weather, and world expansion.
6. Android profiling, accessibility, QA, and release packaging.

All story, names, maps, and assets should be original. Large systems are not considered complete until implemented and tested.
