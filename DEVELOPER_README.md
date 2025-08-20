# 💼 Resume Warrior: Career Mode - Developer Documentation

## 🎮 What is Resume Warrior?

Resume Warrior is a fun, turn-based RPG game where players battle their way up the corporate ladder using skills from their resume. Think of it as a humorous take on job hunting where you literally fight office monsters to land your dream job!

## 🏗️ How the Code Works

### 📁 Project Structure

The game is organized into clear folders that separate different types of code:

```
📂 resume_warrior/
├── main.lua                    # Game startup - loads everything
├── gameState.lua                # Controls which screen you see
├── 📂 scenes/                   # Different game screens
│   ├── menu.lua                # Main menu
│   ├── resume_creation.lua     # Character creation
│   ├── map.lua                 # Level selection
│   ├── battle.lua              # Combat system
│   ├── shop.lua                # Equipment store
│   ├── stats.lua               # Player information
│   └── victory.lua             # Win screen
├── 📂 classes/                  # Game objects
│   ├── player.lua              # Your character
│   ├── enemies.lua             # All the monsters
│   ├── skills.lua              # Attack moves
│   └── gear.lua                # Equipment items
├── 📂 systems/                  # Helper functions
│   ├── playerManager.lua       # Manages character data
│   ├── audioManager.lua        # Plays sounds
│   └── uiRenderer.lua          # Draws interface
└── 📂 assets/                   # Images, sounds, fonts
```

### 🎯 Core Game Flow

**1. Game Startup (main.lua)**
- Sets up the game window
- Loads fonts and background music
- Starts the main menu

**2. Scene Management (gameState.lua)**
- Controls which screen is currently showing
- Switches between menu → character creation → map → battle → victory
- Saves your progress between sessions

**3. Character Creation (resume_creation.lua)**
- Players allocate points to different stats
- Intelligence, Communication, Experience, Stress Tolerance
- These stats affect how well you perform in battles

**4. Map System (map.lua)**
- Shows current stage number
- Lists available actions: Battle, Shop, Stats
- Contains predefined enemy lists for each stage (14 total stages)

**5. Combat System (battle.lua)**
- Turn-based fighting against office monsters
- Players choose from available skills each turn
- Enemies use AI to select their attacks
- Manages health, status effects, and victory conditions

## ⚔️ Battle System Explained

### How Combat Works

**Turn Structure:**
1. Player selects a skill (attack, heal, buff)
2. Player's action is executed
3. Enemy AI selects and uses a skill
4. Status effects are applied (burnout, overtime, etc.)
5. Repeat until someone dies

**Player Skills:**
- **Attack Skills**: Deal damage (Excel Slam, PowerPoint Punch)
- **Healing Skills**: Restore health (Coffee Break, Corporate Clutch)
- **Buff Skills**: Boost abilities (LinkedIn Flex, Executive Focus)
- **Utility Skills**: Clear bad effects (Mindfulness, Team Huddle)

**Enemy Behavior:**
- Each enemy has 2-4 different skills
- AI randomly selects from available skills
- Higher-tier enemies have more dangerous abilities
- Boss enemies can use multiple skills per turn

### Status Effects System

**Negative Effects:**
- **Burnout**: Can't attack for 1-2 turns
- **Overworked**: -1 damage and lose 2 HP per turn
- **Self-Doubt**: -2 damage on all attacks

**Positive Effects:**
- **Damage Boost**: +1 to +3 extra damage
- **HP Regeneration**: Heal automatically each turn

## 👹 Enemy System

### Enemy Tiers

**Tier 1 (50-80 HP)**: Tutorial enemies with basic attacks
**Tier 2 (85-140 HP)**: Office trolls with annoying abilities  
**Tier 3 (155-220 HP)**: Dangerous mid-bosses with status effects
**Tier 4 (230-400 HP)**: Final bosses with devastating combos

### How Enemies Are Defined

Each enemy in `enemies.lua` has:
```lua
["enemyName"] = {
    name = "Display Name",
    hp = 100,                    # Health points
    maxHp = 100,                # Maximum health
    skills = {                   # Available attacks
        skills.enemySkills["Attack1"],
        skills.enemySkills["Attack2"]
    }
}
```

## 🛒 Equipment System

### Gear Categories

**Healing Items:**
- Coffee Mug: +5 max health
- Energy Bar: Instant 10 HP heal

**Damage Boosters:**
- Briefcase: +1 permanent damage
- Motivational Poster: +2 temporary damage

**Sustainability:**
- Ergonomic Chair: +2 HP regeneration per turn
- Standing Desk: +3 HP regen + 3 max HP

### How Gear Works

1. Players spend "Exposure Points" (currency) in the shop
2. Gear effects are applied immediately when purchased
3. Permanent effects (like max HP) stay forever
4. Temporary effects (like damage boosts) last for limited turns

## 🎮 Game Progression

### Stage System

The game has exactly **14 stages**, each with predetermined enemies:

**Stages 1-3**: Tutorial zone (easy enemies)
**Stages 4-8**: Office politics (medium difficulty)  
**Stages 9-11**: Management hell (hard enemies)
**Stages 12-14**: Executive suite (boss battles)

### Victory Conditions

**Regular Victory**: Defeat all enemies in current stage → advance to next stage
**Game Completion**: Defeat "CEO of Doom" → triggers victory scene
**Game Over**: Player health reaches 0 → restart from beginning

## 🎨 Victory System

### What Happens When You Win

1. **CEO Detection**: Game checks if defeated enemy is "CEO of Doom"
2. **Scene Switch**: Automatically loads `victory.lua`
3. **Victory Animation**: Character transforms into CEO with animations
4. **Celebration Text**: Shows congratulations and achievement
5. **Return to Menu**: Player can return to main menu

### Victory Scene Features

- **Character Transformation**: Player image becomes CEO with crown
- **Animated Elements**: Scaling, fading, floating corporate symbols
- **Achievement System**: "From Resume to C-Suite" unlocked
- **Custom Text**: Detailed congratulations message
- **Sound Effects**: Plays victory music

## 🔧 Technical Details

### File Dependencies

**Core Systems:**
- `main.lua` → loads everything else
- `gameState.lua` → manages all scenes
- Scene files → handle specific game screens

**Data Flow:**
1. Player data stored in `gameState.player`
2. Current stage tracked in `gameState.currentStage`
3. Battle results update player stats and currency
4. Progress automatically saved between sessions

### Save System

- Game automatically saves progress
- Save file stores current stage and player data
- Players can load previous games from menu
- Uses Lua table serialization for data storage

## 🎯 Key Programming Concepts

### Object-Oriented Design

**Classes represent game entities:**
- Player class manages character stats and abilities
- Enemy classes define monster behavior
- Skill classes handle attack/heal/buff effects
- Gear classes apply equipment bonuses

### State Machine Pattern

**Game uses scene-based state management:**
- Only one scene active at a time
- Clean transitions between different game states
- Each scene handles its own input and rendering

### Data-Driven Design

**Game content defined in data tables:**
- Enemy stats and abilities in `enemies.lua`
- Skill effects and cooldowns in `skills.lua`
- Equipment bonuses in `gear.lua`
- Easy to modify without changing core logic

## 🚀 Getting Started as a Developer

### Understanding the Flow

1. **Start with `main.lua`** - see how the game initializes
2. **Read `gameState.lua`** - understand scene switching
3. **Explore `scenes/menu.lua`** - simple scene example
4. **Study `scenes/battle.lua`** - complex game logic
5. **Check `classes/`** - see how game objects work

### Making Changes

**To add new enemies:** Edit `classes/enemies.lua`
**To create new skills:** Modify `classes/skills.lua`
**To add equipment:** Update `classes/gear.lua`
**To change stages:** Edit enemy lists in `scenes/map.lua`

### Testing Your Changes

1. Save your modifications
2. Restart the game (run `love .` command)
3. Play through to test your changes
4. Check console output for error messages

## 💡 Design Philosophy

Resume Warrior was built with these principles:

**Simplicity**: Clean code structure that's easy to understand
**Modularity**: Separate files for different game systems
**Expandability**: Easy to add new content without breaking existing code
**Fun**: Humorous theme makes programming concepts more engaging

The game serves as both entertainment and a learning tool for understanding game development concepts like state management, object-oriented programming, and data-driven design.

Whether you're playing for fun or studying the code to learn game development, Resume Warrior provides a complete example of a functional turn-based RPG built with the LÖVE game engine!
