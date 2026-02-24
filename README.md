# **Bubble Bobble Clone (Godot 4.x)**

A Bubble Bobble–style platformer built in **Godot 4.x**, featuring bubble trapping, enemy AI, scoring, lives, and game‑over logic.

---

## How to Run

1. Install **Godot 4.x**  
2. Open the project folder  
3. Run **Main.tscn**

---

## Controls (InputMap)

| Action        | Default Key |
|---------------|-------------|
| move_left     | A / Left Arrow |
| move_right    | D / Right Arrow |
| jump          | W / Up Arrow |
| fire          | Space |
| start/restart | P |

---

## Implemented Features

### Core Gameplay
- [x] Player movement + jumping  
- [x] TileMap collisions  
- [x] Bubble shooting  
- [x] Enemy patrol AI  
- [x] Bubble trap mechanic  
- [x] Bubble pop → enemy defeated  
- [x] Score system + HUD  
- [x] Lives system  
- [x] Player damage (enemy + water)  
- [x] Respawn system  
- [x] Game Over + automatic restart  

### Bonus Features
- [ ] <bonus feature>

---

## Project Structure

```
/scenes
    Main.tscn
    Player.tscn
    Enemy.tscn
    Bubble.tscn
    HUD.tscn

/scripts
    Player.gd
    Enemy.gd
    Bubble.gd
    GameManager.gd
```

---

## Known Issues / Bugs

- **Hitting enemy isn’t working properly**  
  - Player does not lose a life or respawn when colliding with an enemy    
  - Likely related to Hitbox signal or collision layers/masks  
  - Game doesnt restart when clicking "P"

---

## Future Improvements

- Proper Game Over screen  
- Animations (player, enemy, bubble)  
- Sound effects + music  
- Multiple levels  
- Score pop‑ups (“100!”)  
- Power‑ups  
