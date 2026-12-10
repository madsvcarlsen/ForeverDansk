local _, ns = ...
local L = ns.L

-- Game menu
L.MAINMENU_BUTTON = { en = "Game Menu", da = "Spilmenu" }
L.GAMEMENU_EXTERNALEVENT = { en = "Activities", da = "Aktiviteter" }
L.GAMEMENU_OPTIONS = { en = "Options", da = "Indstillinger" }
L.BLIZZARD_STORE = { en = "Shop", da = "Butik" }
L.GAME_MENU_SHOW_REWARDS = { en = "Rewards", da = "Belønninger" }
L.GAMEMENU_NEW_BUTTON = { en = "What's New", da = "Nyheder" }
L.HUD_EDIT_MODE_MENU = { en = "Edit Mode", da = "Redigeringstilstand" }
L.RATINGS_MENU = { en = "Rating", da = "Aldersgrænse" }
L.GAMEMENU_SUPPORT = { en = "Support", da = "Hjælp" }
L.MACROS = { en = "Macros", da = "Makroer" }
L.LOG_OUT = { en = "Log Out", da = "Log ud" }
L.EXIT_GAME = { en = "Exit Game", da = "Afslut spil" }
L.RETURN_TO_GAME = { en = "Return to Game", da = "Tilbage til spillet" }

-- Character window: stat categories
L.STAT_CATEGORY_GENERAL = { en = "General", da = "Generelt" }
L.STAT_CATEGORY_PRIMARY_ATTRIBUTES = { en = "Primary Attributes", da = "Attributter" }
L.STAT_CATEGORY_WEAPONS = { en = "Weapons", da = "Våben" }
L.STAT_CATEGORY_MODIFIERS = { en = "Modifiers", da = "Kampegenskaber" }
L.STAT_CATEGORY_DEFENSE = { en = "Defense", da = "Forsvar" }
L.STAT_CATEGORY_COMBAT = { en = "Combat", da = "Kamp" }
L.STAT_CATEGORY_RESISTANCE = { en = "Resistances", da = "Modstand" }

-- Character window: stat names
L.HEALTH = { en = "Health", da = "Liv" }
L.MANA = { en = "Mana", da = "Mana" }
L.RAGE = { en = "Rage", da = "Raseri" }
L.ENERGY = { en = "Energy", da = "Energi" }
L.FOCUS = { en = "Focus", da = "Fokus" }
L.STAT_MOVEMENT_SPEED = { en = "Movement Speed", da = "Bevægelsesfart" }
L.SPELL_STAT1_NAME = { en = "Strength", da = "Styrke" }
L.SPELL_STAT2_NAME = { en = "Agility", da = "Adræthed" }
L.SPELL_STAT3_NAME = { en = "Stamina", da = "Udholdenhed" }
L.SPELL_STAT4_NAME = { en = "Intellect", da = "Intelligens" }
L.SPELL_STAT5_NAME = { en = "Spirit", da = "Ånd" }
L.INVTYPE_WEAPONMAINHAND = { en = "Main Hand", da = "Primær hånd" }
L.INVTYPE_WEAPONOFFHAND = { en = "Off Hand", da = "Anden hånd" }
L.INVTYPE_RANGED = { en = "Ranged", da = "Skydevåben" }
L.DAMAGE = { en = "Damage", da = "Skade" }
L.STAT_ATTACK_POWER = { en = "Attack Power", da = "Angrebskraft" }
L.RANGED_ATTACK_POWER = { en = "Ranged Attack Power", da = "Skydekraft" }
L.STAT_HIT_CHANCE = { en = "Hit Chance", da = "Træfsikkerhed" }
L.STAT_CRITICAL_STRIKE = { en = "Critical Strike", da = "Kritisk slag" }
L.STAT_HASTE = { en = "Haste", da = "Hast" }
L.STAT_EXPERTISE = { en = "Expertise", da = "Våbenekspertise" }
L.STAT_ARMOR_PENETRATION = { en = "Armor Piercing", da = "Pansergennemboring" }
L.STAT_SPELLPOWER = { en = "Spell Damage", da = "Trolddomsskade" }
L.STAT_SPELLHEALING = { en = "Spell Healing", da = "Helbredelseskraft" }
L.STAT_SPELL_PENETRATION = { en = "Spell Piercing", da = "Magigennemboring" }
L.MANA_REGEN = { en = "Mana Regen", da = "Manaregenerering" }
L.DEFENSE = { en = "Defense", da = "Forsvar" }
L.STAT_DODGE = { en = "Dodge", da = "Undvigelse" }
L.STAT_BLOCK = { en = "Block", da = "Blokering" }
L.STAT_PARRY = { en = "Parry", da = "Parering" }
L.STAT_ARMOR = { en = "Armor", da = "Rustning" }
L.DAMAGE_SCHOOL3 = { en = "Fire", da = "Ild" }
L.DAMAGE_SCHOOL4 = { en = "Nature", da = "Natur" }
L.DAMAGE_SCHOOL5 = { en = "Frost", da = "Frost" }
L.DAMAGE_SCHOOL6 = { en = "Shadow", da = "Skygge" }
L.DAMAGE_SCHOOL7 = { en = "Arcane", da = "Arkan" }

-- Character window: page titles
L.REPUTATION = { en = "Reputation", da = "Omdømme" }
L.CURRENCY = { en = "Currency", da = "Valuta" }
L.PVP = { en = "Player vs. Player", da = "Spiller mod Spiller" }
L.SKILLS = { en = "Skills", da = "Evner" }
L.STATISTICS = { en = "Statistics", da = "Statistik" }

-- Character window: side tab tooltips
L.CHARACTER_FRAME_TAB_CHARACTER = { en = "Character", da = "Karakter" }
L.CHARACTER_FRAME_TAB_REPUTATION = { en = "Reputation", da = "Omdømme" }
L.CHARACTER_FRAME_TAB_SKILLS = { en = "Skills", da = "Evner" }
L.CHARACTER_FRAME_TAB_PVP = { en = "Player vs. Player", da = "Spiller mod Spiller" }
L.CHARACTER_FRAME_TAB_CURRENCY = { en = "Currency", da = "Valuta" }
L.CHARACTER_FRAME_TAB_STATISTICS = { en = "Statistics", da = "Statistik" }

-- Character window: level line
L.PLAYER_LEVEL = { en = "Level %s |c%s%s %s|r", da = "Niveau %s |c%s%s %s|r" }
L.PLAYER_LEVEL_NO_SPEC = { en = "Level %s |c%s%s|r", da = "Niveau %s |c%s%s|r" }

-- Class names by class token (client data, not GlobalStrings)
ns.CLASSES = {
  WARRIOR = "Kriger", PALADIN = "Paladin", HUNTER = "Jæger", ROGUE = "Skurk", PRIEST = "Præst",
  SHAMAN = "Shaman", MAGE = "Magiker", WARLOCK = "Heksemester", DRUID = "Druide",
}
