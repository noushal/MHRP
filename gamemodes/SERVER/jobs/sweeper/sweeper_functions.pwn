#include <YSI\y_hooks>
#define sw_DestroyObject(%1) DestroyDynamicObject(%1)
#define sw_CreateObject(%1,%2,%3,%4,%5,%6,%7) CreateDynamicObject(%1, %2, %3, %4, %5, %6, %7, -1, -1, -1)
#define sw_AttachObjectToVehicle(%1,%2,%3,%4,%5,%6,%7,%8) AttachDynamicObjectToVehicle(%1, %2, %3, %4, %5, %6, %7, %8)
#define SPRAY 18710//18671 - ???? ??????
#define LIGHT 19294

#define SPRAY_1_X 0.7
#define SPRAY_2_X -0.7
#define SPRAY_Y 1.6
#define SPRAY_Z -2.2

#define LIGHT_1_X 0.4
#define LIGHT_2_X -0.4
#define LIGHT_Y 0.45
#define LIGHT_Z 1.3

static
	spray_1[2000],
	spray_2[2000],
	light_1[2000],
	light_2[2000];


stock IsSweeperVehicle(vehicleid)
{
    for(new i = 0; i < sizeof(SweeperVehicles); i ++)
    {
        if(vehicleid == SweeperVehicles[i]) return 1;
    }
    return 0;
}

new Float:SweeperPoint[][] = 
{
    {639.8176,-1491.2795,14.3365},
    {650.0420,-1408.3289,13.1259},
    {780.5126,-1408.0054,13.0957},
    {933.1622,-1407.6581,12.9953},
    {1061.0597,-1383.4935,13.2501},
    {1073.4880,-1284.2584,13.1079},
    {1193.0846,-1294.1486,13.1071},
    {1194.1467,-1413.4940,12.9332},
    {1182.6061,-1568.6561,13.0847},
    {1022.8121,-1569.8163,13.1157},
    {849.7322,-1598.2372,13.1157},
    {751.5304,-1584.2633,13.5005},
    {640.5300,-1570.9209,15.1846},
    {616.4615,-1514.8971,14.7153}
};

hook OnGameModeInit()
{
    SweeperVehicles[0] = AddStaticVehicleEx(574, 599.8531, -1506.0258, 14.7921, 270.7113, 1, 1, 60000);
	SweeperVehicles[1] = AddStaticVehicleEx(574, 599.9737, -1509.2354, 14.7736, 265.4801, 1, 1, 60000);
	SweeperVehicles[2] = AddStaticVehicleEx(574, 599.8913, -1512.1049, 14.7723, 267.0818, 1, 1, 60000);
    for(new i = 0; i < sizeof(SweeperVehicles); i ++)
    {
        VehicleCore[SweeperVehicles[i]][vCoreFuel] = MAX_FUEL_FULL;
        SetVehicleNumberPlate(SweeperVehicles[i], "SWEEPER");
        SetValidVehicleHealth(SweeperVehicles[i], 1000.0);
    }
    CreateDynamicPickup(1239, 23, 600.2407, -1514.8455, 15.0275 + 0.15, -1, -1, -1, 10.0);
    CreateDynamic3DTextLabel(""PINK"[Sweeper Point]", -1, 600.2407, -1514.8455, 15.0275 + 1.0, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, -1, 15.0);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(DurringSweeping[playerid])
    {
        new vehicleid = GetPlayerVehicleID(playerid);
        if(IsSweeperVehicle(vehicleid))
        {
            SetVehicleToRespawn(vehicleid);
            VehicleCore[vehicleid][vCoreFuel] = MAX_FUEL_FULL;
            SetValidVehicleHealth(vehicleid, 1000.0);
		    sw_DestroyObject(spray_1[vehicleid]);
		    sw_DestroyObject(spray_2[vehicleid]);
		    sw_DestroyObject(light_1[vehicleid]);
		    sw_DestroyObject(light_2[vehicleid]);
        }
    }
    return 1;
}

hook OnPlayerExitVehicle(playerid, vehicleid)
{
    if(DurringSweeping[playerid] && IsSweeperVehicle(vehicleid))
    {
        SetVehicleToRespawn(vehicleid);
		sw_DestroyObject(spray_1[vehicleid]);
		sw_DestroyObject(spray_2[vehicleid]);
		sw_DestroyObject(light_1[vehicleid]);
		sw_DestroyObject(light_2[vehicleid]);

        VehicleCore[vehicleid][vCoreFuel] = MAX_FUEL_FULL;
        SetValidVehicleHealth(vehicleid, 1000.0);
        SendClientMessage(playerid, -1, "[i] You got out of the vehicle, you failed to complete the Street Cleaning (Sweeper) task.");
        DurringSweeping[playerid] = false;
        SweeperIndex[playerid] = 0;
        DisablePlayerCheckpoint(playerid);
    }
    return 1;
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(newstate == PLAYER_STATE_DRIVER)
    {
        new vehicleid = GetPlayerVehicleID(playerid);
        if(IsSweeperVehicle(vehicleid))
        {
            if(!DurringSweeping[playerid])
            {
                if(AccountData[playerid][pSweeperTime] > 0) return ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("You must wait %d minutes before working again!", AccountData[playerid][pSweeperTime]/60)), RemovePlayerFromVehicle(playerid);
                
                ShowPlayerDialog(playerid, DIALOG_SWEEPER_START, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Sweeper Sidejob", "Do you want to start the sweeper job?\
                \nYou must clean the streets according to the checkpoints.", "Yes", "No");
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_SWEEPER_START:
        {
            if(!response) return RemovePlayerFromVehicle(playerid);

            DurringSweeping[playerid] = true;
            SweeperIndex[playerid] = 0;
            SetPlayerCheckpoint(playerid, SweeperPoint[SweeperIndex[playerid]][0], SweeperPoint[SweeperIndex[playerid]][1], SweeperPoint[SweeperIndex[playerid]][2], 4.0);
            SwitchVehicleEngine(GetPlayerVehicleID(playerid), true);
            AccountData[playerid][pSweeperTime] = 1800;static vehicleid;
		    vehicleid = GetPlayerVehicleID(playerid);
		    spray_1[vehicleid] = sw_CreateObject(SPRAY, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
		    spray_2[vehicleid] = sw_CreateObject(SPRAY, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
		    sw_AttachObjectToVehicle(spray_1[vehicleid], vehicleid, SPRAY_1_X, SPRAY_Y, SPRAY_Z, 0.0, 0.0, 0.0);
		    sw_AttachObjectToVehicle(spray_2[vehicleid], vehicleid, SPRAY_2_X, SPRAY_Y, SPRAY_Z, 0.0, 0.0, 0.0);
            light_1[vehicleid] = sw_CreateObject(LIGHT, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
		    light_2[vehicleid] = sw_CreateObject(LIGHT, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
		    sw_AttachObjectToVehicle(light_1[vehicleid], vehicleid, LIGHT_1_X, LIGHT_Y, LIGHT_Z, 0.0, 0.0, 0.0);
		    sw_AttachObjectToVehicle(light_2[vehicleid], vehicleid, LIGHT_2_X, LIGHT_Y, LIGHT_Z, 0.0, 0.0, 0.0);
            new query[255];
            mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_SweeperDelay`=1800 WHERE `pID`=%d", AccountData[playerid][pID]);
            mysql_tquery(g_SQL, query);
        }
    }
    return 1;
}

hook OnPlayerEnterCP(playerid)
{
    if(DurringSweeping[playerid] && IsSweeperVehicle(GetPlayerVehicleID(playerid)))
    {
        if(SweeperIndex[playerid] < 13)
        {
            SweeperIndex[playerid] ++;
            SetPlayerCheckpoint(playerid, SweeperPoint[SweeperIndex[playerid]][0], SweeperPoint[SweeperIndex[playerid]][1], SweeperPoint[SweeperIndex[playerid]][2], 4.0);
            PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
            GivePlayerMoneyEx(playerid, 80); // This is a payment, so I'm keeping the value.
            ShowItemBox(playerid, "Received $80", "Money", 1212);
        }
        else 
        {
            SweeperIndex[playerid] = -1;
            DurringSweeping[playerid] = false;
            new vehicleid = GetPlayerVehicleID(playerid);
		    sw_DestroyObject(spray_1[vehicleid]);
		    sw_DestroyObject(spray_2[vehicleid]);
		    sw_DestroyObject(light_1[vehicleid]);
		    sw_DestroyObject(light_2[vehicleid]);
            SetVehicleToRespawn(vehicleid);
            VehicleCore[vehicleid][vCoreFuel] = MAX_FUEL_FULL;
            SetValidVehicleHealth(vehicleid, 1000.0);
            DisablePlayerCheckpoint(playerid);
            SendClientMessage(playerid, -1, "[i] You received "GREEN"$1040"WHITE" from the sweeper job, and you got a bonus of "GREEN"$100");
            GivePlayerMoneyEx(playerid, 100); // This is a payment, so I'm keeping the value.
            ShowItemBox(playerid, "Received $100", "Money", 1212);
        }
    }
    return 1;
}

ptask VehicleSweeperSpeed[1000](playerid) 
{
    new vehicleid = GetPlayerVehicleID(playerid);
    if(DurringSweeping[playerid] && IsSweeperVehicle(vehicleid)) 
    {
        SetVehicleSpeedCap(vehicleid, 35.0);
    }
    return 1;
}
