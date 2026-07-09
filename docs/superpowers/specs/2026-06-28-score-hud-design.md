# Score HUD Design (2026-06-28)

## Objective
Create a simple numeric score system with a styled HUD (semi‑transparent panel, optional icon, custom font) that updates each time an asteroid is collected (collision with the player).

## Components

1. **HUD.tscn** (reusable scene)
   - `CanvasLayer`
     - `PanelContainer` (semi‑transparent background)
       - `HBoxContainer`
         - `TextureRect` (optional icon)
         - `Label` (displays "Score: 0")
   - **HUDController.gd** (attached to `PanelContainer`)
     - Exposes `score_label_path: NodePath`
     - Connects to `ScoreManager.score_changed` and updates the label text.

2. **ScoreManager.gd** (autoload singleton)
   ```gdscript
   extends Node
   signal score_changed(new_score)
   var _score: int = 0 setget _set_score, _get_score
   func _set_score(value: int) -> void:
       _score = max(value, 0)
       emit_signal("score_changed", _score)
   func _get_score() -> int:
       return _score
   func add(points: int) -> void:
       _set_score(_score + points)
   ```
   - Provides `add(points)` and emits `score_changed`.

3. **Game.tscn** (modified)
   - Add an **instance** of `HUD.tscn` as a child of the root node.

4. **Asteroid.gd** (edited)
   ```gdscript
   func _on_body_entered(body):
       if body.is_in_group("player"):
           ScoreManager.add(1)
           queue_free()
   ```
   - Connect the `body_entered` signal of the `RigidBody2D` to this function.

5. **Player.tscn**
   - Add the node to group `player` (via the Inspector -> Groups).

## Data Flow
1. Player collides with an `Asteroid` → `Asteroid` calls `ScoreManager.add(1)`.
2. `ScoreManager` updates its internal `_score` and emits `score_changed`.
3. `HUDController` receives the signal and sets `Label.text = "Score: %d" % new_score`.

## Styling Details
- `PanelContainer` background color: `Color(0, 0, 0, 0.2)` (semi‑transparent dark).
- `Label` uses a custom Font (any imported `.ttf`/`.otf`).
- Optional `TextureRect` can display a small star or trophy icon.

## Extensibility
- **Combo multiplier**: extend `ScoreManager` with a timer‑based multiplier.
- **High‑score persistence**: store the max score in a `ConfigFile` and display alongside current score.
- **Animated feedback**: `HUDController` can tween the panel’s scale or color on `score_changed`.
- **Variable point values**: pass different values to `ScoreManager.add()` from asteroids of different sizes.

## Testing Checklist
- [ ] HUD appears in top‑left with correct styling.
- [ ] Colliding player with an asteroid increments score by 1.
- [ ] Score persists during the session and resets on scene reload (expected).
- [ ] No errors in console when asteroids are freed.

## Self‑Review
- **Placeholders**: none – all scripts and node paths are concrete.
- **Consistency**: UI hierarchy matches the data flow described.
- **Scope**: Focused on numeric score + styled HUD, no unrelated features.
- **Ambiguity**: Scoring increment is fixed at 1 point per collision, as approved.

---
*Design approved on 2026‑06‑28.*