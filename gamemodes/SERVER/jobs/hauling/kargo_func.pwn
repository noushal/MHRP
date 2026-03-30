#include <YSI\y_hooks>

enum KARGOSTUFF {
    STREAMER_TAG_AREA:KargoStartArea,
    STREAMER_TAG_MAP_ICON:KargoIcon,
    STREAMER_TAG_OBJECT:PertaminaObject,
    Text3D:kargoLabel,

    KargoTrailer,
    KargoFailTimer,
    
    bool:TrailerKargoAttached,
    bool: KargoStarted
};
new PlayerKargoVars[MAX_PLAYERS][KARGOSTUFF];

new KargoIndex[MAX_PLAYERS] = {-1, ...};
new TimerKargo[MAX_PLAYERS] = {-1, ...};

stock LoadVarsKargo(playerid)
{
    UnloadVarsKargo(playerid);

    PlayerKargoVars[playerid][KargoStartArea] = CreateDynamicSphere(-1677.9747, 33.3353, 3.5547, 2.0, 0, 0, playerid);
    PlayerKargoVars[playerid][kargoLabel] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Start Hauling", -1, -1677.9747, 33.3353, 3.5547 + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid);
    PlayerKargoVars[playerid][KargoIcon] = CreateDynamicMapIcon(-1677.9747, 33.3353, 3.5547, 51, -1, -1, -1, playerid, 9999.0, MAPICON_GLOBAL, -1, 1);
}

stock UnloadVarsKargo(playerid)
{
    if(IsValidDynamic3DTextLabel(PlayerKargoVars[playerid][kargoLabel]))
        DestroyDynamic3DTextLabel(PlayerKargoVars[playerid][kargoLabel]);
    PlayerKargoVars[playerid][kargoLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

    if(IsValidDynamicArea(PlayerKargoVars[playerid][KargoStartArea]))
        DestroyDynamicArea(PlayerKargoVars[playerid][KargoStartArea]);
    PlayerKargoVars[playerid][KargoStartArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

    if(IsValidDynamicMapIcon(PlayerKargoVars[playerid][KargoIcon]))
        DestroyDynamicMapIcon(PlayerKargoVars[playerid][KargoIcon]);
    PlayerKargoVars[playerid][KargoIcon] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
}

hook OnPlayerConnect(playerid)
{
    KargoIndex[playerid] = -1;
    TimerKargo[playerid] = -1;
    return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pJob] == JOB_KARGO)
        {
            if(IsPlayerInDynamicArea(playerid, PlayerKargoVars[playerid][KargoStartArea]))
            {
                if(PlayerKargoVars[playerid][KargoStarted]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are on a cargo delivery, please deliver it immediately!");

                Dialog_Show(playerid, DialogKargoRute, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Cargo", ""WHITE"Pertamina\n"VERONA_ARWIN"Goods", "Select", "Cancel");
            }
        }
    }
    return 1;
}

// -------------------------- DIALOG
Dialog:DialogKargoRute(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    if(AccountData[playerid][pJob] != JOB_KARGO) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a cargo hauler!");
    switch(listitem)
    {
        case 0:// 
        {
            new rands = RandomEx(1, 20);
            switch(rands)
            {
                case 1..9:
                {
                    PlayerKargoVars[playerid][KargoTrailer] = CreateVehicle(584, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, 60000, 0);
                    CreateJobVehicle(playerid, 515, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, true, false);

                    PlayerKargoVars[playerid][PertaminaObject] = CreateDynamicObject(19482,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
                    SetDynamicObjectMaterialText(PlayerKargoVars[playerid][PertaminaObject], 0, "{000000}PERTAMINA", 130, "Arial", 60, 1, 0, 0, 1);
                    AttachDynamicObjectToVehicle(PlayerKargoVars[playerid][PertaminaObject], PlayerKargoVars[playerid][KargoTrailer], -1.085, -0.650, 0.765, 0.000, -39.799, 180.000);
                    PlayerKargoVars[playerid][PertaminaObject] = CreateDynamicObject(19482,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
                    SetDynamicObjectMaterialText(PlayerKargoVars[playerid][PertaminaObject], 0, "{000000}PERTAMINA", 130, "Arial", 60, 1, 0, 0, 1);
                    AttachDynamicObjectToVehicle(PlayerKargoVars[playerid][PertaminaObject], PlayerKargoVars[playerid][KargoTrailer], 1.093, -1.080, 0.749, 0.000, -42.999, 0.000);

                    new randsbensin = RandomEx(55, 100);
                    VehicleCore[JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]][vCoreFuel] = randsbensin;
                    SwitchVehicleEngine(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], true);

                    SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Please follow the marker to pick up the "YELLOW"Diesel Fuel"WHITE" cargo located at %s.",
                    GetLocation(-1324.5941, 2690.4990, 50.0625));
                    SetPlayerRaceCheckpoint(playerid, 1, -1324.5941, 2690.4990, 50.0625, -1324.5941, 2690.4990, 50.0625, 5.0);
                    KargoIndex[playerid] = 1;

                    PlayerKargoVars[playerid][KargoStarted] = true;
                }
                case 10..15:
                {
                    PlayerKargoVars[playerid][KargoTrailer] = CreateVehicle(584, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, 60000, 0);
                    CreateJobVehicle(playerid, 515, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, true, false);

                    PlayerKargoVars[playerid][PertaminaObject] = CreateDynamicObject(19482,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
                    SetDynamicObjectMaterialText(PlayerKargoVars[playerid][PertaminaObject], 0, "{000000}PERTAMINA", 130, "Arial", 60, 1, 0, 0, 1);
                    AttachDynamicObjectToVehicle(PlayerKargoVars[playerid][PertaminaObject], PlayerKargoVars[playerid][KargoTrailer], -1.085, -0.650, 0.765, 0.000, -39.799, 180.000);
                    PlayerKargoVars[playerid][PertaminaObject] = CreateDynamicObject(19482,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
                    SetDynamicObjectMaterialText(PlayerKargoVars[playerid][PertaminaObject], 0, "{000000}PERTAMINA", 130, "Arial", 60, 1, 0, 0, 1);
                    AttachDynamicObjectToVehicle(PlayerKargoVars[playerid][PertaminaObject], PlayerKargoVars[playerid][KargoTrailer], 1.093, -1.080, 0.749, 0.000, -42.999, 0.000);

                    new randsbensin = RandomEx(55, 100);
                    VehicleCore[JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]][vCoreFuel] = randsbensin;
                    SwitchVehicleEngine(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], true);

                    SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Please follow the marker to pick up the "YELLOW"Dexlite Fuel"WHITE" cargo located at %s.",
                    GetLocation(1945.1184, -1772.5514, 13.3906));
                    SetPlayerRaceCheckpoint(playerid, 1, 1945.1184, -1772.5514, 13.3906, 1945.1184, -1772.5514, 13.3906, 5.0);
                    KargoIndex[playerid] = 1;

                    PlayerKargoVars[playerid][KargoStarted] = true;
                }
                case 16..20:
                {
                    PlayerKargoVars[playerid][KargoTrailer] = CreateVehicle(584, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, 60000, 0);
                    CreateJobVehicle(playerid, 515, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, true, false);

                    PlayerKargoVars[playerid][PertaminaObject] = CreateDynamicObject(19482,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
                    SetDynamicObjectMaterialText(PlayerKargoVars[playerid][PertaminaObject], 0, "{000000}PERTAMINA", 130, "Arial", 60, 1, 0, 0, 1);
                    AttachDynamicObjectToVehicle(PlayerKargoVars[playerid][PertaminaObject], PlayerKargoVars[playerid][KargoTrailer], -1.085, -0.650, 0.765, 0.000, -39.799, 180.000);
                    PlayerKargoVars[playerid][PertaminaObject] = CreateDynamicObject(19482,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
                    SetDynamicObjectMaterialText(PlayerKargoVars[playerid][PertaminaObject], 0, "{000000}PERTAMINA", 130, "Arial", 60, 1, 0, 0, 1);
                    AttachDynamicObjectToVehicle(PlayerKargoVars[playerid][PertaminaObject], PlayerKargoVars[playerid][KargoTrailer], 1.093, -1.080, 0.749, 0.000, -42.999, 0.000);

                    new randsbensin = RandomEx(55, 100);
                    VehicleCore[JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]][vCoreFuel] = randsbensin;
                    SwitchVehicleEngine(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], true);

                    SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Please follow the marker to pick up the "YELLOW"Pertamax Fuel"WHITE" cargo located at %s.",
                    GetLocation(-2405.2263, 975.4719, 45.2969));
                    SetPlayerRaceCheckpoint(playerid, 1, -2405.2263, 975.4719, 45.2969, -2405.2263, 975.4719, 45.2969, 5.0);
                    KargoIndex[playerid] = 1;

                    PlayerKargoVars[playerid][KargoStarted] = true;
                }
            }
            AttachTrailerToVehicle(PlayerKargoVars[playerid][KargoTrailer], JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]);
        }
        case 1:
        {
            new rands = RandomEx(1, 20);
            switch(rands)
            {
                case 1..9:
                {
                    PlayerKargoVars[playerid][KargoTrailer] = CreateVehicle(450, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, 60000, 0);
                    CreateJobVehicle(playerid, 515, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, true, false);

                    new randsbensin = RandomEx(55, 100);
                    VehicleCore[JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]][vCoreFuel] = randsbensin;
                    SwitchVehicleEngine(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], true);

                    SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Please follow the marker to pick up the "YELLOW"Coal"WHITE" cargo located at %s.",
                    GetLocation(-1515.8962,2532.1870,55.6918));
                    SetPlayerRaceCheckpoint(playerid, 1, -1515.8962,2532.1870,55.6918, -1515.8962,2532.1870,55.6918, 5.0);
                    KargoIndex[playerid] = 1;

                    PlayerKargoVars[playerid][KargoStarted] = true;
                }
                case 10..15:
                {
                    PlayerKargoVars[playerid][KargoTrailer] = CreateVehicle(450, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, 60000, 0);
                    CreateJobVehicle(playerid, 515, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, true, false);

                    new randsbensin = RandomEx(55, 100);
                    VehicleCore[JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]][vCoreFuel] = randsbensin;
                    SwitchVehicleEngine(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], true);

                    SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Please follow the marker to pick up the "YELLOW"Television"WHITE" cargo located at %s.",
                    GetLocation(1947.1000, -2121.3438, 13.5470));
                    SetPlayerRaceCheckpoint(playerid, 1, 1947.1000, -2121.3438, 13.5470, 1947.1000, -2121.3438, 13.5470, 5.0);
                    KargoIndex[playerid] = 1;

                    PlayerKargoVars[playerid][KargoStarted] = true;
                }
                case 16..20:
                {
                    PlayerKargoVars[playerid][KargoTrailer] = CreateVehicle(450, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, 60000, 0);
                    CreateJobVehicle(playerid, 515, -1703.6455, 15.3515, 4.1600, 316.0175, -1, -1, true, false);

                    new randsbensin = RandomEx(55, 100);
                    VehicleCore[JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]][vCoreFuel] = randsbensin;
                    SwitchVehicleEngine(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], true);

                    SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Please follow the marker to pick up the "YELLOW"Branded Clothing"WHITE" cargo located at %s.",
                    GetLocation(-750.8494,1585.2804,26.9609));
                    SetPlayerRaceCheckpoint(playerid, 1, -750.8494,1585.2804,26.9609, -750.8494,1585.2804,26.9609, 5.0);
                    KargoIndex[playerid] = 1;

                    PlayerKargoVars[playerid][KargoStarted] = true;
                }
            }
            AttachTrailerToVehicle(PlayerKargoVars[playerid][KargoTrailer], JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]);
        }
    }
    return 1;
}

hook OnPlayerEnterRaceCP(playerid)
{
    new vehicleid = GetPlayerVehicleID(playerid);
    if(PlayerKargoVars[playerid][KargoStarted] && GetPlayerState(playerid) == PLAYER_STATE_DRIVER && GetPlayerJob(playerid) == JOB_KARGO)
    {
        if(GetVehicleModel(vehicleid) == 515)
        {
            if(KargoIndex[playerid] == 1)
            {
                AccountData[playerid][ActivityTime] = 1;
                TimerKargo[playerid] = SetTimerEx("MuatKargo", 1000, true, "d", playerid);
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "LOADING CARGO");
                ShowProgressBar(playerid);
                TogglePlayerControllable(playerid, 0);
            }

            if(KargoIndex[playerid] == 2)
            {
                DisablePlayerRaceCheckpoint(playerid);
                GivePlayerMoneyEx(playerid, 1250);
                ShowItemBox(playerid, "Received $1250", "Money", 1212);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully delivered the cargo!");
                GivePlayerXP(playerid, DEFAULT_XP);

                DestroyJobVehicle(playerid);
                DestroyDynamicObject(PlayerKargoVars[playerid][PertaminaObject]);
                DestroyVehicle(PlayerKargoVars[playerid][KargoTrailer]);
                GivePlayerXP(playerid, DEFAULT_XP+50);

                KargoIndex[playerid] = -1;
                PlayerKargoVars[playerid][KargoStarted] = false;
            }
        }
    }
    return 1;
}

hook OnPlayerLeaveRaceCP(playerid)
{
    if(PlayerKargoVars[playerid][KargoStarted] && KargoIndex[playerid] == 1)
    {
        KillTimer(TimerKargo[playerid]);
        TimerKargo[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
    }
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(PlayerKargoVars[playerid][KargoStarted]) {
        if(DestroyDynamicObject(PlayerKargoVars[playerid][PertaminaObject]))
            PlayerKargoVars[playerid][PertaminaObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;

        DestroyJobVehicle(playerid);
        DestroyVehicle(PlayerKargoVars[playerid][KargoTrailer]);
        
        PlayerKargoVars[playerid][KargoTrailer] = INVALID_VEHICLE_ID;
    }
    KillTimer(TimerKargo[playerid]);
    TimerKargo[playerid] = -1;
    return 1;
}

hook OnVehicleSpawn(vehicleid)
{
    foreach(new i : Player) if (PlayerKargoVars[i][KargoStarted])
    {
        if (AccountData[i][pJobVehicle] != 0)
        {
            if (vehicleid == JobVehicle[AccountData[i][pJobVehicle]][Vehicle])
            {
                DestroyJobVehicle(i);
                AccountData[i][pJobVehicle] = 0;

                if (IsValidVehicle(PlayerKargoVars[i][KargoTrailer]))
                {
                    DestroyVehicle(PlayerKargoVars[i][KargoTrailer]);
                    PlayerKargoVars[i][KargoTrailer] = INVALID_VEHICLE_ID;
                }

                PlayerKargoVars[i][KargoStarted] = false;
                KargoIndex[i] = -1;
                TimerKargo[i] = -1;
                Warning(i, "Your cargo is completely destroyed. Your delivery mission has failed!");
            }
        }
    }
    return 1;
}

hook OnPlayerDeath(playerid, killerid, reason)
{
    if(PlayerKargoVars[playerid][KargoStarted])
    {   
        if(IsValidVehicle(PlayerKargoVars[playerid][KargoTrailer]))
            DestroyVehicle(PlayerKargoVars[playerid][KargoTrailer]);

        DestroyJobVehicle(playerid);   
        PlayerKargoVars[playerid][KargoStarted] = false;
        SendClientMessageEx(playerid, -1, ""YELLOW"CARGO:"WHITE_E" You are unconscious, cargo delivery canceled!");
    }
    return 1;
}

// ------------------------------ Callback Func
forward MuatKargo(playerid);
public MuatKargo(playerid)
{
    if(!IsPlayerConnected(playerid))   
    {
        KillTimer(TimerKargo[playerid]);
        TimerKargo[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        KillTimer(TimerKargo[playerid]);
        TimerKargo[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        TogglePlayerControllable(playerid, 1);
        return 0;
    }

    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
    {
        KillTimer(TimerKargo[playerid]);
        TimerKargo[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        TogglePlayerControllable(playerid, 1);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 50)
    {
        KillTimer(TimerKargo[playerid]);
        TimerKargo[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Take the cargo back to the "YELLOW"Tanjung Priok"WHITE_E" port. Follow the given marker!");
        SetPlayerRaceCheckpoint(playerid, 1, -1547.1716, 125.6070, 3.5547, -1547.1716, 125.6070, 3.5547, 5.0);
        KargoIndex[playerid] = 2;
        TogglePlayerControllable(playerid, 1);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/50;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
hook OnTrailerHooked(playerid,vehicleid,trailerid)
{
    if(PlayerKargoVars[playerid][KargoStarted])
    {
        if(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle] != INVALID_VEHICLE_ID)
        {
            if(trailerid == PlayerKargoVars[playerid][KargoTrailer])
            {
                PlayerKargoVars[playerid][KargoFailTimer] = 0;
                SendClientMessageEx(playerid, -1, ""VERONADOT"Trailer re-attached, please continue your journey.");
            }
        }
    }
}

hook OnTrailerUnhooked(playerid,vehicleid,trailerid)
{
    if(PlayerKargoVars[playerid][KargoStarted])
    {
        if(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle] != INVALID_VEHICLE_ID)
        {
            if(trailerid == PlayerKargoVars[playerid][KargoTrailer])
            {
                PlayerKargoVars[playerid][KargoFailTimer] = 30;
                SendClientMessageEx(playerid, -1, ""VERONADOT"Trailer detached! You have "RED"30 seconds"WHITE" to reconnect!");
            }
        }
    }
    return 1;
}

// ----------------------------- Timering Cargo
ptask KargoVehicle_Update[1000](playerid)
{
    if(PlayerKargoVars[playerid][KargoStarted])
    {
        if(PlayerKargoVars[playerid][KargoFailTimer] > 0)
        {
            PlayerKargoVars[playerid][KargoFailTimer] --;
         
            GameTextForPlayer(playerid, sprintf("~y~%d", PlayerKargoVars[playerid][KargoFailTimer]), 1000, 4);
            if(!PlayerKargoVars[playerid][KargoFailTimer])
            {
                DisablePlayerRaceCheckpoint(playerid);
                PlayerKargoVars[playerid][KargoStarted] = false;
                PlayerKargoVars[playerid][KargoFailTimer] = 0;
                KargoIndex[playerid] = -1;

                if(IsValidDynamicObject(PlayerKargoVars[playerid][PertaminaObject]))
                    DestroyDynamicObject(PlayerKargoVars[playerid][PertaminaObject]);

                DestroyJobVehicle(playerid);

                if(IsValidVehicle(PlayerKargoVars[playerid][KargoTrailer]))
                    DestroyVehicle(PlayerKargoVars[playerid][KargoTrailer]);
                
                SendClientMessageEx(playerid, -1, ""YELLOW"[i]"WHITE_E": Your cargo delivery mission failed because the trailer detached from the truck!");
            }
        }
    }
    return 1;
}
