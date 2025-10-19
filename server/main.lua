

local ox_inventory = exports.ox_inventory
local GeneralWH = 'https://discord.com/api/webhooks/1327908928478117939/nzwlpzP7_50k1ByZmRfD8thlwQzRCxWdPOiFPWKJCB-DaAv72rEF_E5Xl1M5qgUw3R-x'

RegisterServerEvent('catx_grindings:AddItem')
AddEventHandler('catx_grindings:AddItem', function(item, quantity, itemLabel, state)
    local _source  = source
    local xPlayer  = ESX.GetPlayerFromId(_source)
    
	
    if not state or state ~= GlobalState.Token or type(state) == 'number' or type(state) == 'boolean' then
		TriggerClientEvent('ox_lib:notify', _source, {
            type = 'success',
            duration = 5000,
            title = 'SYSTEM',
            description = 'Unauthorized token used in AddItem event',
            position = 'bottom'
        })
       -- exports["catnyan"]:fg_BanPlayer(_source, "Unauthorized token used in AddItem event", true)
        return
    end

    if exports.ox_inventory:CanCarryItem(_source, item, quantity) then
        exports.ox_inventory:AddItem(_source, item, quantity)
        
        TriggerClientEvent('ox_lib:notify', _source, {
            type = 'success',
            duration = 5000,
            title = 'SYSTEM',
            description = 'You received ' .. quantity .. 'x ' .. itemLabel,
            position = 'bottom'
        })

        ESX.CreateLog('Grindings - '..itemLabel, 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..quantity..'x '..itemLabel, GeneralWH)
    else
        TriggerClientEvent('ox_lib:notify', _source, {
            type = 'error',
            duration = 5000,
            title = 'SYSTEM',
            description = 'Your inventory is full!',
            position = 'bottom'
        })
    end
end)



RegisterNetEvent('catx_grindings:Ravens:OpenDoors')
AddEventHandler('catx_grindings:Ravens:OpenDoors', function()
    TriggerClientEvent('catx_grindings:Ravens:Finish', -1, false)
end)

RegisterServerEvent('catx_grindings:GiveProcessedItem')
AddEventHandler('catx_grindings:GiveProcessedItem', function(theMethod)
    local _source = source
    if theMethod == 'slaughtering_success' then
        if ox_inventory:CanCarryItem(_source, 'raw_meat', Config.RawMeatAddCount) then
            ox_inventory:RemoveItem(_source, 'alive_pig', Config.PigRemoveCount)
            ox_inventory:AddItem(_source, 'raw_meat', Config.RawMeatAddCount)
			TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received '..Config.RawMeatAddCount..'x Raw Meat', duration = 5000})
            ESX.CreateLog('Grindings - Raw Meat', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..Config.RawMeatAddCount..'x Raw Meat', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'packaging_success' then
        if ox_inventory:CanCarryItem(_source, 'packaged_pig', Config.PackageMeatAddCount) then
            ox_inventory:RemoveItem(_source, 'raw_meat', Config.RawMeatRemoveCount)
            ox_inventory:AddItem(_source, 'packaged_pig', Config.PackageMeatAddCount)
            TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received '..Config.PackageMeatAddCount..'x Packaged Meat', duration = 5000})
            ESX.CreateLog('Grindings - Package Meat', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..Config.PackageMeatAddCount..'x Package Meat', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'washed_rocks' then
        if ox_inventory:CanCarryItem(_source, 'washed_rocks', Config.AddWashedRocks) then
            ox_inventory:RemoveItem(_source, 'rocks', Config.RemoveRocks)
            ox_inventory:AddItem(_source, 'washed_rocks', Config.AddWashedRocks)
            TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received '..Config.AddWashedRocks..'x Washed Rocks', duration = 5000})
            ESX.CreateLog('Grindings - Washed Rocks', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..Config.AddWashedRocks..'x Washed Rocks', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'washed_rocks_processing' then
        local addItem = Config.ProcessingReward[math.random(#Config.ProcessingReward)]
        local addCount = Config.RewardCount
        if ox_inventory:CanCarryItem(_source, addItem, addCount) then
            ox_inventory:RemoveItem(_source, 'washed_rocks', Config.RemoveProcessingCount)
            ox_inventory:AddItem(_source, addItem, addCount)
            TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received '..addCount..'x '..addItem, duration = 5000})
            ESX.CreateLog('Grindings - Washed Rocks Processing', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..addCount..'x '..addItem, GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'weed_process' then
        print("^3[DEBUG] Processing weed...")

        -- Check if player can carry
        if exports.ox_inventory:CanCarryItem(_source, 'weed_processed', 5) then
            -- Remove 5x Weed
            local removed = exports.ox_inventory:RemoveItem(_source, 'weed', 5)
            
            -- Debugging removal
            if removed then
                print("^2[DEBUG] Successfully removed 5x Weed from inventory.")
            else
                print("^1[DEBUG] Failed to remove 5x Weed. Does player have enough?")
            end

            -- Give 5x Processed Weed
            local added = exports.ox_inventory:AddItem(_source, 'weed_processed', 5)

            -- Debugging addition
            if added then
                print("^2[DEBUG] Successfully added 5x Processed Weed to inventory.")
                TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received 5x Processed Weed', duration = 5000})

                -- Logging
                ESX.CreateLog('Grindings - Weed Processing', 
                    'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..
                    '\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Processed Weed', 
                    GeneralWH
                )
            else
                print("^1[DEBUG] Failed to add 5x Processed Weed. Possible inventory issue?")
            end
        else
            print("^1[DEBUG] Player inventory full. Cannot add item.")
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'weed_packaging' then
        if ox_inventory:CanCarryItem(_source, 'weed_package', 5) then
            ox_inventory:RemoveItem(_source, 'weed_processed', 5)
			ox_inventory:RemoveItem(_source, 'plastic_bags', 5)
            ox_inventory:AddItem(_source, 'weed_package', 5)
            TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received 5x Weed Packaged', duration = 5000})
            ESX.CreateLog('Grindings - Weed Packaging', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Weed Packaged', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'weed_rolling' then
        if ox_inventory:CanCarryItem(_source, 'joint', 5) then
            ox_inventory:RemoveItem(_source, 'weed_package', 5)
            ox_inventory:RemoveItem(_source, 'rolling_paper', 5)
            ox_inventory:AddItem(_source, 'joint', 5)
            TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received 5x Joint', duration = 5000})
            ESX.CreateLog('Grindings - Weed Rolling', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Joint', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
    elseif theMethod == 'cocaine_processing' then
        if ox_inventory:CanCarryItem(_source, 'coca_processed', 5) then
            ox_inventory:RemoveItem(_source, 'coca_leaf', 5)
            ox_inventory:AddItem(_source, 'coca_processed', 5)
            TriggerClientEvent('ox_lib:notify', _source, {type = 'success', description = 'You received 5x Processed Cocaine', duration = 5000})
            ESX.CreateLog('Grindings - Cocaine Processing', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Processed Cocaine', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {type = 'error', description = 'Your inventory is full!', duration = 5000})
        end
	elseif theMethod == 'cocaine_packaged' then
		if ox_inventory:CanCarryItem(_source, 'cocaine_packaged', 5) then
            ox_inventory:RemoveItem(_source, 'coca_processed', 5)
			ox_inventory:RemoveItem(_source, 'plastic_bags', 5)
            ox_inventory:AddItem(_source, 'cocaine_packaged', 5)
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'success',
				duration = 5000,
				title = 'SYSTEM',
				description = 'You received 5x Cocaine Packaged',
				position = 'bottom'
			})
			ESX.CreateLog('Grindings - Cocaine Packaging', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Cocaine Packaged', GeneralWH) 
        else
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'error',
				duration = 5000,
				title = 'SYSTEM',
				description = 'Your inventory is full!',
				position = 'bottom'
			})
		end
	elseif theMethod == 'cocaine_rolled' then
		if ox_inventory:CanCarryItem(_source, 'cocaine_rolled', 5) then
            ox_inventory:RemoveItem(_source, 'cocaine_packaged', 5)
			ox_inventory:RemoveItem(_source, 'rolling_paper', 5)
            ox_inventory:AddItem(_source, 'cocaine_rolled', 5)
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'success',
				duration = 5000,
				title = 'SYSTEM',
				description = 'You received 5x Rolled Cocaine',
				position = 'bottom'
			})
			ESX.CreateLog('Grindings - Cocaine Rolling', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Rolled Cocaine', GeneralWH) 
        else
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'error',
				duration = 5000,
				title = 'SYSTEM',
				description = 'Your inventory is full!',
				position = 'bottom'
			})
		end
	elseif theMethod == 'processed_meth' then
		if ox_inventory:CanCarryItem(_source, 'processed_meth', 5) then
            ox_inventory:RemoveItem(_source, 'meth', 5)
            ox_inventory:AddItem(_source, 'processed_meth', 5)
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'success',
				duration = 5000,
				title = 'SYSTEM',
				description = 'You received 5x Processed Meth',
				position = 'bottom'
			})
			ESX.CreateLog('Grindings - Meth Processing', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Processed Meth', GeneralWH) 
        else
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'error',
				duration = 5000,
				title = 'SYSTEM',
				description = 'Your inventory is full!',
				position = 'bottom'
			})
		end
	elseif theMethod == 'meth_packaged' then
		if ox_inventory:CanCarryItem(_source, 'meth_packaged', 5) then
            ox_inventory:RemoveItem(_source, 'processed_meth', 5)
			ox_inventory:RemoveItem(_source, 'plastic_bags', 5)
            ox_inventory:AddItem(_source, 'meth_packaged', 5)
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'success',
				duration = 5000,
				title = 'SYSTEM',
				description = 'You received 5x Meth Packaged',
				position = 'bottom'
			})
			ESX.CreateLog('Grindings - Meth Packaging', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Meth Packaged', GeneralWH) 
        else
            TriggerClientEvent('ox_lib:notify', _source, {
				type = 'error',
				duration = 5000,
				title = 'SYSTEM',
				description = 'Your inventory is full!',
				position = 'bottom'
			})
		end
	elseif theMethod == 'rolled_meth' then
		if ox_inventory:CanCarryItem(_source, 'rolled_meth', 5) then
            ox_inventory:RemoveItem(_source, 'meth_packaged', 5)
			ox_inventory:RemoveItem(_source, 'rolling_paper', 5)
            ox_inventory:AddItem(_source, 'rolled_meth', 5)
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'success',
				duration = 5000,
				title = 'SYSTEM',
				description = 'You received 5x Rolled Meth',
				position = 'bottom'
			})
			ESX.CreateLog('Grindings - Meth Packaging', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received 5x Meth Packaged', GeneralWH) 
        else
			TriggerClientEvent('ox_lib:notify', _source, {
				type = 'error',
				duration = 5000,
				title = 'SYSTEM',
				description = 'Your inventory is full!',
				position = 'bottom'
			})
		end
    end
end)



--//FISHING//--
local isinuse = false
ESX.RegisterUsableItem('turtlebait', function(source)
	local _source = source
    local count = ox_inventory:Search(_source, 'count', 'fishingrod')
	if count > 0 then
		if isinuse then
			TriggerClientEvent('man_fishing:AttachBait', _source, "turtle")
			ox_inventory:RemoveItem(_source,'turtlebait', 1)
			TriggerClientEvent('t-notify:client:Custom', _source, {style = 'info', duration = 5000, title = 'SYSTEM', message = 'You attach the turtle bait onto your fishing rod', sound = false})
		else
			TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'You don\'t have a fishing rod', sound = false})
		end
	else
        TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'You don\'t have a fishing rod', sound = false})
	end
end)

ESX.RegisterUsableItem('fishbait', function(source)
	local _source = source
    local count = ox_inventory:Search(_source, 'count', 'fishingrod')
	if count > 0 then
		if isinuse then
			TriggerClientEvent('man_fishing:AttachBait', _source, "fish")
			ox_inventory:RemoveItem(_source,'fishbait', 1)
			TriggerClientEvent('t-notify:client:Custom', _source, {style = 'info', duration = 5000, title = 'SYSTEM', message = 'You attach the fish bait onto your fishing rod', sound = false})
		else
			TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Use the fishing rod first!', sound = false})
		end
	else
        TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'You don\'t have a fishing rod', sound = false})
	end
end)

ESX.RegisterUsableItem('turtle', function(source)
	local _source = source
	local count = ox_inventory:Search(_source, 'count', 'fishingrod')
	if count > 0 then
		if isinuse then
			TriggerClientEvent('man_fishing:AttachBait', _source, "shark")
			ox_inventory:RemoveItem(_source,'turtle', 1)
			TriggerClientEvent('t-notify:client:Custom', _source, {style = 'info', duration = 5000, title = 'SYSTEM', message = 'You attach the turtle meat onto the fishing rod', sound = false})
		else
            TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Use the fishing rod first!', sound = false})
		end
	else
		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'You don\'t have a fishing rod', sound = false})
	end
end)

ESX.RegisterUsableItem('fishingrod', function(source)
	local _source = source
	TriggerClientEvent('man_fishing:UseFishingRod', _source)
end)

RegisterServerEvent('man_fishing:Success')
AddEventHandler('man_fishing:Success', function()
	isinuse = true
end)
	
RegisterNetEvent('man_fishing:catch')
AddEventHandler('man_fishing:catch', function(bait)
	_source = source
	local weight = 2
	local rnd = math.random(1,100)
	xPlayer = ESX.GetPlayerFromId(_source)
	if bait == "turtle" then
		if rnd >= 78 then
			if rnd >= 94 then
				TriggerClientEvent('man_fishing:AttachBait', _source, "none")
				TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'It was huge and it broke your fishing rod!', sound = false})
				ox_inventory:RemoveItem(_source,'fishingrod', 1)
			else
				TriggerClientEvent('man_fishing:AttachBait', _source, "none")
				if ox_inventory:CanCarryItem(_source, 'turtle', 1) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'warning', duration = 5000, title = 'SYSTEM', message = 'You caught a turtle. These are endangered species and are illegal to posses', sound = false})
					ox_inventory:AddItem(_source,'turtle', 1)
				else
                    TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			end
		else
			if rnd >= 75 then
				weight = math.random(4,9)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
                    TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			else
				weight = math.random(2,6)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
                    TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			end
		end
	else
		if bait == "fish" then
			if rnd >= 75 then
				TriggerClientEvent('man_fishing:AttachBait', _source, "none")
				weight = math.random(4,11)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
                    TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			else
				weight = math.random(1,6)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			end
		end
		if bait == "none" then
			if rnd >= 70 then
				TriggerClientEvent('fishing:message', _source, "~y~You are currently fishing without any equipped bait")
				weight = math.random(2,4)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			else
				TriggerClientEvent('fishing:message', _source, "~y~You are currently fishing without any equipped bait")
				weight = math.random(1,2)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			end
		end
		if bait == "shark" then
			if rnd >= 82 then
				if rnd >= 91 then
					TriggerClientEvent('man_fishing:AttachBait', _source, "none")
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'It was huge and it broke your fishing rod!', sound = false})
					ox_inventory:RemoveItem(_source,'fishingrod', 1)
				else
					if ox_inventory:CanCarryItem(_source, 'shark', 1) then
						TriggerClientEvent('t-notify:client:Custom', _source, {style = 'warning', duration = 5000, title = 'SYSTEM', message = 'You caught a shark! These are endangered species and are illegal to posses', sound = false})
						TriggerClientEvent('man_fishing:SpawnShark', _source)
						ox_inventory:AddItem(_source,'shark', 1)
					else
						TriggerClientEvent('man_fishing:AttachBait', _source, "none")
						TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
					end
				end	
			else
				weight = math.random(4,8)
				if ox_inventory:CanCarryItem(_source, 'fish', weight) then
					TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'SYSTEM', message = 'You caught a fish '..weight, sound = false})
					ox_inventory:AddItem(_source,'fish', weight)
				else
                    TriggerClientEvent('t-notify:client:Custom', _source, {style = 'error', duration = 5000, title = 'SYSTEM', message = 'Your inventory is full!', sound = false})
				end
			end
		end
	end
end)

-- local Drugs = Config.Drugs
-- --local GeneralWH = 'https://discord.com/api/webhooks/1327909500895891518/IYZpkppTHqif6wRtEkejx0t8B7Elwu25aMCA4A-VC3x5O65mb-vm3zaBqLZOtHdpoDUv'

-- ESX.RegisterServerCallback('nw_selldrugs:checkMoneyWholesale', function(playerId, cb)
--     local _source = playerId
--     local moneyCount = exports.ox_inventory:Search(_source, 'count', 'money')
-- 	if moneyCount >= Config.VehiclePrice then
--         exports.ox_inventory:RemoveItem(_source, 'money', Config.VehiclePrice)
-- 		cb(true)
-- 	else
-- 		cb(false)
-- 	end
-- end)

-- ESX.RegisterServerCallback('nw_selldrugs:checkMoneySingly', function(playerId, cb)
--     local _source = playerId
--     local moneyCount = exports.ox_inventory:Search(_source, 'count', 'money')
-- 	if moneyCount >= Config.CustomersFindPrice then
--         exports.ox_inventory:RemoveItem(_source, 'money', Config.CustomersFindPrice)
-- 		cb(true)
-- 	else
-- 		cb(false)
-- 	end
-- end)

-- ESX.RegisterServerCallback('nw_selldrugs:checkWholesaleItems', function(source, cb)
--     local _source = source
--     local weed = exports.ox_inventory:Search(_source, 'count', Drugs.Weed.ItemName)
--     local meth = exports.ox_inventory:Search(_source, 'count', Drugs.Meth.ItemName)
--     local coke = exports.ox_inventory:Search(_source, 'count', Drugs.Coke.ItemName)

-- 	if weed >= Config.MinWholesaleCount then
-- 		cb('hasWeed')
-- 	elseif meth >= Config.MinWholesaleCount then
-- 		cb('hasMeth')
-- 	elseif coke >= Config.MinWholesaleCount then
-- 		cb('hasCoke')
-- 	elseif weed <= Config.MinWholesaleCount and meth <= Config.MinWholesaleCount and coke <= Config.MinWholesaleCount then
-- 		cb('hasNothing')
-- 	end
-- end)

-- ESX.RegisterServerCallback('nw_selldrugs:sellWholesale', function(source, cb)
--     local _source = source
--     local weed = exports.ox_inventory:Search(_source, 'count', Drugs.Weed.ItemName)
--     local meth = exports.ox_inventory:Search(_source, 'count', Drugs.Meth.ItemName)
--     local coke = exports.ox_inventory:Search(_source, 'count', Drugs.Coke.ItemName)

-- 	local AmountPayoutWeed = weed * Drugs.Weed.ItemWholesalePrice
-- 	local AmountPayoutMeth = meth * Drugs.Meth.ItemWholesalePrice
-- 	local AmountPayoutCoke = coke * Drugs.Coke.ItemWholesalePrice

-- 	if weed >= Config.MinWholesaleCount then
--         exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, weed)
--         exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutWeed)
-- 		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'Dealer', message = 'You sold Weed for '..AmountPayoutWeed..' Black Money!', sound = false})
-- 		ESX.CreateLog('Single Drugs Selling - Add Dirty Money - Weed', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutWeed..'x dirty money', GeneralWH) 
-- 		cb('hasWeed')
-- 	elseif meth >= Config.MinWholesaleCount then
--         exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, meth)
--         exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutMeth)
-- 		ESX.CreateLog('Single Drugs Selling - Add Dirty Money - Meth', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutMeth..'x dirty money', GeneralWH) 
-- 		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'Dealer', message = 'You sold Methamphetamine for '..AmountPayoutMeth..' Black Money!', sound = false})
-- 		cb('hasMeth')
-- 	elseif coke >= Config.MinWholesaleCount then
--         exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, coke)
--         exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutCoke)
-- 		ESX.CreateLog('Single Drugs Selling - Add Dirty Money - Coke', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutCoke..'x dirty money', GeneralWH) 
-- 		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'Dealer', message = 'You sold Cocaine for '..AmountPayoutCoke..' Black Money!', sound = false})
-- 		cb('hasCoke')
-- 	elseif weed <= Config.MinWholesaleCount and meth <= Config.MinWholesaleCount and coke <= Config.MinWholesaleCount then
-- 		cb('hasNothing')
-- 	end
-- end)

-- RegisterServerEvent('nw_selldrugs:clearDrugs')
-- AddEventHandler('nw_selldrugs:clearDrugs', function()
-- 	local _source = source
--     local weed = exports.ox_inventory:Search(_source, 'count', Drugs.Weed.ItemName)
--     local meth = exports.ox_inventory:Search(_source, 'count', Drugs.Meth.ItemName)
--     local coke = exports.ox_inventory:Search(_source, 'count', Drugs.Coke.ItemName)

-- 	if weed > 0 then
--         exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, weed)
-- 	end
-- 	if meth > 0 then
--         exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, meth)
-- 	end
-- 	if coke > 0 then
--         exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, coke)
-- 	end
-- end)

-- RegisterServerEvent('nw_selldrugs:sellSingly')
-- AddEventHandler('nw_selldrugs:sellSingly', function(AmountPayout)	
-- 	local _source = source

--     local weed = exports.ox_inventory:Search(_source, 'count', Drugs.Weed.ItemName)
--     local meth = exports.ox_inventory:Search(_source, 'count', Drugs.Meth.ItemName)
--     local coke = exports.ox_inventory:Search(_source, 'count', Drugs.Coke.ItemName)
	
-- 	if weed > 0 then
-- 		if weed == 1 then
-- 			amount = math.random(1,1)
-- 			AmountPayoutWeed = amount * Drugs.Weed.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutWeed)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Weed', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutWeed..'x dirty money', GeneralWH) 
-- 		elseif weed == 2 then
-- 			amount = math.random(1,2)
-- 			AmountPayoutWeed = amount * Drugs.Weed.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutWeed)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Weed', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutWeed..'x dirty money', GeneralWH) 
-- 		elseif weed == 3 then
-- 			amount = math.random(1,3)
-- 			AmountPayoutWeed = amount * Drugs.Weed.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutWeed)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Weed', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutWeed..'x dirty money', GeneralWH) 
-- 		elseif weed == 4 then
-- 			amount = math.random(1,4)
-- 			AmountPayoutWeed = amount * Drugs.Weed.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutWeed)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Weed', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutWeed..'x dirty money', GeneralWH) 
-- 		elseif weed >= 5 then
-- 			amount = math.random(1,5)
-- 			AmountPayoutWeed = amount * Drugs.Weed.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Weed.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutWeed)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Weed', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutWeed..'x dirty money', GeneralWH) 
-- 		end
-- 		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'Dealer', message = 'You sold Weed for '..AmountPayoutWeed..' Black Money!', sound = false})
-- 	elseif meth > 0 then
-- 		if meth == 1 then
-- 			amount = math.random(1,1)
-- 			AmountPayoutMeth = amount * Drugs.Meth.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutMeth)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Meth', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutMeth..'x dirty money', GeneralWH) 
-- 		elseif meth == 2 then
-- 			amount = math.random(1,2)
-- 			AmountPayoutMeth = amount * Drugs.Meth.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutMeth)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Meth', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutMeth..'x dirty money', GeneralWH) 
-- 		elseif meth == 3 then
-- 			amount = math.random(1,3)
-- 			AmountPayoutMeth = amount * Drugs.Meth.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutMeth)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Meth', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutMeth..'x dirty money', GeneralWH) 
-- 		elseif meth == 4 then
-- 			amount = math.random(1,4)
-- 			AmountPayoutMeth = amount * Drugs.Meth.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutMeth)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Meth', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutMeth..'x dirty money', GeneralWH) 
-- 		elseif meth >= 5 then
-- 			amount = math.random(1,5)
-- 			AmountPayoutMeth = amount * Drugs.Meth.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Meth.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutMeth)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Meth', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutMeth..'x dirty money', GeneralWH) 
-- 		end
-- 		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'Dealer', message = 'You sold Methamphetamine for '..AmountPayoutMeth..' Black Money!', sound = false})
-- 	elseif coke > 0 then
-- 		if coke == 1 then
-- 			amount = math.random(1,1)
-- 			AmountPayoutCoke = amount * Drugs.Coke.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutCoke)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Coke', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutCoke..'x dirty money', GeneralWH) 
-- 		elseif coke == 2 then
-- 			amount = math.random(1,2)
-- 			AmountPayoutCoke = amount * Drugs.Coke.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutCoke)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Coke', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutCoke..'x dirty money', GeneralWH) 
-- 		elseif coke == 3 then
-- 			amount = math.random(1,3)
-- 			AmountPayoutCoke = amount * Drugs.Coke.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutCoke)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Coke', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutCoke..'x dirty money', GeneralWH) 
-- 		elseif coke == 4 then
-- 			amount = math.random(1,4)
-- 			AmountPayoutCoke = amount * Drugs.Coke.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutCoke)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Coke', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutCoke..'x dirty money', GeneralWH) 
-- 		elseif coke >= 5 then
-- 			amount = math.random(1,5)
-- 			AmountPayoutCoke = amount * Drugs.Coke.ItemSinglyPrice * AmountPayout
-- 			exports.ox_inventory:RemoveItem(_source, Drugs.Coke.ItemName, amount)
-- 			exports.ox_inventory:AddItem(_source, 'black_money', AmountPayoutCoke)
-- 			ESX.CreateLog('Bundle Drugs Selling - Add Dirty Money - Coke', 'Player '..ESX.GetPlayerName(_source)..'\nID: '.._source..'\nDescription: Player '..ESX.GetPlayerName(_source)..' received '..AmountPayoutCoke..'x dirty money', GeneralWH) 
-- 		end
-- 		TriggerClientEvent('t-notify:client:Custom', _source, {style = 'success', duration = 5000, title = 'Dealer', message = 'You sold Cocaine for '..AmountPayoutCoke..' Black Money!', sound = false})
-- 	end
-- end)

-- ESX.RegisterServerCallback('nw_selldrugs:checkSinglyItems', function(source, cb)
-- 	local _source = source
--     local weed = exports.ox_inventory:Search(_source, 'count', Drugs.Weed.ItemName)
--     local meth = exports.ox_inventory:Search(_source, 'count', Drugs.Meth.ItemName)
--     local coke = exports.ox_inventory:Search(_source, 'count', Drugs.Coke.ItemName)
-- 	local amount = 0

-- 	if weed > 0 then
-- 		cb('hasWeed')
-- 	elseif meth > 0 then
-- 		cb('hasMeth')
-- 	elseif coke > 0 then
-- 		cb('hasCoke')
-- 	else
-- 		cb('hasNothing')
-- 	end
-- end)

-- RegisterServerEvent('nw_selldrugs:addnotifyCops')
-- AddEventHandler('nw_selldrugs:addnotifyCops', function(coords)
--     TriggerClientEvent('nw_selldrugs:notifyCops', -1, coords)
-- end)

RegisterServerEvent('man_market:SellItems')
AddEventHandler('man_market:SellItems', function(item, price, token)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)

    if token ~= GlobalState.Token then
        exports["catnyan"]:fg_BanPlayer(_source, "Unauthorized token used in SellItems event", true)
        return
    end

    if not xPlayer then
        exports["catnyan"]:fg_BanPlayer(_source, "Invalid player tried to trigger SellItems event", true)
        return
    end

    if type(item) ~= "string" or type(price) ~= "number" or price <= 0 then
        exports["catnyan"]:fg_BanPlayer(_source, "Invalid parameters used in SellItems event", true)
        return
    end

    local itemCount = exports.ox_inventory:Search(_source, 'count', item)

    if itemCount > 0 then
        local totalPrice = itemCount * price

        exports.ox_inventory:AddItem(_source, 'money', totalPrice)
        exports.ox_inventory:RemoveItem(_source, item, itemCount)

        TriggerClientEvent('ox_lib:notify', _source, {
            type = 'success',
            duration = 5000,
            title = 'SYSTEM',
            description = 'You sold ' .. itemCount .. 'x ' .. item .. ' for $' .. totalPrice,
            position = 'bottom'
        })

        ESX.CreateLog('Item Sale', 
            'Player ' .. xPlayer.name .. 
            '\nID: ' .. _source .. 
            '\nSold: ' .. itemCount .. 'x ' .. item .. 
            '\nPrice per item: $' .. price .. 
            '\nTotal earned: $' .. totalPrice, 
            GeneralWH)
    else
        TriggerClientEvent('ox_lib:notify', _source, {
            type = 'error',
            duration = 5000,
            title = 'SYSTEM',
            description = 'You don\'t have any ' .. item .. ' to sell.',
            position = 'bottom'
        })
    end
end)


local OrdersWH = 'https://discord.com/api/webhooks/1327909242497269801/zRUrDDLt1z0Ly-SZkNbshdG70J8k-W0dzbvaNX4RTt__jNbMgJKlx2USx2esPxto11nv'
local DetectionWH = 'https://discord.com/api/webhooks/1327909328333705280/-Uc79-8vBgzGxmOcETcNEJwDdjDKYROAoCuPHmbYXCZ0M_RwqgRi9fv65qKIR1mmnJAw'

RegisterServerEvent('catx_grindings:IllegalOrders:Reward')
AddEventHandler('catx_grindings:IllegalOrders:Reward', function(rewardCount, isWorking)
    local _source = source
    if rewardCount == nil and not isWorking then
        ESX.CreateLog('Illegal Order - Exploit Log', '**Name:** '..GetPlayerName(_source)..'\n**Source:** '.._source..'\n**Identifiers:** '..json.encode(GetPlayerIdentifiers(_source))..'\n**Description:** This player tried to exploit illegal order reward method.', DetectionWH)
        Citizen.Wait(1000)
        DropPlayer(_source, 'NAPAKA GALING MO NAMAN PALA TANGINAKA')
        return
    end
    ESX.CreateLog('Illegal Orders - Payout', '**Name:** '..ESX.GetPlayerName(_source)..'\n**ID:** '.._source..'\n**Description:** This player received $'..ESX.Math.GroupDigits(rewardCount)..' from illegal orders', OrdersWH)
    exports.ox_inventory:AddItem(_source, 'money', rewardCount)
end)

AddEventHandler('playerDropped', function(reason)
    local _source = source
    TriggerClientEvent('catx_grindings:IllegalOrders:removecars', _source)
end)


RegisterServerEvent("man_truckjob:GivePay")
AddEventHandler("man_truckjob:GivePay", function(amount)
	local _source = source
	if amount == nil then
		ESX.CreateLog('Truck Job - Exploit', '**Name:** '..GetPlayerName(_source)..'\n**Source:** '.._source..'\n**Identifiers:** '..json.encode(GetPlayerIdentifiers(_source))..'\n**Description:** This player tried to exploit truck job reward method.', DetectionWH)
        Citizen.Wait(1000)
        DropPlayer(_source, 'NAPAKA GALING MO NAMAN PALA TANGINAKA')
		return
	end
	exports.ox_inventory:AddItem(_source, 'money', amount)
end)