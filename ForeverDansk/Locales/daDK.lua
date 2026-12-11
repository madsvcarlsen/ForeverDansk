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
L.LOG_OUT = { en = "Log Out", da = "Log Ud" }
L.EXIT_GAME = { en = "Exit Game", da = "Afslut Spil" }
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
L.INVTYPE_WEAPONMAINHAND = { en = "Main Hand", da = "Primær Hånd" }
L.INVTYPE_WEAPONOFFHAND = { en = "Off Hand", da = "Anden Hånd" }
L.INVTYPE_RANGED = { en = "Ranged", da = "Skydevåben" }
L.DAMAGE = { en = "Damage", da = "Skade" }
L.STAT_ATTACK_POWER = { en = "Attack Power", da = "Angrebskraft" }
L.RANGED_ATTACK_POWER = { en = "Ranged Attack Power", da = "Skydekraft" }
L.STAT_HIT_CHANCE = { en = "Hit Chance", da = "Træfsikkerhed" }
L.STAT_CRITICAL_STRIKE = { en = "Critical Strike", da = "Kritisk Slag" }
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

-- Character window: stat tooltips
L.ARMOR_MAX_EFFECTIVENESS_TOOLTIP = { en = "|cffBCBCBCDamage reduction from Armor cannot exceed 75.00%%|r", da = "|cffBCBCBCSkadereduktion fra rustning kan ikke overstige 75.00%%|r" }
L.ARMOR_PENETRATION_TOOLTIP = { en = "Your |cFFFFFFFFAttacks|r ignore %d of your enemies' |cFFFFFFFFArmor|r when attacking. Reducing an enemy's armor below 0 will increase your damage against them.", da = "Dine |cFFFFFFFFangreb|r ignorerer %d af dine fjenders |cFFFFFFFFrustning|r. Bringes en fjendes rustning under 0, øges din skade mod den." }
L.BLOCK_CHANCE = { en = "Block Chance", da = "Blokeringschance" }
L.CR_DODGE_BASE_STAT_TOOLTIP = { en = "Increases chance to |cFFFFFFFFDodge|r by %.2f%%\n\nIncreased by |cFFFFFFFFAgility|r and |cFFFFFFFFDefense|r\n\n|cFFBCBCBCDodging nullifies the attack|r\n\n|cFFBCBCBCFor Players, only Melee attacks from the front may be Dodged\n\nFor Creatures, Melee attacks may be Dodged from any direction|r", da = "Øger chancen for at |cFFFFFFFFundvige|r med %.2f%%\n\nØges af |cFFFFFFFFAdræthed|r og |cFFFFFFFFForsvar|r\n\n|cFFBCBCBCEn undvigelse ophæver angrebet|r\n\n|cFFBCBCBCSpillere kan kun undvige nærkampsangreb forfra\n\nVæsner kan undvige nærkampsangreb fra alle retninger|r" }
L.CR_PARRY_BASE_STAT_TOOLTIP = { en = "Increases chance to |cFFFFFFFFParry|r by %.2f%%\n\nIncreased by |cFFFFFFFFDefense|r\n\n|cFFBCBCBCParrying nullifies the attack and reduces the time until the defender's next Melee attack by 40%%|r\n\n|cFFBCBCBCOnly Melee attacks from the front may be Parried|r", da = "Øger chancen for at |cFFFFFFFFparere|r med %.2f%%\n\nØges af |cFFFFFFFFForsvar|r\n\n|cFFBCBCBCEn parering ophæver angrebet og forkorter tiden til forsvarerens næste nærkampsangreb med 40%%|r\n\n|cFFBCBCBCKun nærkampsangreb forfra kan pareres|r" }
L.CR_PET_DODGE_BASE_STAT_TOOLTIP = { en = "Increases chance to |cFFFFFFFFDodge|r by %.2f%%\n\n|cFFBCBCBCDodging nullifies the attack|r\n\n|cFFBCBCBCFor Players, only Melee attacks from the front may be Dodged\n\nFor Creatures, Melee attacks may be Dodged from any direction|r", da = "Øger chancen for at |cFFFFFFFFundvige|r med %.2f%%\n\n|cFFBCBCBCEn undvigelse ophæver angrebet|r\n\n|cFFBCBCBCSpillere kan kun undvige nærkampsangreb forfra\n\nVæsner kan undvige nærkampsangreb fra alle retninger|r" }
L.DEFAULT_AGILITY_TOOLTIP = { en = "Increases |cFFFFFFFFCritical Strike|r chance by %.1f%%\nIncreases |cFFFFFFFFArmor|r by %d\nIncreases |cFFFFFFFFDodge|r chance by %.1f%%", da = "Øger chancen for |cFFFFFFFFkritisk slag|r med %.1f%%\nØger |cFFFFFFFFrustning|r med %d\nØger chancen for |cFFFFFFFFundvigelse|r med %.1f%%" }
L.DEFAULT_INTELLECT_TOOLTIP = { en = "Increases |cFFFFFFFFMana|r by %d\nIncreases |cFFFFFFFFSpell Critical Strike|r chance by %.1f%%\nIncreases |cFFFFFFFFWeapon Skill|r improvement rate", da = "Øger |cFFFFFFFFmana|r med %d\nØger chancen for |cFFFFFFFFkritisk trolddom|r med %.1f%%\nØger, hvor hurtigt |cFFFFFFFFvåbenfærdighed|r forbedres" }
L.DEFAULT_SPIRIT_TOOLTIP = { en = "Increases |cFFFFFFFFHealth Regeneration|r by %d per 5 sec while not in combat\n\nIncreases |cFFFFFFFFMana Regeneration|r by %d per 5 sec while not casting\n\n|cffBCBCBCMana Regeneration from Spirit is halted for 5 sec after spending Mana|r", da = "Øger |cFFFFFFFFlivsregenerering|r med %d pr. 5 sek. uden for kamp\n\nØger |cFFFFFFFFmanaregenerering|r med %d pr. 5 sek., når du ikke kaster trolddom\n\n|cffBCBCBCManaregenerering fra Ånd stopper i 5 sek., efter du har brugt mana|r" }
L.DEFAULT_STAMINA_TOOLTIP = { en = "Increases |cFFFFFFFFHealth|r by %s", da = "Øger |cFFFFFFFFliv|r med %s" }
L.DEFAULT_STATDEFENSE_TOOLTIP = { en = "Increases |cFFFFFFFFDodge|r, |cFFFFFFFFBlock|r, and |cFFFFFFFFParry|r chance by %.2f%%, and decreases chance to be |cFFFFFFFFHit|r or |cFFFFFFFFCritically Hit|r by %.2f%%\n\n|cffBCBCBCCritical Strikes from creatures deal 200%% damage. Creatures 3+ levels above you can land Crushing Blows for 150%% damage\n\n|cffBCBCBCAt 440 Defense, cannot be Critically Hit by|r |cFFFF5A5ARaid Bosses|r |cFFBCBCBC(-5.60%% Critical Strike chance)|r", da = "Øger chancen for |cFFFFFFFFundvigelse|r, |cFFFFFFFFblokering|r og |cFFFFFFFFparering|r med %.2f%% og mindsker chancen for at blive |cFFFFFFFFramt|r eller |cFFFFFFFFramt kritisk|r med %.2f%%\n\n|cffBCBCBCKritiske slag fra væsner giver 200%% skade. Væsner 3+ niveauer over dig kan lande knusende slag med 150%% skade\n\n|cffBCBCBCVed 440 forsvar kan du ikke rammes kritisk af|r |cFFFF5A5Atogtbosser|r |cFFBCBCBC(-5.60%% chance for kritisk slag)|r" }
L.DEFAULT_STRENGTH_TOOLTIP = { en = "Increases |cFFFFFFFFAttack Power|r by %d", da = "Øger |cFFFFFFFFangrebskraft|r med %d" }
L.DODGE_CHANCE = { en = "Dodge Chance", da = "Undvigelseschance" }
L.DRUID_AGILITY_TOOLTIP = { en = "Increases |cFFFFFFFFCritical Strike|r chance by %.1f%%\nIncreases |cFFFFFFFFAttack Power|r in Cat Form by %d\nIncreases |cFFFFFFFFArmor|r by %d\nIncreases |cFFFFFFFFDodge|r chance by %.1f%%", da = "Øger chancen for |cFFFFFFFFkritisk slag|r med %.1f%%\nØger |cFFFFFFFFangrebskraft|r i kattehammen med %d\nØger |cFFFFFFFFrustning|r med %d\nØger chancen for |cFFFFFFFFundvigelse|r med %.1f%%" }
L.HUNTER_AGILITY_TOOLTIP = { en = "Increases |cFFFFFFFFCritical Strike|r chance by %.1f%%\nIncreases |cFFFFFFFFAttack Power|r by %d\nIncreases |cFFFFFFFFRanged Attack Power|r by %d\nIncreases |cFFFFFFFFArmor|r by %d\nIncreases |cFFFFFFFFDodge|r chance by %.1f%%", da = "Øger chancen for |cFFFFFFFFkritisk slag|r med %.1f%%\nØger |cFFFFFFFFangrebskraft|r med %d\nØger |cFFFFFFFFskydekraft|r med %d\nØger |cFFFFFFFFrustning|r med %d\nØger chancen for |cFFFFFFFFundvigelse|r med %.1f%%" }
L.MANA_REGEN_TOOLTIP = { en = "Amount of mana regenerated every 5 seconds.", da = "Mængden af mana, der regenereres hvert 5. sekund." }
L.MELEE_ATTACK_POWER = { en = "Attack Power", da = "Angrebskraft" }
L.MELEE_ATTACK_POWER_SPELL_POWER_TOOLTIP = { en = "Increases damage with melee weapons by %s damage per second.\nIncreases Spell Power by %s.", da = "Øger skaden med nærkampsvåben med %s skade pr. sekund.\nØger trolddomskraft med %s." }
L.MELEE_ATTACK_POWER_TOOLTIP = { en = "Increases |cFFFFFFFFMelee Weapon|r damage per second by %s\n\nIncreased by |cFFFFFFFFStrength|r\n\n|cffBCBCBCEvery 14 Attack Power adds 1 damage per second|r", da = "Øger skade pr. sekund med |cFFFFFFFFnærkampsvåben|r med %s\n\nØges af |cFFFFFFFFStyrke|r\n\n|cffBCBCBCHver 14 angrebskraft giver 1 skade pr. sekund|r" }
L.PALADIN_STRENGTH_TOOLTIP = { en = "Increases |cFFFFFFFFAttack Power|r by %d\nIncreases |cFFFFFFFFBlock Value|r by %d", da = "Øger |cFFFFFFFFangrebskraft|r med %d\nØger |cFFFFFFFFblokeringsværdi|r med %d" }
L.PARRY_CHANCE = { en = "Parry Chance", da = "Pareringschance" }
L.RESISTANCE_EXCELLENT = { en = "Excellent", da = "Fremragende" }
L.RESISTANCE_FAIR = { en = "Fair", da = "Rimelig" }
L.RESISTANCE_GOOD = { en = "Good", da = "God" }
L.RESISTANCE_NONE = { en = "None", da = "Ingen" }
L.RESISTANCE_POOR = { en = "Poor", da = "Ringe" }
L.RESISTANCE_TOOLTIP_SUBTEXT = { en = "Improves resistance to %s-based attacks, spells, and abilities\n\nAverage resistance versus a level %d enemy: |cffffffff%s%%|r", da = "Forbedrer modstanden mod %s-baserede angreb, trolddomme og evner\n\nGennemsnitlig modstand mod en fjende på niveau %d: |cffffffff%s%%|r" }
L.RESISTANCE_VERYGOOD = { en = "Very Good", da = "Meget God" }
L.ROGUE_AGILITY_TOOLTIP = { en = "Increases |cFFFFFFFFCritical Strike|r chance by %.1f%%\nIncreases |cFFFFFFFFAttack Power|r by %d\nIncreases |cFFFFFFFFRanged Attack Power|r by %d\nIncreases |cFFFFFFFFArmor|r by %d\nIncreases |cFFFFFFFFDodge|r chance by %.1f%%", da = "Øger chancen for |cFFFFFFFFkritisk slag|r med %.1f%%\nØger |cFFFFFFFFangrebskraft|r med %d\nØger |cFFFFFFFFskydekraft|r med %d\nØger |cFFFFFFFFrustning|r med %d\nØger chancen for |cFFFFFFFFundvigelse|r med %.1f%%" }
L.ROGUE_INTELLECT_TOOLTIP = { en = "Increases |cFFFFFFFFWeapon Skill|r improvement rate", da = "Øger, hvor hurtigt |cFFFFFFFFvåbenfærdighed|r forbedres" }
L.ROGUE_SPIRIT_TOOLTIP = { en = "Increases |cFFFFFFFFHealth Regeneration|r by %d per 5 sec while not in combat", da = "Øger |cFFFFFFFFlivsregenerering|r med %d pr. 5 sek. uden for kamp" }
L.SHAMAN_STRENGTH_TOOLTIP = { en = "Increases |cFFFFFFFFAttack Power|r by %d\nIncreases |cFFFFFFFFBlock Value|r by %d", da = "Øger |cFFFFFFFFangrebskraft|r med %d\nØger |cFFFFFFFFblokeringsværdi|r med %d" }
L.SPELL_PENETRATION_TOOLTIP = { en = "Increases the |cFFFFFFFFResistances|r your |cFFFFFFFFSpells|r ignore by %d\n\n|cFFFFFFFFResistances|r reduce spell damage taken and increase the chance to resist by an average of %.1f%% per point\n\n|cFFBCBCBCSpell Piercing may bring a creature below 0 Resistances, becoming|r |cFFFF5A5ASpell Vulnerability|r|cFFBCBCBC, increasing their spell damage taken by %.1f%% per point|r", da = "Øger den |cFFFFFFFFmodstand|r, dine |cFFFFFFFFtrolddomme|r ignorerer, med %d\n\n|cFFFFFFFFModstand|r mindsker trolddomsskade og øger chancen for at modstå med gennemsnitligt %.1f%% pr. point\n\n|cFFBCBCBCMagigennemboring kan bringe et væsens modstand under 0, så det får|r |cFFFF5A5Atrolddomssårbarhed|r|cFFBCBCBC og tager %.1f%% mere trolddomsskade pr. point|r" }
L.STAT_ARMOR_PET_TOOLTIP = { en = "Reduces |cFFFFFFFFPhysical Damage|r taken by %0.2f%%\n\nIncreased by %d%% of |cFFFFFFFFMaster's Armor|r", da = "Mindsker |cFFFFFFFFfysisk skade|r med %0.2f%%\n\nØges med %d%% af |cFFFFFFFFherrens rustning|r" }
L.STAT_ARMOR_TARGET_TOOLTIP = { en = "%0.2f%% reduction against current target", da = "%0.2f%% reduktion mod nuværende mål" }
L.STAT_ARMOR_TOOLTIP = { en = "Reduces |cFFFFFFFFPhysical Damage|r taken by %0.2f%%\n\nIncreased by |cFFFFFFFFAgility|r", da = "Mindsker |cFFFFFFFFfysisk skade|r med %0.2f%%\n\nØges af |cFFFFFFFFAdræthed|r" }
L.STAT_BLOCK_VALUE_FLAT_TOOLTIP = { en = "Increases chance to |cFFFFFFFFBlock|r by %.2f%%\n\nIncreased by |cFFFFFFFFDefense|r\n\n|cFFFFFFFFBlock Value %d|r\nIncreased by |cFFFFFFFFStrength|r\n\n|cFFBCBCBCBlocking reduces the attack's damage by your Block Value|r\n\n|cFFBCBCBCOnly Melee and Ranged attacks from the front may be Blocked|r", da = "Øger chancen for at |cFFFFFFFFblokere|r med %.2f%%\n\nØges af |cFFFFFFFFForsvar|r\n\n|cFFFFFFFFBlokeringsværdi %d|r\nØges af |cFFFFFFFFStyrke|r\n\n|cFFBCBCBCEn blokering mindsker angrebets skade med din blokeringsværdi|r\n\n|cFFBCBCBCKun nærkamps- og afstandsangreb forfra kan blokeres|r" }
L.STAT_HEALTH_PET_TOOLTIP = { en = "Used for |cFFFFFFFFTaking Damage|r\nResults in death when reduced to 0\n\nIncreased by |cFFFFFFFFMaster's Stamina|r\n\n|cFFBCBCBCEvery 1 Stamina adds 2 Health|r", da = "Bruges til at |cFFFFFFFFtage skade|r\nResulterer i død, når det når 0\n\nØges af |cFFFFFFFFherrens udholdenhed|r\n\n|cFFBCBCBCHver 1 udholdenhed giver 2 liv|r" }
L.STAT_HEALTH_TOOLTIP = { en = "Used for |cFFFFFFFFTaking Damage|r\nResults in death when reduced to 0\n\nMaximum increased by |cFFFFFFFFStamina|r\nRegeneration increased by |cFFFFFFFFSpirit|r\n\n|cFFBCBCBCReplenishes automatically while out of combat\n\nEvery 1 Stamina adds 10 Health|r", da = "Bruges til at |cFFFFFFFFtage skade|r\nResulterer i død, når det når 0\n\nMaksimum øges af |cFFFFFFFFUdholdenhed|r\nRegenerering øges af |cFFFFFFFFÅnd|r\n\n|cFFBCBCBCFyldes automatisk op uden for kamp\n\nHver 1 udholdenhed giver 10 liv|r" }
L.STAT_PET_HIT_TOOLTIP = { en = "Increases |cFFFFFFFFMelee|r and |cFFFFFFFFSpell|r hit chance\n\nIncreased by 100% of |cFFFFFFFFMaster's Hit Chance|r\n\n|cffBCBCBCTo never miss|r |cFFFF5A5ARaid Bosses|r|cffBCBCBC:\n  8.00%% Melee\n17.00%% Spells\n\nTo never miss|r |cFF52E31EEqual-Level Targets|r|cffBCBCBC:\n  5.00%% Melee\n  4.00%% Spells|r", da = "Øger træfsikkerheden for |cFFFFFFFFnærkamp|r og |cFFFFFFFFtrolddom|r\n\nØges med 100% af |cFFFFFFFFherrens træfsikkerhed|r\n\n|cffBCBCBCFor aldrig at misse|r |cFFFF5A5Atogtbosser|r|cffBCBCBC:\n  8.00%% nærkamp\n17.00%% trolddom\n\nFor aldrig at misse|r |cFF52E31Emål på samme niveau|r|cffBCBCBC:\n  5.00%% nærkamp\n  4.00%% trolddom|r" }
L.STAT_SPELLHEALING_TOOLTIP = { en = "Increases the healing of your |cFFFFFFFFSpells|r by up to %d\n\nIncreased by |cFFFFFFFFSpell Healing|r and |cFFFFFFFFSpell Power|r\n\n|cffBCBCBCLonger cast times typically benefit more from Spell Healing\n\nSpell ranks far below your current level benefit less from Spell Healing|r", da = "Øger helbredelsen fra dine |cFFFFFFFFtrolddomme|r med op til %d\n\nØges af |cFFFFFFFFhelbredelseskraft|r og |cFFFFFFFFtrolddomskraft|r\n\n|cffBCBCBCLængere kastetider får typisk mere ud af helbredelseskraft\n\nTrolddomme af langt lavere rang end dit niveau får mindre ud af helbredelseskraft|r" }
L.STAT_SPELLPOWER_PET_TOOLTIP = { en = "Increases the damage of your |cFFFFFFFFSpells|r by up to %d\n\nIncreased by 10%% of |cFFFFFFFFMaster's Spell Damage|r\n\n|cffBCBCBCLonger cast times typically benefit more from Spell Damage|r", da = "Øger skaden fra dine |cFFFFFFFFtrolddomme|r med op til %d\n\nØges med 10%% af |cFFFFFFFFherrens trolddomsskade|r\n\n|cffBCBCBCLængere kastetider får typisk mere ud af trolddomsskade|r" }
L.STAT_SPELLPOWER_TOOLTIP = { en = "Increases the damage of your |cFFFFFFFFSpells|r by up to %d\n\nIncreased by |cFFFFFFFFSpell Damage|r and |cFFFFFFFFSpell Power|r\n\n|cffBCBCBCLonger cast times typically benefit more from Spell Damage\n\nSpell ranks far below your current level benefit less from Spell Damage|r", da = "Øger skaden fra dine |cFFFFFFFFtrolddomme|r med op til %d\n\nØges af |cFFFFFFFFtrolddomsskade|r og |cFFFFFFFFtrolddomskraft|r\n\n|cffBCBCBCLængere kastetider får typisk mere ud af trolddomsskade\n\nTrolddomme af langt lavere rang end dit niveau får mindre ud af trolddomsskade|r" }
L.STAT_WARLOCK_HEALTH_PET_TOOLTIP = { en = "The maximum amount of |cFFFFFFFFDamage|r this pet can endure before dying\n\nIncreased by |cFFFFFFFFMaster's Stamina|r\n\n|cFFBCBCBCEvery 1 Stamina adds 2 Health|r", da = "Den største mængde |cFFFFFFFFskade|r, dette kæledyr kan tåle, før det dør\n\nØges af |cFFFFFFFFherrens udholdenhed|r\n\n|cFFBCBCBCHver 1 udholdenhed giver 2 liv|r" }
L.STAT_WARLOCK_PET_MANA_REGEN_TOOLTIP = { en = "The amount of |cFFFFFFFFMana|r regenerated every 5 sec\n\nIncreased by %d%% of |cFFFFFFFFMaster's Intellect|r\n\n|cFFBCBCBCImps benefit more from their Master's Intellect than other demons|r", da = "Mængden af |cFFFFFFFFmana|r, der regenereres hvert 5. sek.\n\nØges med %d%% af |cFFFFFFFFherrens intelligens|r\n\n|cFFBCBCBCSmådjævle får mere ud af herrens intelligens end andre dæmoner|r" }
L.STAT_WARLOCK_PET_MANA_TOOLTIP = { en = "Resource used to cast |cFFFFFFFFSpells|r and |cFFFFFFFFAbilities|r\n\n|cFFBCBCBCReplenishes automatically after not spending Mana for 5 sec|r", da = "Ressource til at kaste |cFFFFFFFFtrolddomme|r og bruge |cFFFFFFFFevner|r\n\n|cFFBCBCBCFyldes automatisk op, når der ikke er brugt mana i 5 sek.|r" }
L.WARRIOR_AGILITY_TOOLTIP = { en = "Increases |cFFFFFFFFCritical Strike|r chance by %.1f%%\nIncreases |cFFFFFFFFRanged Attack Power|r by %d\nIncreases |cFFFFFFFFArmor|r by %d\nIncreases |cFFFFFFFFDodge|r chance by %.1f%%", da = "Øger chancen for |cFFFFFFFFkritisk slag|r med %.1f%%\nØger |cFFFFFFFFskydekraft|r med %d\nØger |cFFFFFFFFrustning|r med %d\nØger chancen for |cFFFFFFFFundvigelse|r med %.1f%%" }
L.WARRIOR_INTELLECT_TOOLTIP = { en = "Increases |cFFFFFFFFWeapon Skill|r improvement rate", da = "Øger, hvor hurtigt |cFFFFFFFFvåbenfærdighed|r forbedres" }
L.WARRIOR_SPIRIT_TOOLTIP = { en = "Increases |cFFFFFFFFHealth Regeneration|r by %d per 5 sec while not in combat", da = "Øger |cFFFFFFFFlivsregenerering|r med %d pr. 5 sek. uden for kamp" }
L.WARRIOR_STRENGTH_TOOLTIP = { en = "Increases |cFFFFFFFFAttack Power|r by %d\nIncreases |cFFFFFFFFBlock Value|r by %d", da = "Øger |cFFFFFFFFangrebskraft|r med %d\nØger |cFFFFFFFFblokeringsværdi|r med %d" }
L.CR_DEFAULT_HIT_CAP_TOOLTIP = { en = "\n|cffBCBCBCTo never miss|r |cFFFF5A5ARaid Bosses|r|cffBCBCBC:\n  8.00%% Melee\n17.00%% Spells\n\nTo never miss|r |cFF52E31ELvl %d Targets/Players|r|cffBCBCBC:\n  5.00%% Melee\n  4.00%% Spells|r", da = "\n|cffBCBCBCFor aldrig at misse|r |cFFFF5A5Atogtbosser|r|cffBCBCBC:\n  8.00%% nærkamp\n17.00%% trolddom\n\nFor aldrig at misse|r |cFF52E31Emål/spillere på niveau %d|r|cffBCBCBC:\n  5.00%% nærkamp\n  4.00%% trolddom|r" }
L.CR_EXPERTISE_TOOLTIP = { en = "Increase the chance |cFFFFFFFFMelee|r attacks are not |cFFFFFFFFDodged|r or |cFFFFFFFFParried|r by %s\n\n|cFFFF5A5ARaid Boss|r|cffBCBCBC chance to:\n  6.50%% Dodge\n16.50%% Parry\n\n|r|cFF52E31EEqual-Level Creature|r|cffBCBCBC chance to:\n  5.00%% Dodge\n  5.00%% Parry|r", da = "Øger chancen for, at |cFFFFFFFFnærkampsangreb|r ikke bliver |cFFFFFFFFundveget|r eller |cFFFFFFFFpareret|r, med %s\n\n|cFFFF5A5ATogtboss|r|cffBCBCBC har chance for:\n  6.50%% undvigelse\n16.50%% parering\n\n|r|cFF52E31EVæsen på samme niveau|r|cffBCBCBC har chance for:\n  5.00%% undvigelse\n  5.00%% parering|r" }
L.CR_HASTE_MELEE_TOOLTIP = { en = "Increases |cFFFFFFFFMelee|r attack speed by %.2f%%", da = "Øger angrebstempoet i |cFFFFFFFFnærkamp|r med %.2f%%" }
L.CR_HASTE_RANGED_TOOLTIP = { en = "Increases |cFFFFFFFFRanged|r attack speed by %.2f%%", da = "Øger angrebstempoet med |cFFFFFFFFskydevåben|r med %.2f%%" }
L.CR_HASTE_SPELL_TOOLTIP = { en = "Increases |cFFFFFFFFSpell|r casting speed by %.2f%%", da = "Øger kastehastigheden for |cFFFFFFFFtrolddom|r med %.2f%%" }
L.CR_HIT_MELEE_TOOLTIP = { en = "Increases |cFFFFFFFFMelee|r hit chance by %.2f%%", da = "Øger træfsikkerheden i |cFFFFFFFFnærkamp|r med %.2f%%" }
L.CR_HIT_OFFHAND_TOOLTIP = { en = "Increases |cFFFFFFFFOff-Hand Melee|r hit chance by %.2f%%", da = "Øger træfsikkerheden i |cFFFFFFFFnærkamp med anden hånd|r med %.2f%%" }
L.CR_HIT_RANGED_TOOLTIP = { en = "Increases |cFFFFFFFFRanged|r hit chance by %.2f%%", da = "Øger træfsikkerheden med |cFFFFFFFFskydevåben|r med %.2f%%" }
L.CR_HIT_SPELL_TOOLTIP = { en = "Increases |cFFFFFFFFSpell|r hit chance by %.2f%%", da = "Øger træfsikkerheden for |cFFFFFFFFtrolddom|r med %.2f%%" }
L.CR_PET_EXPERTISE_TOOLTIP = { en = "Increase the chance |cFFFFFFFFMelee|r attacks are not |cFFFFFFFFDodged|r or |cFFFFFFFFParried|r\n\nIncreased by 100% of |cFFFFFFFFMaster's Expertise|r\n\n|cFFFF5A5ARaid Boss|r|cffBCBCBC chance to:\n  6.50%% Dodge\n16.50%% Parry\n\n|r|cFF52E31EEqual-Level Creature|r|cffBCBCBC chance to:\n  5.00%% Dodge\n  5.00%% Parry|r", da = "Øger chancen for, at |cFFFFFFFFnærkampsangreb|r ikke bliver |cFFFFFFFFundveget|r eller |cFFFFFFFFpareret|r\n\nØges med 100% af |cFFFFFFFFherrens våbenekspertise|r\n\n|cFFFF5A5ATogtboss|r|cffBCBCBC har chance for:\n  6.50%% undvigelse\n16.50%% parering\n\n|r|cFF52E31EVæsen på samme niveau|r|cffBCBCBC har chance for:\n  5.00%% undvigelse\n  5.00%% parering|r" }
L.CR_RANGED_EXPERTISE_TOOLTIP = { en = "Increases the chance |cFFFFFFFFMelee|r attacks are not |cFFFFFFFFDodged|r or |cFFFFFFFFParried|r by %s\n\n|cFFFF5A5ARaid Boss|r|cffBCBCBC chance to:\n  6.50%% Dodge\n14.00%% Parry\n\n|r|cFF52E31EEqual-Level Creature|r|cffBCBCBC chance to:\n  5.00%% Dodge\n  5.00%% Parry|r", da = "Øger chancen for, at |cFFFFFFFFnærkampsangreb|r ikke bliver |cFFFFFFFFundveget|r eller |cFFFFFFFFpareret|r, med %s\n\n|cFFFF5A5ATogtboss|r|cffBCBCBC har chance for:\n  6.50%% undvigelse\n14.00%% parering\n\n|r|cFF52E31EVæsen på samme niveau|r|cffBCBCBC har chance for:\n  5.00%% undvigelse\n  5.00%% parering|r" }
L.SPIRIT_STANDING_WARNING = { en = "|cffBCBCBCHealth Regeneration is increased by 33% while sitting or reclining|r", da = "|cffBCBCBCLivsregenerering øges med 33%, når du sidder eller ligger|r" }
L.STAT_ATTACKER_LEVEL = { en = "Attacker Level", da = "Angriberens Niveau" }
L.STAT_CRIT_BONUS = { en = "Increased by |cFFFFFFFFAgility|r for Attacks\nIncreased by |cFFFFFFFFIntellect|r for Spells\n\n|cFFBCBCBCMelee critical strikes deal 100%% increased damage\n\nSpell and Healing critical strikes are 50%% more effective\n\nMost periodic effects can critically strike|r", da = "Øges af |cFFFFFFFFAdræthed|r for angreb\nØges af |cFFFFFFFFIntelligens|r for trolddom\n\n|cFFBCBCBCKritiske slag i nærkamp giver 100%% mere skade\n\nKritisk trolddom og helbredelse er 50%% mere effektiv\n\nDe fleste periodiske effekter kan ramme kritisk|r" }
L.STAT_CRIT_MELEE = { en = "Increases |cFFFFFFFFMelee|r critical chance by %.2f%%", da = "Øger chancen for kritisk slag i |cFFFFFFFFnærkamp|r med %.2f%%" }
L.STAT_CRIT_RANGED = { en = "Increases |cFFFFFFFFRanged|r critical chance by %.2f%%", da = "Øger chancen for kritisk slag med |cFFFFFFFFskydevåben|r med %.2f%%" }
L.STAT_CRIT_SPELL = { en = "Increases |cFFFFFFFFSpell|r critical chance by %.2f%%", da = "Øger chancen for kritisk |cFFFFFFFFtrolddom|r med %.2f%%" }
L.MELEE = { en = "Melee", da = "Nærkamp" }
L.RANGED = { en = "Ranged", da = "Skydevåben" }
L.PET = { en = "Pet", da = "Kæledyr" }
L.RESISTANCE_TYPE2 = { en = "fire", da = "ild" }
L.RESISTANCE_TYPE3 = { en = "nature", da = "natur" }
L.RESISTANCE_TYPE4 = { en = "frost", da = "frost" }
L.RESISTANCE_TYPE5 = { en = "shadow", da = "skygge" }
L.RESISTANCE_TYPE6 = { en = "arcane", da = "arkan" }
L.ATTACK_SPEED_SECONDS = { en = "Attack Speed (seconds)", da = "Angrebstempo (sekunder)" }

-- Unit tooltips
L.TOOLTIP_UNIT_LEVEL = { en = "Level %s", da = "Niveau %s" }
L.TOOLTIP_UNIT_LEVEL_TYPE = { en = "Level %s (%s)", da = "Niveau %s (%s)" }
L.TOOLTIP_UNIT_LEVEL_RACE = { en = "Level %s %s", da = "Niveau %s %s" }
L.TOOLTIP_UNIT_LEVEL_RACE_TYPE = { en = "Level %s %s (%s)", da = "Niveau %s %s (%s)" }
L.UNIT_LEVEL_TEMPLATE = { en = "Level %d", da = "Niveau %d" }
L.UNIT_TYPE_LEVEL_TEMPLATE = { en = "Level %d %s", da = "Niveau %d %s" }
L.UNIT_PLUS_LEVEL_TEMPLATE = { en = "Level %d Elite", da = "Niveau %d Elite" }
L.UNIT_TYPE_PLUS_LEVEL_TEMPLATE = { en = "Level %d Elite %s", da = "Niveau %d Elite %s" }
L.UNIT_LETHAL_LEVEL_TEMPLATE = { en = "Level ??", da = "Niveau ??" }
L.UNIT_TYPE_LETHAL_LEVEL_TEMPLATE = { en = "Level ?? %s", da = "Niveau ?? %s" }
L.UNIT_LEVEL_DEAD_TEMPLATE = { en = "Level %d Corpse", da = "Niveau %d Lig" }
L.UNIT_LETHAL_LEVEL_DEAD_TEMPLATE = { en = "Level ?? Corpse", da = "Niveau ?? Lig" }
L.CORPSE_TOOLTIP = { en = "Corpse of %s", da = "%G lig" }
L.CORPSE = { en = "Corpse", da = "Lig" }
L.DEAD = { en = "Dead", da = "Død" }
L.ELITE = { en = "Elite", da = "Elite" }
L.PLAYER = { en = "Player", da = "Spiller" }
L.PVP_ENABLED = { en = "PvP", da = "PvP" }
L.UNITNAME_TITLE_PET = { en = "%s's Pet", da = "%G kæledyr" }
L.UNITNAME_TITLE_MINION = { en = "%s's Minion", da = "%G tjener" }
L.UNITNAME_TITLE_GUARDIAN = { en = "%s's Guardian", da = "%G vogter" }
L.UNITNAME_TITLE_CREATION = { en = "%s's Creation", da = "%G skabning" }
L.UNITNAME_TITLE_COMPANION = { en = "%s's Companion", da = "%G følgesvend" }
L.UNIT_SKINNABLE_LEATHER = { en = "Skinnable", da = "Kan flås" }
L.UNIT_SKINNABLE_HERB = { en = "Requires Herbalism", da = "Kræver Urtebrug" }
L.UNIT_SKINNABLE_ROCK = { en = "Requires Mining", da = "Kræver Minedrift" }
L.FACTION_ALLIANCE = { en = "Alliance", da = "Alliancen" }
L.FACTION_HORDE = { en = "Horde", da = "Horden" }

-- Race, class and creature type names inside unit tooltip lines (client data, not GlobalStrings)
ns.UNIT_WORDS = {
  Human = "Menneske", Dwarf = "Dværg", ["Night Elf"] = "Natelver", Gnome = "Gnom",
  Orc = "Ork", Undead = "Udød", Tauren = "Tauren", Troll = "Trold",
  Skyborne = "Himmelbåren", ["High Order Skyborne"] = "Himmelbåren af Den Høje Orden", ["Windshaper Skyborne"] = "Vindformer-Himmelbåren",
  Warrior = "Kriger", Paladin = "Paladin", Hunter = "Jæger", Rogue = "Skurk", Priest = "Præst",
  Shaman = "Shaman", Mage = "Magiker", Warlock = "Heksemester", Druid = "Druide",
  Beast = "Bæst", Humanoid = "Menneskelignende", Demon = "Dæmon", Elemental = "Elementar", Dragonkin = "Drageæt",
  Giant = "Kæmpe", Mechanical = "Mekanisk", Critter = "Smådyr", Totem = "Totem", ["Not specified"] = "Ukendt",
  ["Non-combat Pet"] = "Fredeligt Kæledyr", ["Wild Pet"] = "Vildt Kæledyr",
}

-- NPC titles shown as "<Title>" in unit tooltips (client data, not GlobalStrings). shortcut: the common titles only; add titles as they are reported.
ns.NPC_TITLES = {
  ["Banker"] = "Bankmand", ["Innkeeper"] = "Kroejer", ["Auctioneer"] = "Auktionarius", ["Guild Master"] = "Laugsmester",
  ["Tabard Vendor"] = "Våbenkjortelsælger", ["Battlemaster"] = "Kampmester", ["Weapon Master"] = "Våbenmester",
  ["Flight Master"] = "Flyvemester", ["Gryphon Master"] = "Grifmester", ["Hippogryph Master"] = "Hippogrifmester",
  ["Wind Rider Master"] = "Vindridermester", ["Bat Handler"] = "Flagermusefører", ["Stable Master"] = "Staldmester",
  ["Warrior Trainer"] = "Krigertræner", ["Paladin Trainer"] = "Paladintræner", ["Hunter Trainer"] = "Jægertræner",
  ["Rogue Trainer"] = "Skurketræner", ["Priest Trainer"] = "Præstetræner", ["Shaman Trainer"] = "Shamantræner",
  ["Mage Trainer"] = "Magikertræner", ["Warlock Trainer"] = "Heksemestertræner", ["Druid Trainer"] = "Druidetræner",
  ["Pet Trainer"] = "Kæledyrstræner", ["Demon Trainer"] = "Dæmontræner", ["Riding Trainer"] = "Ridetræner",
  ["Alchemy Trainer"] = "Alkemitræner", ["Blacksmithing Trainer"] = "Smedetræner", ["Cooking Trainer"] = "Madlavningstræner",
  ["Enchanting Trainer"] = "Fortryllelsestræner", ["Engineering Trainer"] = "Ingeniørtræner",
  ["First Aid Trainer"] = "Førstehjælpstræner", ["Fishing Trainer"] = "Fisketræner", ["Herbalism Trainer"] = "Urtebrugstræner",
  ["Leatherworking Trainer"] = "Lædertræner", ["Mining Trainer"] = "Minetræner", ["Skinning Trainer"] = "Pelsfangsttræner",
  ["Tailoring Trainer"] = "Skræddertræner",
  ["General Goods"] = "Blandede Varer", ["Trade Goods"] = "Handelsvarer", ["Food & Drink"] = "Mad & Drikke",
  ["Bartender"] = "Bartender", ["Butcher"] = "Slagter", ["Baker"] = "Bager", ["Tailor"] = "Skrædder",
  ["Bowyer"] = "Buemager", ["Fletcher"] = "Pilemager", ["Gunsmith"] = "Geværsmed", ["Weaponsmith"] = "Våbensmed",
  ["Armorer"] = "Rustningsmager", ["Armorer & Shieldcrafter"] = "Rustnings- & Skjoldmager",
  ["Weapon Merchant"] = "Våbenkøbmand", ["Armor Merchant"] = "Rustningskøbmand", ["Shield Merchant"] = "Skjoldkøbmand",
  ["Cloth Armor Merchant"] = "Stofrustningskøbmand", ["Leather Armor Merchant"] = "Læderrustningskøbmand",
  ["Mail Armor Merchant"] = "Brynjekøbmand", ["Plate Armor Merchant"] = "Pladerustningskøbmand",
  ["Bag Vendor"] = "Taskesælger", ["Bread Vendor"] = "Brødsælger", ["Reagents"] = "Reagenser", ["Reagent Vendor"] = "Reagenssælger",
  ["Poison Supplies"] = "Giftforsyninger", ["Alchemy Supplies"] = "Alkemiforsyninger",
  ["Blacksmithing Supplies"] = "Smedeforsyninger", ["Cooking Supplies"] = "Madlavningsforsyninger",
  ["Enchanting Supplies"] = "Fortryllelsesforsyninger", ["Engineering Supplies"] = "Ingeniørforsyninger",
  ["Fishing Supplies"] = "Fiskeriforsyninger", ["Leatherworking Supplies"] = "Læderforsyninger",
  ["Tailoring Supplies"] = "Skrædderforsyninger", ["Fishing Supplier"] = "Fiskegrejshandler",
}

-- Micro menu button tooltips
L.CHARACTER_BUTTON = { en = "Character Info", da = "Karakteroplysninger" }
L.PROFESSIONS_BUTTON = { en = "Professions", da = "Håndværk" }
L.SPELLBOOK_BUTTON = { en = "Spellbook", da = "Trolddomsbog" }
L.SPELLBOOK_ABILITIES_BUTTON = { en = "Spellbook & Professions", da = "Trolddomsbog & Håndværk" }
L.PLAYERSPELLS_BUTTON = { en = "Talents", da = "Talenter" }
L.TALENTS_BUTTON = { en = "Specialization & Talents", da = "Specialisering & Talenter" }
L.ACHIEVEMENT_BUTTON = { en = "Achievements", da = "Bedrifter" }
L.QUESTLOG_BUTTON = { en = "Quest Log", da = "Hvervbog" }
L.GUILD = { en = "Guild", da = "Laug" }
L.GUILD_AND_COMMUNITIES = { en = "Guild & Communities", da = "Laug & Fællesskaber" }
L.LOOKINGFORGUILD = { en = "Guild Finder", da = "Laugssøgning" }
L.DUNGEONS_BUTTON = { en = "Group Finder", da = "Gruppesøgning" }
L.COLLECTIONS = { en = "Account Collections", da = "Kontosamlinger" }
L.ENCOUNTER_JOURNAL = { en = "Dungeon Journal", da = "Fangehulsdagbog" }
L.ADVENTURE_JOURNAL = { en = "Adventure Guide", da = "Eventyrguide" }
L.LEGACY_BUTTON = { en = "Legacy", da = "Arv" }
L.SOCIAL_BUTTON = { en = "Social", da = "Venner" }
L.WORLDMAP_BUTTON = { en = "World Map", da = "Verdenskort" }
L.HELP_BUTTON = { en = "Customer Support", da = "Kundeservice" }
L.FEATURE_BECOMES_AVAILABLE_AT_LEVEL = { en = "This feature becomes available at level %d.", da = "Denne funktion bliver tilgængelig på niveau %d." }

-- Item tooltips
L.INVTYPE_HEAD = { en = "Head", da = "Hoved" }
L.INVTYPE_NECK = { en = "Neck", da = "Hals" }
L.INVTYPE_SHOULDER = { en = "Shoulder", da = "Skulder" }
L.INVTYPE_BODY = { en = "Shirt", da = "Skjorte" }
L.INVTYPE_CHEST = { en = "Chest", da = "Bryst" }
L.INVTYPE_ROBE = { en = "Chest", da = "Bryst" }
L.INVTYPE_WAIST = { en = "Waist", da = "Talje" }
L.INVTYPE_LEGS = { en = "Legs", da = "Ben" }
L.INVTYPE_FEET = { en = "Feet", da = "Fødder" }
L.INVTYPE_WRIST = { en = "Wrist", da = "Håndled" }
L.INVTYPE_HAND = { en = "Hands", da = "Hænder" }
L.INVTYPE_FINGER = { en = "Finger", da = "Finger" }
L.INVTYPE_TRINKET = { en = "Trinket", da = "Talisman" }
L.INVTYPE_CLOAK = { en = "Back", da = "Ryg" }
L.INVTYPE_WEAPON = { en = "One-Hand", da = "Enhånds" }
L.INVTYPE_SHIELD = { en = "Off Hand", da = "Anden Hånd" }
L.INVTYPE_2HWEAPON = { en = "Two-Hand", da = "Tohånds" }
L.INVTYPE_HOLDABLE = { en = "Held In Off-hand", da = "Holdes i Anden Hånd" }
L.INVTYPE_RANGEDRIGHT = { en = "Ranged", da = "Skydevåben" }
L.INVTYPE_THROWN = { en = "Thrown", da = "Kastevåben" }
L.INVTYPE_RELIC = { en = "Relic", da = "Relikvie" }
L.INVTYPE_TABARD = { en = "Tabard", da = "Våbenkjortel" }
L.INVTYPE_BAG = { en = "Bag", da = "Taske" }
L.INVTYPE_QUIVER = { en = "Quiver", da = "Kogger" }
L.INVTYPE_AMMO = { en = "Ammo", da = "Ammunition" }
L.ITEM_BIND_ON_EQUIP = { en = "Binds when equipped", da = "Bindes, når den tages på" }
L.ITEM_BIND_ON_USE = { en = "Binds when used", da = "Bindes, når den bruges" }
L.ITEM_BIND_ON_PICKUP = { en = "Binds when picked up", da = "Bindes, når den samles op" }
L.ITEM_BIND_QUEST = { en = "Quest Item", da = "Hvervgenstand" }
L.ITEM_SOULBOUND = { en = "Soulbound", da = "Sjælebundet" }
L.ITEM_ACCOUNTBOUND = { en = "Account bound", da = "Kontobundet" }
L.ITEM_BIND_TO_ACCOUNT = { en = "Binds to Account", da = "Bindes til Kontoen" }
L.ITEM_UNIQUE = { en = "Unique", da = "Unik" }
L.ITEM_UNIQUE_MULTIPLE = { en = "Unique (%d)", da = "Unik (%d)" }
L.ITEM_UNIQUE_EQUIPPABLE = { en = "Unique-Equipped", da = "Unik-Påtaget" }
L.ITEM_CONJURED = { en = "Conjured Item", da = "Fremmanet Genstand" }
L.ITEM_STARTS_QUEST = { en = "This Item Begins a Quest", da = "Denne Genstand Begynder et Hverv" }
L.ITEM_READABLE = { en = "<Right Click to Read>", da = "<Højreklik for at Læse>" }
L.ITEM_OPENABLE = { en = "<Right Click to Open>", da = "<Højreklik for at Åbne>" }
L.ITEM_UNSELLABLE = { en = "No sell price", da = "Kan ikke sælges" }
L.ITEM_CREATED_BY = { en = "|cff00ff00<Made by %s>|r", da = "|cff00ff00<Lavet af %s>|r" }
L.ITEM_WRAPPED_BY = { en = "|cff00ff00<Gift from %s>|r", da = "|cff00ff00<Gave fra %s>|r" }
L.ITEM_MIN_LEVEL = { en = "Requires Level %d", da = "Kræver Niveau %d" }
L.ITEM_LEVEL = { en = "Item Level %d", da = "Genstandsniveau %d" }
L.ITEM_LEVEL_RANGE = { en = "Requires level %d to %d", da = "Kræver niveau %d til %d" }
L.ITEM_REQ_SKILL = { en = "Requires %s", da = "Kræver %s" }
L.ITEM_REQ_REPUTATION = { en = "Requires %s - %s", da = "Kræver %s - %s" }
L.ITEM_CLASSES_ALLOWED = { en = "Classes: %s", da = "Klasser: %s" }
L.ITEM_RACES_ALLOWED = { en = "Races: %s", da = "Racer: %s" }
L.ITEM_MOD_STRENGTH = { en = "%c%s Strength", da = "%c%s Styrke" }
L.ITEM_MOD_AGILITY = { en = "%c%s Agility", da = "%c%s Adræthed" }
L.ITEM_MOD_STAMINA = { en = "%c%s Stamina", da = "%c%s Udholdenhed" }
L.ITEM_MOD_INTELLECT = { en = "%c%s Intellect", da = "%c%s Intelligens" }
L.ITEM_MOD_SPIRIT = { en = "%c%s Spirit", da = "%c%s Ånd" }
L.ITEM_RESIST_SINGLE = { en = "%c%d %s Resistance", da = "%c%d %smodstand" }
L.ITEM_RESIST_ALL = { en = "%c%d to All Resistances", da = "%c%d til Alle Modstande" }
L.ARMOR_TEMPLATE = { en = "%s Armor", da = "%s Rustning" }
L.SHIELD_BLOCK_TEMPLATE = { en = "%s Block", da = "%s Blokering" }
L.DAMAGE_TEMPLATE = { en = "%s - %s Damage", da = "%s - %s Skade" }
L.DAMAGE_TEMPLATE_WITH_SCHOOL = { en = "%s - %s %s Damage", da = "%s - %s %sskade" }
L.SINGLE_DAMAGE_TEMPLATE = { en = "%s Damage", da = "%s Skade" }
L.SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL = { en = "%s %s Damage", da = "%s %sskade" }
L.PLUS_DAMAGE_TEMPLATE = { en = "+ %s - %s Damage", da = "+ %s - %s Skade" }
L.PLUS_DAMAGE_TEMPLATE_WITH_SCHOOL = { en = "+%s - %s %s Damage", da = "+%s - %s %sskade" }
L.DPS_TEMPLATE = { en = "(%s damage per second)", da = "(%s skade pr. sekund)" }
L.DURABILITY_TEMPLATE = { en = "Durability %d / %d", da = "Holdbarhed %d / %d" }
L.ITEM_DURATION_MIN = { en = "Duration: %d min", da = "Varighed: %d min" }
L.ITEM_DURATION_SEC = { en = "Duration: %d sec", da = "Varighed: %d sek" }
L.ITEM_COOLDOWN_TIME = { en = "Cooldown remaining: %s", da = "Nedkøling tilbage: %s" }
L.ITEM_COOLDOWN_TIME_MIN = { en = "Cooldown remaining: %d min", da = "Nedkøling tilbage: %d min" }
L.ITEM_COOLDOWN_TIME_SEC = { en = "Cooldown remaining: %d sec", da = "Nedkøling tilbage: %d sek" }
L.ITEM_SPELL_CHARGES_NONE = { en = "No charges", da = "Ingen anvendelser" }
L.ITEM_SET_BONUS = { en = "Set: %s", da = "Sæt: %s" }
L.ITEM_SET_BONUS_GRAY = { en = "(%d) Set: %s", da = "(%d) Sæt: %s" }
L.ITEM_PROPOSED_ENCHANT = { en = "Will receive %s.", da = "Vil modtage %s." }
L.ITEM_ENCHANT_DISCLAIMER = { en = "Item will not be traded!", da = "Genstanden bliver ikke byttet!" }
L.CONTAINER_SLOTS = { en = "%d Slot %s", da = "%d Pladsers %s" }
L.CURRENTLY_EQUIPPED = { en = "Currently Equipped", da = "Påtaget Nu" }
L.EQUIPPED = { en = "Equipped", da = "Påtaget" }
L.IF_EQUIPPED_TOGETHER = { en = "Equipped With", da = "Påtaget Sammen Med" }
L.DAMAGE_SCHOOL2 = { en = "Holy", da = "Hellig" }
L.RESISTANCE_TYPE1 = { en = "holy", da = "hellig" }
L.ITEM_SPELL_TRIGGER_ONEQUIP = { en = "Equip:", da = "Påtaget:" }
L.ITEM_SPELL_TRIGGER_ONUSE = { en = "Use:", da = "Brug:" }
L.ITEM_SPELL_TRIGGER_ONPROC = { en = "Chance on hit:", da = "Chance ved træf:" }
L.SPEED = { en = "Speed", da = "Hastighed" }

-- Item subclass names on the right of an item tooltip (client data, not GlobalStrings)
ns.ITEM_WORDS = {
  Cloth = "Stof", Leather = "Læder", Mail = "Brynje", Plate = "Plade", Shield = "Skjold",
  Axe = "Økse", Sword = "Sværd", Mace = "Kølle", Dagger = "Dolk", Staff = "Stav", Polearm = "Stagevåben",
  ["Fist Weapon"] = "Knytnævevåben", Bow = "Bue", Gun = "Gevær", Crossbow = "Armbrøst", Wand = "Tryllestav",
  Thrown = "Kastevåben", ["Fishing Pole"] = "Fiskestang", Miscellaneous = "Diverse", Idol = "Idol", Libram = "Libram",
  Totem = "Totem", Arrow = "Pil", Bullet = "Kugle", Cosmetic = "Kosmetisk", Exotic = "Eksotisk", Spear = "Spyd",
  Warglaives = "Krigsglaiver",
}

-- Spell tooltips
L.RANK = { en = "Rank", da = "Rang" }
L.TOOLTIP_TALENT_RANK = { en = "Rank %d/%d", da = "Rang %d/%d" }
L.SPELL_CAST_TIME_SEC = { en = "%.2g sec cast", da = "%.2g sek kastetid" }
L.SPELL_CAST_TIME_MIN = { en = "%.2g min cast", da = "%.2g min kastetid" }
L.SPELL_CAST_TIME_INSTANT = { en = "Instant", da = "Øjeblikkelig" }
L.SPELL_CAST_TIME_INSTANT_NO_MANA = { en = "Instant", da = "Øjeblikkelig" }
L.SPELL_CAST_CHANNELED = { en = "Channeled", da = "Kanaliseret" }
L.SPELL_RANGE = { en = "%s yd range", da = "%s m rækkevidde" }
L.SPELL_RANGE_UNLIMITED = { en = "Unlimited range", da = "Ubegrænset rækkevidde" }
L.SPELL_RANGE_AREA = { en = "Area around caster", da = "Området omkring besværgeren" }
L.MELEE_RANGE = { en = "Melee Range", da = "Nærkampsrækkevidde" }
L.SPELL_RECAST_TIME_SEC = { en = "%.2g sec cooldown", da = "%.2g sek nedkøling" }
L.SPELL_RECAST_TIME_MIN = { en = "%.2g min cooldown", da = "%.2g min nedkøling" }
L.SPELL_RECAST_TIME_HOURS = { en = "%.2g hour cooldown", da = "%.2g timers nedkøling" }
L.SPELL_RECAST_TIME_INSTANT = { en = "Instant cooldown", da = "Øjeblikkelig nedkøling" }
L.MANA_COST_PER_TIME = { en = "%s Mana, plus %s per sec", da = "%s Mana, plus %s pr. sek" }
L.MANA_COST_PER_TIME_NO_BASE = { en = "%s Mana per sec", da = "%s Mana pr. sek" }
L.SPELL_PASSIVE = { en = "Passive", da = "Passiv" }
L.SPELL_PASSIVE_EFFECT = { en = "Passive", da = "Passiv" }
L.SPELL_REQUIRED_FORM = { en = "Requires %s", da = "Kræver %s" }
L.RAGE_COST = { en = "%s Rage", da = "%s Raseri" }
L.ENERGY_COST = { en = "%s Energy", da = "%s Energi" }
L.FOCUS_COST = { en = "%s Focus", da = "%s Fokus" }
L.HEALTH_COST = { en = "%s Health", da = "%s Liv" }
L.RAGE_COST_PER_TIME = { en = "%s Rage, plus %s per sec", da = "%s Raseri, plus %s pr. sek" }
L.ENERGY_COST_PER_TIME = { en = "%s Energy, plus %s per sec", da = "%s Energi, plus %s pr. sek" }
L.FOCUS_COST_PER_TIME = { en = "%s Focus, plus %s per sec", da = "%s Fokus, plus %s pr. sek" }
L.HEALTH_COST_PER_TIME = { en = "%s Health, plus %s per sec", da = "%s Liv, plus %s pr. sek" }
L.RAGE_COST_PER_TIME_NO_BASE = { en = "%s Rage per sec", da = "%s Raseri pr. sek" }
L.ENERGY_COST_PER_TIME_NO_BASE = { en = "%s Energy per sec", da = "%s Energi pr. sek" }
L.FOCUS_COST_PER_TIME_NO_BASE = { en = "%d Focus per sec", da = "%d Fokus pr. sek" }
L.HEALTH_COST_PER_TIME_NO_BASE = { en = "%s Health per sec", da = "%s Liv pr. sek" }
L.SPELL_ON_NEXT_SWING = { en = "Next melee", da = "Næste nærkampsslag" }
L.SPELL_REAGENTS = { en = "Reagents: |n", da = "Reagenser: |n" }
L.SPELL_TOTEMS = { en = "Tools: ", da = "Værktøj: " }

-- Item stat lines after "Equip:"
L.ITEM_MOD_MANA = { en = "%c%s Mana", da = "%c%s Mana" }
L.ITEM_MOD_HEALTH = { en = "%c%s Health", da = "%c%s Liv" }
L.ITEM_MOD_DEFENSE_SKILL_RATING = { en = "Increases defense skill by %s.", da = "Øger forsvarsfærdighed med %s." }
L.ITEM_MOD_DODGE_RATING = { en = "Increases your dodge by %s.", da = "Øger din undvigelse med %s." }
L.ITEM_MOD_PARRY_RATING = { en = "Increases your parry by %s.", da = "Øger din parering med %s." }
L.ITEM_MOD_BLOCK_RATING = { en = "Increases your shield block by %s.", da = "Øger din skjoldblokering med %s." }
L.ITEM_MOD_HIT_MELEE_RATING = { en = "Improves melee hit by %s.", da = "Øger træfsikkerhed i nærkamp med %s." }
L.ITEM_MOD_HIT_RANGED_RATING = { en = "Improves ranged hit by %s.", da = "Øger træfsikkerhed med skydevåben med %s." }
L.ITEM_MOD_HIT_SPELL_RATING = { en = "Improves spell hit by %s.", da = "Øger træfsikkerhed med trolddomme med %s." }
L.ITEM_MOD_CRIT_MELEE_RATING = { en = "Improves melee critical strike by %s.", da = "Øger kritisk slag i nærkamp med %s." }
L.ITEM_MOD_CRIT_RANGED_RATING = { en = "Improves ranged critical strike by %s.", da = "Øger kritisk slag med skydevåben med %s." }
L.ITEM_MOD_CRIT_SPELL_RATING = { en = "Improves spell critical strike by %s.", da = "Øger kritisk slag med trolddomme med %s." }
L.ITEM_MOD_HIT_RATING = { en = "Increases your hit by %s.", da = "Øger din træfsikkerhed med %s." }
L.ITEM_MOD_CRIT_RATING = { en = "Increases your critical strike by %s.", da = "Øger dit kritiske slag med %s." }
L.ITEM_MOD_HASTE_RATING = { en = "Increases your haste by %s.", da = "Øger din hast med %s." }
L.ITEM_MOD_EXPERTISE_RATING = { en = "Increases your expertise by %s.", da = "Øger din våbenekspertise med %s." }
L.ITEM_MOD_SPELL_HEALING_DONE = { en = "Increases healing done by magical spells and effects by up to %s.", da = "Øger helbredelse fra trolddomme og magiske effekter med op til %s." }
L.ITEM_MOD_SPELL_DAMAGE_DONE = { en = "Increases damage done by magical spells and effects by up to %s.", da = "Øger skade fra trolddomme og magiske effekter med op til %s." }
L.ITEM_MOD_ATTACK_POWER = { en = "Increases attack power by %s.", da = "Øger angrebskraft med %s." }
L.ITEM_MOD_RANGED_ATTACK_POWER = { en = "Increases ranged attack power by %s.", da = "Øger skydekraft med %s." }
L.ITEM_MOD_MANA_REGENERATION = { en = "Restores %s mana per 5 sec.", da = "Gendanner %s mana pr. 5 sek." }
L.ITEM_MOD_FERAL_ATTACK_POWER = { en = "Increases attack power by %s in Cat, Bear, Dire Bear, and Moonkin forms only.", da = "Øger angrebskraft med %s, kun i Katte-, Bjørne-, Urbjørne- og Månevæsenham." }
L.ITEM_MOD_ARMOR_PENETRATION_RATING = { en = "Increases your armor piercing by %s.", da = "Øger din pansergennemboring med %s." }
L.ITEM_MOD_SPELL_POWER = { en = "Increases spell power by %s.", da = "Øger trolddomskraft med %s." }
L.ITEM_MOD_HEALTH_REGENERATION = { en = "Restores %s health per 5 sec.", da = "Gendanner %s liv pr. 5 sek." }
L.ITEM_MOD_HEALTH_REGEN = { en = "Restores %s health per 5 sec.", da = "Gendanner %s liv pr. 5 sek." }
L.ITEM_MOD_SPELL_PENETRATION = { en = "Increases spell piercing by %s.", da = "Øger magigennemboring med %s." }
L.ITEM_MOD_BLOCK_VALUE = { en = "Increases the block value of your shield by %s.", da = "Øger dit skjolds blokeringsværdi med %s." }
L.ITEM_MOD_EXTRA_ARMOR = { en = "Increases your armor by %s.", da = "Øger din rustning med %s." }
L.ITEM_MOD_PHYSICAL_DAMAGE_DONE = { en = "Increases physical damage done by up to %s.", da = "Øger fysisk skade med op til %s." }
L.ITEM_MOD_HOLY_DAMAGE_DONE = { en = "Increases holy damage done by up to %s.", da = "Øger hellig skade med op til %s." }
L.ITEM_MOD_FIRE_DAMAGE_DONE = { en = "Increases fire damage done by up to %s.", da = "Øger ildskade med op til %s." }
L.ITEM_MOD_NATURE_DAMAGE_DONE = { en = "Increases nature damage done by up to %s.", da = "Øger naturskade med op til %s." }
L.ITEM_MOD_FROST_DAMAGE_DONE = { en = "Increases frost damage done by up to %s.", da = "Øger frostskade med op til %s." }
L.ITEM_MOD_SHADOW_DAMAGE_DONE = { en = "Increases shadow damage done by up to %s.", da = "Øger skyggeskade med op til %s." }
L.ITEM_MOD_ARCANE_DAMAGE_DONE = { en = "Increases arcane damage done by up to %s.", da = "Øger arkanskade med op til %s." }

-- Talent window
L.TALENT_BUTTON_TOOLTIP_RANK_FORMAT = { en = "Rank %s/%s", da = "Rang %s/%s" }
L.TALENT_BUTTON_TOOLTIP_RANK_NO_MAX_FORMAT = { en = "Rank %s", da = "Rang %s" }
L.TALENT_BUTTON_TOOLTIP_NEXT_RANK = { en = "Next Rank:", da = "Næste Rang:" }
L.TALENT_BUTTON_TOOLTIP_PURCHASE_INSTRUCTIONS = { en = "Click to learn", da = "Klik for at lære" }
L.GENERIC_TRAIT_FRAME_EDGE_REQUIREMENTS_BUTTON_TOOLTIP = { en = "Requires all preceding talents", da = "Kræver alle foregående talenter" }
L.TALENT_BUTTON_TOOLTIP_REFUND_INSTRUCTIONS = { en = "Right click to unlearn", da = "Højreklik for at aflære" }
L.TALENT_BUTTON_TOOLTIP_SELECTION_INSTRUCTIONS = { en = "Click to learn", da = "Klik for at lære" }
L.TALENT_BUTTON_TOOLTIP_SELECTION_CURRENT_INSTRUCTIONS = { en = "This is already learned", da = "Denne er allerede lært" }
L.TALENT_BUTTON_TOOLTIP_SELECTION_COST_ERROR = { en = "You can't afford this choice", da = "Du har ikke råd til dette valg" }
L.TALENT_BUTTON_TOOLTIP_SELECTION_CHOICE_ERROR = { en = "Select another choice", da = "Vælg et andet valg" }
L.TALENT_BUTTON_TOOLTIP_SELECTION_ERROR = { en = "This node isn't active", da = "Dette punkt er ikke aktivt" }
L.TALENT_BUTTON_TOOLTIP_SELECT_TITLE = { en = "Talent Slot", da = "Talentplads" }
L.TALENT_BUTTON_TOOLTIP_REPLACED_BY_FORMAT = { en = "Replaced by %s", da = "Erstattes af %s" }
L.TALENT_BUTTON_TOOLTIP_SELECT_INSTRUCTIONS = { en = "Choose one option", da = "Vælg én mulighed" }
L.TALENT_BUTTON_TOOLTIP_SELECT_CHANGE_INSTRUCTIONS = { en = "Right click to unlearn", da = "Højreklik for at aflære" }
L.TALENT_BUTTON_TOOLTIP_NOT_ON_ACTION_BAR = { en = "You haven't added this to your action bars", da = "Du har ikke lagt denne på dine handlingsbjælker" }
L.TALENT_BUTTON_TOOLTIP_COST_FORMAT = { en = "Cost: %s", da = "Pris: %s" }
L.UNSPENT_POINTS = { en = "Unspent Talents", da = "Ubrugte Talentpoint" }
L.TALENT_SPEC_ACTIVE = { en = "Active", da = "Aktiv" }
L.TALENT_SPEC_ACTIVATE = { en = "Activate", da = "Aktivér" }
L.TALENT_FRAME_APPLY_BUTTON_TEXT = { en = "Apply Changes", da = "Gem Ændringer" }
L.DUAL_SPEC_PRIMARY = { en = "Primary", da = "Primær" }
L.DUAL_SPEC_SECONDARY = { en = "Secondary", da = "Sekundær" }
L.TALENTS = { en = "Talents", da = "Talenter" }
L.SPELLBOOK = { en = "Spellbook", da = "Trolddomsbog" }
L.SPECIALIZATION = { en = "Specialization", da = "Specialisering" }
L.TALENT_FRAME_DISCARD_CHANGES_BUTTON_TOOLTIP = { en = "Undo Pending Changes", da = "Fortryd Ventende Ændringer" }
L.TALENT_FRAME_RESET_BUTTON_TOOLTIP = { en = "Reset All Talents", da = "Nulstil Alle Talenter" }
L.TALENT_SPEC_LOCKED = { en = "Unlock at your class trainer", da = "Låses op hos din klassetræner" }

-- Talent tree names (client data)
ns.SPELL_SUBTEXTS = { Magic = "Magi", Curse = "Forbandelse", Disease = "Sygdom", Poison = "Gift", Shapeshift = "Hamskifte", Summon = "Tilkaldelse", Racial = "Raceevne", ["Racial Passive"] = "Passiv Raceevne" }

ns.TREE_NAMES = {
  Arcane = "Arkan", Fire = "Ild", Frost = "Frost",
  Balance = "Balance", Feral = "Vildskab", ["Feral Combat"] = "Vildskab", Restoration = "Genopretning",
  Arms = "Våben", Fury = "Raseri", Protection = "Beskyttelse",
  Assassination = "Snigmord", Combat = "Kamp", Subtlety = "Finesse",
  ["Beast Mastery"] = "Bæstebeherskelse", Marksmanship = "Skyttekunst", Survival = "Overlevelse",
  Discipline = "Disciplin", Holy = "Hellig", Shadow = "Skygge", ["Shadow Magic"] = "Skyggemagi",
  Retribution = "Gengældelse",
  Affliction = "Plage", Demonology = "Dæmonologi", Destruction = "Ødelæggelse",
  Elemental = "Elementar", ["Elemental Combat"] = "Elementarkamp", Enhancement = "Forstærkning",
}

-- Item stat lines written whole by the client (TOOLTIP_ITEM_STAT_*)
L.TOOLTIP_ITEM_STAT_SPELL_HEALING_INCREASE = { en = "Equip: Increases healing done by magical spells and effects by up to %1$d.", da = "Påtaget: Øger helbredelse fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_SPELL_POWER_INCREASE = { en = "Equip: Increases damage and healing done by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade og helbredelse fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_SPELL_DAMAGE_INCREASE = { en = "Equip: Increases damage done by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_WEAPON_DAMAGE_INCREASE = { en = "Equip: +%1$d Weapon Damage.", da = "Påtaget: +%1$d Våbenskade." }
L.TOOLTIP_ITEM_STAT_HIT_PERCENT_INCREASE = { en = "Equip: Improves your chance to hit by %1$.1f%%.", da = "Påtaget: Øger din træfsikkerhed med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_CRIT_PERCENT_INCREASE = { en = "Equip: Improves your chance to get a critical strike by %1$.1f%%.", da = "Påtaget: Øger din chance for kritisk slag med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_MANA_REGEN_INCREASE = { en = "Equip: Restores %1$d Mana per 5 sec.", da = "Påtaget: Gendanner %1$d Mana pr. 5 sek." }
L.TOOLTIP_ITEM_STAT_HEALTH_REGEN_INCREASE = { en = "Equip: Restores %1$d Health per 5 sec.", da = "Påtaget: Gendanner %1$d Liv pr. 5 sek." }
L.TOOLTIP_ITEM_STAT_DEFENSE_INCREASE = { en = "Equip: Increased Defense +%1$d.", da = "Påtaget: Øget Forsvar +%1$d." }
L.TOOLTIP_ITEM_STAT_BLOCK_VALUE_INCREASE = { en = "Equip: Increases the Block Value of your shield by %1$d.", da = "Påtaget: Øger dit skjolds Blokeringsværdi med %1$d." }
L.TOOLTIP_ITEM_STAT_BLOCK_CHANCE_INCREASE = { en = "Equip: Increases your chance to Block attacks with a shield by %1$.1f%%.", da = "Påtaget: Øger din chance for at Blokere angreb med et skjold med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_SPELL_PENETRATION_INCREASE = { en = "Equip: Your spells pierce %1$d Magical Resistance.", da = "Påtaget: Dine trolddomme gennemborer %1$d Magisk Modstand." }
L.TOOLTIP_ITEM_STAT_ARMOR_PENETRATION_INCREASE = { en = "Equip: Your attacks pierce up to %1$d Armor.", da = "Påtaget: Dine angreb gennemborer op til %1$d Rustning." }
L.TOOLTIP_ITEM_STAT_ATTACK_POWER_INCREASE = { en = "Equip: +%1$d Attack Power.", da = "Påtaget: +%1$d Angrebskraft." }
L.TOOLTIP_ITEM_STAT_RANGED_ATTACK_POWER_INCREASE = { en = "Equip: +%1$d Ranged Attack Power.", da = "Påtaget: +%1$d Skydekraft." }
L.TOOLTIP_ITEM_STAT_EXPERTISE_PCT_INCREASE = { en = "Equip: Reduces chance to be Dodged or Parried by %1$.1f%%.", da = "Påtaget: Sænker chancen for at blive Undveget eller Pareret med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_HASTE_PCT_INCREASE = { en = "Equip: Increases your attack speed and casting speed by %1$.1f%%.", da = "Påtaget: Øger din angrebs- og kastehastighed med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_ARMOR_INCREASE = { en = "+%1$d Armor", da = "+%1$d Rustning" }
L.TOOLTIP_ITEM_STAT_DODGE_PCT_INCREASE = { en = "Equip: Increases your chance to Dodge an attack by %1$.1f%%.", da = "Påtaget: Øger din chance for at Undvige et angreb med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_PARRY_PCT_INCREASE = { en = "Equip: Increases your chance to Parry an attack by %1$.1f%%.", da = "Påtaget: Øger din chance for at Parere et angreb med %1$.1f%%." }
L.TOOLTIP_ITEM_STAT_SPELL_RESISTANCE_ALL_SCHOOLS_INCREASE = { en = "+%1$d to All Resistances", da = "+%1$d til Alle Modstande" }
L.TOOLTIP_ITEM_STAT_SPELL_HEALING_INCREASE_DAMAGE_INCREASE = { en = "Equip: Increases healing done by up to %1$d and damage done by up to %2$d for all magical spells and effects.", da = "Påtaget: Øger helbredelse med op til %1$d og skade med op til %2$d for alle trolddomme og magiske effekter." }
L.TOOLTIP_ITEM_STAT_HOLY_DAMAGE_INCREASE = { en = "Equip: Increases damage done by Holy spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra hellige trolddomme og effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_FIRE_DAMAGE_INCREASE = { en = "Equip: Increases damage done by Fire spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra Ildtrolddomme og -effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_FIRE_PENETRATION_INCREASE = { en = "Equip: Your spells pierce %1$d Fire Resistance.", da = "Påtaget: Dine trolddomme gennemborer %1$d Ildmodstand." }
L.TOOLTIP_ITEM_STAT_NATURE_DAMAGE_INCREASE = { en = "Equip: Increases damage done by Nature spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra Naturtrolddomme og -effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_NATURE_PENETRATION_INCREASE = { en = "Equip: Your spells pierce %1$d Nature Resistance.", da = "Påtaget: Dine trolddomme gennemborer %1$d Naturmodstand." }
L.TOOLTIP_ITEM_STAT_FROST_DAMAGE_INCREASE = { en = "Equip: Increases damage done by Frost spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra Frosttrolddomme og -effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_FROST_PENETRATION_INCREASE = { en = "Equip: Your spells pierce %1$d Frost Resistance.", da = "Påtaget: Dine trolddomme gennemborer %1$d Frostmodstand." }
L.TOOLTIP_ITEM_STAT_ARCANE_DAMAGE_INCREASE = { en = "Equip: Increases damage done by Arcane spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra Arkantrolddomme og -effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_ARCANE_PENETRATION_INCREASE = { en = "Equip: Your spells pierce %1$d Arcane Resistance.", da = "Påtaget: Dine trolddomme gennemborer %1$d Arkanmodstand." }
L.TOOLTIP_ITEM_STAT_SHADOW_DAMAGE_INCREASE = { en = "Equip: Increases damage done by Shadow spells and effects by up to %1$d.", da = "Påtaget: Øger skade fra Skyggetrolddomme og -effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_SHADOW_PENETRATION_INCREASE = { en = "Equip: Your spells pierce %1$d Shadow Resistance.", da = "Påtaget: Dine trolddomme gennemborer %1$d Skyggemodstand." }
L.TOOLTIP_ITEM_STAT_SKILL_SWORDS_INCREASE = { en = "Equip: Increased Swords +%1$d.", da = "Påtaget: Øget Sværd +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_MACES_INCREASE = { en = "Equip: Increased Maces +%1$d.", da = "Påtaget: Øget Køller +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_AXES_INCREASE = { en = "Equip: Increased Axes +%1$d.", da = "Påtaget: Øget Økser +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_FIST_WEAPONS_INCREASE = { en = "Equip: Increased Fist Weapons +%1$d.", da = "Påtaget: Øget Knytnævevåben +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_DAGGERS_INCREASE = { en = "Equip: Increased Daggers +%1$d.", da = "Påtaget: Øget Dolke +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_STAVES_INCREASE = { en = "Equip: Increased Staves +%1$d.", da = "Påtaget: Øget Stave +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_POLEARMS_INCREASE = { en = "Equip: Increased Polearms +%1$d.", da = "Påtaget: Øget Stagevåben +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_BOWS_INCREASE = { en = "Equip: Increased Bows +%1$d.", da = "Påtaget: Øget Buer +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_CROSSBOWS_INCREASE = { en = "Equip: Increased Crossbows +%1$d.", da = "Påtaget: Øget Armbrøster +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_GUNS_INCREASE = { en = "Equip: Increased Guns +%1$d.", da = "Påtaget: Øget Geværer +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_WANDS_INCREASE = { en = "Equip: Increased Wands +%1$d.", da = "Påtaget: Øget Tryllestave +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_THROWN_WEAPONS_INCREASE = { en = "Equip: Increased Thrown Weapons +%1$d.", da = "Påtaget: Øget Kastevåben +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_ALCHEMY_INCREASE = { en = "Equip: Increased Alchemy +%1$d.", da = "Påtaget: Øget Alkemi +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_DUAL_WIELDING_INCREASE = { en = "Equip: Increased Dual Wielding +%1$d.", da = "Påtaget: Øget Tovåbenkamp +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_JEWELCRAFTING_INCREASE = { en = "Equip: Increased Jewelcrafting +%1$d.", da = "Påtaget: Øget Juvelerkunst +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_BLACKSMITHING_INCREASE = { en = "Equip: Increased Blacksmithing +%1$d.", da = "Påtaget: Øget Smedekunst +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_ENCHANTING_INCREASE = { en = "Equip: Increased Enchanting +%1$d.", da = "Påtaget: Øget Fortryllelse +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_ENGINEERING_INCREASE = { en = "Equip: Increased Engineering +%1$d.", da = "Påtaget: Øget Ingeniørkunst +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_LEATHERWORKING_INCREASE = { en = "Equip: Increased Leatherworking +%1$d.", da = "Påtaget: Øget Læderarbejde +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_HERBALISM_INCREASE = { en = "Equip: Increased Herbalism +%1$d.", da = "Påtaget: Øget Urtebrug +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_MINING_INCREASE = { en = "Equip: Increased Mining +%1$d.", da = "Påtaget: Øget Minedrift +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_SKINNING_INCREASE = { en = "Equip: Increased Skinning +%1$d.", da = "Påtaget: Øget Pelsfangst +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_COOKING_INCREASE = { en = "Equip: Increased Cooking +%1$d.", da = "Påtaget: Øget Madlavning +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_FIRST_AID_INCREASE = { en = "Equip: Increased First Aid +%1$d.", da = "Påtaget: Øget Førstehjælp +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_FISHING_INCREASE = { en = "Equip: Increased Fishing +%1$d.", da = "Påtaget: Øget Fiskeri +%1$d." }
L.TOOLTIP_ITEM_STAT_SKILL_TAILORING_INCREASE = { en = "Equip: Increased Tailoring +%1$d.", da = "Påtaget: Øget Skrædderi +%1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_HUMANOID_INCREASE = { en = "Equip: +%1$d Attack Power against Humanoids.", da = "Påtaget: +%1$d Angrebskraft mod Menneskelignende." }
L.TOOLTIP_ITEM_STAT_SD_VS_HUMANOID_INCREASE = { en = "Equip: Increases damage done to Humanoids by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Menneskelignende fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_ELEMENTAL_INCREASE = { en = "Equip: +%1$d Attack Power against Elementals.", da = "Påtaget: +%1$d Angrebskraft mod Elementarer." }
L.TOOLTIP_ITEM_STAT_SD_VS_ELEMENTAL_INCREASE = { en = "Equip: Increases damage done to Elementals by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Elementarer fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_DEMON_INCREASE = { en = "Equip: +%1$d Attack Power against Demons.", da = "Påtaget: +%1$d Angrebskraft mod Dæmoner." }
L.TOOLTIP_ITEM_STAT_SD_VS_DEMON_INCREASE = { en = "Equip: Increases damage done to Demons by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Dæmoner fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_UNDEAD_INCREASE = { en = "Equip: +%1$d Attack Power against Undead.", da = "Påtaget: +%1$d Angrebskraft mod Udøde." }
L.TOOLTIP_ITEM_STAT_SD_VS_UNDEAD_INCREASE = { en = "Equip: Increases damage done to Undead by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Udøde fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_DRAGONKIN_INCREASE = { en = "Equip: +%1$d Attack Power against Dragonkin.", da = "Påtaget: +%1$d Angrebskraft mod Drageæt." }
L.TOOLTIP_ITEM_STAT_SD_VS_DRAGONKIN_INCREASE = { en = "Equip: Increases damage done to Dragonkin by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Drageæt fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_GIANT_INCREASE = { en = "Equip: +%1$d Attack Power against Giants.", da = "Påtaget: +%1$d Angrebskraft mod Kæmper." }
L.TOOLTIP_ITEM_STAT_SD_VS_GIANT_INCREASE = { en = "Equip: Increases damage done to Giants by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Kæmper fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_BEAST_INCREASE = { en = "Equip: +%1$d Attack Power against Beasts.", da = "Påtaget: +%1$d Angrebskraft mod Bæster." }
L.TOOLTIP_ITEM_STAT_SD_VS_BEAST_INCREASE = { en = "Equip: Increases damage done to Beasts by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Bæster fra trolddomme og magiske effekter med op til %1$d." }
L.TOOLTIP_ITEM_STAT_AP_VS_MECHANICAL_INCREASE = { en = "Equip: +%1$d Attack Power against Mechanical units.", da = "Påtaget: +%1$d Angrebskraft mod Mekaniske væsner." }
L.TOOLTIP_ITEM_STAT_SD_VS_MECHANICAL_INCREASE = { en = "Equip: Increases damage done to Mechanical units by magical spells and effects by up to %1$d.", da = "Påtaget: Øger skade mod Mekaniske væsner fra trolddomme og magiske effekter med op til %1$d." }

-- Buttons shared by several windows
L.ACCEPT = { en = "Accept", da = "Accepter" }
L.DECLINE = { en = "Decline", da = "Afslå" }
L.CANCEL = { en = "Cancel", da = "Annuller" }
L.CONTINUE = { en = "Continue", da = "Fortsæt" }
L.CLOSE = { en = "Close", da = "Luk" }
L.PREV = { en = "Prev", da = "Forrige" }
L.NEXT = { en = "Next", da = "Næste" }

-- Quest and gossip windows
L.COMPLETE_QUEST = { en = "Complete Quest", da = "Fuldfør Hverv" }
L.GOODBYE = { en = "Goodbye", da = "Farvel" }
L.TURN_IN_ITEMS = { en = "Required items:", da = "Påkrævede genstande:" }
L.REQUIRED_MONEY = { en = "Required Money:", da = "Påkrævede Penge:" }
L.CURRENT_QUESTS = { en = "Current Quests", da = "Nuværende Hverv" }
L.AVAILABLE_QUESTS = { en = "Available Quests", da = "Tilgængelige Hverv" }
L.QUEST_REWARDS = { en = "Rewards", da = "Belønninger" }
L.REWARD_CHOICES = { en = "You will be able to choose one of these rewards:", da = "Du kan vælge én af disse belønninger:" }
L.REWARD_CHOOSE = { en = "Choose your reward:", da = "Vælg din belønning:" }
L.REWARD_ITEMS_ONLY = { en = "You will receive:", da = "Du modtager:" }
L.REWARD_ITEMS = { en = "You will also receive:", da = "Du modtager også:" }
L.REWARD_TITLE = { en = "You shall be granted the title:", da = "Du tildeles titlen:" }
L.EXPERIENCE_COLON = { en = "Experience:", da = "Erfaring:" }
L.QUEST_DESCRIPTION = { en = "Description", da = "Beskrivelse" }
L.QUEST_OBJECTIVES = { en = "Quest Objectives", da = "Hvervmål" }
L.LEARN_SPELL_OBJECTIVE = { en = "Learn Spell:", da = "Lær Trolddom:" }

-- Merchant window
L.MERCHANT = { en = "Merchant", da = "Købmand" }
L.BUYBACK = { en = "Buyback", da = "Tilbagekøb" }
L.MERCHANT_BUYBACK = { en = "Merchant Buyback", da = "Tilbagekøb" }
L.MERCHANT_PAGE_NUMBER = { en = "Page %s of %s", da = "Side %s af %s" }
L.REPAIR_ALL_ITEMS = { en = "Repair All Items", da = "Reparer Alle Genstande" }
L.REPAIR_AN_ITEM = { en = "Repair an Item", da = "Reparer en Genstand" }
L.SELL_ALL_JUNK_ITEMS = { en = "Sell All Junk Items", da = "Sælg Alt Skrammel" }

-- Mail window
L.INBOX = { en = "Inbox", da = "Indbakke" }
L.SENDMAIL = { en = "Send Mail", da = "Send Post" }
L.OPEN_ALL_MAIL_BUTTON = { en = "Open All", da = "Åbn Alle" }
L.OPEN_ALL_MAIL_BUTTON_OPENING = { en = "Opening...", da = "Åbner..." }
L.MAIL_TO_LABEL = { en = "To:", da = "Til:" }
L.SEND_MAIL_COST = { en = "Postage:", da = "Porto:" }
L.MAIL_SUBJECT_LABEL = { en = "Subject:", da = "Emne:" }
L.SEND_LABEL = { en = "Send", da = "Send" }
L.TAKE_ATTACHMENTS = { en = "Take Attachments:", da = "Tag Vedhæftninger:" }
L.NO_ATTACHMENTS = { en = "No Attachments", da = "Ingen Vedhæftninger" }
L.FROM = { en = "From:", da = "Fra:" }
L.REPORT_SPAM = { en = "Report Player", da = "Anmeld Spiller" }
L.DELETE = { en = "Delete", da = "Slet" }
L.REPLY_MESSAGE = { en = "Reply", da = "Svar" }
L.MAIL_RETURN = { en = "Return", da = "Returner" }
L.AMOUNT_TO_SEND = { en = "Amount to send:", da = "Beløb at sende:" }
L.COD_AMOUNT = { en = "Cash on Delivery Amount:", da = "Efterkravsbeløb:" }
L.SEND_MONEY = { en = "Send Money", da = "Send Penge" }

-- Social window
L.CONTACTS_TAB_TITLE = { en = "Contacts", da = "Kontakter" }
L.CONTACTS_LIST_TITLE = { en = "Contacts", da = "Kontakter" }
L.RAID = { en = "Raid", da = "Togt" }
L.QUICK_JOIN = { en = "Quick Join", da = "Hurtig Tilslutning" }
L.CONTACTS_RECENT_ALLIES_TITLE = { en = "Recent Allies", da = "Nylige Allierede" }
L.CONTACTS_RECENT_ALLIES_TAB_NAME = { en = "Recent Allies", da = "Nylige Allierede" }
L.RECRUIT_A_FRIEND = { en = "Recruit A Friend", da = "Rekrutter En Ven" }
L.ADD_FRIEND = { en = "Add Friend", da = "Tilføj Ven" }
L.SEND_MESSAGE = { en = "Send Message", da = "Send Besked" }
L.FRIENDS = { en = "Friends", da = "Venner" }
-- Social window (Friends, Recent Allies, Friend Requests, Ignore List)
L.SOCIAL_UI_FRIENDS_TAB_NAME = { en = "Friends", da = "Venner", by = "claude-opus-5-5" }
L.SOCIAL_UI_RECENT_ALLIES_TAB_NAME = { en = "Recent Allies", da = "Nylige Allierede", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIEND_REQUESTS_TAB_NAME = { en = "Friend Requests", da = "Venneanmodninger", by = "claude-opus-5-5" }
L.SOCIAL_UI_QUICK_JOIN_TAB_NAME = { en = "Quick Join", da = "Hurtig Tilslutning", by = "claude-opus-5-5" }
L.SOCIAL_UI_RAID_TAB_NAME = { en = "Raid", da = "Togt", by = "claude-opus-5-5" }
L.SOCIAL_UI_RECRUIT_A_FRIEND_TAB_NAME = { en = "Recruit A Friend", da = "Rekrutter En Ven", by = "claude-opus-5-5" }
L.SOCIAL_UI_SEARCH_BOX_INSTRUCTIONS = { en = "Search for keywords", da = "Søg efter nøgleord", by = "claude-opus-5-5" }
L.SOCIAL_UI_FAVORITE_FRIENDS_LIST_HEADER = { en = "Favorites %d/%d", da = "Favoritter %d/%d", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIENDS_LIST_HEADER = { en = "Friends List %d/%d", da = "Venneliste %d/%d", by = "claude-opus-5-5" }
L.SOCIAL_UI_RECENT_ALLIES_VIEW_HEADER_PINNED = { en = "Pinned %d/%d", da = "Fastgjorte %d/%d", by = "claude-opus-5-5" }
L.SOCIAL_UI_RECENT_ALLIES_VIEW_HEADER_UNPINNED = { en = "Recent Allies %d/%d", da = "Nylige Allierede %d/%d", by = "claude-opus-5-5" }
L.SOCIAL_UI_RECENT_ALLIES_VIEW_HEADER_LEGACY_FRIENDS = { en = "Legacy Friends %d/%d", da = "Legacy Venner %d/%d", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIEND_REQUESTS_RECEIVED_HEADER = { en = "Received (%d)", da = "Modtaget (%d)", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIENDS_LIST_ADD_FRIEND_BUTTON_LABEL = { en = "Add New Friend", da = "Tilføj Ny Ven", by = "claude-opus-5-5" }
L.SOCIAL_UI_RECENT_ALLIES_CARD_LEVEL_DISPLAY_FORMAT = { en = "Lvl %d", da = "Niv. %d", by = "claude-opus-5-5" }
L.BNET_LAST_ONLINE_TIME = { en = "last online %s ago", da = "sidst online for %s siden", by = "claude-opus-5-5" }
L.LASTONLINE_SECS = { en = "< a minute", da = "< et minut", by = "claude-opus-5-5" }
L.LASTONLINE_MINUTES = { en = "%d |4minute:minutes;", da = "%d |4minut:minutter;", by = "claude-opus-5-5" }
L.LASTONLINE_HOURS = { en = "%d |4hour:hours;", da = "%d |4time:timer;", by = "claude-opus-5-5" }
L.LASTONLINE_DAYS = { en = "%d |4day:days;", da = "%d |4dag:dage;", by = "claude-opus-5-5" }
L.LASTONLINE_MONTHS = { en = "%d |4month:months;", da = "%d |4måned:måneder;", by = "claude-opus-5-5" }
L.LASTONLINE_YEARS = { en = "%d |4year:years;", da = "%d |4år:år;", by = "claude-opus-5-5" }
L.UNKNOWN = { en = "Unknown", da = "Ukendt", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIEND_REQUESTS_CARD_TITLE_LABEL = { en = "Wants to be your WoW friend", da = "Vil være din WoW-ven", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIEND_REQUESTS_CARD_BATTLE_NET_LABEL = { en = "Wants to be your BattleTag friend", da = "Vil være din BattleTag-ven", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIEND_REQUESTS_CARD_REAL_ID_LABEL = { en = "Wants to be your Real ID friend", da = "Vil være din Real ID-ven", by = "claude-opus-5-5" }
L.SOCIAL_UI_FRIEND_REQUESTS_CARD_TIMESTAMP_FORMAT = { en = "%s ago", da = "for %s siden", by = "claude-opus-5-5" }
L.SOCIAL_UI_IGNORE_LIST_TITLE = { en = "Ignore List", da = "Ignoreringsliste", by = "claude-opus-5-5" }
L.SOCIAL_UI_IGNORE_LIST_IGNORE_HEADER = { en = "Ignored", da = "Ignoreret", by = "claude-opus-5-5" }
L.SOCIAL_UI_IGNORE_LIST_BATTLE_NET_BLOCK_HEADER = { en = "Blocked", da = "Blokeret", by = "claude-opus-5-5" }
L.SOCIAL_UI_IGNORE_LIST_BLOCK_BUTTON_LABEL = { en = "Ignore Player", da = "Ignorer Spiller", by = "claude-opus-5-5" }
L.SOCIAL_UI_IGNORE_LIST_REMOVE_BUTTON_LABEL = { en = "Remove from list", da = "Fjern fra listen", by = "claude-opus-5-5" }
L.SOCIAL_UI_BATTLENET_BROADCAST_FRAME_HEADER = { en = "Broadcast", da = "Meddelelse", by = "claude-opus-5-5" }
L.SOCIAL_UI_BATTLENET_BROADCAST_FRAME_PROMPT = { en = "Tell your friends what you're doing", da = "Fortæl dine venner, hvad du laver", by = "claude-opus-5-5" }
L.SOCIAL_UI_BATTLENET_BROADCAST_UPDATE_BUTTON_LABEL = { en = "Update", da = "Opdater", by = "claude-opus-5-5" }
L.SOCIAL_UI_BATTLENET_BROADCAST_CANCEL_BUTTON_LABEL = { en = "Cancel", da = "Annuller", by = "claude-opus-5-5" }
L.SOCIAL_UI_BATTLE_NET_UNAVAILABLE_NOTICE = { en = "Blizzard services are unavailable.", da = "Blizzard-tjenester er utilgængelige.", by = "claude-opus-5-5" }
L.BATTLENET_UNAVAILABLE = { en = "Blizzard services are unavailable", da = "Blizzard-tjenester er utilgængelige", by = "claude-opus-5-5" }

-- Quest log detail buttons
L.ABANDON_QUEST_ABBREV = { en = "Abandon", da = "Opgiv" }
L.TRACK_QUEST_ABBREV = { en = "Track", da = "Spor" }
L.UNTRACK_QUEST_ABBREV = { en = "Untrack", da = "Stop Sporing" }
L.SHARE_QUEST_ABBREV = { en = "Share", da = "Del" }
L.BACK = { en = "Back", da = "Tilbage" }
L.REWARDS = { en = "Rewards", da = "Belønninger" }

-- Trainer window
L.TRAIN = { en = "Train", da = "Træn" }
L.FILTERS = { en = "Filters", da = "Filtre" }
L.SETTINGS = { en = "Settings", da = "Indstillinger" }
L.TRAINING_POINTS = { en = "Training Points: %s", da = "Træningspoint: %s" }

-- Trade window
L.TRADE = { en = "Trade", da = "Byt" }
L.TRADEFRAME_ENCHANT_SLOT_LABEL = { en = "Will not be traded", da = "Bliver ikke byttet" }
-- Item tooltips: lines the client writes
L.ITEM_BIND_TO_BNETACCOUNT = { en = "Binds to Account", da = "Bindes til Kontoen" }
L.ITEM_BNETACCOUNTBOUND = { en = "Account bound", da = "Kontobundet" }
L.ITEM_CAN_BE_READ = { en = "<This item can be read>", da = "<Denne genstand kan læses>" }
L.ITEM_COOLDOWN_TIME_DAYS = { en = "Cooldown remaining: %d |4day:days;", da = "Nedkøling tilbage: %d |4dag:dage;" }
L.ITEM_COOLDOWN_TIME_HOURS = { en = "Cooldown remaining: %d |4hour:hours;", da = "Nedkøling tilbage: %d |4time:timer;" }
L.ITEM_COOLDOWN_TOTAL_DAYS = { en = "(%d |4Day:Days; Cooldown)", da = "(%d |4Dags:Dages; Nedkøling)" }
L.ITEM_COOLDOWN_TOTAL_HOURS = { en = "(%d |4Hour:Hours; Cooldown)", da = "(%d |4Times:Timers; Nedkøling)" }
L.ITEM_COOLDOWN_TOTAL_MIN = { en = "(%d Min Cooldown)", da = "(%d Min Nedkøling)" }
L.ITEM_COOLDOWN_TOTAL_SEC = { en = "(%d Sec Cooldown)", da = "(%d Sek Nedkøling)" }
L.ITEM_DISENCHANT_ANY_SKILL = { en = "Disenchantable", da = "Kan affortrylles" }
L.ITEM_DISENCHANT_MIN_SKILL = { en = "Disenchanting requires %s (%d)", da = "Affortryllelse kræver %s (%d)" }
L.ITEM_DISENCHANT_NOT_DISENCHANTABLE = { en = "Cannot be disenchanted", da = "Kan ikke affortrylles" }
L.ITEM_DURATION_DAYS = { en = "Duration: %d |4day:days;", da = "Varighed: %d |4dag:dage;" }
L.ITEM_DURATION_HOURS = { en = "Duration: %d |4hour:hrs;", da = "Varighed: %d |4time:timer;" }
L.ITEM_ENCHANT_TIME_LEFT_DAYS = { en = "%s (%d |4day:days;)", da = "%s (%d |4dag:dage;)" }
L.ITEM_ENCHANT_TIME_LEFT_HOURS = { en = "%s (%d |4hour:hours;)", da = "%s (%d |4time:timer;)" }
L.ITEM_ENCHANT_TIME_LEFT_MIN = { en = "%s (%d min)", da = "%s (%d min)" }
L.ITEM_ENCHANT_TIME_LEFT_SEC = { en = "%s (%d sec)", da = "%s (%d sek)" }
L.ITEM_LEVEL_RANGE_CURRENT = { en = "Requires level %d to %d (%d)", da = "Kræver niveau %d til %d (%d)" }
L.ITEM_LIMIT_CATEGORY = { en = "Unique: %s (%d)", da = "Unik: %s (%d)" }
L.ITEM_LIMIT_CATEGORY_MULTIPLE = { en = "Unique-Equipped: %s (%d)", da = "Unik-Påtaget: %s (%d)" }
L.ITEM_MIN_SKILL = { en = "Requires %s (%d)", da = "Kræver %s (%d)" }
L.ITEM_RANDOM_ENCHANT = { en = "<Random additional stats>", da = "<Tilfældige ekstra egenskaber>" }
L.ITEM_REQ_ALLIANCE = { en = "Alliance Only", da = "Kun Alliance" }
L.ITEM_REQ_HORDE = { en = "Horde Only", da = "Kun Horde" }
L.ITEM_SIGNABLE = { en = "<Right Click for Details>", da = "<Højreklik for Detaljer>" }
L.ITEM_SPELL_CHARGES = { en = "%d |4Charge:Charges;", da = "%d |4Anvendelse:Anvendelser;" }
L.ITEM_SPELL_KNOWN = { en = "Already known", da = "Allerede lært" }
L.ITEM_VENDOR_STACK_BUY = { en = "<Shift click to buy a different amount>", da = "<Shift-klik for at købe et andet antal>" }

-- Item stat lines after "Equip:": resistance piercing and skills
L.ITEM_MOD_ARCANE_PENETRATION = { en = "Increases arcane piercing by %s.", da = "Øger arkangennemboring med %s." }
L.ITEM_MOD_FIRE_PENETRATION = { en = "Increases fire piercing by %s.", da = "Øger ildgennemboring med %s." }
L.ITEM_MOD_FROST_PENETRATION = { en = "Increases frost piercing by %s.", da = "Øger frostgennemboring med %s." }
L.ITEM_MOD_NATURE_PENETRATION = { en = "Increases nature piercing by %s.", da = "Øger naturgennemboring med %s." }
L.ITEM_MOD_SHADOW_PENETRATION = { en = "Increases shadow piercing by %s.", da = "Øger skyggegennemboring med %s." }
L.ITEM_MOD_SPELL_RESISTANCE_ALL_SCHOOLS = { en = "Increases spell resistance by %s.", da = "Øger trolddomsmodstand med %s." }
L.ITEM_MOD_AXES = { en = "Increases axes skill by %s.", da = "Øger øksefærdighed med %s." }
L.ITEM_MOD_BOWS = { en = "Increases bows skill by %s.", da = "Øger buefærdighed med %s." }
L.ITEM_MOD_CROSSBOWS = { en = "Increases crossbows skill by %s.", da = "Øger armbrøstfærdighed med %s." }
L.ITEM_MOD_DAGGERS = { en = "Increases daggers skill by %s.", da = "Øger dolkfærdighed med %s." }
L.ITEM_MOD_DUAL_WIELD = { en = "Increases dual wield skill by %s.", da = "Øger tovåbenkampfærdighed med %s." }
L.ITEM_MOD_FIST_WEAPONS = { en = "Increases fist weapons skill by %s.", da = "Øger knytnævevåbenfærdighed med %s." }
L.ITEM_MOD_GUNS = { en = "Increases guns skill by %s.", da = "Øger geværfærdighed med %s." }
L.ITEM_MOD_MACES = { en = "Increases maces skill by %s.", da = "Øger køllefærdighed med %s." }
L.ITEM_MOD_POLEARMS = { en = "Increases polearms skill by %s.", da = "Øger stagevåbenfærdighed med %s." }
L.ITEM_MOD_STAVES = { en = "Increases staves skill by %s.", da = "Øger stavfærdighed med %s." }
L.ITEM_MOD_SWORDS = { en = "Increases swords skill by %s.", da = "Øger sværdfærdighed med %s." }
L.ITEM_MOD_THROWN = { en = "Increases thrown skill by %s.", da = "Øger kastevåbenfærdighed med %s." }
L.ITEM_MOD_TWOHANDED_AXES = { en = "Increases two-handed axes skill by %s.", da = "Øger tohåndsøksefærdighed med %s." }
L.ITEM_MOD_TWOHANDED_MACES = { en = "Increases two-handed maces skill by %s.", da = "Øger tohåndskøllefærdighed med %s." }
L.ITEM_MOD_TWOHANDED_SWORDS = { en = "Increases two-handed swords skill by %s.", da = "Øger tohåndssværdfærdighed med %s." }
L.ITEM_MOD_WANDS = { en = "Increases wands skill by %s.", da = "Øger tryllestavfærdighed med %s." }
L.ITEM_MOD_ALCHEMY = { en = "Increases alchemy skill by %s.", da = "Øger alkemifærdighed med %s." }
L.ITEM_MOD_BLACKSMITHING = { en = "Increases blacksmithing skill by %s.", da = "Øger smedekunstfærdighed med %s." }
L.ITEM_MOD_COOKING = { en = "Increases cooking skill by %s.", da = "Øger madlavningsfærdighed med %s." }
L.ITEM_MOD_ENCHANTING = { en = "Increases enchanting skill by %s.", da = "Øger fortryllelsesfærdighed med %s." }
L.ITEM_MOD_ENGINEERING = { en = "Increases engineering skill by %s.", da = "Øger ingeniørkunstfærdighed med %s." }
L.ITEM_MOD_FIRST_AID = { en = "Increases first aid skill by %s.", da = "Øger førstehjælpsfærdighed med %s." }
L.ITEM_MOD_FISHING = { en = "Increases fishing skill by %s.", da = "Øger fiskerifærdighed med %s." }
L.ITEM_MOD_HERBALISM = { en = "Increases herbalism skill by %s.", da = "Øger urtebrugsfærdighed med %s." }
L.ITEM_MOD_LEATHERWORKING = { en = "Increases leatherworking skill by %s.", da = "Øger læderarbejdsfærdighed med %s." }
L.ITEM_MOD_MINING = { en = "Increases mining skill by %s.", da = "Øger minedriftsfærdighed med %s." }
L.ITEM_MOD_SKINNING = { en = "Increases skinning skill by %s.", da = "Øger pelsfangstfærdighed med %s." }
L.ITEM_MOD_TAILORING = { en = "Increases tailoring skill by %s.", da = "Øger skrædderifærdighed med %s." }

-- Spell tooltips: lines the client writes
L.MANA_COST = { en = "%s Mana", da = "%s Mana" }
L.MANA_COST_LARGE = { en = "%s Mana", da = "%s Mana" }
L.MANA_COST_LARGE_PER_TIME = { en = "%s Mana, plus %s per sec", da = "%s Mana, plus %s pr. sek" }
L.MANA_COST_LARGE_PER_TIME_NO_BASE = { en = "%s Mana per sec", da = "%s Mana pr. sek" }
L.SPELL_CAST_TIME_RANGED = { en = "Attack speed +%.2g sec", da = "Angrebstempo +%.2g sek" }
L.SPELL_ON_NEXT_RANGED = { en = "Attack speed", da = "Angrebstempo" }
L.SPELL_PASSIVE_SECOND = { en = "Passive", da = "Passiv" }
L.SPELL_RECAST_TIME_DAYS = { en = "%.2g day cooldown", da = "%.2g dages nedkøling" }
L.TOOLTIP_TALENT_RANK_CURRENT_ONLY = { en = "Rank %d", da = "Rang %d" }

-- Unit tooltips: lines the client writes
L.UNITNAME_TITLE_CHARM = { en = "%s's Minion", da = "%G tjener" }
L.SELL_PRICE = { en = "Sell Price", da = "Salgspris" }

-- Character pages: reputation, skills and currency
L.FACTION_STANDING_LABEL1 = { en = "Hated", da = "Hadet" }
L.FACTION_STANDING_LABEL2 = { en = "Hostile", da = "Fjendtlig" }
L.FACTION_STANDING_LABEL3 = { en = "Unfriendly", da = "Uvenlig" }
L.FACTION_STANDING_LABEL4 = { en = "Neutral", da = "Neutral" }
L.FACTION_STANDING_LABEL5 = { en = "Friendly", da = "Venlig" }
L.FACTION_STANDING_LABEL6 = { en = "Honored", da = "Æret" }
L.FACTION_STANDING_LABEL7 = { en = "Revered", da = "Højagtet" }
L.FACTION_STANDING_LABEL8 = { en = "Exalted", da = "Ophøjet" }
L.AT_WAR = { en = "At War", da = "I Krig" }
L.MOVE_TO_INACTIVE = { en = "Move to Inactive", da = "Flyt til Inaktive" }
L.SHOW_FACTION_ON_MAINSCREEN = { en = "Show as Experience Bar", da = "Vis som Erfaringsbjælke" }
L.FACTION_OTHER = { en = "Other", da = "Øvrige" }
L.FACTION_INACTIVE = { en = "Inactive", da = "Inaktive" }
L.REPUTATION_DETAIL_SELECT_PROMPT = { en = "Select a faction to view its details.", da = "Vælg en fraktion for at se detaljer om den." }
L.REPUTATION_AT_WAR_DESCRIPTION = { en = "This determines how you will interact with members of this faction. If you have at war checked then your default behavior will be to attack them. If you do not have it checked you will not be able to attack them. ", da = "Dette bestemmer, hvordan du forholder dig til medlemmer af denne fraktion. Er I Krig markeret, angriber du dem som udgangspunkt. Er det ikke markeret, kan du ikke angribe dem." }
L.REPUTATION_MOVE_TO_INACTIVE = { en = "Moves the reputation bar to the bottom of your list under the inactive heading. Useful for reputations you are no longer interested in tracking.", da = "Flytter omdømmebjælken nederst på listen under overskriften Inaktive. Nyttigt for omdømmer, du ikke længere vil følge." }
L.REPUTATION_SHOW_AS_XP = { en = "Displays this reputation bar next to your experience bar.", da = "Viser denne omdømmebjælke ved siden af din erfaringsbjælke." }
L.REPUTATION_TOOLTIP_ACCOUNT_WIDE_LABEL = { en = "Account Reputation", da = "Kontoomdømme" }
L.SKILL_DETAIL_SELECT_PROMPT = { en = "Select a skill to view its details.", da = "Vælg en evne for at se detaljer om den." }
L.WEAPON_SKILL_DETAIL_SAME_LEVEL_HEADER = { en = "|cFFFFFFFFEqual-Level Enemy|r", da = "|cFFFFFFFFFjende på Samme Niveau|r" }
L.WEAPON_SKILL_DETAIL_BOSS_HEADER = { en = "|cFFFFFFFFAgainst Raid Bosses|r", da = "|cFFFFFFFFMod Togtbosser|r" }
L.WEAPON_SKILL_DETAIL_SAME_LEVEL = { en = "Chance to |cFFFFFFFFHit|r, and to avoid being |cFFFFFFFFDodged|r or |cFFFFFFFFParried|r: %s\n\nChance to |cFFFFFFFFCritically Hit|r: %s", da = "Chance for at |cFFFFFFFFRamme|r og for ikke at blive |cFFFFFFFFUndveget|r eller |cFFFFFFFFPareret|r: %s\n\nChance for |cFFFFFFFFKritisk Slag|r: %s" }
L.WEAPON_SKILL_DETAIL_SAME_LEVEL_RANGED = { en = "Chance to |cFFFFFFFFHit|r: %s\n\nChance to |cFFFFFFFFCritically Hit|r: %s", da = "Chance for at |cFFFFFFFFRamme|r: %s\n\nChance for |cFFFFFFFFKritisk Slag|r: %s" }
L.WEAPON_SKILL_DETAIL_BOSS_RANGED = { en = "Chance to |cFFFFFFFFHit|r: %s\n\nChance to |cFFFFFFFFCritically Hit|r: %s", da = "Chance for at |cFFFFFFFFRamme|r: %s\n\nChance for |cFFFFFFFFKritisk Slag|r: %s" }
L.WEAPON_SKILL_DETAIL_BOSS = { en = "Chance to |cFFFFFFFFHit|r, and to avoid being |cFFFFFFFFDodged|r or |cFFFFFFFFParried|r: %s\n\nChance to |cFFFFFFFFCritically Hit|r: %s\n\n|cFFFFFFFFGlancing Blows|r occur %s of the time and deal %s less damage", da = "Chance for at |cFFFFFFFFRamme|r og for ikke at blive |cFFFFFFFFUndveget|r eller |cFFFFFFFFPareret|r: %s\n\nChance for |cFFFFFFFFKritisk Slag|r: %s\n\n|cFFFFFFFFStrejfslag|r sker %s af tiden og gør %s mindre skade" }
L.TOKEN_DETAIL_SELECT_PROMPT = { en = "Select a currency to view its details.", da = "Vælg en valuta for at se detaljer om den." }
L.CURRENCY_DETAIL_TOTAL_CAP_LABEL = { en = "Maximum", da = "Maksimum" }
L.CURRENCY_DETAIL_WEEKLY_CAP_LABEL = { en = "This Week", da = "Denne Uge" }
L.UNUSED = { en = "Unused", da = "Ubrugt" }
L.SHOW_ON_BACKPACK = { en = "Show on Backpack", da = "Vis på Rygsæk" }
L.TOKEN_MOVE_TO_UNUSED = { en = "Moves this currency to the bottom of your list under the unused heading. Useful for currencies you are no longer interested in tracking.", da = "Flytter denne valuta nederst på listen under overskriften Ubrugt. Nyttigt for valutaer, du ikke længere vil følge." }
L.TOKEN_SHOW_ON_BACKPACK = { en = "Checking this option will allow you to track this currency type on your backpack.\n\nYou can also shift click a currency to add or remove it from your backpack.", da = "Når dette er markeret, kan du følge denne valuta på din rygsæk.\n\nDu kan også Shift-klikke på en valuta for at tilføje den til eller fjerne den fra din rygsæk." }

-- Chat messages: loot, money, crafting, reputation, experience, skills and system messages
L.LOOT_ITEM = { en = "%s receives loot: %s.", da = "%s får bytte: %s." }
L.LOOT_ITEM_MULTIPLE = { en = "%s receives loot: %sx%d.", da = "%s får bytte: %sx%d." }
L.LOOT_ITEM_SELF = { en = "You receive loot: %s", da = "Du får bytte: %s" }
L.LOOT_ITEM_SELF_MULTIPLE = { en = "You receive loot: %sx%d", da = "Du får bytte: %sx%d" }
L.LOOT_ITEM_PUSHED = { en = "%s receives item: %s.", da = "%s modtager genstand: %s." }
L.LOOT_ITEM_PUSHED_MULTIPLE = { en = "%s receives item: %sx%d.", da = "%s modtager genstand: %sx%d." }
L.LOOT_ITEM_PUSHED_SELF = { en = "You receive item: %s", da = "Du modtager genstand: %s" }
L.LOOT_ITEM_PUSHED_SELF_MULTIPLE = { en = "You receive item: %sx%d", da = "Du modtager genstand: %sx%d" }
L.LOOT_ITEM_CREATED_SELF = { en = "You create: %s.", da = "Du fremstiller: %s." }
L.LOOT_ITEM_CREATED_SELF_MULTIPLE = { en = "You create: %sx%d.", da = "Du fremstiller: %sx%d." }
L.CREATED_ITEM = { en = "%s creates: %s.", da = "%s fremstiller: %s." }
L.CREATED_ITEM_MULTIPLE = { en = "%s creates: %sx%d.", da = "%s fremstiller: %sx%d." }
L.TRADESKILL_LOG_FIRSTPERSON = { en = "You create %s.", da = "Du fremstiller %s." }
L.TRADESKILL_LOG_THIRDPERSON = { en = "%s creates %s.", da = "%s fremstiller %s." }
L.LOOT_ITEM_REFUND = { en = "You are refunded: %s.", da = "Du får refunderet: %s." }
L.LOOT_ITEM_REFUND_MULTIPLE = { en = "You are refunded: %sx%d.", da = "Du får refunderet: %sx%d." }
L.LOOT_MONEY = { en = "%s loots %s.", da = "%s samler %s op." }
L.LOOT_MONEY_SPLIT = { en = "Your share of the loot is %s.", da = "Din andel af byttet er %s." }
L.LOOT_MONEY_SPLIT_GUILD = { en = "Your share of the loot is %s. (%s deposited to guild bank)", da = "Din andel af byttet er %s. (%s indsat i laugsbanken)" }
L.LOOT_MONEY_REFUND = { en = "You are refunded %s.", da = "Du får refunderet %s." }
L.YOU_LOOT_MONEY = { en = "You loot %s", da = "Du samler %s op" }
L.YOU_LOOT_MONEY_GUILD = { en = "You loot %s (%s deposited to guild bank)", da = "Du samler %s op (%s indsat i laugsbanken)" }
L.ERR_QUEST_REWARD_MONEY_S = { en = "Received %s.", da = "Modtaget: %s." }
L.ERR_QUEST_REWARD_EXP_I = { en = "Experience gained: %d.", da = "Erfaring optjent: %d." }
L.GOLD_AMOUNT = { en = "%d Gold", da = "%d Guld" }
L.SILVER_AMOUNT = { en = "%d Silver", da = "%d Sølv" }
L.COPPER_AMOUNT = { en = "%d Copper", da = "%d Kobber" }
L.FACTION_STANDING_INCREASED = { en = "Reputation with %s increased by %d.", da = "Omdømme hos %s steg med %d." }
L.FACTION_STANDING_DECREASED = { en = "Reputation with %s decreased by %d.", da = "Omdømme hos %s faldt med %d." }
L.FACTION_STANDING_INCREASED_GENERIC = { en = "Reputation with %s increased.", da = "Omdømme hos %s steg." }
L.FACTION_STANDING_DECREASED_GENERIC = { en = "Reputation with %s decreased.", da = "Omdømme hos %s faldt." }
L.FACTION_STANDING_INCREASED_ACH_BONUS = { en = "Reputation with %s increased by %d. (+%.1f bonus)", da = "Omdømme hos %s steg med %d. (+%.1f bonus)" }
L.FACTION_STANDING_CHANGED = { en = "You are now %s with %s.", da = "Du er nu %s hos %s." }
L.COMBATLOG_XPGAIN_FIRSTPERSON = { en = "%s dies, you gain %d experience.", da = "%s dør, du får %d erfaring." }
L.COMBATLOG_XPGAIN_FIRSTPERSON_GROUP = { en = "%s dies, you gain %d experience. (+%d group bonus)", da = "%s dør, du får %d erfaring. (+%d gruppebonus)" }
L.COMBATLOG_XPGAIN_FIRSTPERSON_RAID = { en = "%s dies, you gain %d experience. (-%d raid penalty)", da = "%s dør, du får %d erfaring. (-%d togtstraf)" }
L.COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED = { en = "You gain %d experience.", da = "Du får %d erfaring." }
L.COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED_GROUP = { en = "You gain %d experience. (+%d group bonus)", da = "Du får %d erfaring. (+%d gruppebonus)" }
L.COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED_RAID = { en = "You gain %d experience. (-%d raid penalty)", da = "Du får %d erfaring. (-%d togtstraf)" }
L.COMBATLOG_XPGAIN_EXHAUSTION1 = { en = "%s dies, you gain %d experience. (%s exp %s bonus)", da = "%s dør, du får %d erfaring. (%s erfaring %s-bonus)" }
L.COMBATLOG_XPGAIN_EXHAUSTION1_GROUP = { en = "%s dies, you gain %d experience. (%s exp %s bonus, +%d group bonus)", da = "%s dør, du får %d erfaring. (%s erfaring %s-bonus, +%d gruppebonus)" }
L.COMBATLOG_XPGAIN_EXHAUSTION1_RAID = { en = "%s dies, you gain %d experience. (%s exp %s bonus, -%d raid penalty)", da = "%s dør, du får %d erfaring. (%s erfaring %s-bonus, -%d togtstraf)" }
L.COMBATLOG_XPGAIN_QUEST = { en = "You gain %d experience. (%s exp %s bonus)", da = "Du får %d erfaring. (%s erfaring %s-bonus)" }
L.COMBATLOG_HONORGAIN = { en = "%s dies (Honorable Kill: %s). You gain %d Honor.", da = "%s dør (Ærefuldt Drab: %s). Du får %d Ære." }
L.COMBATLOG_HONORGAIN_NO_RANK = { en = "%s dies (Honorable Kill). You gain %d Honor.", da = "%s dør (Ærefuldt Drab). Du får %d Ære." }
L.COMBATLOG_HONORAWARD = { en = "You have been awarded %d Honor.", da = "Du er blevet tildelt %d Ære." }
L.SKILL_RANK_UP = { en = "Your skill in %s has increased to %d.", da = "Din færdighed i %s er steget til %d." }
L.ERR_SKILL_GAINED_S = { en = "You have gained the %s skill.", da = "Du har fået færdigheden %s." }
L.ERR_LEARN_SPELL_S = { en = "You have learned a new spell: %s.", da = "Du har lært en ny trylleformular: %s." }
L.ERR_LEARN_ABILITY_S = { en = "You have learned a new ability: %s.", da = "Du har lært en ny evne: %s." }
L.ERR_LEARN_PASSIVE_S = { en = "You have learned a new passive effect: %s.", da = "Du har lært en ny passiv effekt: %s." }
L.ERR_LEARN_RECIPE_S = { en = "You have learned how to create a new item: %s.", da = "Du har lært at fremstille en ny genstand: %s." }
L.ERR_LEARN_COMPANION_S = { en = "You have added the pet %s to your collection.", da = "Du har føjet kæledyret %s til din samling." }
L.ERR_LEARN_MOUNT_S = { en = "You have added the mount %s to your collection.", da = "Du har føjet mounten %s til din samling." }
L.ERR_ZONE_EXPLORED = { en = "Discovered: %s", da = "Opdaget: %s" }
L.ERR_ZONE_EXPLORED_XP = { en = "Discovered %s: %d experience gained", da = "Opdaget %s: %d erfaring optjent" }
L.ERR_QUEST_ACCEPTED_S = { en = "Quest accepted: %s", da = "Hverv accepteret: %s" }
L.ERR_QUEST_COMPLETE_S = { en = "%s completed.", da = "%s fuldført." }
L.ERR_QUEST_OBJECTIVE_COMPLETE_S = { en = "%s (Complete)", da = "%s (Fuldført)" }
L.ERR_FRIEND_ONLINE_SS = { en = "|Hplayer:%s|h[%s]|h has come online.", da = "|Hplayer:%s|h[%s]|h er kommet online." }
L.ERR_FRIEND_OFFLINE_S = { en = "%s has gone offline.", da = "%s er gået offline." }
L.ERR_GUILD_JOIN_S = { en = "%s has joined the guild.", da = "%s er trådt ind i lauget." }
L.ERR_GUILD_LEAVE_S = { en = "%s has left the guild.", da = "%s har forladt lauget." }
L.ERR_JOINED_GROUP_S = { en = "%s joins the party.", da = "%s slutter sig til gruppen." }
L.ERR_LEFT_GROUP_S = { en = "%s leaves the party.", da = "%s forlader gruppen." }
L.ERR_LEFT_GROUP_YOU = { en = "You leave the group.", da = "Du forlader gruppen." }
L.ERR_RAID_MEMBER_ADDED_S = { en = "%s has joined the raid group.", da = "%s har sluttet sig til togtgruppen." }
L.ERR_RAID_MEMBER_REMOVED_S = { en = "%s has left the raid group.", da = "%s har forladt togtgruppen." }
L.ERR_INVITED_TO_GROUP_SS = { en = "|Hplayer:%s|h[%s]|h has invited you to join a group.", da = "|Hplayer:%s|h[%s]|h har inviteret dig til en gruppe." }
L.ERR_PLAYER_DIED_S = { en = "%s has died.", da = "%s er død." }
L.ERR_EXHAUSTION_RESTED = { en = "You feel rested.", da = "Du føler dig udhvilet." }
L.ERR_EXHAUSTION_WELLRESTED = { en = "You feel well rested.", da = "Du føler dig godt udhvilet." }
L.ERR_EXHAUSTION_NORMAL = { en = "You are no longer rested.", da = "Du er ikke længere udhvilet." }
L.ERR_EXHAUSTION_TIRED = { en = "You feel tired.", da = "Du føler dig træt." }
L.ERR_EXHAUSTION_EXHAUSTED = { en = "You feel exhausted.", da = "Du føler dig udmattet." }
L.MARKED_AFK = { en = "You are now Away.", da = "Du er nu Væk." }
L.MARKED_AFK_MESSAGE = { en = "You are now Away: %s", da = "Du er nu Væk: %s" }
L.CLEARED_AFK = { en = "You are no longer Away.", da = "Du er ikke længere Væk." }
L.MARKED_DND = { en = "You are now Busy: %s", da = "Du er nu Optaget: %s" }
L.CLEARED_DND = { en = "You are no longer marked Busy.", da = "Du er ikke længere markeret Optaget." }
L.TRACKER_ALL_OBJECTIVES = { en = "All Objectives", da = "Alle Mål" }
L.TRACKER_HEADER_QUESTS = { en = "Quests", da = "Hverv" }
L.TRACKER_HEADER_ACHIEVEMENTS = { en = "Achievements", da = "Bedrifter" }
L.TRACKER_HEADER_OBJECTIVE = { en = "Objectives", da = "Mål" }
L.TRACKER_HEADER_DUNGEON = { en = "Dungeon", da = "Fangehul" }
L.TRACKER_HEADER_BONUS_OBJECTIVES = { en = "Bonus Objectives", da = "Bonusmål" }

-- Professions window: book page (K)
L.TRADE_SKILLS = { en = "Professions", da = "Håndværk", by = "claude-opus-5-5" }
L.PROFESSIONS_FIRST_PROFESSION = { en = "First Profession", da = "Første Håndværk", by = "claude-opus-5-5" }
L.PROFESSIONS_SECOND_PROFESSION = { en = "Second Profession", da = "Andet Håndværk", by = "claude-opus-5-5" }
L.PROFESSIONS_MISSING_PROFESSION = { en = "Visit a profession trainer in a major city to learn a new profession. You may have two professions. You may have any combination of gathering and production professions.", da = "Besøg en håndværkslærer i en storby for at lære et nyt håndværk. Du kan have to håndværk i enhver kombination af indsamlings- og produktionshåndværk.", by = "claude-opus-5-5" }
L.PROFESSIONS_COOKING = { en = "Cooking", da = "Madlavning", by = "claude-opus-5-5" }
L.PROFESSIONS_COOKING_MISSING = { en = "Visit a trainer to learn cooking. Cooking lets you learn recipes to create food that heals you out of combat and grants you temporary buffs.", da = "Besøg en lærer for at lære madlavning. Med madlavning lærer du opskrifter på mad, der heler dig uden for kamp og giver midlertidige forstærkninger.", by = "claude-opus-5-5" }
L.PROFESSIONS_FIRST_AID = { en = "First Aid", da = "Førstehjælp", by = "claude-opus-5-5" }
L.PROFESSIONS_FIRST_AID_MISSING = { en = "Visit a trainer to learn first aid.  First aid lets you turn cloth into bandages for healing yourself and others.", da = "Besøg en lærer for at lære førstehjælp. Med førstehjælp laver du stof om til bandager, der heler dig selv og andre.", by = "claude-opus-5-5" }
L.PROFESSIONS_FISHING = { en = "Fishing", da = "Fiskeri", by = "claude-opus-5-5" }
L.PROFESSIONS_FISHING_MISSING = { en = "Visit a trainer to learn fishing.  Fishing lets you catch fish and other strange things from water.  Fish can be cooked into delicious meals with the Cooking skill.", da = "Besøg en lærer for at lære fiskeri. Med fiskeri fanger du fisk og andre mærkelige ting op af vandet. Fisk kan tilberedes til lækre måltider med madlavning.", by = "claude-opus-5-5" }
L.PROFESSIONS_HELP_1 = { en = "You can learn two primary professions from trainers found in settlements and cities.\\n\\nOne gathering and one crafting profession is recommended for new players.", da = "Du kan lære to primære håndværk hos lærere i bosættelser og byer.\n\nNye spillere anbefales ét indsamlingshåndværk og ét produktionshåndværk.", by = "claude-opus-5-5" }
L.PROFESSIONS_HELP_2 = { en = "Everyone can learn these professions.\n\nYou can find trainers for them in some settlements and cities.", da = "Alle kan lære disse håndværk.\n\nDu finder lærere til dem i nogle bosættelser og byer.", by = "claude-opus-5-5" }
L.UNLEARN_SKILL_TOOLTIP = { en = "Unlearn this profession.", da = "Aflær dette håndværk.", by = "claude-opus-5-5" }
L.CAP_REACHED_TRIAL = { en = "Free Trial cap reached.", da = "Grænsen for prøveversionen er nået.", by = "claude-opus-5-5" }
L.APPRENTICE = { en = "Apprentice", da = "Lærling", by = "claude-opus-5-5" }
L.JOURNEYMAN = { en = "Journeyman", da = "Svend", by = "claude-opus-5-5" }
L.EXPERT = { en = "Expert", da = "Ekspert", by = "claude-opus-5-5" }
L.ARTISAN = { en = "Artisan", da = "Fagmand", by = "claude-opus-5-5" }
L.MASTER = { en = "Master", da = "Mester", by = "claude-opus-5-5" }
L.GRAND_MASTER = { en = "Grand Master", da = "Stormester", by = "claude-opus-5-5" }

-- Collections window (mounts, pets, toys, heirlooms, appearances)
L.MOUNTS = { en = "Mounts", da = "Mounts", by = "claude-sonnet-5-5" }
L.PET_JOURNAL = { en = "Pet Journal", da = "Kæledyrsjournal", by = "claude-sonnet-5-5" }
L.TOY_BOX = { en = "Toy Box", da = "Legetøjskiste", by = "claude-sonnet-5-5" }
L.HEIRLOOMS = { en = "Heirlooms", da = "Arvestykker", by = "claude-sonnet-5-5" }
L.WARDROBE = { en = "Appearances", da = "Udseender", by = "claude-sonnet-5-5" }
L.WARDROBE_ITEMS = { en = "Items", da = "Genstande", by = "claude-sonnet-5-5" }
L.WARDROBE_SETS = { en = "Sets", da = "Sæt", by = "claude-sonnet-5-5" }
L.COLLECTED = { en = "Collected", da = "Samlet", by = "claude-sonnet-5-5" }
L.NOT_COLLECTED = { en = "Not Collected", da = "Ikke samlet", by = "claude-sonnet-5-5" }
L.COLLECTION_PAGE_NUMBER = { en = "Page %d / %d", da = "Side %d / %d", by = "claude-sonnet-5-5" }
L.SOURCES = { en = "Sources", da = "Kilder", by = "claude-sonnet-5-5" }
L.SEARCH_LOADING_TEXT = { en = "Loading...", da = "Indlæser...", by = "claude-sonnet-5-5" }
L.SEARCH_PROGRESS_BAR_TEXT = { en = "Searching", da = "Søger", by = "claude-sonnet-5-5" }
L.CHECK_ALL = { en = "Check All", da = "Vælg alle", by = "claude-sonnet-5-5" }
L.UNCHECK_ALL = { en = "Uncheck All", da = "Fravælg alle", by = "claude-sonnet-5-5" }
L.EXPANSION_FILTER_TEXT = { en = "Expansion", da = "Udvidelse", by = "claude-sonnet-5-5" }
L.UPGRADE = { en = "Upgrade", da = "Opgrader", by = "claude-sonnet-5-5" }
L.MOUNT = { en = "Mount", da = "Sid op", by = "claude-sonnet-5-5" }
L.SUMMON = { en = "Summon", da = "Tilkald", by = "claude-sonnet-5-5" }
L.PET_DISMISS = { en = "Dismiss", da = "Afvis", by = "claude-sonnet-5-5" }
L.MOUNT_SUMMON_TOOLTIP = { en = "Summons or dismisses your selected mount.", da = "Tilkalder eller afviser din valgte mount.", by = "claude-sonnet-5-5" }
L.MOUNT_UNWRAP_TOOLTIP = { en = "Open to receive your new mount.", da = "Åbn for at få din nye mount.", by = "claude-sonnet-5-5" }
L.UNWRAP = { en = "Unwrap", da = "Pak ud", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_FILTER_TYPE = { en = "Type", da = "Type", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_FILTER_GROUND = { en = "Ground", da = "Land", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_FILTER_FLYING = { en = "Flying", da = "Flyvende", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_FILTER_AQUATIC = { en = "Aquatic", da = "Vand", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_FILTER_RIDEALONG = { en = "Ride Along", da = "Medrejsende", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_FILTER_UNUSABLE = { en = "Unusable", da = "Ubrugelige", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_PLAYER = { en = "Show Character", da = "Vis karakter", by = "claude-sonnet-5-5" }
L.MOUNT_JOURNAL_SUMMON_RANDOM_FAVORITE_MOUNT = { en = "Summon Random\\nFavorite Mount", da = "Tilkald tilfældigt\nfavorit-mount", by = "claude-sonnet-5-5" }
L.TOTAL_MOUNTS = { en = "Total Mounts", da = "Mounts i alt", by = "claude-sonnet-5-5" }
L.ERR_NO_RIDING_SKILL = { en = "You can learn riding and obtain a mount from your riding trainer at level 10", da = "Du kan lære at ride og få en mount hos din ridelærer på niveau 10", by = "claude-sonnet-5-5" }
L.BATTLE_PET_SUMMON = { en = "Summon", da = "Tilkald", by = "claude-sonnet-5-5" }
L.BATTLE_PETS_SUMMON_TOOLTIP = { en = "Summons or dismisses your selected pet.", da = "Tilkalder eller afviser dit valgte kæledyr.", by = "claude-sonnet-5-5" }
L.BATTLE_PETS_UNWRAP_TOOLTIP = { en = "Open to receive your new pet.", da = "Åbn for at få dit nye kæledyr.", by = "claude-sonnet-5-5" }
L.BATTLE_PET_FAVORITE = { en = "Set Favorite", da = "Gør til favorit", by = "claude-sonnet-5-5" }
L.BATTLE_PET_UNFAVORITE = { en = "Remove Favorite", da = "Fjern favorit", by = "claude-sonnet-5-5" }
L.BATTLE_PET_NOT_TRADABLE = { en = "This pet is not tradeable.", da = "Dette kæledyr kan ikke handles.", by = "claude-sonnet-5-5" }
L.BATTLE_PET_RELEASE = { en = "Release", da = "Slip fri", by = "claude-sonnet-5-5" }
L.BATTLE_PETS_TOTAL_PETS = { en = "Total Pets", da = "Kæledyr i alt", by = "claude-sonnet-5-5" }
L.BATTLE_PETS_TOTAL_PETS_TOOLTIP = { en = "Total number of pets owned.", da = "Det samlede antal kæledyr, du ejer.", by = "claude-sonnet-5-5" }
L.PET_JOURNAL_CARD_NAME_DEFAULT = { en = "Select a pet from the list on the left.", da = "Vælg et kæledyr på listen til venstre.", by = "claude-sonnet-5-5" }
L.PET_JOURNAL_SUMMON_RANDOM_FAVORITE_PET = { en = "Summon Random\\nFavorite Pet", da = "Tilkald tilfældigt\nfavoritkæledyr", by = "claude-sonnet-5-5" }
L.PET_JOURNAL_FILTER_USABLE_ONLY = { en = "Usable Only", da = "Kun brugbare", by = "claude-sonnet-5-5" }
L.PET_JOURNAL_READONLY = { en = "Locked", da = "Låst", by = "claude-sonnet-5-5" }
L.TOTAL_TOYS = { en = "Total Toys", da = "Legetøj i alt", by = "claude-sonnet-5-5" }
L.TOYBOX_FAVORITE_HELP = { en = "Right-click to favorite a toy. Favorite toys are pinned to the first page.", da = "Højreklik for at gøre legetøj til favorit. Favoritter sidder fast på første side.", by = "claude-sonnet-5-5" }
L.TOYBOX_MOUSEWHEEL_PAGING_HELP = { en = "Tip: You can use your mouse wheel to quickly page through the Toy Box.", da = "Tip: Brug musehjulet til hurtigt at bladre gennem legetøjskisten.", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_HEAD = { en = "Head", da = "Hoved", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_SHOULDER = { en = "Shoulder", da = "Skuldre", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_CHEST = { en = "Chest", da = "Bryst", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_BACK = { en = "Back", da = "Ryg", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_LEGS = { en = "Legs", da = "Ben", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_TRINKETS_RINGS_AND_NECKLACES = { en = "Trinkets, Rings & Necklaces", da = "Smykker, ringe og halskæder", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_CATEGORY_WEAPON = { en = "Weapons", da = "Våben", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_JOURNAL_TUTORIAL_UPGRADE = { en = "This is the max level of the heirloom. You can raise this level by using special upgrade tokens.", da = "Dette er arvestykkets højeste niveau. Du kan hæve niveauet med særlige opgraderingsmærker.", by = "claude-sonnet-5-5" }
L.HEIRLOOMS_PVP = { en = "PvP", da = "PvP", by = "claude-sonnet-5-5" }
L.TRANSMOG_ITEM_SET_FAVORITE = { en = "Set Favorite", da = "Gør til favorit", by = "claude-sonnet-5-5" }
L.TRANSMOG_ITEM_UNSET_FAVORITE = { en = "Remove Favorite", da = "Fjern favorit", by = "claude-sonnet-5-5" }
L.TRANSMOG_SETS_FAVORITE_WITH_DESCRIPTION = { en = "Set Favorite (%s)", da = "Gør til favorit (%s)", by = "claude-sonnet-5-5" }
L.TRANSMOG_SETS_UNFAVORITE_WITH_DESCRIPTION = { en = "Remove Favorite (%s)", da = "Fjern favorit (%s)", by = "claude-sonnet-5-5" }
L.TRANSMOG_SETS_TAB_TUTORIAL = { en = "View all the appearance sets you can collect for your class here.", da = "Her kan du se alle udseendesæt, du kan samle til din klasse.", by = "claude-sonnet-5-5" }
L.TRANSMOG_SET_GRANTS_PRECEDING_VARIANTS = { en = "Completing this appearance set unlocks all preceding set variants.", da = "Når du fuldfører dette udseendesæt, låses alle tidligere varianter af sættet op.", by = "claude-sonnet-5-5" }
L.TRANSMOG_SET_PVE = { en = "PvE", da = "PvE", by = "claude-sonnet-5-5" }
L.TRANSMOG_SET_PVP = { en = "PvP", da = "PvP", by = "claude-sonnet-5-5" }
L.TRANSMOG_SHOW_ALL_FACTIONS = { en = "All Factions", da = "Alle fraktioner", by = "claude-sonnet-5-5" }
L.TRANSMOG_SHOW_ALL_RACES = { en = "All Races", da = "Alle racer", by = "claude-sonnet-5-5" }
L.WARDROBE_NO_SEARCH = { en = "Search is not available for this category.", da = "Søgning er ikke tilgængelig for denne kategori.", by = "claude-sonnet-5-5" }
L.WARDROBE_TRACKING_TUTORIAL = { en = "You have not collected this appearance yet! Shift Click to begin tracking it.", da = "Du har ikke samlet dette udseende endnu! Skift-klik for at begynde at spore det.", by = "claude-sonnet-5-5" }
L.ITEM_SET_NAME = { en = "%s (%d/%d)", da = "%s (%d/%d)", by = "claude-sonnet-5-5" }
L.HEADSLOT = { en = "Head", da = "Hoved", by = "claude-sonnet-5-5" }
L.SHOULDERSLOT = { en = "Shoulders", da = "Skuldre", by = "claude-sonnet-5-5" }
L.BACKSLOT = { en = "Back", da = "Ryg", by = "claude-sonnet-5-5" }
L.HANDSSLOT = { en = "Hands", da = "Hænder", by = "claude-sonnet-5-5" }
L.MAINHANDSLOT = { en = "Main Hand", da = "Primær Hånd", by = "claude-sonnet-5-5" }
L.LEFTSHOULDERSLOT = { en = "Left Shoulder", da = "Venstre Skulder", by = "claude-sonnet-5-5" }
L.RIGHTSHOULDERSLOT = { en = "Right Shoulder", da = "Højre Skulder", by = "claude-sonnet-5-5" }
