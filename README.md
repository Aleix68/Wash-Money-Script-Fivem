# 💸 Wash Money Script – FiveM

A complete money‑laundering system for FiveM servers.  
This script allows players to convert **black money (`black_money`)** into **clean money (`money`)** through an interactive NPC.  
The more money a player launders, **the higher their level becomes**, and **the lower the commission** applied.

# ✨ Features

- Progressive laundering system with XP.
- Level system that automatically reduces commission.
- Full ESX integration (`black_money` → `money`).
- NPC interaction using **ox_target**.
- Clean UI notifications.
- Easy configuration and SQL included.

# 📦 Installation

1. **Download the resource.**  
2. Place the folder inside your server resources:  
   ```
   resources/[scripts]/go_washmoney
   ```
3. **Import the SQL file** into your database.  
4. Add the script to your `server.cfg`:  
   ```
   ensure go_washmoney
   ```
   
# 🧩 Requirements

- ESX Legacy  
- ox_target  
- ox_lib  
- oxmysql
  
# 📈 Level System

| Level | Commission | Required XP |
|-------|------------|-------------|
| 1     | 25%        | 0 XP        |
| 2     | 20%        | 50,000 XP   |
| 3     | 15%        | 100,000 XP  |
| 4     | 10%        | 150,000 XP  |
| 5     | 5%         | 200,000 XP  |

*(All values can be edited in `config.lua`.)*

# 🗺️ NPC Configuration

You can edit the NPC model, location and settings in `config.lua`:

```lua
Config.NPC = {
    model = 'cs_bankman',
    coords = vec4(1122.5, -3194.2, -40.4, 90.0)
}
```

# 🧪 How It Works

1. The player interacts with the NPC.  
2. They enter the amount of black money they want to launder.  
3. The script calculates:
   - Commission based on level  
   - Final clean money  
   - XP gained  
   - Updated level 
- **A full documentation section**  

¿Quieres una versión aún más profesional con screenshots y badges?
