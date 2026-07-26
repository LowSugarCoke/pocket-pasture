# Pocket Pasture

The Godot 4 project built step-by-step in the [GodotBarn](https://github.com/LowSugarCoke/godotbarn) tutorial — a free, English, text-based course teaching programmers who are new to Godot by having them build a small idle pasture-sim game.

Gameplay is inspired by the commercial game *Tiny Pasture*, but Pocket Pasture is an original project: its own name, its own free/CC0 art assets, no assets or trademarks from the original are used.

## Project states

This repo holds two snapshots for Lesson 1, kept as git tags on `main` so either can be checked out independently:

- [`lesson-1-starter`](https://github.com/LowSugarCoke/pocket-pasture/releases/tag/lesson-1-starter) — the clean starting point: correct project settings and folder structure, no gameplay logic yet.
- [`lesson-1-completed`](https://github.com/LowSugarCoke/pocket-pasture/releases/tag/lesson-1-completed) — the full Lesson 1 core loop: buy an animal, watch it grow, collect the coins it earns, spend coins on more animals, and save/load progress between sessions.

```
git checkout lesson-1-starter    # or lesson-1-completed
```

Folder structure:

- `scenes/` — scene files (`.tscn`)
- `scripts/` — GDScript files (`.gd`)
- `assets/` — art and other imported assets

## Art

All sprites in `assets/sprites/` are small, original, hand-authored SVG shapes made for this course — no external asset packs.

## Requirements

- [Godot 4.x](https://godotengine.org/download)
