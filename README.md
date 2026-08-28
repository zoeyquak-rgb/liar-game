# Liar Game - Roblox Social Deduction Game

A multiplayer social-deduction game where players work together to complete objectives while one player secretly sabotages them.

## Game Concept

**One player is the Liar. Everyone else is Innocent.**

- **Innocents**: Work together to complete the map objective before time runs out
- **Liar**: Secretly prevent Innocents from completing the objective using traps and sabotage
- **Goal**: Figure out who the Liar is before they ruin your mission

## Current Progress

### Phase 1: Core Basics (Current)
- [ ] Player spawning system
- [ ] Basic countdown timer
- [ ] Role assignment (Innocent vs Liar)
- [ ] Role reveal screen
- [ ] Simple HUD display

### Phase 2: Gameplay Mechanics
- [ ] Item pickup system
- [ ] Notifications system
- [ ] Trap system (5 trap types)
- [ ] Meeting & voting system
- [ ] Win conditions

### Phase 3: Maps
- [ ] Museum map
- [ ] Labyrinth map
- [ ] Haunted House map

### Phase 4: Progression
- [ ] Player data saving
- [ ] Coin rewards
- [ ] Chest system

## File Structure

```
src/
├── Server/          # Server-side scripts
├── Client/          # Client-side scripts
├── Shared/          # Shared modules
├── Maps/            # Map files
└── Config/          # Configuration files
```

## How to Contribute

Each phase builds on the previous one. We test and make sure it works before moving to the next phase.