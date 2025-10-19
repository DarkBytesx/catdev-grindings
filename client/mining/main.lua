local isMining = false
local isWashing = false
local isProcessing = false
Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local pedCoords = GetEntityCoords(PlayerPedId())
        for i = 1, #Config.MiningData, 1 do
            local zone = Config.MiningData[i]
            local distance  = #(pedCoords - zone.pos)
            if distance <= 0.5 and not isMining then
                sleep = 1
                CATX.Draw3DText(zone.pos.x, zone.pos.y, zone.pos.z, zone.text)
                if IsControlJustReleased(0, 38) then
                    local item = zone.addItem
                    local count = zone.addCount
                    local heading = zone.heading
                    local loc = zone.pos
                    local dict = zone.dict
                    local anim = zone.anim
                    if not isMining then
                        StartMining(item, count, heading, loc, dict, anim)
                    end
                end
            elseif distance <= 5.0 and not isMining then
                sleep = 5
                DrawMarker(2, zone.pos, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.3, 0.2, 0.15, 255, 255, 255, 255, true, false, 2, true, false, false, false)
            end
        end

        for i = 1, #Config.MiningProcessingData, 1 do
            local data = Config.MiningProcessingData[i]
            local dst = #(pedCoords - data.pos)
            if dst <= 1.0 and not isWashing then
                sleep = 5
                CATX.Draw3DText(data.pos.x, data.pos.y, data.pos.z - 0.5, data.text)
                if IsControlJustReleased(0, 38) and not isWashing then
                    StartWashing()
                end
            elseif dst <= 20.0 and not isWashing then
                sleep = 5
                DrawMarker(2, data.pos, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.15, 255, 0, 0, 255, true, false, 2, true, false, false, false)
            end
        end

        for i = 1, #Config.ProcessingWashedRocksData, 1 do
            local data = Config.ProcessingWashedRocksData[i]
            local dst = #(pedCoords - data.pos)
            if dst <= 1.0 and not isProcessing then
                sleep = 5
                CATX.Draw3DText(data.pos.x, data.pos.y, data.pos.z, data.text)
                if IsControlJustReleased(0, 38) and not isProcessing then
                    StartProcessing(data.pos, data.heading, data.scenario, data.removeItem, data.removeCount)
                end
            elseif dst <= 20.0 and not isProcessing then
                sleep = 5
                DrawMarker(2, data.pos, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.15, 255, 0, 0, 255, true, false, 2, true, false, false, false)
            end
        end
        Citizen.Wait(sleep)
    end
end)

function StartProcessing(pos, heading, scenario, removeItem, removeCount)
    local hasItem = exports.ox_inventory:Search('count', 'washed_rocks')

    if hasItem and hasItem >= Config.RemoveProcessingCount then
        local ped = PlayerPedId()

        SetEntityCoords(ped, pos.x, pos.y, pos.z - 1.0)
        SetEntityHeading(ped, heading)
        TaskStartScenarioInPlace(ped, scenario, 0, true)

        FreezeEntityPosition(ped, true)
        isProcessing = true
        LocalPlayer.state.invBusy = true
        LocalPlayer.state.DisableHandsUp = true
        LocalPlayer.state.DisablePointFinger = true
        LocalPlayer.state.isEmoteDisable = true

        if lib.progressBar({
            duration = 5000,
            label = 'Processing Washed Rocks',
            useWhileDead = false,
            canCancel = true,
            disable = {
                combat = true,
                move = true,
                car = true,
            },
        }) then
            TriggerServerEvent('catx_grindings:GiveProcessedItem', 'washed_rocks_processing')
            -- lib.notify({
            --     title = 'Processing',
            --     description = 'You successfully processed the washed rocks!',
            --     type = 'success',
            --     position = 'bottom',
            -- })
        else
            lib.notify({
                title = 'Processing',
                description = 'You canceled processing.',
                type = 'error',
                position = 'bottom',
            })
        end

        FreezeEntityPosition(ped, false)
        ClearPedTasks(ped)
        isProcessing = false
        LocalPlayer.state.invBusy = false
        LocalPlayer.state.DisableHandsUp = false
        LocalPlayer.state.DisablePointFinger = false
        LocalPlayer.state.isEmoteDisable = false

    else
        lib.notify({
            id = 'grindings',
            title = 'Processing',
            description = 'You need at least ' .. Config.RemoveProcessingCount .. ' washed rocks to proceed!',
            type = 'error',
            position = 'bottom',
        })
    end
end


function StartWashing()
    local menu = {}
    for i = 1, #Config.ProcessData, 1 do
        local data = Config.ProcessData[i]
        table.insert(menu, {
            title = data.label,
            description = data.requiremnts,
            event = 'catx_grindings:Mining:StartWashing',
            args = {
                requiremnts = data.requiremnts,
                scenario = data.scenario   
            }
        })
    end
    lib.registerContext({
        id = 'mining_processing',
        title = 'Wash Rocks',
        options = menu
    })
    lib.showContext('mining_processing')
end

AddEventHandler('catx_grindings:Mining:StartWashing', function(data)
    local hasItem = exports.ox_inventory:Search('count', 'rocks')

    -- Check if the player has enough rocks
    if hasItem and hasItem >= Config.RemoveRocks then
        local ped = PlayerPedId()

        -- Start washing animation
        TaskStartScenarioInPlace(ped, data.scenario, 0, true)

        -- Update player states and freeze their position
        isWashing = true
        FreezeEntityPosition(ped, true)
        LocalPlayer.state.invBusy = true
        LocalPlayer.state.DisableHandsUp = true
        LocalPlayer.state.DisablePointFinger = true
        LocalPlayer.state.isEmoteDisable = true

        -- Progress bar (15 seconds for washing)
        if lib.progressBar({
            duration = 5000,
            label = 'Washing Rocks',
            useWhileDead = false,
            canCancel = true,
            disable = {
                combat = true,
                move = true,
                car = true,
            }
        }) then
            -- Success: Remove rocks and give processed item
            TriggerServerEvent('catx_grindings:GiveProcessedItem', 'washed_rocks')
            -- lib.notify({
            --     title = 'Mining',
            --     description = 'You successfully washed your rocks!',
            --     type = 'success',
            --     position = 'bottom',
            -- })
        else
            lib.notify({
                title = 'Mining',
                description = 'You canceled washing your rocks.',
                type = 'error',
                position = 'bottom',
            })
        end

        ClearPedTasks(ped)
        FreezeEntityPosition(ped, false)
        isWashing = false
        LocalPlayer.state.invBusy = false
        LocalPlayer.state.DisableHandsUp = false
        LocalPlayer.state.DisablePointFinger = false
        LocalPlayer.state.isEmoteDisable = false

    else
        -- Not enough rocks notification
        lib.notify({
            id = 'grindings',
            title = 'Mining',
            description = 'You need at least ' .. Config.RemoveRocks .. ' rocks to proceed!',
            type = 'error',
            position = 'bottom',
        })
    end
end)


function StartMining(item, count, heading, loc, dict, anim)
    local ped = PlayerPedId()
    local playerCoords = GetEntityCoords(ped)
    local hasItem = exports.ox_inventory:Search('count', 'pickaxe')

    if hasItem and hasItem >= 1 then
        -- Freeze player and set states
        FreezeEntityPosition(ped, true)
        LocalPlayer.state.invBusy = true
        LocalPlayer.state.DisableHandsUp = true
        LocalPlayer.state.DisablePointFinger = true
        LocalPlayer.state.isEmoteDisable = true

        isMining = true

        -- Load animation dictionary
        if not HasAnimDictLoaded(dict) then
            RequestAnimDict(dict)
            while not HasAnimDictLoaded(dict) do
                Citizen.Wait(0)
            end
        end

        -- Set player position and heading
        SetEntityCoords(ped, loc.x, loc.y, loc.z - 1.0)
        SetEntityHeading(ped, heading)
        Citizen.Wait(500)

        -- Create and attach pickaxe prop
        local model = GetHashKey("prop_tool_pickaxe")
        if not HasModelLoaded(model) then
            RequestModel(model)
            while not HasModelLoaded(model) do
                Citizen.Wait(0)
            end
        end
        local axe = CreateObject(model, playerCoords.x, playerCoords.y, playerCoords.z, true, false, false)
        AttachEntityToEntity(
            axe,
            ped,
            GetPedBoneIndex(ped, 57005), -- Attach to the right hand
            0.09, 0.03, -0.02, -- Offset
            -78.0, 13.0, 28.0, -- Rotation
            false, true, true, true, 0, true
        )

        TaskPlayAnim(ped, dict, anim, 3.0, 1.0, -1, 1, 0, false, false, false)

        local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})

        if success then
            TriggerServerEvent('catx_grindings:AddItem', item, count, 'Rocks', GlobalState.Token)
            -- lib.notify({
            --     title = 'Mining',
            --     description = 'You successfully mined!',
            --     type = 'success',
            --     position = 'bottom'
            -- })
        else
            lib.notify({
                title = 'Mining',
                description = 'You failed to mine!',
                type = 'error',
                position = 'bottom'
            })
        end

        ClearPedTasks(ped)
        DeleteObject(axe)
        SetModelAsNoLongerNeeded(model)

        isMining = false
        FreezeEntityPosition(ped, false)
        LocalPlayer.state.invBusy = false
        LocalPlayer.state.DisableHandsUp = false
        LocalPlayer.state.DisablePointFinger = false
        LocalPlayer.state.isEmoteDisable = false
    else
        lib.notify({
            id = 'grindings',
            title = 'Mining',
            description = 'You don\'t have a pickaxe!',
            type = 'error',
            position = 'bottom'
        })
    end
end


