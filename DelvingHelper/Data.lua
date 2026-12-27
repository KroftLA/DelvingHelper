-- ============================================================================
-- DelvingHelper - Data.lua
-- Dedicated Delving Writs Farming Database, Rotation Pools & Malice Guide
-- Version 1.5.49 (Strict 7-bit ASCII only)
-- ============================================================================

DelvingHelper = DelvingHelper or {};
DelvingHelper.Data = {};

local D = DelvingHelper.Data;

-- ----------------------------------------------------------------------------
-- Delving Writ Yields & Wrappers
-- ----------------------------------------------------------------------------
D.WritYields = {
    { tier = "Tiers 1 - 3",   writsPerRun = "10 - 20 Writs",   difficulty = "Easy",      recommended = "Warm-up / T1 speedrun" },
    { tier = "Tiers 4 - 6",   writsPerRun = "35 - 50 Writs",   difficulty = "Moderate",  recommended = "Fast farming for mid gear" },
    { tier = "Tiers 7 - 9",   writsPerRun = "70 - 90 Writs",   difficulty = "High",      recommended = "Qualifies for 500-Writ Weekly Wrapper" },
    { tier = "Tiers 10 - 12", writsPerRun = "110 - 150 Writs",  difficulty = "Maximum",   recommended = "Top efficiency + 1000-Writ Weekly Wrapper" },
};

-- ----------------------------------------------------------------------------
-- Days & Pools
-- ----------------------------------------------------------------------------
D.Days = {
    [1] = { id = 1, name = "Day 1 (Monday)",    short = "Day 1" },
    [2] = { id = 2, name = "Day 2 (Tuesday)",   short = "Day 2" },
    [3] = { id = 3, name = "Day 3 (Wednesday)", short = "Day 3" },
    [4] = { id = 4, name = "Day 4 (Thursday)",  short = "Day 4" },
    [5] = { id = 5, name = "Day 5 (Friday)",    short = "Day 5" },
    [6] = { id = 6, name = "Day 6 (Saturday)",  short = "Day 6" },
    [7] = { id = 7, name = "Day 7 (Sunday)",    short = "Day 7" },
};

-- ----------------------------------------------------------------------------
-- Hubs (Delving Writ hubs across Cardolan, Gundabad, Umbar & Annak-Khurfu)
-- ----------------------------------------------------------------------------
D.Hubs = {
    { id = "all",       name = "All Delvings" },
    { id = "bloody_eagle", name = "The Bloody Eagle" },
    { id = "cardolan",  name = "Cardolan (Herne/Andrath)" },
    { id = "urmakh",    name = "Umbar (Urmakh)" },
    { id = "ambarul",   name = "The Valley of Ikorban" },
    { id = "warroom",   name = "Annak-Khurfu (War Room)" },
    { id = "favorites", name = "Favorite Missions" },
};

-- ----------------------------------------------------------------------------
-- Master NPC Locations for Delving Writs
-- ----------------------------------------------------------------------------
D.NPCLocations = {
    {
        name = "Mission Giver (The Bloody Eagle)",
        role = "Umbar Delving Missions Bestower",
        hub = "The Bloody Eagle",
        area = "The Bloody Eagle (Umbar Baharbel)",
        coords = "21.4S, 97.4W",
        travel = "Travel to Umbar Baharbel, enter The Bloody Eagle tavern.",
    },
    {
        name = "Delving Mission Quartermaster (Mattugard)",
        role = "Delving Gems and Writs Barter NPC",
        hub = "Gundabad",
        area = "Mattugard (Near Mission Giver)",
        coords = "45.4S, 114.8W",
        travel = "Barter Delving Writs for Gundabad delve rewards and enhancements.",
    },
    {
        name = "Hithriel (Herne)",
        role = "Cardolan Delving Missions Bestower",
        hub = "Cardolan",
        area = "Herne",
        coords = "50.1S, 44.7W",
        travel = "Swift travel from South Bree or Mossward to Herne. Inside the Crossway House.",
    },

    {
        name = "Baglan (Andrath)",
        role = "Cardolan Delving Missions Bestower",
        hub = "Cardolan",
        area = "Andrath",
        coords = "37.6S, 49.8W",
        travel = "Located along the Greenway road at Andrath in north Cardolan.",
    },

    {
        name = "Mission Giver (Urmakh)",
        role = "Umbar Delving Missions Bestower",
        hub = "Umbar",
        area = "Urmakh / Umbar-mokh",
        coords = "17.9S, 95.2W",
        travel = "Travel to Umbar Baharbel, then proceed to the upper camp at Urmakh.",
    },
    {
        name = "Setokuli (Ambarul)",
        role = "Valley of Ikorban Delving Missions Bestower",
        hub = "The Valley of Ikorban",
        area = "Ambarul, Valley of Ikorban",
        coords = "21.7S, 80.9W",
        travel = "Travel to Ambarul in the Valley of Ikorban and speak with Setokuli.",
    },
    {
        name = "Khadamul (Iridir)",
        role = "Valley of Ikorban Delving Missions Bestower",
        hub = "The Valley of Ikorban",
        area = "Ambarul, Valley of Ikorban",
        coords = "21.7S, 80.9W",
        travel = "Travel to Iridir in Ambarul and speak with Khadamul.",
    },
    {
        name = "Ashami (Maurush)",
        role = "Valley of Ikorban Delving Missions Bestower",
        hub = "The Valley of Ikorban",
        area = "Maurush, Valley of Ikorban",
        coords = "23.2S, 62.8W",
        travel = "Return to Maurush and speak with Ashami.",
    },
    {
        name = "Mission Giver (Clegur)",
        role = "Swanfleet Delving Missions Bestower",
        hub = "Swanfleet",
        area = "Clegur (Central Camp)",
        coords = "65.0S, 26.2W",
        travel = "Swift travel from Herne or Mossward to Clegur.",
    },
    {
        name = "Mission Giver (Clegur - Watch-towers)",
        role = "Swanfleet Delving Missions Bestower",
        hub = "Swanfleet",
        area = "Clegur / Caras Gelebren",
        coords = "65.0S, 29.3W",
        travel = "Located west of Clegur central camp toward the watch-towers.",
    },
    {
        name = "Delving Mission Quartermaster (Bree)",
        role = "Delving Writs Barter at Bree Skirmish Camp",
        hub = "Bree-land",
        area = "South Bree Skirmish Camp",
        coords = "32.2S, 50.3W",
        travel = "South gate of Bree, at the Skirmish Camp quartermaster pavilion.",
    },
};

-- ----------------------------------------------------------------------------
-- Delving Malice Variants (6-Cycle)
-- ----------------------------------------------------------------------------
D.MaliceVariants = {
    [1] = {
        id = 1,
        title = "Variant 1 - Malice of Dread and Flame",
        tagline = "Fiery Puddles and Persistent Dread",
        recommendedPotions = "Fire Defence Scrolls, Hope Tokens",
        tactics = "Avoid orange flame puddles upon monster death. Use Hope tokens if Dread drains your morale.",
        tiers = {
            { range = "T1 - T3",   hazard = "Dread aura (+2 Dread) permanently reduces max morale and increases miss chance." },
            { range = "T4 - T6",   hazard = "Defeated foes burst into lingering flame puddles, ticking fire damage every 2s." },
            { range = "T7 - T9",   hazard = "Minion death triggers explosive fire blast damaging nearby allies within 5m." },
            { range = "T10 - T12", hazard = "Sauron's Flaming Wrath drops meteors periodically on player coordinates." },
        }
    },
    [2] = {
        id = 2,
        title = "Variant 2 - Malice of Corruption and Shadow",
        tagline = "Damage Reflection and Shadow Buffs",
        recommendedPotions = "Corruption Removal Skills, Shadow Mitigation",
        tactics = "Immediately remove Corruption buffs from elites before bursting. Watch for the 15% damage reflect barrier!",
        tiers = {
            { range = "T1 - T3",   hazard = "Enemies periodically gain Corruption stacks (+5% Outgoing Damage per stack)." },
            { range = "T4 - T6",   hazard = "Defeated foes pool lingering shadow mist, slowing movement by 40% and ticking shadow damage." },
            { range = "T7 - T9",   hazard = "Elites activate a Shadow Ward reflecting 15% of all received damage back to the attacker." },
            { range = "T10 - T12", hazard = "Shadow Vortex periodically pulls the player toward the enemy leader." },
        }
    },
    [3] = {
        id = 3,
        title = "Variant 3 - Malice of Disease and Rot",
        tagline = "Healing Debuffs and Spreading Plague",
        recommendedPotions = "Disease Potions and Confections",
        tactics = "Drink Disease Potions as soon as Rot appears. The healing debuff cuts incoming heals by 30%.",
        tiers = {
            { range = "T1 - T3",   hazard = "Basic enemy attacks apply minor disease damage-over-time (stacking up to 3x)." },
            { range = "T4 - T6",   hazard = "Diseased clouds linger on defeat, slashing all incoming and outgoing healing by 30%." },
            { range = "T7 - T9",   hazard = "Virulent Plague jumps between targets, resetting dot timers on player and pets." },
            { range = "T10 - T12", hazard = "Putrefaction pulses pulse every 25s, sapping both Morale and Power rapidly." },
        }
    },
    [4] = {
        id = 4,
        title = "Variant 4 - Malice of Pestilence and Poison",
        tagline = "Lethal Venom and Crevice Eruptions",
        recommendedPotions = "Poison Potions, Acid/Poison Resistance",
        tactics = "Cleanse poison dots immediately. Keep moving away from toxic geysers that erupt from cavern floor.",
        tiers = {
            { range = "T1 - T3",   hazard = "Subtle venom coats enemy daggers, increasing critical strike chance against player." },
            { range = "T4 - T6",   hazard = "Poison puddles erupt from the floor, inflicting heavy Nature/Poison ticks over 12s." },
            { range = "T7 - T9",   hazard = "Poison puddles heal nearby enemies for 2% max morale per tick while damaging you." },
            { range = "T10 - T12", hazard = "Toxic Nova detonates whenever an Elite boss drops below 50% health." },
        }
    },
    [5] = {
        id = 5,
        title = "Variant 5 - Malice of Wounds and Bloodlust",
        tagline = "Enraged Mobs and Hemorrhaging Wounds",
        recommendedPotions = "Wound Potions, Stun/Daze CC",
        tactics = "Stun low-health enemies when they enrage. Cleanse deep gash wounds before sprinting.",
        tiers = {
            { range = "T1 - T3",   hazard = "Critical hits against player inflict Deep Gash wounds that tick physical damage." },
            { range = "T4 - T6",   hazard = "Enemies gain +35% Attack Speed and +25% Damage when reduced below 30% Morale." },
            { range = "T7 - T9",   hazard = "Heavy Arterial Bleed ticks multiply by 2x whenever the player moves or sprints." },
            { range = "T10 - T12", hazard = "Blood Feast: When any minion dies, the nearest Elite heals for 15% max morale." },
        }
    },
    [6] = {
        id = 6,
        title = "Variant 6 - Malice of Fear and Terror",
        tagline = "Stun Roots and Terror Waves",
        recommendedPotions = "Fear Potions, Stun Breaks (Find Footing)",
        tactics = "Keep stun-break skills ready when entering combat. Turn away from Sauron's Gaze immediately!",
        tiers = {
            { range = "T1 - T3",   hazard = "Terror auras cause involuntary trembling, increasing skill induction times by 20%." },
            { range = "T4 - T6",   hazard = "Sudden Dread roots player in place for 3s when combat begins." },
            { range = "T7 - T9",   hazard = "Terror Waves pulse outward from Elites every 20s, draining morale and induction time." },
            { range = "T10 - T12", hazard = "Gaze of Sauron: Stares directly at player. Looking at boss inflicts a 6s petrify stun." },
        }
    },
};

-- ----------------------------------------------------------------------------
-- CURATED BURGLAR STEALTH WRIT MISSIONS (Verified Speedrun Routes)
-- Specifically tailored for Burglar stealth skipping trash to maximize Delving Writs
-- ----------------------------------------------------------------------------
-- ----------------------------------------------------------------------------
-- One record per mission. Days are listed separately for the Burglar list
-- and the standard daily pools. The tables below are built from this catalog.
-- ----------------------------------------------------------------------------
D.Missions = {
    {
        name = "Mission: The Beast of Belfalas",
        shortName = "The Beast of Belfalas",
        hub = "bloody_eagle",
        travelLabel = "Bloody Eagle",
        travelSkillId = "0x700697F2", -- Return to the Bloody Eagle Tavern
        hubName = "The Bloody Eagle",
        npc = "Mission Giver",
        coords = "21.4S, 97.4W",
        location = "The Bloody Eagle",
        isSpeedrun = true,
        writRating = "Fast (~2m)",
        estTime = "~2 min",
        objective = "Navigate through the shadows, defeat the beast boss, and open the delving chest.",
        tip = "BURGLAR RUSH: Stealth through the shadows directly to the beast boss, assassinate it and claim the delving chest.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 0,
        dailyDays = { 1, 2, 3, 4, 5, 6, 7 },
        dailyPos = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1 },
        dailyTip = "Stealth or fight through shadows directly to the beast boss, defeat it, and claim the delving chest.",
    },
    {
        name = "Mission: Stirring of Spirits",
        shortName = "Stirring of Spirits",
        hub = "cardolan",
        hubName = "Cardolan (Andrath)",
        npc = "Baglan",
        travelLabel = "Andrath",
        travelSkillId = "0x7006323D", -- Return to Andrath
        coords = "37.6S, 49.8W",
        location = "Andrath",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Infiltrate spirits cavern in stealth, defeat shadow boss.",
        tip = "BURGLAR RUSH: Stealth through shadows past roaming spirits directly to boss, assassinate, open delve chest.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 4,
        dailyDays = { 1, 2, 3, 5, 6, 7 },
        dailyPos = { [1] = 14, [2] = 3, [3] = 3, [5] = 2, [6] = 2, [7] = 11 },
        dailyTip = "Compact underground layout. Run directly to the boss chamber, eliminate boss, and loot the delving chest.",
        dailyOverride = {
            [2] = {
                objective = "Stealth through shadows to boss and defeat him.",
                tip = "BURGLAR RUSH: Stealth through shadows past roaming spirits directly to boss, assassinate, open delve chest.",
            },
            [6] = {
                writRating = "EXTREME (~65 Writs/min)",
            },
        },
    },
    {
        name = "Mission: The Tearful Tomb",
        shortName = "The Tearful Tomb",
        hub = "cardolan",
        hubName = "Cardolan (Andrath)",
        npc = "Baglan",
        travelLabel = "Andrath",
        travelSkillId = "0x7006323D", -- Return to Andrath
        coords = "37.6S, 49.8W",
        location = "Andrath",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Infiltrate tomb in stealth, defeat tomb guardian.",
        tip = "BURGLAR RUSH: Stealth through tomb corridors directly to the inner chamber, assassinate boss, open delve chest.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 4,
        dailyDays = { 1, 2, 3, 5, 6, 7 },
        dailyPos = { [1] = 15, [2] = 4, [3] = 4, [5] = 3, [6] = 3, [7] = 12 },
        dailyTip = "Compact tomb layout. Stealth straight to the inner sanctum, eliminate tomb guardian, and claim delve chest.",
        dailyOverride = {
            [2] = {
                tip = "BURGLAR RUSH: Stealth through tomb corridors directly to the inner chamber, assassinate boss, open delve chest.",
            },
            [6] = {
                writRating = "EXTREME (~65 Writs/min)",
            },
        },
    },
    {
        name = "Mission: The Nettinglade",
        shortName = "The Nettinglade",
        hub = "cardolan",
        hubName = "Cardolan (Andrath)",
        npc = "Baglan",
        travelLabel = "Andrath",
        travelSkillId = "0x7006323D", -- Return to Andrath
        coords = "37.6S, 49.8W",
        location = "Andrath",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5-2m)",
        estTime = "~1.5-2 min",
        objective = "Free 8 elves from spider cocoons.",
        tip = "BURGLAR TRICK: Stealth through the spider glade, free the 8 cocooned elves without aggroing extra spiders, and claim the delving chest.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 4,
        dailyDays = { 1, 2, 3, 4, 5, 6 },
        dailyPos = { [1] = 16, [2] = 11, [3] = 11, [4] = 10, [5] = 6, [6] = 4 },
        dailyWritRating = "EXTREME (~55 Writs/min)",
        dailyTip = "Stealth or fight through the spider glade, free 8 cocooned elves, and claim the delving chest.",
    },
    {
        name = "Mission: Siege-breaking",
        shortName = "Siege-breaking",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "Top Speed (~2m)",
        estTime = "~2 min",
        objective = "Infiltrate siege camp in stealth, burn all siege engines.",
        tip = "BURGLAR RUSH: Stealth through camp between patrollers, burn all siege weapons without pulling aggro, loot delve chest.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 4,
        dailyDays = { 1, 2, 3, 4, 6 },
        dailyPos = { [1] = 17, [2] = 2, [3] = 1, [4] = 11, [6] = 5 },
    },
    {
        name = "Mission: Reclaiming the Vale-watch",
        shortName = "Reclaiming the Vale-watch",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Mound Interactions (~2m)",
        estTime = "~2 min",
        objective = "Search and interact with earth mounds throughout the Vale-watch.",
        tip = "BURGLAR TRICK: Stealth between earth mounds, interact with all mounds while avoiding mob detection, loot delve chest.",
        burglarDays = { 4 },
        burglarDayId = 4,
        dailyDays = { 4 },
        dailyPos = { [4] = 4 },
        dailyWritRating = "HIGH (~45 Writs/min)",
        dailyTip = "Stealth between earth mounds, interact with all mounds while avoiding mob detection, loot delve chest.",
    },
    {
        name = "Mission: The Bloody Ritual",
        shortName = "The Bloody Ritual",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth to the ritual sites and destroy 2 blood obelisks.",
        tip = "BURGLAR RUSH: Stealth through the ritual grounds directly to both obelisks, destroy them to disrupt the ritual, and claim the delving chest.",
        burglarDays = { 4 },
        burglarDayId = 4,
        dailyDays = { 4 },
        dailyPos = { [4] = 5 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through the ritual grounds directly to both obelisks, destroy them to disrupt the ritual, and claim the delving chest.",
    },
    {
        name = "Mission: Two Heads are Deadlier",
        shortName = "Two Heads are Deadlier",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth directly to the two-headed ettin boss and defeat him.",
        tip = "BURGLAR RUSH: Stealth through the area straight to the two-headed boss, assassinate him, and claim the delving chest.",
        burglarDays = { 4 },
        burglarDayId = 4,
        dailyDays = { 4 },
        dailyPos = { [4] = 6 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through the area straight to the two-headed boss, assassinate him, and claim the delving chest.",
    },
    {
        name = "Mission: The Vale-watch Rescue",
        shortName = "The Vale-watch Rescue",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Rescue (~2m)",
        estTime = "~2 min",
        objective = "Free and rescue 4 captured dwarves.",
        tip = "BURGLAR TRICK: Move in stealth between cages and enemy groups, rescue all 4 captive dwarves, and claim the delving chest.",
        burglarDays = { 5 },
        burglarDayId = 5,
        dailyDays = { 5 },
        dailyPos = { [5] = 4 },
        dailyTip = "Move through enemy groups, rescue all 4 captive dwarves, and claim the delving chest.",
    },
    {
        name = "Mission: Raiders From Gundabad",
        shortName = "Raiders From Gundabad",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Boss Only (~1.5m)",
        estTime = "~1.5-2 min",
        objective = "Reach bottom clearing, wait for boss Marshun without engaging arriving adds, and defeat him.",
        tip = "BURGLAR TRICK: Move in stealth to the very bottom of the glade. Do not pull arriving waves of mobs! Wait for boss Marshun to arrive, assassinate him, and loot the delving chest.",
        burglarDays = { 5 },
        burglarDayId = 5,
        dailyDays = { 5 },
        dailyPos = { [5] = 5 },
        dailyTip = "Go straight to the bottom of the clearing. Avoid fighting arriving mob waves! Wait for boss Marshun, defeat him, and claim the delving chest.",
    },
    {
        name = "Mission: The Beast of Misthallow",
        shortName = "The Beast of Misthallow",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Find and defeat the beast boss in Misthallow.",
        tip = "BURGLAR RUSH: Stealth through Misthallow, locate and assassinate the beast boss, claim delving chest.",
        burglarDays = { 6 },
        burglarDayId = 6,
    },
    {
        name = "Mission: The Snows of Ker Brein",
        shortName = "The Snows of Ker Brein",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Find and defeat the boss in Ker Brein.",
        tip = "BURGLAR RUSH: Stealth through the snows of Ker Brein, find and assassinate the boss, claim delving chest.",
        burglarDays = { 6 },
        burglarDayId = 6,
    },
    {
        name = "Mission: The Great Goblin's Treasure",
        shortName = "The Great Goblin's Treasure",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Lever & Boss (~2m)",
        estTime = "~2 min",
        objective = "Pull lever, open treasure chest, then defeat boss.",
        tip = "BURGLAR TRICK: Stealth to the lever and pull it, sneak to the treasure chest and open it, then assassinate the boss!",
        burglarDays = { 6 },
        burglarDayId = 6,
    },
    {
        name = "Mission: The Matron of the High Pass",
        shortName = "The Matron of the High Pass",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        objective = "Stealth to the boss and defeat her.",
        tip = "BURGLAR RUSH: Stealth through the high pass directly to the boss and assassinate her.",
        burglarDays = { 7 },
        burglarDayId = 7,
    },
    {
        name = "Mission: The Accursed Flame",
        shortName = "The Accursed Flame",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "Situational (~1.5m)",
        estTime = "~1.5 min",
        objective = "Reach the cursed pyre in stealth, ignite bonfire without triggering boss.",
        tip = "BURGLAR TRICK: Stealth to boss room without aggroing boss. Ignite bonfire from max range. If detected or disrupted on 1st try, skip mission!",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 7,
        dailyDays = { 1, 2, 3, 4, 5, 7 },
        dailyPos = { [1] = 5, [2] = 9, [3] = 7, [4] = 12, [5] = 10, [7] = 2 },
        dailyTip = "Stealth to boss room without aggroing boss. Ignite bonfire from max range.",
        dailyOverride = {
            [3] = {
                tip = "BURGLAR TRICK: Stealth to boss room without aggroing boss. Ignite bonfire from max range. If detected or disrupted on 1st try, skip mission!",
            },
            [4] = {
                tip = "BURGLAR TRICK: Stealth to boss room without aggroing boss. Ignite bonfire from max range. If detected or disrupted on 1st try, skip mission!",
            },
            [5] = {
                tip = "BURGLAR TRICK: Stealth to boss room without aggroing boss. Ignite bonfire from max range. If detected or disrupted on 1st try, skip mission!",
            },
        },
    },
    {
        name = "Mission: Crown of Caranost",
        shortName = "Crown of Caranost",
        hub = "cardolan",
        hubName = "Cardolan (Andrath)",
        npc = "Baglan",
        travelLabel = "Andrath",
        travelSkillId = "0x7006323D", -- Return to Andrath
        coords = "37.6S, 49.8W",
        location = "Andrath",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Reach the boss and defeat him.",
        tip = "BURGLAR RUSH: Stealth directly to the main boss and assassinate him.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 7,
        dailyDays = { 1, 2, 3, 4, 5, 6, 7 },
        dailyPos = { [1] = 6, [2] = 6, [3] = 2, [4] = 3, [5] = 7, [6] = 7, [7] = 8 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth directly to the main boss and assassinate him.",
        dailyOverride = {
            [2] = {
                writRating = "Top Speed (~1.5m)",
            },
            [3] = {
                tip = "BURGLAR RUSH: Stealth directly to the main boss and assassinate him.",
                writRating = "Top Speed (~1.5m)",
            },
            [4] = {
                writRating = "EXTREME (~55 Writs/min)",
                location = "Herne",
                hubName = "Cardolan (Herne)",
                tip = "Hug stairs, avoid side corridors, burst warlord on top.",
                objective = "Fight through inner citadel, defeat warlord on high platform.",
                npc = "Hithriel",
                travelLabel = "Cardolan",
                travelSkillId = "0x700634AE", -- Return to Cardolan
                coords = "50.1S, 44.7W",
                estTime = "~1.5-2 min",
            },
            [5] = {
                tip = "BURGLAR RUSH: Stealth directly to the main boss and assassinate him.",
                writRating = "Top Speed (~1.5m)",
            },
            [6] = {
                writRating = "EXTREME (~55 Writs/min)",
                location = "Herne",
                hubName = "Cardolan (Herne)",
                tip = "Skip side wings, take center spiral ramp to top.",
                objective = "Climb Caranost ramparts, eliminate warlord.",
                npc = "Hithriel",
                travelLabel = "Cardolan",
                travelSkillId = "0x700634AE", -- Return to Cardolan
                coords = "50.1S, 44.7W",
                estTime = "~1.5-2 min",
            },
            [7] = {
                objective = "Climb Caranost ramparts, eliminate warlord.",
                writRating = "HIGH (~40 Writs/min)",
                tip = "Skip side wings, take center spiral ramp to top.",
                estTime = "~2 min",
            },
        },
    },
    {
        name = "Mission: Down on the Farm",
        shortName = "Down on the Farm",
        hub = "cardolan",
        hubName = "Cardolan (Andrath)",
        npc = "Baglan",
        travelLabel = "Andrath",
        travelSkillId = "0x7006323D", -- Return to Andrath
        coords = "37.6S, 49.8W",
        location = "Andrath",
        isSpeedrun = true,
        highlightColor = "blue",
        writRating = "Burst Boss (~1.5m)",
        estTime = "~1.5 min",
        objective = "Assassinate the farm boss before he escapes.",
        tip = "BURGLAR TRICK (BLUE BORDER): Cleanse Damage Reflect immediately if active! Must burst boss down fast before he flees, or mission must be restarted.",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 7,
        dailyDays = { 1, 2, 3, 4, 5, 7 },
        dailyPos = { [1] = 7, [2] = 7, [3] = 5, [4] = 13, [5] = 8, [7] = 9 },
        dailyWritRating = "HIGH (~45 Writs/min)",
        dailyTip = "Cleanse Damage Reflect immediately if active! Burst boss down fast before he flees.",
        dailyOverride = {
            [2] = {
                tip = "BURGLAR TRICK (BLUE BORDER): Cleanse Damage Reflect immediately if active! Must burst boss down fast before he flees, or mission must be restarted.",
                writRating = "Burst Boss (~1.5m)",
                highlightColor = "blue",
            },
            [3] = {
                tip = "BURGLAR TRICK (BLUE BORDER): Cleanse Damage Reflect immediately if active! Must burst boss down fast before he flees, or mission must be restarted.",
                writRating = "Burst Boss (~1.5m)",
                highlightColor = "blue",
            },
            [4] = {
                tip = "BURGLAR TRICK (BLUE BORDER): Cleanse Damage Reflect immediately if active! Must burst boss down fast before he flees, or mission must be restarted.",
                writRating = "Burst Boss (~1.5m)",
                highlightColor = "blue",
            },
            [5] = {
                tip = "BURGLAR TRICK (BLUE BORDER): Cleanse Damage Reflect immediately if active! Must burst boss down fast before he flees, or mission must be restarted.",
                writRating = "Burst Boss (~1.5m)",
                highlightColor = "blue",
            },
            [7] = {
                tip = "BURGLAR TRICK (BLUE BORDER): Cleanse Damage Reflect immediately if active! Must burst boss down fast before he flees, or mission must be restarted.",
                writRating = "Burst Boss (~1.5m)",
                highlightColor = "blue",
            },
        },
    },
    {
        name = "Mission: The Ruins of Amon Firn",
        shortName = "The Ruins of Amon Firn",
        hub = "cardolan",
        hubName = "Cardolan (Andrath)",
        npc = "Baglan",
        travelLabel = "Andrath",
        travelSkillId = "0x7006323D", -- Return to Andrath
        coords = "37.6S, 49.8W",
        location = "Andrath",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Assassinate the main boss in a safe spot.",
        tip = "BURGLAR TRICK: Slay main boss. Even with Reflect, pull to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
        burglarDays = { 1, 2, 3, 4, 5, 6, 7 },
        burglarDayId = 7,
        dailyDays = { 1, 2, 3, 4, 5, 7 },
        dailyPos = { [1] = 8, [2] = 8, [3] = 6, [4] = 14, [5] = 9, [7] = 10 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Pull boss to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
        dailyOverride = {
            [2] = {
                tip = "BURGLAR TRICK: Slay main boss. Even with Reflect, pull to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
                writRating = "Top Speed (~1.5m)",
            },
            [3] = {
                tip = "BURGLAR TRICK: Slay main boss. Even with Reflect, pull to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
                writRating = "Top Speed (~1.5m)",
            },
            [4] = {
                tip = "BURGLAR TRICK: Slay main boss. Even with Reflect, pull to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
                writRating = "Top Speed (~1.5m)",
            },
            [5] = {
                tip = "BURGLAR TRICK: Slay main boss. Even with Reflect, pull to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
                writRating = "Top Speed (~1.5m)",
            },
            [7] = {
                tip = "BURGLAR TRICK: Slay main boss. Even with Reflect, pull to safe spot, Riddle CC, go into stealth, purge corruptions, and assassinate!",
                writRating = "Top Speed (~1.5m)",
            },
        },
    },
    {
        name = "Mission: Breaking Bekar-zarakh",
        shortName = "Breaking Bekar-zarakh",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth to the boss and defeat him.",
        tip = "BURGLAR RUSH: Stealth through Bekar-zarakh directly to the boss, assassinate him, and claim the delving chest.",
        burglarDays = { 1 },
        burglarDayId = 1,
        dailyDays = { 1 },
        dailyPos = { [1] = 4 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through Bekar-zarakh directly to the boss and assassinate him.",
    },
    {
        name = "Mission: Emissary at the Goblin-gate",
        shortName = "Emissary at the Goblin-gate",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth to the boss and defeat him.",
        tip = "BURGLAR RUSH: Stealth through Goblin-gate directly to the emissary boss, assassinate him, and claim the delving chest.",
        burglarDays = { 1 },
        burglarDayId = 1,
        dailyDays = { 1 },
        dailyPos = { [1] = 3 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through Goblin-gate directly to the emissary boss and assassinate him.",
    },
    {
        name = "Mission: The Heart of Kidzul-kalah",
        shortName = "The Heart of Kidzul-kalah",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Boss & Loot (~2m)",
        estTime = "~2 min",
        objective = "Stealth to the boss, defeat him, and collect ground relics.",
        tip = "BURGLAR TRICK: Stealth through Kidzul-kalah directly to the boss, eliminate him, loot the ground objects in safety, and claim the delving chest.",
        burglarDays = { 1 },
        burglarDayId = 1,
        dailyDays = { 1 },
        dailyPos = { [1] = 2 },
        dailyWritRating = "HIGH (~45 Writs/min)",
        dailyTip = "Stealth directly to the boss, eliminate him, and collect ground relics.",
    },
    {
        name = "Mission: The Matron of the Keep",
        shortName = "The Matron of the Keep",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "EXTREME (~60 Writs/min)",
        estTime = "~1.5 min",
        objective = "Stealth through the keep directly to the boss and defeat her.",
        tip = "BURGLAR RUSH: Stealth through the keep past all defenders directly to the boss, assassinate, open delve chest.",
        burglarDays = { 2 },
        burglarDayId = 2,
        dailyDays = { 2 },
        dailyPos = { [2] = 5 },
    },
    {
        name = "Mission: Reclaiming the Torrent-spires",
        shortName = "Reclaiming the Torrent-spires",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = false,
        highlightColor = "red",
        writRating = "Hard / Slow (~3.5m)",
        estTime = "~3.5 min",
        objective = "Plant reclaiming banners across the spires (Difficult mission).",
        tip = "RED BORDER ALERT: Difficult mission. Clear hostile mobs to safely interact and plant all required banners.",
        burglarDays = { 2 },
        burglarDayId = 2,
        dailyDays = { 2 },
        dailyPos = { [2] = 10 },
        dailyHighlightColor = "red",
    },
    {
        name = "Mission: Son of the Chieftain",
        shortName = "Son of the Chieftain",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth directly to the warg boss and defeat him.",
        tip = "BURGLAR RUSH: Stealth through the area directly to the warg boss, assassinate him, and claim the delving chest.",
        burglarDays = { 3 },
        burglarDayId = 3,
        dailyDays = { 3 },
        dailyPos = { [3] = 8 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth directly to the warg boss, assassinate him, and claim the delving chest.",
    },
    {
        name = "Mission: The Goblins for Gorgar",
        shortName = "The Goblins for Gorgar",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth to the boss and defeat goblin leader Gorgar.",
        tip = "BURGLAR RUSH: Stealth through the goblin encampment directly to Gorgar, assassinate him, and claim the delving chest.",
        burglarDays = { 3 },
        burglarDayId = 3,
        dailyDays = { 3 },
        dailyPos = { [3] = 9 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through the goblin encampment directly to Gorgar, assassinate him, and claim the delving chest.",
    },
    {
        name = "Mission: The Throne of Tharrazhar",
        shortName = "The Throne of Tharrazhar",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Horin",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth to the throne room and defeat orc leader Graznul.",
        tip = "BURGLAR RUSH: Stealth through Tharrazhar directly to the throne room, assassinate Graznul, and claim the delving chest.",
        burglarDays = { 3 },
        burglarDayId = 3,
        dailyDays = { 3 },
        dailyPos = { [3] = 10 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through Tharrazhar directly to the throne room, assassinate Graznul, and claim the delving chest.",
    },
    {
        name = "Mission: Blockade at Glimmerdeep",
        shortName = "Blockade at Glimmerdeep",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth past the blockade into Glimmerdeep and defeat troll leader Magathlug.",
        tip = "BURGLAR RUSH: Stealth through the blockade barricades directly to the troll boss Magathlug, assassinate him, and claim the delving chest.",
        burglarDays = { 3 },
        burglarDayId = 3,
        dailyDays = { 3 },
        dailyPos = { [3] = 11 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through the blockade barricades directly to the troll boss Magathlug, assassinate him, and claim the delving chest.",
    },
    {
        name = "Mission: The Hand of Gorgar",
        shortName = "The Hand of Gorgar",
        hub = "warroom",
        travelLabel = "Trestlebridge",
        travelSkillId = "0x70059D12", -- Return to Trestlebridge
        hubName = "Annak-Khurfu (War Room)",
        npc = "Ausma",
        coords = "",
        location = "Annak-Khurfu (War Room)",
        isSpeedrun = true,
        writRating = "Top Speed (~1.5m)",
        estTime = "~1.5 min",
        objective = "Stealth to the boss room and defeat orc leader Hand of Gorgar.",
        tip = "BURGLAR RUSH: Stealth through the fortress directly to the Hand of Gorgar, assassinate him, and claim the delving chest.",
        burglarDays = { 3 },
        burglarDayId = 3,
        dailyDays = { 3 },
        dailyPos = { [3] = 12 },
        dailyWritRating = "EXTREME (~60 Writs/min)",
        dailyTip = "Stealth through the fortress directly to the Hand of Gorgar, assassinate him, and claim the delving chest.",
    },
    {
        name = "Mission: The Forgotten Cache",
        shortName = "The Forgotten Cache",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "EXTREME (~60 Writs/min)",
        estTime = "~1.5-2 min",
        objective = "Rush into bandit cavern, open ancient chest, defeat chieftain.",
        tip = "BEST DELVING WRIT RUN. Hug right wall, skip trash, burn boss.",
        dailyDays = { 1 },
        dailyPos = { [1] = 9 },
    },
    {
        name = "Mission: The Rescue of the Scribe",
        shortName = "The Rescue of the Scribe",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~45 Writs/min)",
        estTime = "~2-2.5 min",
        objective = "Free captured scholar from cage, defeat jailor.",
        tip = "Clear jailor immediately, open cage. Very high writ output.",
        dailyDays = { 1 },
        dailyPos = { [1] = 10 },
    },
    {
        name = "Mission: A Day in the City",
        shortName = "A Day in the City",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Patrol ancient city ruins, defeat scout patrols and leader.",
        tip = "Open space. Group packs together for rapid AoE cleave.",
        dailyDays = { 1 },
        dailyPos = { [1] = 11 },
    },
    {
        name = "Mission: Danger on the Southway",
        shortName = "Danger on the Southway",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Clear 3 highway ambushes and defeat highwayman boss.",
        tip = "Spread out along road. Mount up between packs if possible.",
        dailyDays = { 1 },
        dailyPos = { [1] = 12 },
    },
    {
        name = "Mission: What Was Lost",
        shortName = "What Was Lost",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "POOR (~18 Writs/min)",
        estTime = "~5 min",
        objective = "Collect 10 scattered relics across multi-level ruins.",
        tip = "Slow relic collection. Skip for speed farming if in a hurry.",
        dailyDays = { 1 },
        dailyPos = { [1] = 13 },
    },
    {
        name = "Mission: The Vale of the Dead",
        shortName = "The Vale of the Dead",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~45 Writs/min)",
        estTime = "~2 min",
        objective = "Defeat 8 wights and wight lord.",
        tip = "Use Westernesse damage or oils. Wights melt to Light/Fire.",
        dailyDays = { 2 },
        dailyPos = { [2] = 12 },
    },
    {
        name = "Mission: The Defence of Caras Gelebren",
        shortName = "The Defence of Caras Gelebren",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Defend gatehouse against 3 orc waves.",
        tip = "Camp the gate choke point. Drop ground AoE on spawn points.",
        dailyDays = { 2 },
        dailyPos = { [2] = 13 },
    },
    {
        name = "Mission: The Ruins of Sirlond",
        shortName = "The Ruins of Sirlond",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Clear courtyard and defeat drakeling boss.",
        tip = "Drakes fly up and take time to land. Pull with ranged.",
        dailyDays = { 2 },
        dailyPos = { [2] = 14 },
    },
    {
        name = "Mission: Patrol the South Downs",
        shortName = "Patrol the South Downs",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "POOR (~20 Writs/min)",
        estTime = "~4.5 min",
        objective = "Patrol 5 beacon towers across open terrain.",
        tip = "Extensive travel distance between beacons.",
        dailyDays = { 2 },
        dailyPos = { [2] = 15 },
    },
    {
        name = "Mission: Dangerous Pastures",
        shortName = "Dangerous Pastures",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "EXTREME (~60 Writs/min)",
        estTime = "~1.5 min",
        objective = "Rescue 4 farm cows, slay alpha wolf.",
        tip = "Sprint between animal pens, mount pull to alpha wolf.",
        dailyDays = { 3 },
        dailyPos = { [3] = 13 },
    },
    {
        name = "Mission: In the Shadow of Caranost",
        shortName = "In the Shadow of Caranost",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~45 Writs/min)",
        estTime = "~2 min",
        objective = "Infiltrate lower bailey, kill 8 orcs, defeat captain.",
        tip = "Pull 2 packs together, AoE cleave, burn captain.",
        dailyDays = { 3 },
        dailyPos = { [3] = 14 },
    },
    {
        name = "Mission: Safe Passage to Mossward",
        shortName = "Safe Passage to Mossward",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Clear goblin barricades along the trade route.",
        tip = "Barricades break quickly with basic melee clicks.",
        dailyDays = { 3 },
        dailyPos = { [3] = 15 },
    },
    {
        name = "Mission: Sifting the Rubble",
        shortName = "Sifting the Rubble",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Unearth 6 lost artifacts from stone mounds.",
        tip = "Digging inductions can be interrupted by roaming mobs.",
        dailyDays = { 3 },
        dailyPos = { [3] = 16 },
    },
    {
        name = "Mission: The Gloom of Dol Ernil",
        shortName = "The Gloom of Dol Ernil",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "POOR (~18 Writs/min)",
        estTime = "~5 min",
        objective = "Navigate winding catacombs to extinguish 6 ritual braziers.",
        tip = "Confusing maze layout with heavy dread penalty.",
        dailyDays = { 3 },
        dailyPos = { [3] = 17 },
    },
    {
        name = "Mission: The Bridge to Caras Gelebren",
        shortName = "The Bridge to Caras Gelebren",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "EXTREME (~60 Writs/min)",
        estTime = "~1.5 min",
        objective = "Charge down bridge, defeat commander at far archway.",
        tip = "Linear straight line. Run to end, gather all on boss, burst down.",
        dailyDays = { 4 },
        dailyPos = { [4] = 2 },
    },
    {
        name = "Mission: The Wolves of the Heath",
        shortName = "The Wolves of the Heath",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Defeat 12 wolves and alpha pack leader.",
        tip = "Wolves are squishy and run into melee range immediately.",
        dailyDays = { 4 },
        dailyPos = { [4] = 7 },
    },
    {
        name = "Mission: In the Web of the Spider",
        shortName = "In the Web of the Spider",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Free 5 cocooned scouts and defeat spider guardian.",
        tip = "Freeing scouts requires individual click inductions.",
        dailyDays = { 4 },
        dailyPos = { [4] = 8 },
    },
    {
        name = "Mission: Secrets of the Hill-men",
        shortName = "Secrets of the Hill-men",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "POOR (~18 Writs/min)",
        estTime = "~4.5 min",
        objective = "Search 4 Hill-men camps for stolen maps.",
        tip = "Hill-men use defensive stances that slow combat down.",
        dailyDays = { 4 },
        dailyPos = { [4] = 9 },
    },
    {
        name = "Mission: The Wights of the Barrow",
        shortName = "The Wights of the Barrow",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~50 Writs/min)",
        estTime = "~2 min",
        objective = "Cleanse ancient burial mound, defeat barrow lord.",
        tip = "Compact underground layout. Boss stands right at entrance hall.",
        dailyDays = { 5 },
        dailyPos = { [5] = 11 },
    },
    {
        name = "Mission: Clear the Greenway",
        shortName = "Clear the Greenway",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~45 Writs/min)",
        estTime = "~2 min",
        objective = "Break 3 highway barricades and eliminate brigand gang.",
        tip = "Follow road north. Clear barricades sequentially.",
        dailyDays = { 5 },
        dailyPos = { [5] = 12 },
    },
    {
        name = "Mission: The Marsh-trolls of Swanfleet",
        shortName = "The Marsh-trolls of Swanfleet",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Defeat 4 marsh-trolls and troll elder.",
        tip = "Trolls have high morale but there are only 5 mobs total!",
        dailyDays = { 5 },
        dailyPos = { [5] = 13 },
    },
    {
        name = "Mission: The Bandit Stronghold",
        shortName = "The Bandit Stronghold",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Infiltrate palisade fort, burn 3 weapon racks, defeat boss.",
        tip = "Palisade gate guards use heavy stuns.",
        dailyDays = { 5 },
        dailyPos = { [5] = 14 },
    },
    {
        name = "Mission: Tracking the Deserters",
        shortName = "Tracking the Deserters",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = false,
        writRating = "POOR (~18 Writs/min)",
        estTime = "~4.5 min",
        objective = "Track footprint trails across reeds to find deserter camp.",
        tip = "Tedious clue-clicking mechanic with long pathing.",
        dailyDays = { 5 },
        dailyPos = { [5] = 15 },
    },
    {
        name = "Mission: Ruins of Amon Fir",
        shortName = "Ruins of Amon Fir",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "EXTREME (~60 Writs/min)",
        estTime = "~1.5 min",
        objective = "Sprint into tower courtyard, eliminate orc captain.",
        tip = "RUSH ROUTE: Mount/sprint to courtyard, boss spawns in 10s.",
        dailyDays = { 6 },
        dailyPos = { [6] = 6 },
    },
    {
        name = "Mission: The Siege of Wadrom",
        shortName = "The Siege of Wadrom",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Defend village square against 3 waves of marauders.",
        tip = "Stay centered in town square. Aggro mobs as they enter.",
        dailyDays = { 6 },
        dailyPos = { [6] = 8 },
    },
    {
        name = "Mission: The Stolen Livestock",
        shortName = "The Stolen Livestock",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Guide 3 sheep back to stable while fighting off wolves.",
        tip = "Escort mechanics slow run speed considerably.",
        dailyDays = { 6 },
        dailyPos = { [6] = 9 },
    },
    {
        name = "Mission: The Silent Halls",
        shortName = "The Silent Halls",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "POOR (~18 Writs/min)",
        estTime = "~5 min",
        objective = "Collect 8 parchment fragments in dark underground halls.",
        tip = "Pitch black cavern with many dead ends.",
        dailyDays = { 6 },
        dailyPos = { [6] = 10 },
    },
    {
        name = "Mission: The Deserter Camp",
        shortName = "The Deserter Camp",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = true,
        writRating = "HIGH (~45 Writs/min)",
        estTime = "~2 min",
        objective = "Assault camp, defeat 10 deserters and leader.",
        tip = "Mobs densely clustered. Massive AoE pull finishes in 90 seconds.",
        dailyDays = { 7 },
        dailyPos = { [7] = 3 },
    },
    {
        name = "Mission: The Lost Messenger",
        shortName = "The Lost Messenger",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Find fallen scout, recover pouch, defeat orc tracker.",
        tip = "Scout is located at first bend of valley.",
        dailyDays = { 7 },
        dailyPos = { [7] = 4 },
    },
    {
        name = "Mission: The Haunting of Minhiriath",
        shortName = "The Haunting of Minhiriath",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = true,
        writRating = "HIGH (~40 Writs/min)",
        estTime = "~2.5 min",
        objective = "Cleanse 3 haunted altars and banish shade lord.",
        tip = "Altars cleanse on click; ignore surrounding trash.",
        dailyDays = { 7 },
        dailyPos = { [7] = 5 },
    },
    {
        name = "Mission: The River Crossing",
        shortName = "The River Crossing",
        hub = "clegur",
        hubName = "Swanfleet (Clegur)",
        npc = "Mission Giver",
        coords = "65.0S, 26.2W",
        location = "Clegur",
        isSpeedrun = false,
        writRating = "MODERATE (~25 Writs/min)",
        estTime = "~3.5 min",
        objective = "Secure bridgeheads on both sides of river.",
        tip = "Swimming or fording river slows movement.",
        dailyDays = { 7 },
        dailyPos = { [7] = 6 },
    },
    {
        name = "Mission: Shadows of the Past",
        shortName = "Shadows of the Past",
        hub = "cardolan",
        hubName = "Cardolan (Herne)",
        npc = "Hithriel",
        travelLabel = "Cardolan",
        travelSkillId = "0x700634AE", -- Return to Cardolan
        coords = "50.1S, 44.7W",
        location = "Herne",
        isSpeedrun = false,
        writRating = "POOR (~18 Writs/min)",
        estTime = "~4.5 min",
        objective = "Investigate 5 ancient markings across hills.",
        tip = "Large mountainous terrain with long climbing paths.",
        dailyDays = { 7 },
        dailyPos = { [7] = 7 },
    },
    {
        name = "Mission: Succulent Soldiers",
        shortName = "Succulent Soldiers",
        hub = "ambarul",
        hubName = "Ikorban",
        npc = "Setokuli",
        coords = "21.7S, 80.9W",
        location = "Ambarul",
        isSpeedrun = false,
        writRating = "Bells, Braziers, Boss",
        estTime = "",
        objective = "Ring 3 bells and light 3 braziers, then defeat the boss at the exit.",
        tip = "Ring all 3 bells and light all 3 braziers, then defeat the boss at the exit.",
        travelLabel = "Iridir",
        travelSkillId = "0x7006C3A1", -- Return to Iridir
        burglarDays = { 1, 6 },
        burglarDayId = 6,
        dailyDays = { 1, 6, 7 },
        dailyPos = { [1] = 18, [6] = 50, [7] = 13 },
        dailyTip = "Ring all 3 bells and light all 3 braziers, then defeat the boss at the exit.",
    },
    {
        name = "Mission: Rescue at Gha Nekha",
        shortName = "Rescue at Gha Nekha",
        hub = "ambarul",
        hubName = "Ikorban",
        npc = "Khadamul",
        coords = "21.7S, 80.9W",
        location = "Ambarul",
        isSpeedrun = false,
        highlightColor = "red",
        writRating = "Die to 12, then Boss",
        estTime = "",
        objective = "Kill 12 mobs by dying to them, then defeat the boss.",
        tip = "RED BORDER ALERT: Kill 12 mobs by dying to them (instant if the aura is bad), then kill the boss.",
        travelLabel = "Iridir",
        travelSkillId = "0x7006C3A1", -- Return to Iridir
        burglarDays = { 1 },
        burglarDayId = 1,
        dailyDays = { 1 },
        dailyPos = { [1] = 19 },
        dailyHighlightColor = "red",
        dailyTip = "RED BORDER ALERT: Kill 12 mobs by dying to them (instant if the aura is bad), then kill the boss.",
    },
    {
        name = "Mission: A Moment of Hope",
        shortName = "A Moment of Hope",
        hub = "ambarul",
        hubName = "Ikorban",
        npc = "Ashami",
        coords = "23.2S, 62.8W",
        location = "Maurush",
        isSpeedrun = false,
        writRating = "Kill 12 Orcs",
        estTime = "",
        objective = "Defeat 12 orcs.",
        tip = "Defeat 12 orcs.",
        travelLabel = "Maurush",
        travelSkillId = "0x7006C3BC", -- Return to Maurush
        burglarDays = { 1 },
        burglarDayId = 1,
        dailyDays = { 1 },
        dailyPos = { [1] = 20 },
        dailyTip = "Defeat 12 orcs.",
    },
};

local function CopyMission(src)
    local m = {};
    for k, v in pairs(src) do
        if k ~= "burglarDays" and k ~= "burglarDayId" and k ~= "dailyDays" and k ~= "dailyPos"
           and k ~= "highlightColor" and k ~= "dailyOverride" and string.sub(k, 1, 5) ~= "daily" then
            m[k] = v;
        end
    end
    return m;
end

local dayNameList = { "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday" };

D.BurglarMissions = {};
for _, src in ipairs(D.Missions) do
    if src.burglarDays then
        local m = CopyMission(src);
        if src.highlightColor then m.highlightColor = src.highlightColor end
        m.dayIds = src.burglarDays;
        m.dayId = src.burglarDayId or src.burglarDays[1] or 0;
        local names = {};
        for _, d in ipairs(src.burglarDays) do names[#names + 1] = dayNameList[d] end
        m.days = table.concat(names, ", ");
        if #src.burglarDays == 7 then m.days = "All Days" end
        table.insert(D.BurglarMissions, m);
    end
end

D.DailyMissions = { {}, {}, {}, {}, {}, {}, {} };
for day = 1, 7 do
    local bucket = {};
    for _, src in ipairs(D.Missions) do
        if src.dailyPos and src.dailyPos[day] then
            local m = CopyMission(src);
            local function take(field, dailyField)
                if src[dailyField] ~= nil then m[field] = src[dailyField] end
            end
            take("npc", "dailyNpc");
            take("coords", "dailyCoords");
            take("location", "dailyLocation");
            take("hub", "dailyHub");
            take("hubName", "dailyHubName");
            take("writRating", "dailyWritRating");
            take("estTime", "dailyEstTime");
            take("objective", "dailyObjective");
            take("tip", "dailyTip");
            take("highlightColor", "dailyHighlightColor");
            if src.dailyIsSpeedrun ~= nil then m.isSpeedrun = src.dailyIsSpeedrun end
            if src.dailyHighlightColor then m.highlightColor = src.dailyHighlightColor end
            local over = src.dailyOverride and src.dailyOverride[day];
            if over then
                for fk, fv in pairs(over) do m[fk] = fv end
            end
            m.dayId = day;
            bucket[#bucket + 1] = { pos = src.dailyPos[day], mission = m };
        end
    end
    table.sort(bucket, function(a, b) return a.pos < b.pos end);
    for _, row in ipairs(bucket) do
        table.insert(D.DailyMissions[day], row.mission);
    end
end

-- Burglar Missions Filter / Retrieval
-- ----------------------------------------------------------------------------
local dayNames = {
    [1] = "Monday",
    [2] = "Tuesday",
    [3] = "Wednesday",
    [4] = "Thursday",
    [5] = "Friday",
    [6] = "Saturday",
    [7] = "Sunday",
};

function D.MatchesDay(m, targetDay)
    if not m then return false end
    if targetDay == 0 or targetDay == -1 or targetDay == "all" then
        return true;
    end
    if m.dayId == 0 then
        return true;
    end
    if m.dayId == targetDay then
        return true;
    end
    if m.dayIds then
        for _, d in ipairs(m.dayIds) do
            if d == targetDay then return true end
        end
    end
    if m.days and dayNames[targetDay] then
        if string.find(m.days, dayNames[targetDay], 1, true) then
            return true;
        end
    end
    return false;
end

-- Andrath (Baglan) first, then Herne (Hithriel) in the Cardolan hub tab.
function D.CardolanAreaSortKey(m)
    if not m then return 9 end
    local loc = string.lower(m.location or "");
    if string.find(loc, "andrath", 1, true) then return 1 end
    if string.find(loc, "herne", 1, true) then return 2 end
    local hubName = string.lower(m.hubName or "");
    if string.find(hubName, "andrath", 1, true) then return 1 end
    if string.find(hubName, "herne", 1, true) then return 2 end
    if m.travelLabel == "Andrath" then return 1 end
    if m.travelLabel == "Cardolan" then return 2 end
    return 5;
end

local function SortCardolanHubMissions(list, allDaysView)
    if not list or #list < 2 then return end
    table.sort(list, function(a, b)
        if allDaysView then
            local da = a.dayId or 0;
            local db = b.dayId or 0;
            if da ~= db then return da < db end
        end
        local ka = D.CardolanAreaSortKey(a);
        local kb = D.CardolanAreaSortKey(b);
        if ka ~= kb then return ka < kb end
        return (a.shortName or a.name or "") < (b.shortName or b.name or "");
    end);
end

function D.GetBurglarMissions(dayId, hubFilter, speedrunOnly, favorites)
    dayId = dayId or 4;
    hubFilter = hubFilter or "all";
    local result = {};
    local added = {};

    -- Helper to check if mission is favorited for its day
    local function CheckFav(mDay, mName)
        if not favorites then return false end
        local dKey = tostring(mDay or 0) .. ":" .. mName;
        if favorites[dKey] ~= nil then
            return (favorites[dKey] == true);
        end
        return (favorites[mName] == true);
    end

    local isAllDays = (dayId == 0 or dayId == -1 or dayId == "all");

    if not isAllDays then
        -- Single Day View (e.g. Wednesday, Thursday, etc.)
        -- Each unique mission shortName appears at most once on this day's tab
        for _, m in ipairs(D.BurglarMissions) do
            if D.MatchesDay(m, dayId) then
                local hubMatch = false;
                if hubFilter == "all" then
                    hubMatch = true;
                elseif hubFilter == "favorites" then
                    hubMatch = CheckFav(dayId, m.shortName);
                elseif hubFilter == "warroom" or hubFilter == "annak_khurfu" then
                    hubMatch = (m.hub == "warroom" or m.hub == "annak_khurfu");
                elseif hubFilter == "bloody_eagle" or hubFilter == "the_bloody_eagle" then
                    hubMatch = (m.hub == "bloody_eagle" or m.hub == "the_bloody_eagle");
                else
                    hubMatch = (m.hub == hubFilter);
                end

                local speedMatch = (not speedrunOnly) or m.isSpeedrun;
                local itemKey = m.shortName;

                if hubMatch and speedMatch and not added[itemKey] then
                    local entry = m;
                    if m.dayId ~= dayId then
                        entry = {};
                        for k, v in pairs(m) do entry[k] = v; end
                        entry.dayId = dayId;
                    end
                    table.insert(result, entry);
                    added[itemKey] = true;
                end
            end
        end

        -- Fallback check in DailyMissions for favorited missions if not already in result
        if hubFilter == "favorites" and favorites and D.DailyMissions and D.DailyMissions[dayId] then
            for _, m in ipairs(D.DailyMissions[dayId]) do
                local isFav = CheckFav(dayId, m.shortName);
                local itemKey = m.shortName;
                if isFav and not added[itemKey] then
                    local copy = {};
                    for k, v in pairs(m) do copy[k] = v; end
                    copy.dayId = dayId;
                    table.insert(result, copy);
                    added[itemKey] = true;
                end
            end
        end
    else
        -- All Days View (dayId == -1 or "all")
        -- Each day has its own separate card with dayId and badge!
        for d = 1, 7 do
            for _, m in ipairs(D.BurglarMissions) do
                if D.MatchesDay(m, d) then
                    local hubMatch = false;
                    if hubFilter == "all" then
                        hubMatch = true;
                    elseif hubFilter == "favorites" then
                        hubMatch = CheckFav(d, m.shortName);
                    elseif hubFilter == "warroom" or hubFilter == "annak_khurfu" then
                        hubMatch = (m.hub == "warroom" or m.hub == "annak_khurfu");
                    elseif hubFilter == "bloody_eagle" or hubFilter == "the_bloody_eagle" then
                        hubMatch = (m.hub == "bloody_eagle" or m.hub == "the_bloody_eagle");
                    else
                        hubMatch = (m.hub == hubFilter);
                    end

                    local speedMatch = (not speedrunOnly) or m.isSpeedrun;
                    local itemKey = tostring(d) .. ":" .. m.shortName;

                    if hubMatch and speedMatch and not added[itemKey] then
                        local entry = {};
                        for k, v in pairs(m) do entry[k] = v; end
                        entry.dayId = d;
                        table.insert(result, entry);
                        added[itemKey] = true;
                    end
                end
            end

            if hubFilter == "favorites" and favorites and D.DailyMissions and D.DailyMissions[d] then
                for _, m in ipairs(D.DailyMissions[d]) do
                    local isFav = CheckFav(d, m.shortName);
                    local itemKey = tostring(d) .. ":" .. m.shortName;
                    if isFav and not added[itemKey] then
                        local copy = {};
                        for k, v in pairs(m) do copy[k] = v; end
                        copy.dayId = d;
                        table.insert(result, copy);
                        added[itemKey] = true;
                    end
                end
            end
        end
    end

    if hubFilter == "cardolan" then
        SortCardolanHubMissions(result, isAllDays);
    end

    return result;
end

-- ----------------------------------------------------------------------------
-- Comprehensive Mission Lookup Across All Days & Pools
-- ----------------------------------------------------------------------------
function D.FindMissionInDatabase(normTarget, normalizeFunc, activeDay)
    if not normTarget or normTarget == "" then return nil end
    local norm = normalizeFunc or function(s) return string.lower(s or "") end;

    local fallbackMission = nil;

    -- 1. Check BurglarMissions first
    if D.BurglarMissions then
        for _, m in ipairs(D.BurglarMissions) do
            if norm(m.shortName) == normTarget or norm(m.name) == normTarget then
                if activeDay and (D.MatchesDay(m, activeDay) or m.dayId == activeDay or m.dayId == 0) then
                    return m;
                end
                if not fallbackMission then
                    fallbackMission = m;
                end
            end
        end
    end

    -- 2. Check DailyMissions across all 7 days
    if D.DailyMissions then
        if activeDay and D.DailyMissions[activeDay] then
            for _, m in ipairs(D.DailyMissions[activeDay]) do
                if norm(m.shortName) == normTarget or norm(m.name) == normTarget then
                    return m;
                end
            end
        end
        for dayId = 1, 7 do
            if D.DailyMissions[dayId] then
                for _, m in ipairs(D.DailyMissions[dayId]) do
                    if norm(m.shortName) == normTarget or norm(m.name) == normTarget then
                        if not fallbackMission then
                            fallbackMission = m;
                        end
                    end
                end
            end
        end
    end

    return fallbackMission;
end

-- ----------------------------------------------------------------------------
-- Rotation Date Math & True Server Time (US Eastern)
-- ----------------------------------------------------------------------------
function D.CalculateDayOfWeek(year, month, day)
    local a = math.floor((14 - month) / 12);
    local y = year - a;
    local m = month + 12 * a - 2;
    local d = (day + y + math.floor(y / 4) - math.floor(y / 100) + math.floor(y / 400) + math.floor((31 * m) / 12)) % 7;
    if d == 0 then
        return 7;
    end
    return d;
end

function D.DaysInMonth(year, month)
    local days = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
    if month == 2 and ((year % 4 == 0 and year % 100 ~= 0) or (year % 400 == 0)) then
        return 29;
    end
    return days[month] or 30;
end

function D.IsUSDaylightSavingTime(year, month, day)
    if month < 3 or month > 11 then return false; end
    if month > 3 and month < 11 then return true; end

    if month == 3 then
        local dow1 = D.CalculateDayOfWeek(year, 3, 1);
        local firstSun = (dow1 == 7) and 1 or ((7 - dow1) + 1);
        local secondSun = firstSun + 7;
        return day >= secondSun;
    elseif month == 11 then
        local dow1 = D.CalculateDayOfWeek(year, 11, 1);
        local firstSun = (dow1 == 7) and 1 or ((7 - dow1) + 1);
        return day < firstSun;
    end
    return false;
end

function D.GetServerTimeTable(localTime, clientUtcOffset)
    clientUtcOffset = clientUtcOffset or 3; -- Default UTC+3 (MSK)
    local y = localTime.Year;
    local m = localTime.Month;
    local d = localTime.Day;
    local h = localTime.Hour;
    local min = localTime.Minute;
    local s = localTime.Second;

    local isDst = D.IsUSDaylightSavingTime(y, m, d);
    local serverUtcOffset = isDst and -4 or -5;
    local diffHours = serverUtcOffset - clientUtcOffset;

    h = h + diffHours;
    if h < 0 then
        h = h + 24;
        d = d - 1;
        if d < 1 then
            m = m - 1;
            if m < 1 then
                m = 12;
                y = y - 1;
            end
            d = D.DaysInMonth(y, m);
        end
    elseif h >= 24 then
        h = h - 24;
        d = d + 1;
        local dim = D.DaysInMonth(y, m);
        if d > dim then
            d = 1;
            m = m + 1;
            if m > 12 then
                m = 1;
                y = y + 1;
            end
        end
    end

    local localResetHour = (3 - diffHours) % 24;

    return {
        Year = y,
        Month = m,
        Day = d,
        Hour = h,
        Minute = min,
        Second = s,
        isDst = isDst,
        tzName = isDst and "EDT" or "EST",
        diffHours = diffHours,
        serverUtcOffset = serverUtcOffset,
        localResetHour = localResetHour,
        localTime = localTime
    };
end

function D.GetSecondsUntilWeeklyReset(serverTimeTable)
    local dow = D.CalculateDayOfWeek(serverTimeTable.Year, serverTimeTable.Month, serverTimeTable.Day);
    local h = serverTimeTable.Hour;
    local min = serverTimeTable.Minute;
    local s = serverTimeTable.Second;

    local daysUntilThu = 0;
    if dow < 4 then
        daysUntilThu = 4 - dow;
    elseif dow == 4 then
        if h < 3 then
            daysUntilThu = 0;
        else
            daysUntilThu = 7;
        end
    else
        daysUntilThu = (7 - dow) + 4;
    end

    local currentSec = h * 3600 + min * 60 + s;
    local resetSec = 3 * 3600;
    return (daysUntilThu * 86400) + (resetSec - currentSec);
end

function D.FormatWeeklyDuration(seconds)
    if not seconds or seconds < 0 then return "0h 00m"; end
    local days = math.floor(seconds / 86400);
    local rem = seconds % 86400;
    local h = math.floor(rem / 3600);
    local m = math.floor((rem % 3600) / 60);
    if days > 0 then
        return string.format("%dd %02dh %02dm", days, h, m);
    end
    return string.format("%02dh %02dm", h, m);
end

function D.GetLotroWeekKey(serverTimeTable)
    local y = serverTimeTable.Year;
    local m = serverTimeTable.Month;
    local d = serverTimeTable.Day;
    local h = serverTimeTable.Hour;

    if h < 3 then
        d = d - 1;
        if d < 1 then
            m = m - 1;
            if m < 1 then
                m = 12;
                y = y - 1;
            end
            d = D.DaysInMonth(y, m);
        end
    end

    local dow = D.CalculateDayOfWeek(y, m, d);
    local daysSinceThu = (dow >= 4) and (dow - 4) or (dow + 3);
    d = d - daysSinceThu;
    if d < 1 then
        m = m - 1;
        if m < 1 then
            m = 12;
            y = y - 1;
        end
        d = D.DaysInMonth(y, m) + d;
    end

    return string.format("%04d-%02d-%02d", y, m, d);
end

function D.DateToJulianDay(year, month, day)
    local a = math.floor((14 - month) / 12);
    local y = year + 4800 - a;
    local m = month + 12 * a - 3;
    return day + math.floor((153 * m + 2) / 5) + 365 * y + math.floor(y / 4) - math.floor(y / 100) + math.floor(y / 400) - 32045;
end

function D.GetActiveRotationDay(timeTable, resetHour)
    resetHour = resetHour or 3;
    local y = timeTable.Year;
    local m = timeTable.Month;
    local d = timeTable.Day;
    local h = timeTable.Hour;

    if h < resetHour then
        d = d - 1;
        if d < 1 then
            m = m - 1;
            if m < 1 then
                m = 12;
                y = y - 1;
            end
            local daysInMonth = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
            if (y % 4 == 0 and y % 100 ~= 0) or (y % 400 == 0) then
                daysInMonth[2] = 29;
            end
            d = daysInMonth[m];
        end
    end

    return D.CalculateDayOfWeek(y, m, d);
end

function D.GetMaliceVariant(timeTable, resetHour)
    resetHour = resetHour or 3;
    local y = timeTable.Year;
    local m = timeTable.Month;
    local d = timeTable.Day;
    local h = timeTable.Hour;

    if h < resetHour then
        d = d - 1;
    end
    local jd = D.DateToJulianDay(y, m, d);
    local variantId = (jd % 6) + 1;
    return D.MaliceVariants[variantId] or D.MaliceVariants[1];
end
