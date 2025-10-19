local Lettuce = 0
local LettuceTable = {}
local IsPickingUpLettuce = false

function GenerateLettuceCoords()
	while true do
		Citizen.Wait(1)
		local LettuceCoordX, LettuceCoordY
		math.randomseed(GetGameTimer())
		local modX = math.random(-10, 10)
		Citizen.Wait(100)
		math.randomseed(GetGameTimer())
		local modY = math.random(-10, 10)
		LettuceCoordX = Config.LettuceLoc.x + modX
		LettuceCoordY = Config.LettuceLoc.y + modY
		local HasInGround = CATX.GroundCheck(LettuceCoordX, LettuceCoordY)
		local CurrentPos = vector3(LettuceCoordX, LettuceCoordY, HasInGround)
		if ValidateLettuceCoord(CurrentPos) then
			return CurrentPos
		end
	end
end

function ValidateLettuceCoord(plantCoord)
	if Lettuce > 0 then
		local validate = true
		for k, v in pairs(LettuceTable) do
            local EntityCoords = vector3(GetEntityCoords(v).x, GetEntityCoords(v).y, GetEntityCoords(v).z)
            local dist = #(plantCoord - GetEntityCoords(v))
			if dist < 5 then
				validate = false
			end
		end
        local dist2 = #(plantCoord - Config.LettuceLoc)
		if dist2 > 50 then
			validate = false
		end
		return validate
	else
		return true
	end
end

function SpawnLettuce()
	while Lettuce < 30 do
		Citizen.Wait(0)
		local ObjectCoords = GenerateLettuceCoords()
		ESX.Game.SpawnLocalObject('prop_veg_crop_03_cab', ObjectCoords, function(object)
			PlaceObjectOnGroundProperly(object)
			FreezeEntityPosition(object, true)

			table.insert(LettuceTable, object)
			Lettuce = Lettuce + 1
		end)
	end
end

-- Spawn Object
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(10)
        local ped = PlayerPedId()
		local PlayerCoords = GetEntityCoords(ped)
        local dist = #(PlayerCoords - Config.LettuceLoc)
		if dist < 50 then
			SpawnLettuce()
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

        for i = 1, #LettuceTable, 1 do
            local theData = LettuceTable[i]
            local dist = #(coords - GetEntityCoords(theData))
            if dist < 2 then
                nearbyObject, nearbyID = theData, i
                break
            end
        end

        if nearbyObject and IsPedOnFoot(playerPed) then
            if not IsPickingUp then
                lib.showTextUI('[E] Pick up Lettuce', {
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
                            TriggerServerEvent('catx_grindings:AddItem', 'Lettuce', Config.LettuceReward, 'Lettuce', GlobalState.Token)
                            table.remove(LettuceTable, nearbyID)
                            Lettuce = Lettuce - 1
                            IsPickingUp = false

                            -- lib.notify({
                            --     title = 'Lettuce',
                            --     description = 'Successfully collected Lettuce!',
                            --     type = 'success',
                            --     position = 'bottom',
                            --     duration = 5000
                            -- })
                        else
                            lib.notify({
                                id = 'grindings',
                                title = 'Lettuce',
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
                            title = 'Lettuce',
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
		for k, v in pairs(LettuceTable) do
			ESX.Game.DeleteObject(v)
		end
	end
end)

