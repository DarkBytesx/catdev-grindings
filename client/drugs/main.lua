local isCollecting = false
local isProcessing = false
local isDamaged = false

CreateThread(function()
    while true do
        local sleep = 500
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        for i = 1, #Config.WeedLoc, 1 do
            local data = Config.WeedLoc[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                    StartWeedHarvest(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 30, 150, 30, 222, false, false, false, true, false, false, false)
            end
        end

        for i = 1, #Config.WeedProcessing, 1 do
            local data = Config.WeedProcessing[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                   StartWeedProcessing(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 30, 150, 30, 222, false, false, false, true, false, false, false)
            end
        end
        for i = 1, #Config.WeedPackaging, 1 do
            local data = Config.WeedPackaging[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                StartWeedPackaging(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end

        for i = 1, #Config.WeedRolling, 1 do
            local data = Config.WeedRolling[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                   StartWeedRolling(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 0, 0, 222, false, false, false, true, false, false, false)
            end
        end
        
        for i = 1, #Config.CocaineProcessing, 1 do
            local data = Config.CocaineProcessing[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                   StartCocaineProcessing(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end
        for i = 1, #Config.CocainePackaging, 1 do
            local data = Config.CocainePackaging[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                   StartCocainePackaging(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end
        for i = 1, #Config.CocaineRolling, 1 do
            local data = Config.CocaineRolling[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                   StartCocaineRolling(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end
        for i = 1, #Config.MethCollectZone, 1 do
            local data = Config.MethCollectZone[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                    StartCollectingMeth(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end

        for i = 1, #Config.MethProcessing, 1 do
            local data = Config.MethProcessing[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                    StartMethProcessing(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end

        for i = 1, #Config.MethPackaging, 1 do
            local data = Config.MethPackaging[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                    StartMethPackaging(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end
        for i = 1, #Config.MethRolling, 1 do
            local data = Config.MethRolling[i]
            local dist = #(coords - data.pos)
            if dist <= 0.5 then
                sleep = 5
                ESX.DrawText3D(data.pos.x, data.pos.y, data.pos.z, data.label)
                if IsControlJustReleased(0, 38) then
                    StartMethRolling(data.pos, data.heading)
                end
            elseif dist <= 10 then
                sleep = 5
                DrawMarker(2, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 222, false, false, false, true, false, false, false)
            end
        end
        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
		if isProcessing or isCollecting then
			if GetPedDrawableVariation(PlayerPedId(), 1) ~= Config.Mask and isDamaged then
				if not isDead then
					if isCollecting then
						ApplyDamageToPed(PlayerPedId(), 3, false)
						-- print('[Chemical Effect]: Applying Damage, Collecting, No Mask | Damage: 3')
					elseif isProcessing then
						ApplyDamageToPed(PlayerPedId(), 5, false)
						-- print('[Chemical Effect]: Applying Damage, Processing, No Mask | Damage: 5')
					end
				end
			end
		end
        Wait(1000)
    end
end)

-- function StartWeedHarvest(pos, heading)
--     local ped = PlayerPedId()
--     SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
--     SetEntityHeading(ped, heading)
--     lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
--     TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)
--     LocalPlayer.state.invBusy = true
--     LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)
--     Wait(1000)
--     local success = true
--     local count = 5
--     for i = 1, count, 1 do
--         local finished = exports['catdev-skillbar']:taskBar(2000, 1)
--         if finished <= 0 then
--             Notification('WEED FARM', 'Failed.', 5000, 'error')
--             LocalPlayer.state.invBusy = false
--             LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, isablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)

--             ClearPedTasks(ped)
--             success = false
--             -- TriggerEvent('esx_status:add', 'stress', 5000)
--             TriggerServerEvent('hud:server:GainStress', 1)
--             break
--         end  	
--     end 
--     if success then
--         ClearPedTasks(ped)
--         LocalPlayer.state.invBusy = false
--         LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, isablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)

--         TriggerServerEvent('catx_grindings:bigayItem', 'weed', math.random(1,5), 'Weed Gram', GlobalState.Token)
--     end    
-- end

function StartWeedProcessing(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'weed')
    if hasWeedItem < 5 then
        lib.notify({
            id = 'grindings',
            title = 'WEED PROCESSING',
            description = 'You need 5x Weed Gram to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    local animDict = 'anim@amb@business@coc@coc_unpack_cut@'
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do
        Wait(10)
    end

    TaskPlayAnim(ped, animDict, 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})
    
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasksImmediately(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'weed_process')
    else
        lib.notify({
            id = 'grindings',
            title = 'WEED PROCESSING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end

-- function StartWeedPackaing(pos, heading)
--     local hasWeedItem = exports.ox_inventory:Search('count', 'weed_processed')
--     local hasPlasticBag = exports.ox_inventory:Search('count', 'plastic_bags')
--     if hasWeedItem >= 5 and hasPlasticBag >= 5 then
--         local ped = PlayerPedId()
--         SetEntityCoords(ped, pos.x, pos.y, pos.z)
--         SetEntityHeading(ped, heading)
--         lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
--         TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)
--         LocalPlayer.state.invBusy = true
--         LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

--         Wait(1000)
--         local success = true
--         local count = 6
--         for i = 1, count, 1 do
--             local finished = exports['catdev-skillbar']:taskBar(2000, 1)
--             if finished <= 0 then
--                 Notification('WEED PROCESSING', 'Failed.', 5000, 'error')
--                 LocalPlayer.state.invBusy = false
--                 LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, isablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
 
--                 ClearPedTasks(ped)
--                 success = false
--                 -- TriggerEvent('esx_status:add', 'stress', 5000)
--                 TriggerServerEvent('hud:server:GainStress', 1)
--                 break
--             end  	
--         end 
--         if success then
--             ClearPedTasks(ped)
--             LocalPlayer.state.invBusy = false
--             LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, isablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
 
--             TriggerServerEvent('catx_grindings:GiveProcessedItem', 'weed_packaging', GlobalState.Token)
--         end    
--     else
--         Notification('WEED PROCESSING', 'You need 5x Processed Weed and 5x Plastic Bags to proceed with this action', 5000, 'error')
--     end
-- end

function StartWeedPackaging(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'weed_processed')
    local hasPlasticBag = exports.ox_inventory:Search('count', 'plastic_bags')

    if hasWeedItem < 5 or hasPlasticBag < 5 then
        lib.notify({
            id = 'grindings',
            title = 'WEED PACKAGING',
            description = 'You need 5x Processed Weed and 5x Plastic Bags to proceed with this action',
            type = 'error',
            duration = 5000
        })
        print("^1[DEBUG] Not enough materials. Weed Processed: "..hasWeedItem..", Plastic Bags: "..hasPlasticBag)
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z)
    SetEntityHeading(ped, heading)

    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'weed_packaging')
    else
        lib.notify({
            id = 'grindings',
            title = 'WEED PACKAGING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end


function StartWeedRolling(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'weed_package')
    local hasRollingPaper = exports.ox_inventory:Search('count', 'rolling_paper')

    if hasWeedItem < 5 or hasRollingPaper < 5 then
        lib.notify({
            id = 'grindings',
            title = 'WEED ROLLING',
            description = 'You need 5x Packaged Weed and 5x Rolling Paper to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'weed_rolling')
    else
        lib.notify({
            id = 'grindings',
            title = 'WEED ROLLING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end



function StartCocaineProcessing(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'coca_leaf')

    if hasWeedItem < 5 then
        lib.notify({
            id = 'grindings',
            title = 'COCAINE PROCESSING',
            description = 'You need 5x Coca Leaf to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    -- Load Animation
    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut_left@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut_left@', 'coke_cut_v5_coccutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    -- Disable Player Actions
    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    -- Skill Check (Using ox_lib)
    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    -- Cleanup
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'cocaine_processing')
    else
        lib.notify({
            id = 'grindings',
            title = 'COCAINE PROCESSING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end


function StartCocainePackaging(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'coca_processed')
    local hasPlasticBag = exports.ox_inventory:Search('count', 'plastic_bags')

    if hasWeedItem < 5 or hasPlasticBag < 5 then
        lib.notify({
            id = 'grindings',
            title = 'COCAINE PACKAGING',
            description = 'You need 5x Processed Cocaine and 5x Plastic Bags to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut_left@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut_left@', 'coke_cut_v5_coccutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'cocaine_packaged')
    else
        lib.notify({
            id = 'grindings',
            title = 'COCAINE PACKAGING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end

function StartCocaineRolling(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'cocaine_packaged')
    local hasRollingPaper = exports.ox_inventory:Search('count', 'rolling_paper')

    if hasWeedItem < 5 or hasRollingPaper < 5 then
        lib.notify({
            id = 'grindings',
            title = 'COCAINE ROLLING',
            description = 'You need 5x Cocaine Packaged and 5x Rolling Paper to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    -- Load Animation
    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    -- Disable Player Actions
    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    -- Skill Check (Using ox_lib)
    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    -- Cleanup
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'cocaine_rolled', GlobalState.Token)
    else
        lib.notify({
            id = 'grindings',
            title = 'COCAINE ROLLING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end


function StartCollectingMeth(pos, heading)
    local ped = PlayerPedId()
    isDamaged = true
    isCollecting = true
    
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)
    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 1.0, 1.0, -1, 49, 0, 0, 0, 0)
    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)
    
    Wait(1000)
    local success = lib.skillCheck({'easy', 'easy'}, {'e'})
    if not success then
        isDamaged = false
        isCollecting = false
        ClearPedTasks(ped)
        LocalPlayer.state.invBusy = false
        LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
        
        lib.notify({title = 'Meth', description = 'Collect Failed.', type = 'error', duration = 5000})
        return
    end
    
    isDamaged = false
    isCollecting = false
    ClearPedTasks(ped)
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    
    TriggerServerEvent('catx_grindings:AddItem', 'meth', Config.MethReward, 'Meth', GlobalState.Token)
end


function StartMethProcessing(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'meth')

    if hasWeedItem < 5 then
        lib.notify({
            id = 'grindings',
            title = 'METH PROCESSING',
            description = 'You need 5x Meth to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    -- Load Animation
    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut_left@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut_left@', 'coke_cut_v5_coccutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    -- Disable Player Actions
    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    isProcessing = true
    isDamaged = true
    Wait(1000)

    -- Skill Check (Using ox_lib)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})
    
    -- Cleanup after Skill Check
    if not success then
        lib.notify({
            id = 'grindings',
            title = 'METH PROCESSING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        LocalPlayer.state.invBusy = false
        LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
        ClearPedTasks(ped)

        isProcessing = false
        isDamaged = false
        -- TriggerServerEvent('hud:server:GainStress', 1)
        return
    end

    -- Successful Processing
    ClearPedTasks(ped)
    isProcessing = false
    isDamaged = false
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)

    TriggerServerEvent('catx_grindings:GiveProcessedItem', 'processed_meth', GlobalState.Token)
end

function StartMethPackaging(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'processed_meth')
    local hasPlasticBag = exports.ox_inventory:Search('count', 'plastic_bags')

    if hasWeedItem < 5 or hasPlasticBag < 5 then
        lib.notify({
            id = 'grindings',
            title = 'METH PACKAGING',
            description = 'You need 5x Processed Meth and 5x Plastic Bags to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    -- Load Animation
    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut_left@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut_left@', 'coke_cut_v5_coccutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    -- Disable Player Actions
    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    Wait(1000)

    -- Skill Check (Using ox_lib)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    -- Cleanup
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'meth_packaged', GlobalState.Token)
    else
        lib.notify({
            id = 'grindings',
            title = 'METH PACKAGING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end

function StartMethRolling(pos, heading)
    local hasWeedItem = exports.ox_inventory:Search('count', 'meth_packaged')
    local hasRollingPaper = exports.ox_inventory:Search('count', 'rolling_paper')

    if hasWeedItem < 5 or hasRollingPaper < 5 then
        lib.notify({
            id = 'grindings',
            title = 'METH ROLLING',
            description = 'You need 5x Meth Packaged and 5x Rolling Paper to proceed with this action',
            type = 'error',
            duration = 5000
        })
        return
    end

    local ped = PlayerPedId()
    SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
    SetEntityHeading(ped, heading)

    -- Load Animation
    lib.requestAnimDict('anim@amb@business@coc@coc_unpack_cut@', 100)
    TaskPlayAnim(ped, 'anim@amb@business@coc@coc_unpack_cut@', 'fullcut_cycle_v6_cokecutter', 8.0, -8, -1, 49, 0, 0, 0, 0)

    -- Disable Player Actions
    LocalPlayer.state.invBusy = true
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = true, DisablePointFinger = true, DisableEmoteMenu = true, DisableCrossArms = true}, true)

    Wait(1000)

    -- Skill Check (Using ox_lib)
    local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

    -- Cleanup
    LocalPlayer.state.invBusy = false
    LocalPlayer.state:set('DisableFunctions', {DisableHandsUp = false, DisablePointFinger = false, DisableEmoteMenu = false, DisableCrossArms = false}, false)
    ClearPedTasks(ped)

    if success then
        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'rolled_meth', GlobalState.Token)
    else
        lib.notify({
            id = 'grindings',
            title = 'METH ROLLING',
            description = 'Failed.',
            type = 'error',
            duration = 5000
        })
        TriggerServerEvent('hud:server:GainStress', 1)
    end
end

-- RegisterNetEvent('col_drugs:onMeth')
-- AddEventHandler('col_drugs:onMeth', function()
--     local playerPed = PlayerPedId()
--     local ped = PlayerId()
--     RequestAnimSet("MOVE_M@QUICK") 
--     while not HasAnimSetLoaded("MOVE_M@QUICK") do
--       Wait(0)
--     end
--     --exports['baguvix']:Bypass("fastrun", true)
--     Wait(150)
--     ClearPedTasksImmediately(playerPed)
--     --SetTimecycleModifier("spectator5")
--     SetPedMotionBlur(playerPed, true)
--     SetPedMovementClipset(playerPed, "MOVE_M@QUICK", true)
--     SetPedIsDrunk(playerPed, true)
-- 	SetPedMoveRateOverride(ped,10.0)
--     SetRunSprintMultiplierForPlayer(ped,1.49)
--     --AnimpostfxPlay("DrugsMichaelAliensFight", 10000001, true)
--     ShakeGameplayCam("DRUNK_SHAKE", 3.0)
--     Wait(12000)
--     SetPedMoveRateOverride(ped,1.0)
--     SetRunSprintMultiplierForPlayer(ped,1.0)
--     SetPedIsDrunk(playerPed, false)		
--     SetPedMotionBlur(playerPed, false)
--     ResetPedMovementClipset(playerPed)
--     --AnimpostfxStopAll()
--     ShakeGameplayCam("DRUNK_SHAKE", 0.0)
--     SetTimecycleModifierStrength(0.0)
--     --exports['baguvix']:Bypass("fastrun", false)
-- end)

-- RegisterNetEvent('col_drugs:onEnergy')
-- AddEventHandler('col_drugs:onEnergy', function()
--     local playerPed = PlayerPedId()
--     local ped = PlayerId()
--     RequestAnimSet("MOVE_M@QUICK") 
--     while not HasAnimSetLoaded("MOVE_M@QUICK") do
--       Wait(0)
--     end
--     --exports['baguvix']:Bypass("fastrun", true)
--     Wait(150)
--     ClearPedTasksImmediately(playerPed)
--     --SetTimecycleModifier("spectator5")
--     SetPedMovementClipset(playerPed, "MOVE_M@QUICK", true)
-- 	SetPedMoveRateOverride(ped,10.0)
--     SetRunSprintMultiplierForPlayer(ped,1.49)
--     Wait(12000)
--     SetPedMoveRateOverride(ped,1.0)
--     SetRunSprintMultiplierForPlayer(ped,1.0)
--     ResetPedMovementClipset(playerPed)
--    -- AnimpostfxStopAll()
--     --SetTimecycleModifierStrength(0.0)
--     --exports['baguvix']:Bypass("fastrun", false)
-- end)

-- RegisterNetEvent('col_drugs:onWeed')
-- AddEventHandler('col_drugs:onWeed', function()
--     local playerPed = PlayerPedId()
--     local ped = PlayerId()
--     RequestAnimSet("MOVE_M@DRUNK@VERYDRUNK") 
--     while not HasAnimSetLoaded("MOVE_M@DRUNK@VERYDRUNK") do
--       Wait(0)
--     end    
--     ClearPedTasksImmediately(playerPed)
--     --SetTimecycleModifier("spectator6")
--     SetPedMotionBlur(playerPed, true)
--     SetPedMovementClipset(playerPed, "MOVE_M@DRUNK@VERYDRUNK", true)
--     SetPedIsDrunk(playerPed, true)
--     --AnimpostfxPlay("ChopVision", 10000001, true)
--     ShakeGameplayCam("DRUNK_SHAKE", 1.0)
--     --exports['baguvix']:Bypass("armor")
--     AddArmourToPed(playerPed, 50)
--     Wait(10000)
--     SetPedMoveRateOverride(ped,1.0)
--     SetRunSprintMultiplierForPlayer(ped,1.0)
--     SetPedIsDrunk(playerPed, false)		
--     SetPedMotionBlur(playerPed, false)
--     ResetPedMovementClipset(playerPed)
--     --AnimpostfxStopAll()
--     ShakeGameplayCam("DRUNK_SHAKE", 0.0)
--     --SetTimecycleModifierStrength(0.0)
-- end)

-- RegisterNetEvent('col_drugs:onCoke')
-- AddEventHandler('col_drugs:onCoke', function()
--     local playerPed = PlayerPedId()
--     local ped = PlayerId()
--     local maxHealth = GetEntityMaxHealth(playerPed)
--     local health = GetEntityHealth(playerPed)
--     local newHealth = math.min(maxHealth, math.floor(health + maxHealth / 2))
--     RequestAnimSet("move_m@drunk@slightlydrunk") 
--     while not HasAnimSetLoaded("move_m@drunk@slightlydrunk") do
--       Wait(0)
--     end    
--     ClearPedTasksImmediately(playerPed)
--     SetPedMotionBlur(playerPed, true)
--     SetPedMovementClipset(playerPed, "move_m@drunk@slightlydrunk", true)
--     SetPedIsDrunk(playerPed, true)
--     --SetTimecycleModifier("spectator5")
--     --AnimpostfxPlay("SuccessMichael", 10000001, true)
--     ShakeGameplayCam("DRUNK_SHAKE", 1.5)
--     SetEntityHealth(playerPed, newHealth)
--     Wait(10000)
--     SetPedMoveRateOverride(ped,1.0)
--     SetRunSprintMultiplierForPlayer(ped,1.0)
--     SetPedIsDrunk(playerPed, false)		
--     SetPedMotionBlur(playerPed, false)
--     ResetPedMovementClipset(playerPed)
--    -- AnimpostfxStopAll()
--     ShakeGameplayCam("DRUNK_SHAKE", 0.0)
--     --SetTimecycleModifierStrength(0.0)
-- end)

-- RegisterNetEvent('col_drugs:onOxy')
-- AddEventHandler('col_drugs:onOxy', function()
--     local playerPed = PlayerPedId()
--     local ped = PlayerId()
--     local maxHealth = GetEntityMaxHealth(playerPed)
--     local health = GetEntityHealth(playerPed)
--     local newHealth = math.min(maxHealth, math.floor(health + maxHealth / 2))
--     RequestAnimSet("move_m@buzzed") 
--     while not HasAnimSetLoaded("move_m@buzzed") do
--       Wait(0)
--     end    
--     ClearPedTasksImmediately(playerPed)
--     SetPedMotionBlur(playerPed, true)
--     SetPedMovementClipset(playerPed, "move_m@buzzed", true)
--     SetPedIsDrunk(playerPed, true)
--     SetTimecycleModifier("spectator5")
--     AnimpostfxPlay("Rampage", 10000001, true)
--     ShakeGameplayCam("DRUNK_SHAKE", 1.5)
--     SetEntityHealth(playerPed, newHealth)
--     Wait(10000)
--     SetPedMoveRateOverride(ped,1.0)
--     SetRunSprintMultiplierForPlayer(ped,1.0)
--     SetPedIsDrunk(playerPed, false)		
--     SetPedMotionBlur(playerPed, false)
--     ResetPedMovementClipset(playerPed)
--     AnimpostfxStopAll()
--     ShakeGameplayCam("DRUNK_SHAKE", 0.0)
--     SetTimecycleModifierStrength(0.0)
-- end)