# GMK70 Optimized Keyboard Mappings

## Visual Layout Overview

```
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────────┐
│ ESC │  1  │  2  │  3  │  4  │  5  │  6  │  7  │  8  │  9  │  0  │  -  │  =  │ BACKSP  │
├─────┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬─────┤
│  TAB   │  Q  │  W  │  E  │  R  │  T  │  Y  │  U  │  I  │  O  │  P  │  [  │  ]  │  \  │
├────────┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─────┤
│ ESC/CAPS │  A  │  S  │  D  │  F  │  G  │  H  │  J  │  K  │  L  │  ;  │  '  │ ENTER   │
├──────────┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴──┬──┴─────────┤
│ SHIFT       │  Z  │  X  │  C  │  V  │  B  │  N  │  M  │  ,  │  .  │  /  │    SHIFT   │
├─────────┬───┴─┬───┴──┬──┴─────┴─────┴─────┴─────┴─────┴──┬──┴─┬───┴─┬───┴─┬──────────┤
│  CTRL   │ OPT │ CMD  │           SPACE                   │CMD │ NAV │MOUSE│   CTRL   │
└─────────┴─────┴──────┴───────────────────────────────────┴────┴─────┴─────┴──────────┘
                                                                   ↑     ↑
                                                            Right Alt │   Right Ctrl
                                                            NAV Layer │   MOUSE Layer
```

## Layer System

### 🔧 BASE LAYER (Default)
**Always Active - Core Improvements**

| Key | Original | Mapped To | Description |
|-----|----------|-----------|-------------|
| `Caps Lock` | Caps Lock | `Escape` | More useful for vim/terminal |
| `Escape` | Escape | `Caps Lock` | Swapped for better ergonomics |
| `Right Alt` | Alt | `NAV Layer` | Hold for navigation mode |
| `Right Ctrl` | Ctrl | `MOUSE Layer` | Hold for mouse control |

### ⌨️ NAVIGATION LAYER (Right Alt + Key)
**Vim-Style Movement & Text Editing**

```
Right Alt + Key Mappings:

Movement:
┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│  0  │     │     │  $  │ →  │HOME │     │     │ END │
│LINE │     │     │LINE │    │     │     │     │     │
│START│     │     │ END │    │     │     │     │     │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│  W  │     │     │     │ →  │WORD │     │     │     │
│FORWD│     │     │     │    │ FWD │     │     │     │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│  B  │     │  H  │  J  │ →  │WORD │     │  ←  │  ↓  │
│BACK │     │LEFT │DOWN │    │BACK │     │     │     │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│     │  K  │  L  │     │ →  │     │  ↑  │  →  │     │
│     │ UP  │RIGHT│     │    │     │     │     │     │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

Page Movement:
┌─────┬─────┐    ┌─────┬─────┐
│  U  │  D  │ →  │PG UP│PG DN│
│     │     │    │     │     │
└─────┴─────┘    └─────┴─────┘

Editing:
┌─────┬─────┬─────┐    ┌─────┬─────┬─────┐
│  Y  │  P  │  X  │ →  │COPY │PASTE│ DEL │
│     │     │     │    │     │     │     │
└─────┴─────┴─────┘    └─────┴─────┴─────┘
```

**Full Navigation Mappings:**
| Key Combo | Action | Description |
|-----------|--------|-------------|
| `Alt + h` | `←` | Move left |
| `Alt + j` | `↓` | Move down |
| `Alt + k` | `↑` | Move up |
| `Alt + l` | `→` | Move right |
| `Alt + w` | `Opt + →` | Word forward |
| `Alt + b` | `Opt + ←` | Word backward |
| `Alt + 0` | `Cmd + ←` | Line start |
| `Alt + 4` | `Cmd + →` | Line end |
| `Alt + g` | `Cmd + ↑` | Document start |
| `Alt + G` | `Cmd + ↓` | Document end |
| `Alt + u` | `Page Up` | Page up |
| `Alt + d` | `Page Down` | Page down |
| `Alt + y` | `Cmd + c` | Copy |
| `Alt + p` | `Cmd + v` | Paste |
| `Alt + x` | `Delete` | Delete |

### 🖱️ MOUSE LAYER (Right Ctrl + Key)
**Full Mouse Control & Screen Positioning**

```
Right Ctrl + Key Mappings:

Mouse Movement:
┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│  H  │  J  │  K  │  L  │ →  │  ←  │  ↓  │  ↑  │  →  │
│FAST │FAST │FAST │FAST │    │FAST │FAST │FAST │FAST │
│LEFT │DOWN │ UP  │RIGHT│    │     │     │     │     │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│  h  │  j  │  k  │  l  │ →  │  ←  │  ↓  │  ↑  │  →  │
│SLOW │SLOW │SLOW │SLOW │    │SLOW │SLOW │SLOW │SLOW │
│LEFT │DOWN │ UP  │RIGHT│    │     │     │     │     │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

Clicks & Scroll:
┌─────┬─────┬─────┬─────┐    ┌─────┬─────┬─────┬─────┐
│  F  │  G  │  S  │  W  │ →  │LEFT │RIGHT│SCRLL│SCRLL│
│CLICK│CLICK│DOWN │ UP  │    │CLICK│CLICK│DOWN │ UP  │
└─────┴─────┴─────┴─────┘    └─────┴─────┴─────┴─────┘

Screen Position Grid (Jump to Screen Areas):
┌─────┬─────┬─────┐    ┌─────┬─────┬─────┐
│  1  │  2  │  3  │ →  │ TL  │ TC  │ TR  │ (Top)
│     │     │     │    │     │     │     │
└─────┴─────┴─────┘    └─────┴─────┴─────┘
┌─────┬─────┬─────┐    ┌─────┬─────┬─────┐
│  4  │  5  │  6  │ →  │ CL  │ CC  │ CR  │ (Center)
│     │     │     │    │     │     │     │
└─────┴─────┴─────┘    └─────┴─────┴─────┘
┌─────┬─────┬─────┐    ┌─────┬─────┬─────┐
│  7  │  8  │  9  │ →  │ BL  │ BC  │ BR  │ (Bottom)
│     │     │     │    │     │     │     │
└─────┴─────┴─────┘    └─────┴─────┴─────┘

TL = Top-Left      TC = Top-Center      TR = Top-Right
CL = Center-Left   CC = Center          CR = Center-Right  
BL = Bottom-Left   BC = Bottom-Center   BR = Bottom-Right
```

**Full Mouse Mappings:**
| Key Combo | Action | Description |
|-----------|--------|-------------|
| `Ctrl + h` | Mouse ← (slow) | Precise movement left |
| `Ctrl + j` | Mouse ↓ (slow) | Precise movement down |
| `Ctrl + k` | Mouse ↑ (slow) | Precise movement up |
| `Ctrl + l` | Mouse → (slow) | Precise movement right |
| `Ctrl + H` | Mouse ← (fast) | Quick movement left |
| `Ctrl + J` | Mouse ↓ (fast) | Quick movement down |
| `Ctrl + K` | Mouse ↑ (fast) | Quick movement up |
| `Ctrl + L` | Mouse → (fast) | Quick movement right |
| `Ctrl + f` | Left Click | Primary click |
| `Ctrl + g` | Right Click | Context menu |
| `Ctrl + s` | Scroll Down | Scroll content down |
| `Ctrl + w` | Scroll Up | Scroll content up |
| `Ctrl + 1-9` | Jump to Screen Position | Instant mouse positioning |

### 🎛️ FUNCTION LAYER (Fn + Key)
**System Controls & F-Keys**

| Key Combo | Action | Description |
|-----------|--------|-------------|
| `Fn + 1-0,-,=` | `F1-F12` | Function keys |
| `Fn + q` | Brightness ↓ | Decrease brightness |
| `Fn + w` | Brightness ↑ | Increase brightness |
| `Fn + e` | Volume ↓ | Decrease volume |
| `Fn + r` | Volume ↑ | Increase volume |
| `Fn + t` | Mute | Toggle mute |
| `Fn + Space` | Play/Pause | Media control |

## 🎯 Screen Position System

The mouse positioning system divides your screen into a 3x3 grid:

```
┌─────────┬─────────┬─────────┐
│    1    │    2    │    3    │  ← Top row
│  16%,   │  50%,   │  84%,   │
│   16%   │   16%   │   16%   │
├─────────┼─────────┼─────────┤
│    4    │    5    │    6    │  ← Center row  
│  16%,   │  50%,   │  84%,   │
│   50%   │   50%   │   50%   │
├─────────┼─────────┼─────────┤
│    7    │    8    │    9    │  ← Bottom row
│  16%,   │  50%,   │  84%,   │
│   84%   │   84%   │   84%   │
└─────────┴─────────┴─────────┘
```

**Usage Examples:**
- `Ctrl + 5` → Center of screen (50%, 50%)
- `Ctrl + 1` → Top-left corner (16%, 16%)
- `Ctrl + 9` → Bottom-right corner (84%, 84%)

## 🚀 Quick Reference Card

**Essential Combos:**
```
Navigation:    Alt + hjkl  (arrows)
Mouse Move:    Ctrl + hjkl (mouse)
Copy/Paste:    Alt + y/p   (copy/paste)
Mouse Click:   Ctrl + f/g  (left/right click)
Screen Jump:   Ctrl + 1-9  (screen positions)
Word Move:     Alt + w/b   (word forward/back)
```

**Layer Indicators:**
- 🟢 **GREEN**: Base layer active
- 🔵 **BLUE**: Navigation layer (Right Alt held)
- 🔴 **RED**: Mouse layer (Right Ctrl held)
- 🟡 **YELLOW**: Function layer (Fn held)

## 💡 Pro Tips

1. **Combo Training**: Practice `Alt + hjkl` for navigation first
2. **Mouse Precision**: Use lowercase for precise, uppercase for fast mouse movement
3. **Screen Workflow**: Use `Ctrl + 5` to center, then fine-tune with `Ctrl + hjkl`
4. **Text Editing**: Combine `Alt + w/b` with `Alt + y/x/p` for efficient editing
5. **One-Handed**: All mouse controls accessible with right hand only