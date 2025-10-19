local Mushroom = 0
local MushroomTable = {}
local IsPickingUpMushroom = false

function GenerateMushroomCoords()
	while true do
		Citizen.Wait(1)
		local MushroomCoordX, MushroomCoordY
		math.randomseed(GetGameTimer())
		local modX = math.random(-10, 10)
		Citizen.Wait(100)
		math.randomseed(GetGameTimer())
		local modY = math.random(-10, 10)
		MushroomCoordX = Config.MushroomLoc.x + modX
		MushroomCoordY = Config.MushroomLoc.y + modY
		local HasInGround = CATX.GroundCheck(MushroomCoordX, MushroomCoordY)
		local CurrentPos = vector3(MushroomCoordX, MushroomCoordY, HasInGround)
		if ValidateMushroomCoord(CurrentPos) then
			return CurrentPos
		end
	end
end

function ValidateMushroomCoord(plantCoord)
	if Mushroom > 0 then
		local validate = true
		for k, v in pairs(MushroomTable) do
            local EntityCoords = vector3(GetEntityCoords(v).x, GetEntityCoords(v).y, GetEntityCoords(v).z)
            local dist = #(plantCoord - GetEntityCoords(v))
			if dist < 5 then
				validate = false
			end
		end
        local dist2 = #(plantCoord - Config.MushroomLoc)
		if dist2 > 50 then
			validate = false
		end
		return validate
	else
		return true
	end
end

function SpawnMushroom()
	while Mushroom < 30 do
		Citizen.Wait(0)
		local ObjectCoords = GenerateMushroomCoords()
		ESX.Game.SpawnLocalObject('prop_fib_plant_01', ObjectCoords, function(object)
			PlaceObjectOnGroundProperly(object)
			FreezeEntityPosition(object, true)

			table.insert(MushroomTable, object)
			Mushroom = Mushroom + 1
		end)
	end
end

-- Spawn Object
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(10)
        local ped = PlayerPedId()
		local PlayerCoords = GetEntityCoords(ped)
        local dist = #(PlayerCoords - Config.MushroomLoc)
		if dist < 50 then
			SpawnMushroom()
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

        for i = 1, #MushroomTable, 1 do
            local theData = MushroomTable[i]
            local dist = #(coords - GetEntityCoords(theData))
            if dist < 2 then
                nearbyObject, nearbyID = theData, i
                break
            end
        end

        if nearbyObject and IsPedOnFoot(playerPed) then
            if not IsPickingUp then
                lib.showTextUI('[E] Pick up Mushroom', {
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
                            TriggerServerEvent('catx_grindings:AddItem', 'Mushroom', Config.MushroomReward, 'Mushroom', GlobalState.Token)
                            table.remove(MushroomTable, nearbyID)
                            Mushroom = Mushroom - 1
                            IsPickingUp = false

                            -- lib.notify({
                            --     title = 'Mushroom',
                            --     description = 'Successfully collected Mushroom!',
                            --     type = 'success',
                            --     position = 'bottom',
                            --     duration = 5000
                            -- })
                        else
                            lib.notify({
                                id = 'grindings',
                                title = 'Mushroom',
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
                            title = 'Mushroom',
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

AddEventHandler('onResourceStop', function(resource)
	if resource == GetCurrentResourceName() then
		for k, v in pairs(MushroomTable) do
			ESX.Game.DeleteObject(v)
		end
	end
end)

