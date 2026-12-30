# Godot Horror Toolkit

Early development starter kit for Godot 4, using GDScript and original procedural demo geometry. No external assets or dependencies.

## Getting started
Import `project.godot` in Godot 4 and press F5. Walk toward the central door, aim at it and press E, then enter the next room to activate the event. F toggles the flashlight; Escape releases the mouse and left click recaptures it.

## Modules
- `player.gd`: first-person movement, pitch/yaw, raycast interaction and flashlight. Attach to CharacterBody3D with a capsule collision shape.
- `door.gd`: animated hinged door, attach to AnimatableBody3D with offset mesh and collision.
- `flicker.gd`: configurable randomized OmniLight3D flicker.
- `trigger.gd`: Area3D with an activated signal and optional one-shot behavior. Add a CollisionShape3D.
- `demo.gd`: builds a small example environment and HUD.

## Verification checklist
- Import without parser errors; run the main scene.
- Verify WASD relative to view, vertical look, mouse release and recapture.
- Verify door opens and closes, flashlight toggles, and event fires once.
- Verify wall and floor collisions.

## Status
Initial experimental source release. Runtime testing is pending; no adoption or download metrics are claimed. Audio, 2D modules and dedicated scare sequences are future work, not included features. Contributions and reproducible bug reports are welcome.

MIT license; see LICENSE in the GitHub repository. Keep proprietary game assets separate.
