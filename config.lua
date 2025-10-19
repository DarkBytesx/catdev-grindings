Config = {}
Config.Locale = 'en'

Config.ServerName = '.'
Config.ServerIcon = '.'
Config.DiscordInviteLink = '.'
Config.MarketLocation = {
    [1] = {pos = vec3(5005.5801, -2135.7329, -0.1534), label = '[~g~E~w~] Access'},
}

Config.MarketData = {
    [1] = {label = 'Diamond', price = 500, item = 'diamond'},
    [2] = {label = 'Emerald', price = 250, item = 'emerald'},
    [3] = {label = 'Gold', price = 150, item = 'gold'},
    [4] = {label = 'Copper', price = 100, item = 'copper'},
    [5] = {label = 'Stone', price = 40, item = 'stone'},
    [6] = {label = 'Packaged Meat', price = 40, item = 'packaged_pig'},
    [7] = {label = 'Steel Scrap', price = 20, item = 'steel_scrap'},
    [8] = {label = 'Lettuce', price = 20, item = 'lettuce'},
    [9] = {label = 'Tomato', price = 20, item = 'tomato'},
    [10] = {label = 'Orange', price = 20, item = 'orange'},
    [11] = {label = 'Pumpkin', price = 20, item = 'pumpkin'},
    [12] = {label = 'Mushroom', price = 20, item = 'mushroom'},
    [13] = {label = 'Arabica', price = 20, item = 'arabica'},
    [14] = {label = 'Wheat', price = 20, item = 'wheat'},
    [15] = {label = 'Turtle', price = 700, item = 'turtle'},
    [16] = {label = 'Shark', price = 2500, item = 'shark'},
    [17] = {label = 'Fish', price = 50, item = 'fish'},
    [18] = {label = 'Onion', price = 20, item = 'onion'},
    [19] = {label = 'Cabbage', price = 20, item = 'cabbage'}
}

Config.GrindingBlips = {
    --{title="Steel Scrap Yard", colour=1, id=326, x = 2403.3544921875 , y = 3106.6865234375 , z = 48.20613861084},
    {title="Hunting", colour=1, id=463, x = 2480.3003 , y = 4701.3926 , z = 34.0574}, --, , , 25.8614
   -- {title="Slaughter House", colour=34, id=365, x = 996.3212890625 , y = -2114.7292480469 , z = 30.475526809692},
  --  {title="Mining Area", colour=5, id=318, x = 2981.0100097656 , y = 2797.0593261719 , z = 43.768856048584},
 --  {title="Washing Rocks", colour=5, id=365, x = 39.869808197021 , y = 886.41497802734 , z = 196.67422485352},
  --  {title="Smelting Area", colour=5, id=354,  x = 287.6642 , y = 2843.8044 , z = 44.7041}, -- , , , 299.6575
   -- {title="City Hall", colour=5, id=89,  x = -544.53 , y = -205.1 , z = 38.21},
    {title="Market", colour=5, id=124,  x = 591.0512 , y = 2743.9338 , z = 42.0444}, -- , , 

   -- {title="Lettuce Farm", colour=2, id=171, x = 2848.2170410156 , y = 4630.7998046875 , z = 48.895923614502},
  --  {title="Orange Farm", colour=5, id=171, x = 2638.3208007813 , y = 4700.5244140625 , z = 35.281726837158},
   -- {title="Arabica Farm", colour=21, id=171, x = 2539.4282226563 , y = 4808.1948242188 , z = 33.679553985596},
  --  {title="Wheat Farm", colour=0, id=171, x = 2548.7404785156 , y = 4534.4404296875 , z = 35.935508728027},
    -- {title="Tomato Farm", colour=1, id=171, x = 2606.8974609375 , y = 4473.2915039063 , z = 37.970916748047},
    -- {title="Pumpkin Farm", colour=5, id=171, x = 668.38940429688 , y = 6469.9521484375 , z = 30.351472854614},
    -- {title="Mushroom Farm", colour=10, id=171,  x = 263.09600830078 , y = 6464.4018554688 , z = 31.131593704224},
    -- {title="Onion Farm", colour=27, id=171,  x = 2055.42, y = 4927.19, z = 40.96},
    -- {title="Cabbage Farm", colour=43, id=171,  x = 2018.99, y = 4891.64, z = 42.71},
}

-- STEEL --
Config.SteelLoc = vector3(5005.5801, -2135.7329, -0.1534)
Config.SteelReward = math.random(1,1) 

-- LETTUCE --
Config.LettuceReward = math.random(1,1)
Config.LettuceLoc = vec3(5005.5801, -2135.7329, -0.1534)

-- ORANGE --
Config.OrangeLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.OrangeReward = math.random(1,1)

-- ARABICA --
Config.ArabicaLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.ArabicaReward = math.random(1,1)

-- WHEAT --
Config.WheatLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.WheatReward = math.random(1,1) 

-- TOMATO --
Config.TomatoLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.TomatoReward = math.random(1,1) 

-- PUMPKIN --
Config.PumpkinLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.PumpkinReward = math.random(1,1) 

-- MUSHROOM --
Config.MushroomLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.MushroomReward = math.random(1,1) 

-- ONION --
Config.OnionLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.OnionReward = math.random(1,1) 
-- Cabbage --
Config.CabbageLoc = vec3(5005.5801, -2135.7329, -0.1534)
Config.CabbageReward = math.random(1,1) 

-- WEEDS --
Config.WeedLocX = vec3(2216.6052, 5577.9756, 53.8249)
Config.WeedReward = math.random(1, 1) 
--//-MINING//--
Config.MiningData = {
    [1] = {text = '[~g~E~w~] Mining', pos = vec3(5005.5801, -2135.7329, -0.1534), heading = 295.16, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [2] = {text = '[~g~E~w~] Mining', pos = vec3(2998.7927246094,2795.2736816406,44.912620544434), heading = 288.14, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [3] = {text = '[~g~E~w~] Mining', pos = vec3(3004.0515136719,2784.9968261719,44.594173431396), heading = 286.57, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [4] = {text = '[~g~E~w~] Mining', pos = vec3(3005.5478515625,2780.2238769531,43.686882019043), heading = 258.44, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [5] = {text = '[~g~E~w~] Mining', pos = vec3(3005.6223144531,2770.2294921875,42.90690612793), heading = 268.28, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [6] = {text = '[~g~E~w~] Mining', pos = vec3(3004.8054199219,2765.1604003906,43.424633026123), heading = 254.23, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [7] = {text = '[~g~E~w~] Mining', pos = vec3(3004.2485351563,2762.0346679688,43.53689956665), heading = 251.95, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [8] = {text = '[~g~E~w~] Mining', pos = vec3(3001.4318847656,2757.1379394531,43.628170013428), heading = 229.55, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [9] = {text = '[~g~E~w~] Mining', pos = vec3(2999.9143066406,2753.6435546875,44.008563995361), heading = 237.6, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [10] = {text = '[~g~E~w~] Mining', pos = vec3(2997.5485839844,2750.2253417969,44.517044067383), heading = 205.13, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [11] = {text = '[~g~E~w~] Mining', pos = vec3(2985.9426269531,2751.6174316406,43.209285736084), heading = 183.44, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [12] = {text = '[~g~E~w~] Mining', pos = vec3(2977.3928222656,2741.5842285156,44.6083984375), heading = 253.04, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [13] = {text = '[~g~E~w~] Mining', pos = vec3(2985.7307128906,2816.9025878906,45.910213470459), heading = 298.35, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [14] = {text = '[~g~E~w~] Mining', pos = vec3(2982.5776367188,2822.4311523438,45.659942626953), heading = 311.56, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [15] = {text = '[~g~E~w~] Mining', pos = vec3(2978.3391113281,2831.1896972656,46.492404937744), heading = 293.74, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [16] = {text = '[~g~E~w~] Mining', pos = vec3(2973.0654296875,2839.986328125,46.033401489258), heading = 279.15, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [17] = {text = '[~g~E~w~] Mining', pos = vec3(2969.4963378906,2847.2495117188,46.979858398438), heading = 325.61, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [18] = {text = '[~g~E~w~] Mining', pos = vec3(2960.2036132813,2850.8686523438,47.523097991943), heading = 323.15, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)},
    -- [19] = {text = '[~g~E~w~] Mining', pos = vec3(2951.5849609375,2853.4196777344,49.473213195801), heading = 352.95, dict = 'melee@hatchet@streamed_core', anim = 'plyr_rear_takedown_b', addItem = 'rocks', addCount = math.random(4,6)}
}



--//WASHING ROCKS//--
Config.RemoveRocks = 10
Config.AddWashedRocks = 10
Config.ProcessData = {
    [1] = {label = 'Process Rocks', scenario = 'PROP_HUMAN_BUM_BIN', requiremnts = '10x Rocks'}
}
Config.MiningProcessingData = {
    [1] = {text = '[~g~E~w~] Mining Processing', pos = vec3(5005.5801, -2135.7329, -0.1534)},
    -- [2] = {text = '[~g~E~w~] Mining Processing', pos = vec3(38.383548736572,884.22100830078,197.0)},
    -- [3] = {text = '[~g~E~w~] Mining Processing', pos = vec3(39.431739807129,892.29840087891,197.0)},
    -- [4] = {text = '[~g~E~w~] Mining Processing', pos = vec3(35.902568817139,879.62200927734,197.0)}
    
}


--//PROCESSING WASHED ROCKS//--
Config.ProcessingReward = {'emerald','gold','copper','stone','diamond'}
Config.RewardCount = math.random(3,7)
Config.RemoveProcessingCount = 10
Config.ProcessingWashedRocksData = {
    [1] = {text = '[~g~E~w~] Smelting', pos = vec3(5005.5801, -2135.7329, -0.1534), heading = 299.6575, scenario = 'PROP_HUMAN_BUM_BIN', removeItem = 'washed_rocks', removeCount = 5},
}


--//PIG CATCHING//--
Config.AlivePigReward = 5
Config.PigActionsCoords = {PackPig = {x = 985.778, y = -2117.039, z = 30.757}}

--//SLAUGHTERING PIG///--
Config.PigRemoveCount = 5
Config.RawMeatAddCount = 5

--//PACKAGING MEAT//--
Config.RawMeatRemoveCount = 5
Config.PackageMeatAddCount = 5

--//Drugs System//--
Config.WeedLoc = {
  [1] = {label = '[~g~E~w~] Harvest', pos = vec3(-467.6542, -1945.2437, -152.3150), heading = 78.9264},
}

Config.WeedProcessing = {
  [1] = {label = '[~g~E~w~] Weed Processing', pos = vec3(2191.7341308594,5598.333984375,53.720977783203), heading = 71.22},
  [2] = {label = '[~g~E~w~] Weed Processing', pos = vec3(2190.7888183594,5595.068359375,53.767890930176), heading = 71.49}
}

Config.WeedPackaging = {
  [1] = {label = '[~g~E~w~] Weed Packaging', pos = vec3(2194.3874511719,5602.0961914063,53.629219055176), heading = 246.49},
  [2] = {label = '[~g~E~w~] Weed Packaging', pos = vec3(2199.2143554688,5608.9829101563,53.436664581299), heading = 260.72}
}

Config.WeedRolling = {
  [1] = {label = '[~g~E~w~] Weed Rolling', pos = vec3(2221.9758300781,5614.6899414063,54.901653289795), heading = 286.19}
}



--//COCAINE//--
Config.CocaineFarmLoc = vec3(-79.31, 2734.86, 66.54)
Config.CocaineFarmReward = math.random(1, 4)

Config.CocaineProcessing = {
  [1] = {label = '[~g~E~w~] Cocaine Processing', pos = vec3(-110.11, 2810.48, 53.16), heading = 247.56},
}

Config.CocainePackaging = {
  [1] = {label = '[~g~E~w~] Cocaine Packaging', pos = vec3(-126.45, 2788.93, 53.11), heading = 193.55},
}

Config.CocaineRolling = {
  [1] = {label = '[~g~E~w~] Cocaine Rolling', pos = vec3(-102.12, 2807.21, 53.11), heading = 327.31}
}

--//METH//--
Config.Mask = 46
Config.MethReward = math.random(1,2)
Config.MethCollectZone = {
  [1] = {label = '[~g~E~w~] Collect Meth', pos = vec3(-1791.0946044922,3099.1689453125,32.841842651367), heading = 335.02},
  [2] = {label = '[~g~E~w~] Collect Meth', pos = vec3(-1806.0607910156,3107.5935058594,32.841842651367), heading = 326.69}
}

Config.MethProcessing = {
  [1] = {label = '[~g~E~w~] Meth Processing', pos = vec3(-1801.119140625,3087.2546386719,32.841854095459), heading = 143.8}
}

Config.MethPackaging = {
  [1] = {label = '[~g~E~w~] Meth Packaging', pos = vec3(-1815.5054931641,3095.4301757813,32.841808319092), heading = 57.32}
}

Config.MethRolling = {
  [1] = {label = '[~g~E~w~] Meth Rolling', pos = vec3(-1797.6783447266,3102.7614746094,32.841808319092), heading = 329.73}
}



-- --//SELLING DRUGS//--
-- Config.VehiclePrice = 300
-- Config.CustomersFindPrice = 100
-- Config.WholesaleVehicle = "burrito2"
-- Config.MinWholesaleCount = 50

-- ------------------------------ from 0% to 100%
-- Config.NormalSellChance = 55 -- 45% Normal Sale
-- Config.DruggedSellChance = 50 -- 5% NPC is drugged and paid 2x
-- Config.AttackSellChance = 35 -- 15% NPC robbing us
-- Config.PoliceSellChance = 0 -- 35% NPC notifies the LSPD
-- ------------------------------

-- Config.Drugs = {
--     Weed = {
--       ItemName = "weed_package",
--       ItemWholesalePrice = 85,
--       ItemSinglyPrice = 80,
--     },
--     Meth = {
--       ItemName = "meth_packaged",
--       ItemWholesalePrice = 85,
--       ItemSinglyPrice = 80,
--     },
--     Coke = {
--       ItemName = "cocaine_packaged",
--       ItemWholesalePrice = 85,
--       ItemSinglyPrice = 80,
--     },
-- }

-- Config.SellDrugs = {
--     Dealer = {
-- 		Pos   = {x = 882.68, y = -1052.15, z = 33.01, h = 0.3},
-- 		Size  = {x = 1.2, y = 1.2, z = 1.0},
-- 		Color = {r = 78, g = 2453, b = 175},
-- 		Type  = 27,
--         WholesaleVehicleSpawnPointSize = {x = 2.5, y = 2.5, z = 1.0},
--         WholesaleVehicleSpawnPoint = {x = 865.73, y = -1061.23, z = 28.72, h = 88.22},
--         DealerPed = "a_m_m_soucent_03",
--         DealerText = {
--             [1] = {text = "Do you want to earn some cash?"},
--             [2] = {text = "What's up, bro, you need money?"},
--             [3] = {text = "I have an offer you can't refuse"},
--             [4] = {text = "You got some drugs?"},
--         },
--         CustomerWholesaleText = {
--             [1] = {text = "Do you have something good for me?"},
--             [2] = {text = "Do you have what it was about?"},
--             [3] = {text = "Fast action, people drive here..."},
--             [4] = {text = "Move faster, we don't have time!"},
--             [5] = {text = "Hope the drugs are top shelf"},
--             [6] = {text = "Hope everything is converted to milligrams"},
--         },
--         CustomerSinglyText = {
--             [1] = {text = "Yo, have you got any good for me?"},
--             [2] = {text = "Hi buddy, do you have any drugs?"},
--             [3] = {text = "How long can i wait for you... Do you have drugs?"},
--             [4] = {text = "Wassup, hurry up, I don't have time!"},
--             [5] = {text = "Yoo, hope the drugs are top shelf"},
--             [6] = {text = "Hey, hope everything is converted to milligrams..."},
--         },
--         CustomerSinglyNormalText = {
--             [1] = {text = "Thank you, I'm going to have a little fun"},
--             [2] = {text = "All right bro, till the next..."},
--             [3] = {text = "We are in touch mate!"},
--             [4] = {text = "Today i'm going to be crazy"},
--             [5] = {text = "I'll be in touch for more soon!"},
--             [6] = {text = "I'm going to the club, take care of yourself"},
--         },
--         CustomerSinglyDruggedText = {
--             [1] = {text = "I'm gonna get more high, cross your fingers"},
--             [2] = {text = "Fuck, but these drugs are pounding"},
--             [3] = {text = "Thanks, my dear, take care..."},
--             [4] = {text = "Fuck! I had an appointment with someone, but i don't remember with who..."},
--             [5] = {text = "I'm coming home to rest until the next one"},
--             [6] = {text = "H... H... Hey buddy!"},
--         },
--         CustomerSinglyAttackText = {
--             [1] = {text = "Get your hands up, bitch!"},
--             [2] = {text = "Give up you fucker!"},
--             [3] = {text = "What now bitch?! Give me the drugs!"},
--             [4] = {text = "Haha! Choose well bastard!"},
--             [5] = {text = "No jerky movements or i'll blow your head off!"},
--             [6] = {text = "What would you say for that?"},
--         },
--         CustomerSinglyPoliceText = {
--             [1] = {text = "I don't want your shit!"},
--             [2] = {text = "Fuck off with this"},
--             [3] = {text = "I'm not interested, thanks"},
--             [4] = {text = "I'm calling the police"},
--             [5] = {text = "Get away from me with it!"},
--             [6] = {text = "Maybe another time"},
--         },
-- 	},
--     SinglyPeds = {
--         [1] = {ped = "a_m_y_beach_03"},
--         [2] = {ped = "a_m_y_breakdance_01"},
--         [3] = {ped = "g_m_m_chicold_01"},
--         [4] = {ped = "s_m_y_dealer_01"},
--         [5] = {ped = "a_m_y_downtown_01"},
--         [6] = {ped = "g_m_y_famfor_01"},
--         [7] = {ped = "csb_g"},
--         [8] = {ped = "ig_jimmydisanto"},
--         [9] = {ped = "u_m_y_militarybum"},
--         [10] = {ped = "ig_ortega"},
-- 	},
--     DocksCustomer = {
--         DocksPed = "s_m_m_gardener_01",
-- 	},
--     EastVinewoodCustomer = {
--         EastVinewoodPed = "s_m_m_bouncer_01",
-- 	},
--     SandyShoresCustomer = {
--         SandyShoresPed = "a_m_m_eastsa_01",
-- 	},
--     PaletoBayCustomer = {
--         PaletoBayPed = "a_m_m_hillbilly_02",
-- 	},
-- }

-- Config.SinglyLocations = {
--     {Location = "Loc1"},
--     {Location = "Loc2"},
--     {Location = "Loc3"},
--     {Location = "Loc4"},
--     {Location = "Loc5"},
--     {Location = "Loc6"},
--     {Location = "Loc7"},
--     {Location = "Loc8"},
--     {Location = "Loc9"},
--     {Location = "Loc10"},
--     {Location = "Loc11"},
--     {Location = "Loc12"},
--     {Location = "Loc13"},
--     {Location = "Loc14"},
--     {Location = "Loc15"},
--     {Location = "Loc16"},
--     {Location = "Loc17"},
--     {Location = "Loc18"},
--     {Location = "Loc19"},
--     {Location = "Loc20"},
-- }

Config.Loc1 = {
    {x = 581.66, 
    y = -2728.68, 
    z = 6.06 - 0.1, 
    h = 189.28,
    gx = 582.23,
    gy = -2723.09,
    gz = 7.19,
    blip,
    ped},
}

Config.Loc2 = {
    {x = 859.23,
    y = -2273.51, 
    z = 30.35 - 0.1, 
    h = 86.60,
    gx = 856.22,
    gy = -2284.15,
    gz = 30.35,
    blip,
    ped},
}

Config.Loc3 = {
    {x = 974.69,
    y = -2366.70, 
    z = 30.52 - 0.1, 
    h = 177.90,
    gx = 975.64,
    gy = -2358.18,
    gz = 31.82,
    blip,
    ped},
}

Config.Loc4 = {
    {x = 1078.17,
    y = -1967.82, 
    z = 31.01 - 0.1, 
    h = 63.56,
    gx = 1083.57,
    gy = -1974.09,
    gz = 31.01,
    blip,
    ped},
}

Config.Loc5 = {
    {x = 1411.30,
    y = -2048.84, 
    z = 52.00 - 0.1, 
    h = 173.76,
    gx = 1414.01,
    gy = -2042.01,
    gz = 52.00,
    blip,
    ped},
}

Config.Loc6 = {
    {x = 138.77,
    y = -1333.59, 
    z = 29.20 - 0.1, 
    h = 310.05,
    gx = 138.62,
    gy = -1348.53,
    gz = 29.20,
    blip,
    ped},
}

Config.Loc7 = {
    {x = 43.51,
    y = -1447.94, 
    z = 29.31 - 0.1, 
    h = 47.66,
    gx = 49.98,
    gy = -1453.60,
    gz = 29.31,
    blip,
    ped},
}

Config.Loc8 = {
    {x = -31.08,
    y = -1497.87, 
    z = 30.55 - 0.1, 
    h = 141.21,
    gx = -25.38,
    gy = -1491.27,
    gz = 30.36,
    blip,
    ped},
}

Config.Loc9 = {
    {x = -356.80,
    y = -1460.36, 
    z = 29.57 - 0.1, 
    h = 4.09,
    gx = -356.27,
    gy = -1466.82,
    gz = 30.87,
    blip,
    ped},
}

Config.Loc10 = {
    {x = -646.38,
    y = -1222.01, 
    z = 11.20 - 0.1, 
    h = 304.78,
    gx = -643.12,
    gy = -1227.65,
    gz = 11.55,
    blip,
    ped},
}

Config.Loc11 = {
    {x = -1407.18,
    y = -456.70, 
    z = 34.48 - 0.1, 
    h = 210.40,
    gx = -1402.51,
    gy = -452.20,
    gz = 34.48,
    blip,
    ped},
}

Config.Loc12 = {
    {x = -1470.42,
    y = -391.72, 
    z = 38.68 - 0.1, 
    h = 137.57,
    gx = -1467.74,
    gy = -387.50,
    gz = 38.77,
    blip,
    ped},
}

Config.Loc13 = {
    {x = -1560.84,
    y = -412.85, 
    z = 42.38 - 0.1, 
    h = 227.57,
    gx = -1567.30,
    gy = -403.89,
    gz = 42.39,
    blip,
    ped},
}

Config.Loc14 = {
    {x = -1696.27,
    y = -468.86, 
    z = 41.65 - 0.1, 
    h = 239.87,
    gx = -1700.22,
    gy = -474.50,
    gz = 41.65,
    blip,
    ped},
}

Config.Loc15 = {
    {x = -1776.32,
    y = -434.20, 
    z = 42.11 - 0.1, 
    h = 195.12,
    gx = -1778.11,
    gy = -427.52,
    gz = 41.45,
    blip,
    ped},
}

Config.Loc16 = {
    {x = 1923.26,
    y = 3733.66, 
    z = 32.77 - 0.1, 
    h = 25.40,
    gx = 1920.92,
    gy = 3728.55,
    gz = 32.79,
    blip,
    ped},
}

Config.Loc17 = {
    {x = 1781.21,
    y = 3644.36, 
    z = 34.44 - 0.1, 
    h = 296.70,
    gx = 1776.50,
    gy = 3640.95,
    gz = 34.52,
    blip,
    ped},
}

Config.Loc18 = {
    {x = 1442.02,
    y = 3650.48, 
    z = 34.34 - 0.1, 
    h = 221.48,
    gx = 1426.07,
    gy = 3644.88,
    gz = 37.89,
    blip,
    ped},
}

Config.Loc19 = {
    {x = 913.06,
    y = 3588.33, 
    z = 33.34 - 0.1, 
    h = 272.65,
    gx = 905.82,
    gy = 3586.49,
    gz = 33.42,
    blip,
    ped},
}

Config.Loc20 = {
    {x = 1769.44,
    y = 3337.62, 
    z = 41.43 - 0.1, 
    h = 299.44,
    gx = 1776.61,
    gy = 3327.63,
    gz = 41.43,
    blip,
    ped},
}

Config.WholesaleLocations = {
	{Location = "Docks"},
    {Location = "East Vinewood"},
    {Location = "Sandy Shores"},
    {Location = "Paleto Bay"},
}

Config.Docks = {
    {x = 1216.20, 
    y = -2990.94, 
    z = 5.68, 
    h = 89.91, 
    ped, 
    blip, 
    PedPosX = 1230.93, 
    PedPosY = -3002.17, 
    PedPosZ = 9.32, 
    PedPosH = 89.06,
    PedGoX = 1222.13,
    PedGoY = -2990.95,
    PedGoZ = 5.87,
    PedGoH = 85.69},
}

Config.EastVinewood = {
    {x = 601.46, 
    y = -454.80, 
    z = 24.56, 
    h = 355.60, 
    ped, 
    blip, 
    PedPosX = 608.72, 
    PedPosY = -459.64, 
    PedPosZ = 24.74, 
    PedPosH = 168.34,
    PedGoX = 604.93,
    PedGoY = -459.78,
    PedGoZ = 24.74,
    PedGoH = 39.70},
}

Config.SandyShores = {
    {x = 1354.00, 
    y = 3619.38, 
    z = 34.61, 
    h = 109.01, 
    ped, 
    blip, 
    PedPosX = 1363.69, 
    PedPosY = 3616.45, 
    PedPosZ = 34.89, 
    PedPosH = 22.83,
    PedGoX = 1359.42,
    PedGoY = 3621.19,
    PedGoZ = 34.81,
    PedGoH = 101.93},
}

Config.PaletoBay = {
    {x = -22.33, 
    y = 6457.40, 
    z = 31.20, 
    h = 223.36, 
    ped, 
    blip, 
    PedPosX = -29.62, 
    PedPosY = 6457.64, 
    PedPosZ = 31.46, 
    PedPosH = 221.25,
    PedGoX = -26.41,
    PedGoY = 6461.58,
    PedGoZ = 31.45,
    PedGoH = 220.46},
}

-- ILLEGAL ORDERS --

Config.IllegalOrdersPayouts = {
    ['Stage1'] = math.random(10000,20000),
    ['Stage2'] = math.random(10000,20000),
    ['Stage3'] = math.random(10000,20000),
    ['Stage4'] = math.random(10000,20000),
    ['Stage5'] = math.random(10000,20000),
    ['Stage6'] = math.random(10000,20000),
    ['Stage7'] = math.random(10000,20000),
}

Config.IllegalOrdersillegalorders = {
	['BossSpawn'] = { --the place where you start and finish your work
		Pos = {x = 986.95, y = -145.37, z = 73.27, h = 54.28},
		Type  = 'g_m_m_mexboss_01',
	},
}

Config.IllegalOrdersOrders = {
    {name = 'first'},
    {name = 'second'},
    {name = 'third'},
    {name = 'fourth'},
    {name = 'fifth'},
    {name = 'sixth'},
    {name = 'seventh'},
}

Config.IllegalOrdersFirstOrder = {
    ['CarSpawn'] = {
        [1] = {         
            Pos = {x = 607.47, y = -426.97, z = 24.2, h = 30.99},
            Type  = 'windsor2',
            Peds = {['Peds'] = {
                [1]={x=605.74,y=-427.13,z=24.74,h=58.0,ped},
                [2]={x=608.63,y=-425.56,z=24.74,h=7.01,ped},
                [3]={x=608.75,y=-430.42,z=24.74,h=162.97,ped}, 
            }},
        },
        [2] = {         
            Pos = {x = -1791.63, y = 459.05, z = 127.76, h = 91.02},
            Type  = 'windsor',
            Peds = {['Peds'] = {
                [1]={x=-1792.31,y=457.26,z=128.31,h=140.97,ped},
                [2]={x=-1793.13,y=460.73,z=128.31,h=66.51,ped},
                [3]={x=-1789.01,y=457.83,z=128.31,h=167.46,ped},
            }},
        },
        [3] = {         
            Pos = {x = 702.87, y = -1377.14, z = 25.66, h = 281.35},
            Type  = 'cogcabrio',
            Peds = {['Peds'] = {
                [1]={x=-1792.31,y=457.26,z=-128.31,h=140.97,ped},--no peds in this order
            }},
        },
    },
    ['BackCar'] = {
        Pos = {x = 978.13, y = -144.52, z = 73.69, h = 242.26},
    }
}

Config.IllegalOrdersSecondOrder = {
    ['PedSpawn'] = {
        [1] = {         
            Pos = {x = 1153.36, y = -427.85, z = 66.14, h = 71.78},
            Type  = 's_m_y_dealer_01',
        },
        [2] = {         
            Pos = {x = 726.23, y = -828.4, z = 23.78, h = 94.97},
            Type  = 's_m_y_dealer_01',
        },
        [3] = {         
            Pos = {x = 210.97, y = -932.22, z = 29.69, h = 81.04},
            Type  = 's_m_y_dealer_01',
        },
        [4] = {         
            Pos = {x = -21.2, y = -1494.14, z = 30.36, h = 102.96},
            Type  = 's_m_y_dealer_01',
        },
    },
}

Config.IllegalOrdersThirdOrder = {
    ['PedSpawn'] = {
        [1] = {         
            Pos = {x = 1374.11, y = -580.0, z = 73.85, h = 89.98},
            Type = 'ig_fbisuit_01',
            Car = 'f620',     
        },
        [2] = {         
            Pos = {x = 230.8, y = -1535.95, z = 28.74, h = 307.87},
            Type = 'ig_fbisuit_01',
            Car = 'dominator3',     
        },
        [3] = {         
            Pos = {x = -1320.34, y = -458.11, z = 32.79, h = 40.74},
            Type = 'ig_fbisuit_01',
            Car = 'hermes',     
        },
        [4] = {         
            Pos = {x = 354.73, y = 2627.72, z = 44.0, h = 29.79},
            Type = 'ig_fbisuit_01',
            Car = 'hustler',     
        },
    },
}

Config.IllegalOrdersFourthOrder = {
    ['CarSpawn'] = {
        [1] = {         
            Pos = {x = 1211.44, y = -1278.84, z = 35.46, h = 85.12},
            Car = 'mule', 
            DeliveryPos = {x = -1465.97, y = -925.88, z = 10.3, h = 121.74},     
        },
        [2] = {         
            Pos = {x = -850.48, y = -217.18, z = 37.79, h = 299.32},
            Car = 'mule', 
            DeliveryPos = {x = 1525.43, y = -2113.49, z = 76.88, h = 261.92},     
        },
        [3] = {         
            Pos = {x = -876.23, y = -2732.99, z = 14.09, h = 58.71},
            Car = 'mule', 
            DeliveryPos = {x = -374.46, y = -106.58, z = 38.92, h = 0.22},     
        },
        [4] = {         
            Pos = {x = 809.67, y = 2181.89, z = 52.55, h = 290.99},
            Car = 'mule', 
            DeliveryPos = {x = 3325.61, y = 5163.33, z = 18.68, h = 325.05},     
        },
        [5] = {         
            Pos = {x = 1180.11, y = -301.8, z = 69.3, h = 278.82},
            Car = 'mule', 
            DeliveryPos = {x = -3101.6, y = 718.43, z = 20.84, h = 178.48},     
        },
        [6] = {         
            Pos = {x = 86.17, y = -213.06, z = 54.72, h = 157.63},
            Car = 'mule', 
            DeliveryPos = {x = -1120.51, y = 2677.89, z = 18.63, h = 321.66},     
        },
        [7] = {         
            Pos = {x = 955.08, y = -132.73, z = 74.67, h = 239.67},
            Car = 'mule', 
            DeliveryPos = {x = 1735.77, y = 3690.41, z = 34.71, h = 20.03},     
        },
        [8] = {         
            Pos = {x = 108.09, y = -1079.29, z = 29.42, h = 339.07},
            Car = 'mule', 
            DeliveryPos = {x = -341.45, y = 6243.92, z = 31.72, h = 135.42},     
        },
    },
}

Config.IllegalOrdersFifthOrder = {
    ['PedSpawn'] = {
        [1] = {         
            Pos = {x = 127.57, y = -222.93, z = 53.80, h = 69.33},
            Type = 'ig_zimbor', 
            PosToRob = {x = 126.35, y = -225.92, z = 53.56, h = 71.25},
        }, 
        [2] = {         
            Pos = {x = -164.48, y = -301.37, z = 39.73, h = 253.51},
            Type = 'ig_zimbor', 
            PosToRob = {x = -165.05, y = -303.36, z = 39.73, h = 247.29},
        }, 
        [3] = {         
            Pos = {x = 427.0, y = -806.35, z = 29.0, h = 98.48},
            Type = 'ig_zimbor', 
            PosToRob = {x = 427.07, y = -807.11, z = 28.49, h = 83.1},
        },
        [4] = {         
            Pos = {x = 73.89, y = -1393.39, z = 28.90, h = 278.04},
            Type = 'ig_zimbor', 
            PosToRob = {x = 73.88, y = -1392.05, z = 28.38, h = 267.16},
        },
        [5] = {         
            Pos = {x = -823.54, y = -1072.49, z = 10.80, h = 216.74},
            Type = 'ig_zimbor', 
            PosToRob = {x = -822.4, y = -1071.8, z = 10.33, h = 205.88},
        },
        [6] = {         
            Pos = {x = -1194.74, y = -767.53, z = 16.90, h = 202.18},
            Type = 'ig_zimbor', 
            PosToRob = {x = -1192.5, y = -765.86, z = 16.32, h = 218.05},
        },
    },
}

Config.IllegalOrdersSixthOrder = {
    ['Place'] = {
        [1] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = 1173.22, y = -397.66, z = 66.74, h = 71.33},
        }, 
        [2] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = 818.12, y = -1040.54, z = 25.75, h = 183.11},
        }, 
        [3] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = 485.56, y = -1505.72, z = 28.29, h = 97.53},
        }, 
        [4] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = 415.85, y = -1902.5, z = 24.61, h = 224.0},
        },
        [5] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = -356.43, y = -1486.89, z = 29.15, h = 277.18},
        }, 
        [6] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = -143.74, y = 230.05, z = 94.94, h = 179.89},
        },  
        [7] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = -700.56, y = -1142.93, z = 9.81, h = 217.93},
        },   
        [8] = {         
            Pos = {x = 991.62, y = -102.77, z = 73.35, h = 41.18},
            PosFire = {x = -1177.33, y = -1184.28, z = 4.62, h = 101.05},
        },
    },
}

Config.IllegalOrdersSeventhOrder = {
    ['Place'] = {
        [1] = {         
            Pos = {x = 2822.87, y = 1518.84, z = 23.75, h = 164.96},
            PosTake = {x = 260.82, y = 205.0, z = 109.29, h = 350.07},
        }, 
        [2] = {         
            Pos = {x = 2819.37, y = 1515.29, z = 23.73, h = 341.79},
            PosTake = {x = 262.77, y = 209.29, z = 109.29, h = 336.13},
        }, 
        [3] = {         
            Pos = {x = 2814.29, y = 1521.15, z = 23.73, h = 166.67},
            PosTake = {x = 263.88, y = 211.4, z = 109.29, h = 330.79},
        },
    },
}


--[[TRUCK JOB]]--
Config.TruckJobPayPerJob = math.random(10000, 12000)
Config.TruckJobTruckModel = 'phantom'
Config.TruckJobBlipLocation = { x = 346.84, y = 3405.49, z = 36.85 }
Config.TruckJobDepotLocation = { x = 334.67, y = 3411.53,  z = 36.65,  h = 292.12 }
Config.TruckJobTrailerLocations = {
    { x = 167.69,  y = 2756.53,  z = 43.39, h = 239.22 }, -- Small warehouse on Joshua Rd (4014)
    { x = 648.13, y = 2763.6, z = 41.97, h = 184.53 }, -- Harmony Suburban (4020)
    { x = 302.3, y = 2833.88, z = 43.45, h = 305.92 }, -- Harmony Cement Factory (4014)
    { x = 1374.99, y = 3611.88,  z = 34.89,  h = 199.46 }, -- Ace Liquor (3026)
    { x = 2327.29, y = 3138.91, z = 48.17, h = 79.8 }, -- Cat-Claw Ave Recycling Center (3048)
    { x = 2672.65, y = 3517.07, z = 52.71, h = 333.39 }, -- YouTool (3052)
    { x = 2895.51, y = 4381.8, z = 50.38, h = 287.41 }, -- Union Grain Supply Inc (2050)
    { x = 1714.21, y = 4807.46, z = 41.8, h = 101.8 } -- Wonderama Arcade (2010)
}

Config.TruckJobDestinations = {
    { x = -3169.63, y = 1102.37, z = 20.74 }, -- Chumash Plaza (5033)
    { x = 31.54, y = 6287.21, z = 31.24, }, -- Cluckin Bell Factory (1021)
    { x = -360.2, y = 6073.27, z = 31.5 }, -- Paleto Bay Market (1036)
    { x = 3640.62, y = 3766.41, z = 28.52 }, -- Humane Labs (2060)  
    { x = 2525.09, y = 2625.93, z = 37.94 }, -- Rex's Diner (3056)
    { x = 2790.15, y = 1408.84, z = 24.44 }, -- Palmer-Taylor Power Station (3063)
    { x = 2551.89, y = 438.54, z = 108.45 }, -- Route 15 Gas Station (7355)
    { x = -1664.99, y = 3121.59, z = 31.72 }, -- Fort Zancudo (5005)
    { x = 1531.33, y = 784.24, z = 77.44 }, -- LS Freeway (7357)
    { x = 789.08, y = 1289.67, z =  360.3}, -- Mt Haan Dr (5025)
    { x = 974.03, y = 3.9, z = 81.04 }, -- Casino (7292) 
    { x = -2030.78, y = -262.44, z = 23.39 }, -- The Jetty Hotel (7009)
    { x = -2962.85, y = 60.93, z =  11.61 }, -- Pacific Bluffs Country Club (5062)
    { x = -802.16, y = 5409.08, z = 33.86 } -- GOH Paleto Forest (1083)
}

Config.TruckJobTrailerModels = {
    'docktrailer',
    'tr4',
    'trailers',
    'trailers2',
    'trailers3',
    'trailers4',
    'trailerlogs',
    'tanker',
    'tanker2'
}
