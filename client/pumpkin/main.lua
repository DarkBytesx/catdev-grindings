local Pumpkin = 0
local PumpkinTable = {}
local IsPickingUpPumpkin = false

function GeneratePumpkinCoords()
	while true do
		Citizen.Wait(1)
		local PumpkinCoordX, PumpkinCoordY
		math.randomseed(GetGameTimer())
		local modX = math.random(-10, 10)
		Citizen.Wait(100)
		math.randomseed(GetGameTimer())
		local modY = math.random(-10, 10)
		PumpkinCoordX = Config.PumpkinLoc.x + modX
		PumpkinCoordY = Config.PumpkinLoc.y + modY
		local HasInGround = CATX.GroundCheck(PumpkinCoordX, PumpkinCoordY)
		local CurrentPos = vector3(PumpkinCoordX, PumpkinCoordY, HasInGround)
		if ValidatePumpkinCoord(CurrentPos) then
			return CurrentPos
		end
	end
end

function ValidatePumpkinCoord(plantCoord)
	if Pumpkin > 0 then
		local validate = true
		for k, v in pairs(PumpkinTable) do
            local EntityCoords = vector3(GetEntityCoords(v).x, GetEntityCoords(v).y, GetEntityCoords(v).z)
            local dist = #(plantCoord - GetEntityCoords(v))
			if dist < 5 then
				validate = false
			end
		end
        local dist2 = #(plantCoord - Config.PumpkinLoc)
		if dist2 > 50 then
			validate = false
		end
		return validate
	else
		return true
	end
end

function SpawnPumpkin()
	while Pumpkin < 30 do
		Citizen.Wait(0)
		local ObjectCoords = GeneratePumpkinCoords()
		ESX.Game.SpawnLocalObject('prop_veg_crop_03_pump', ObjectCoords, function(object)
			PlaceObjectOnGroundProperly(object)
			FreezeEntityPosition(object, true)

			table.insert(PumpkinTable, object)
			Pumpkin = Pumpkin + 1
		end)
	end
end

-- Spawn Object
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(10)
        local ped = PlayerPedId()
		local PlayerCoords = GetEntityCoords(ped)
        local dist = #(PlayerCoords - Config.PumpkinLoc)
		if dist < 50 then
			SpawnPumpkin()
			Citizen.Wait(500)
		else
			Citizen.Wait(500)
		end
	end
end)

CreateThread(function()
    while true do
        Wait(0)

        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)
        local nearbyObject, nearbyID

        for i = 1, #PumpkinTable, 1 do
            local theData = PumpkinTable[i]
            local dist = #(coords - GetEntityCoords(theData))
            if dist < 2 then
                nearbyObject, nearbyID = theData, i
                break
            end
        end

        if nearbyObject and IsPedOnFoot(playerPed) then
            if not IsPickingUp then
                lib.showTextUI('[E] Pick up Pumpkin', {
                    position = 'left-center',
                    icon = 'hand',
                })

                if IsControlJustReleased(0, 38) and not IsPickingUp then
                    local hasItem = exports.ox_inventory:Search('count', 'shovel')

                    if hasItem and hasItem >= 1 then
                        IsPickingUp = true
						TaskStartScenarioInPlace(playerPed, 'WORLD_HUMAN_GARDENER_PLANT', 0, false)

                        local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})
                        if success then
                            DeleteObject(nearbyObject)
                            ClearPedTasks(playerPed)
                            TriggerServerEvent('catx_grindings:AddItem', 'pumpkin', Config.PumpkinReward, 'Pumpkin', GlobalState.Token)
                            table.remove(PumpkinTable, nearbyID)
                            Pumpkin = Pumpkin - 1
                            IsPickingUp = false

                            -- lib.notify({
                            --     title = 'Pumpkin',
                            --     description = 'Successfully collected Pumpkin!',
                            --     type = 'success',
                            --     position = 'bottom',
                            --     duration = 5000
                            -- })
                        else
                            lib.notify({
                                id = 'grindings',
                                title = 'Pumpkin',
                                description = 'Action failed!',
                                type = 'error',
                                position = 'bottom',
                                duration = 5000
                            })
                            ClearPedTasks(playerPed)
                            IsPickingUp = false
                        end
                    else
                        lib.notify({
                            id = 'grindings',
                            title = 'Pumpkin',
                            description = 'You must have 1 Shovel to proceed with this action!',
                            type = 'error',
                            position = 'bottom',
                            duration = 5000
                        })
                    end
                end
            end
        else
            lib.hideTextUI()
            Wait(5000)
        end
    end
end)

-- Citizen.CreateThread(function()
-- 	while true do
-- 		Citizen.Wait(0)
-- 		local playerPed = PlayerPedId()
-- 		local coords = GetEntityCoords(playerPed)
-- 		local nearbyObject, nearbyID
-- 		for i=1, #PumpkinTable, 1 do
--             local theData = PumpkinTable[i]
--             local dist = #(coords - GetEntityCoords(theData))
-- 			if dist < 2 then
-- 				nearbyObject, nearbyID = theData, i
-- 			end
-- 		end
-- 		if nearbyObject and IsPedOnFoot(playerPed) then
-- 			if not IsPickingUpPumpkin then
-- 				ESX.ShowHelpNotification("Press ~INPUT_CONTEXT~ to pick ~y~Pumpkin.~s~")
--                 if IsControlJustReleased(0, 38) and not IsPickingUpPumpkin then
--                     local hasItem = exports.ox_inventory:Search('count', 'shovel')
--                     if hasItem >= 1 then
--                         IsPickingUpPumpkin = true
--                         TaskStartScenarioInPlace(playerPed, 'WORLD_HUMAN_GARDENER_PLANT', 0, false)
--                         local success = true
--                         for i = 1, 1, 1 do
--                             local finished = exports['catx_skillbar']:taskBar(3000, math.random(3, 5))
--                             if finished <= 0 then
--                                 Notification('Pumpkin Farm', 'FAILED.', 5000, 'error')
--                                 IsPickingUpPumpkin = false								
--                                 success = false
--                                 ClearPedTasks(playerPed)
--                                 break
--                             end  	
--                         end
--                         if success then							
--                             ESX.Game.DeleteObject(nearbyObject)
--                             ClearPedTasks(playerPed)
-- 							TriggerServerEvent('catx_grindings:AddItem', 'pumpkin', Config.PumpkinReward, 'Pumpkin')
--                             table.remove(PumpkinTable, nearbyID)
--                             Pumpkin = Pumpkin - 1
--                             IsPickingUpPumpkin = false
--                         end
--                     else
--                         Notification('Pumpkin Farm', 'You must have 1 shovel to proceed with this action', 5000, 'error')
--                     end
--                 end
-- 			end
-- 		else
-- 			Citizen.Wait(500)
-- 		end
-- 	end
-- end)

AddEventHandler('onResourceStop', function(resource)
	if resource == GetCurrentResourceName() then
		for k, v in pairs(PumpkinTable) do
			ESX.Game.DeleteObject(v)
		end
	end
end)

