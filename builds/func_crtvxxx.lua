function CreateTeamAroundPoint(Name, Belong, CreatePos, CreateRot, Radius, Normal, ListOfVehicle, WalkPos, IsWares, Skin)
	if not CreateRot then CreateRot = Quaternion(0,0,0,1) end
	if 10>Radius then Radius = 10 end
	local Skoka = getn(ListOfVehicle)

	local teamID = CreateNewObject{
			prototypeName = "team",
			objName = Name,
			belong = Belong
		}
	local team=GetEntityByID(teamID)
	if team then
--	    println("team created")
		local i=1
		local id=0

		local Angle = 360 / Skoka
		local RotateFix = 0

		LOG("Center pos: x: "..CreatePos.x..", y: "..CreatePos.y..", z: "..CreatePos.z)

		while ListOfVehicle[i] do
			local id = CreateNewObject{
					prototypeName = ListOfVehicle[i],
					objName = Name.."_vehicle_"..i-1,
					belong = Belong
				}
			local vehicle = GetEntityByID(id)
			if vehicle then
				if not Skin then
					vehicle:SetRandomSkin()
				end
				if IsWares==1 then
					local mapNum = 0
					local mapName = GET_GLOBAL_OBJECT( "CurrentLevel" ):GetLevelName()
					if mapName == "r1m1" then mapNum = 0 end
					if mapName == "r1m2" then mapNum = 1 end
					if mapName == "r1m3" then mapNum = 1 end
					if mapName == "r1m4" then mapNum = 2 end
					if mapName == "r2m1" then mapNum = 3 end
					if mapName == "r2m2" then mapNum = 4 end
					if mapName == "r3m1" then mapNum = 5 end
					if mapName == "r3m2" then mapNum = 6 end
					if mapName == "r4m1" then mapNum = 7 end
					if mapName == "r4m2" then mapNum = 8 end
	
					if mapName == "0r5m1" then mapNum = 0 end
					if mapName == "0r5m2" then mapNum = 1 end
					if mapName == "0r5m3" then mapNum = 3 end

					local RandWarez = {"potato","firewood","scrap_metal","oil","fuel","machinery","bottle","tobacco","book","electronics"}
					local r = random(2) + mapNum

					vehicle:AddItemsToRepository(RandWarez[r], 1)
				end

				-- function gen(pos, n, radius)
				-- 	local angle = 360 / n
				-- 	local x = {}
				-- 	local z = {}
				-- 	local y = {}
				-- 	for i=0, n-1 do
				-- 		z[i] = pos[3]+radius*math.cos(math.pi/180*(90+angle*i))
				-- 		x[i] = pos[1]+radius*math.sin(math.pi/180*(90+angle*i))
				-- 		y[i] = pos[2]
				
				-- 		print("x: "..x[i]..", y: "..y[i]..", z: "..z[i])
				-- 	end
				-- end
				
				-- gen({1, 1, 1}, 3, 1)

				LOG("STAAAAAART")

				LOG(CreateRot)

				local z = CreatePos.z + Radius * math.cos(math.pi / 180 * (90 + Angle * i))
				local x = CreatePos.x + Radius * math.sin(math.pi / 180 * (90 + Angle * i))
				local y = CreatePos.y

				LOG("x: "..x..", y: "..y..", z: "..z)

				LOG("Cur angle: "..Angle)

				RotateFix = CreateRot:RotY(RAD(60 + Angle * i))
				CreateRot = CreateRot * RotateFix

				LOG("RotateFix: "..RotateFix)

				CreatePos.x = x
				CreatePos.z = z

				LOG(CreateRot)
				LOG(CreatePos)
				
				vehicle:SetRotation(CreateRot)
				vehicle:SetGamePositionOnGround(CreatePos)

				LOG("STOOOOOP")
			end

			i=i+1
		end
	else
		println("Error: Can't create team !!!")
		-- team:Remove()
		return 0
	end
		if WalkPos then
			team:SetDestination(WalkPos)
		end
	return team
end