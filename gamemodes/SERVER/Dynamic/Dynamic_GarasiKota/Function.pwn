#include <YSI_Coding\y_hooks>

GarkotNearby(playerid)
{
    for(new i = 0; i < MAX_PUBLIC_GARAGE; i ++)
    {
        if(Iter_Contains(PublicGarage, i))
        {
            new Float:X, Float:Y, Float:Z, Float:dist;
            GetPlayerPos(playerid, X, Y, Z);

            dist = GetDistanceBetweenPoints(PublicGarage[i][pgPOS][0], PublicGarage[i][pgPOS][1], PublicGarage[i][pgPOS][2], X, Y, Z);

            if(dist <= 350.0)
            {
                return i;
            }
        }
    }
    return -1;
}

Function:LoadPublicGarage()
{
    new id = -1;
    new rows = cache_num_rows();

    if (rows)
    {
        for (new i; i < rows; i ++)
        {
            cache_get_value_name_int(i, "pgID", id);
            cache_get_value_name_int(i, "pgInterior", PublicGarage[id][pgInterior]);
            cache_get_value_name_int(i, "pgWorld", PublicGarage[id][pgWorld]);
            
            cache_get_value_name(i, "pgName", PublicGarage[id][pgName]);
            
            cache_get_value_name_float(i, "pgPosX", PublicGarage[id][pgPOS][0]);
            cache_get_value_name_float(i, "pgPosY", PublicGarage[id][pgPOS][1]);
            cache_get_value_name_float(i, "pgPosZ", PublicGarage[id][pgPOS][2]);
            
            cache_get_value_name_float(i, "pgSpawnX", PublicGarage[id][pgSpawnPOS][0]);
            cache_get_value_name_float(i, "pgSpawnY", PublicGarage[id][pgSpawnPOS][1]);
            cache_get_value_name_float(i, "pgSpawnZ", PublicGarage[id][pgSpawnPOS][2]);
            cache_get_value_name_float(i, "pgSpawnA", PublicGarage[id][pgSpawnPOS][3]);

            RefreshPublicGarage(id);
            Iter_Add(PublicGarage, id);
        }
        printf("[Dynamic Public Garage]: Total loaded Public Garages %d", rows);
    }
    return 1;
}

RefreshPublicGarage(id)
{
    if (id != -1)
    {
        if (IsValidDynamicObject(PublicGarage[id][pgObject]))
            DestroyDynamicObject(PublicGarage[id][pgObject]);
        
        if (IsValidDynamicMapIcon(PublicGarage[id][pgIcon]))
            DestroyDynamicMapIcon(PublicGarage[id][pgIcon]);
        
        if (IsValidDynamicArea(PublicGarage[id][pgArea]))
            DestroyDynamicArea(PublicGarage[id][pgArea]);
        
        PublicGarage[id][pgObject] = INVALID_STREAMER_ID;
        PublicGarage[id][pgIcon] = INVALID_STREAMER_ID;
        PublicGarage[id][pgArea] = INVALID_STREAMER_ID;

        if (PublicGarage[id][pgPOS][0] != 0.0)
        {
            PublicGarage[id][pgObject] = CreateCirclePickup(PICKUP_GREEN, PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2], PublicGarage[id][pgWorld], PublicGarage[id][pgInterior], -1); 
            PublicGarage[id][pgIcon] = CreateDynamicMapIcon(PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2], 55, -1, PublicGarage[id][pgWorld], PublicGarage[id][pgInterior], -1, 1000.0, MAPICON_LOCAL, -1, 0);
            PublicGarage[id][pgArea] = CreateDynamicSphere(PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2], 2.0, PublicGarage[id][pgInterior], PublicGarage[id][pgWorld]);
        }
    }
    return 1;
}

PublicGarage_Save(id)
{
    new shstr[596];
    format(shstr, sizeof(shstr), "UPDATE `public_garage` SET `pgName`='%s', `pgPosX`=%f, `pgPosY`=%f, `pgPosZ`=%f, \
    `pgSpawnX`=%f, `pgSpawnY`=%f, `pgSpawnZ`=%f, `pgSpawnA`=%f, `pgInterior`=%d, `pgWorld`=%d WHERE `pgID`=%d",
    PublicGarage[id][pgName], PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2],
    PublicGarage[id][pgSpawnPOS][0], PublicGarage[id][pgSpawnPOS][1], PublicGarage[id][pgSpawnPOS][2], PublicGarage[id][pgSpawnPOS][3], PublicGarage[id][pgInterior], PublicGarage[id][pgWorld], id);
    return mysql_tquery(g_SQL, shstr);
}

Function:OnPublicGarageAdded(playerid, pgid)
{
    PublicGarage_Save(pgid);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has created Public Garage ID: %d with the name %s.", GetAdminName(playerid), pgid, PublicGarage[pgid][pgName]);

    new shstr[125];
	format(shstr, sizeof(shstr), "Used CMD /addgarkot with ID: %d - %s", pgid, PublicGarage[pgid][pgName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    foreach(new i : PublicGarage)
    {
        if(areaid == PublicGarage[i][pgArea])
        {
            if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
            {
                ShowKey(playerid, "Access Public Garage", "Y");
            }
            else if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
            {
                ShowKey(playerid, "Store Vehicle", "H");
            }
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    foreach(new i : PublicGarage)
    {
        if(areaid == PublicGarage[i][pgArea])
        {
            HideShortKey(playerid);
        }
    }
    return 1;
}

TakeVehicleFromGarage(playerid)
{
	if(AccountData[playerid][pUseGarage] == 1)
	{
		AccountData[playerid][pUseGarage] = 0;
		forex(i, 32)
		{
			PlayerTextDrawHide(playerid, Garage_TD[playerid][i]);
		}
		CancelSelectTextDraw(playerid);
	}
	else
	{
		new msg2[64];
		new result = 8,
			garkot_id = 0;

		foreach(new gkid : PublicGarage)
		{
			if(IsPlayerInRangeOfPoint(playerid, 3.5, PublicGarage[gkid][pgPOS][0], PublicGarage[gkid][pgPOS][1],PublicGarage[gkid][pgPOS][2]))
			{
				AccountData[playerid][pGetPARKID] = gkid;

				AccountData[playerid][pUseGarage] = 1;

				format(msg2, sizeof(msg2), "%s", PublicGarage[gkid][pgName]);
				PlayerTextDrawSetString(playerid, Garage_TD[playerid][2], msg2);

				forex(s, 8)
				{
					PlayerTextDrawShow(playerid, Garage_TD[playerid][s]);
				}
				SelectTextDraw(playerid, COLOR_SYNTAX);

				// Show all player vehicles (stored in garage or outside)
				foreach(new i : PvtVehicles) if(PlayerVehicle[i][pVehOwnerID] == AccountData[playerid][pID])
				{
					AccountData[playerid][pGarage][garkot_id] = i;
					garkot_id++;

					//1
					PlayerTextDrawSetPreviewModel(playerid, Garage_TD[playerid][result], PlayerVehicle[i][pVehModelID]);
					PlayerTextDrawSetPreviewVehCol(playerid, Garage_TD[playerid][result], PlayerVehicle[i][pVehColor1], PlayerVehicle[i][pVehColor2]);
					PlayerTextDrawShow(playerid, Garage_TD[playerid][result]);

					//2
					result++;
					format(msg2, sizeof(msg2), "%s", GetVehicleModelName(PlayerVehicle[i][pVehModelID]));
					PlayerTextDrawSetString(playerid, Garage_TD[playerid][result], msg2);
					PlayerTextDrawShow(playerid, Garage_TD[playerid][result]);

					//3
					result++;
					format(msg2, sizeof(msg2), "%s", PlayerVehicle[i][pVehPlate]);
					PlayerTextDrawSetString(playerid, Garage_TD[playerid][result], msg2);
					PlayerTextDrawShow(playerid, Garage_TD[playerid][result]);

					//SHOW THE OUTLINE
					result++;
					PlayerTextDrawShow(playerid, Garage_TD[playerid][result]);

					result++;

					if(garkot_id >= 4)
						return 1;
				}
			}
		}
	}
	return 1;
}

FUNC:: GarageString(playerid, vehid)
{
	new str[256], garageName[64];

	// Get the garage name where vehicle is stored
	new storedGarage = PlayerVehicle[vehid][pVehParked];
	if(storedGarage >= 0 && Iter_Contains(PublicGarage, storedGarage))
	{
		format(garageName, sizeof(garageName), "%s", PublicGarage[storedGarage][pgName]);
	}
	else
	{
		format(garageName, sizeof(garageName), "Outside");
	}

	format(str, sizeof(str), "Vehicle: %s ~n~Plate: %s ~n~Fuel: %d ~n~Body:%.1f ~n~Location: %s", GetVehicleModelName(PlayerVehicle[vehid][pVehModelID]), PlayerVehicle[vehid][pVehPlate], PlayerVehicle[vehid][pVehFuel], PlayerVehicle[vehid][pVehHealth], garageName);
	PlayerTextDrawSetString(playerid, Garage_TD[playerid][30], str);

	for(new i = 24; i < 32; i++)
	{
		PlayerTextDrawShow(playerid, Garage_TD[playerid][i]);
	}
	return 1;
}

stock GetVehicles(playerid, id, Float:pos_x, Float:pos_y, Float:pos_z, Float:pos_a)
{
	PlayerVehicle[id][pVehParked] = -1;
	PlayerVehicle[id][pVehHouseGarage] = -1;
	PlayerVehicle[id][pVehHelipadGarage] = -1;
	PlayerVehicle[id][pVehFamiliesGarage] = -1;
	PlayerVehicle[id][pVehFactStored] = -1;
	PlayerVehicle[id][pVehBroken] = 0;
	PlayerVehicle[id][pVehParked] = -1;

	if(PlayerVehicle[id][pVehLocked])
		PlayerVehicle[id][pVehLocked] = false;

	PlayerVehicle[id][pVehPos][0] = pos_x;
	PlayerVehicle[id][pVehPos][1] = pos_y;
	PlayerVehicle[id][pVehPos][2] = pos_z;
	PlayerVehicle[id][pVehPos][3] = pos_a;
	
	PlayerVehicle[id][pVehWorld] = PublicGarage[AccountData[playerid][pPark]][pgWorld];
	PlayerVehicle[id][pVehInterior] = PublicGarage[AccountData[playerid][pPark]][pgInterior];

	PlayerVehicle[id][pVehFuel] = PlayerVehicle[id][pVehFuel];
	PlayerVehicle[id][pVehHealth] = PlayerVehicle[id][pVehHealth];

	OnPlayerVehicleRespawn(id);
	return 1;
}
