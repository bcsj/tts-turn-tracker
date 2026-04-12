# tts-turn-tracker

A Tabletop Simulator Lua script that tracks turn readiness across multiple players using physical token flips.

## Object

If you just want the TurnTracker, you can download the `TurnTracker.json` and place it in your `Saves/Saved Objects` TTS folder. Then load it in using the standard Object system in TTS.

## How it works

Each player has one (or more) tracker token on the table. When a player finishes their turn, they flip their token face-down (the `F` key in TTS). Once every player's token is face-down, the mod broadcasts a message and automatically resets all tokens face-up, ready for the next round.

Multiple tokens of the same color are treated as a group (clones) and stay in sync. This is useful when you want a central display showing all players' states *and* a personal token in each player's area they can flip themselves.

## Setup

1. Place one tracker token per player color on the table.
2. Right-click a token → **Assign player color** to assign it the color of your seat.
3. Optionally, clone the token if you want copies.
4. Right-click any token → **Initialize & Sync**.
   All tokens sharing the same object name are now linked.

> Right-click **Reset** and then **Initialize & Sync** again if you add or remove tokens mid-session.

## Usage

| Action | Meaning |
|--------|---------|
| Flip token face-down (`F`) | Mark yourself as done for this round |
| Flip token back up | Undo — you're still playing |
| All tokens face-down | Round over — tokens auto-reset after a short delay |
| Right-click → Reset | Manually unlink and reset all tokens |

## Configuration

Edit the constants at the top of `main.lua`:

| Variable | Default | Description |
|----------|---------|-------------|
| `RESET_DELAY` | `0.9` | Seconds to wait before resetting tokens after the round ends |
| `BROADCAST_MSG` | `"All players done, resetting for next turn!"` | Message shown to all players at round end |
| `DEBUGGING` | `false` | Set to `true` to enable debug logs in the TTS console |

## File structure

```
src/
├── main.lua    # Core state machine and TTS event callbacks
├── menu.lua    # Right-click context menu
└── debug.lua   # Conditional logging helper
```

## Notes

- Tokens are matched by **object name** (set in TTS object properties). All tokens you want linked must share the same name. The name of the tokens can be changed if there's a clash with other objects in your game.
