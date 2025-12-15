#include <YSI\y_hooks>

new pTimerTakeAyam[MAX_PLAYERS] = {-1, ...};
new pTimerButcher[MAX_PLAYERS] = {-1, ...};
new pTimerPackChicken[MAX_PLAYERS] = {-1, ...};

enum e_butcherdata
{
    STREAMER_TAG_AREA:ButcherStartArea,
    STREAMER_TAG_AREA:ButcherProcessArea[4],
    STREAMER_TAG_AREA:ButcherPackArea[6],
    STREAMER_TAG_AREA:ButcherTakeChicken,

    STREAMER_TAG_3D_TEXT_LABEL:ButcherStartLabel,
    STREAMER_TAG_3D_TEXT_LABEL:ButcherProcessLabel[4],
    STREAMER_TAG_3D_TEXT_LABEL:ButcherPackLabel[6],
    
    STREAMER_TAG_MAP_ICON:ButcherIcon[2],
    STREAMER_TAG_OBJECT:ChickenObject,

    bool: DurringButcher
};
new PlayerChickenVars[MAX_PLAYERS][e_butcherdata];

new Float: ChickenSpawn[][] = {
    {1519.689331, 22.211219, 23.120628, 0.000000, -90.899986, 0.000000},
    {1513.779907, 22.211219, 23.027807, 0.000000, -90.899986, 0.000000},
    {1513.779907, 18.371221, 23.027807, 0.000000, -90.899986, 0.000000},
    {1511.610229, 16.041221, 22.993722, 0.000000, -90.899986, 0.000000},
    {1521.518676, 16.041221, 23.149374, 0.000000, -90.899986, 0.000000},
    {1519.129150, 11.281220, 23.111837, 0.000000, -90.899986, 0.000000},
    {1519.129150, 17.051219, 23.111837, 0.000000, -90.899986, 0.000000},
    {1515.619506, 15.101212, 23.056707, 0.000000, -90.899986, 0.000000},
    {1524.498291, 15.101212, 23.196182, 0.000000, -90.899986, 0.000000},
    {1524.498291, 19.031209, 23.196182, 0.000000, -90.899986, 0.000000},
    {1522.388427, 19.031209, 23.163045, 0.000000, -90.899986, 0.000000},
    {1522.388427, 21.921209, 23.163045, 0.000000, -90.899986, 0.000000},
    {1516.649047, 21.921209, 23.072885, 0.000000, -90.899986, 0.000000},
    {1517.449096, 11.501216, 23.085449, 0.000000, -90.899986, 0.000000}
};

LoadVarsButcher(playerid)
{
    UnloadVarsButcher(playerid);

    PlayerChickenVars[playerid][DurringButcher] = false;

    PlayerChickenVars[playerid][ButcherStartArea] = CreateDynamicSphere(1537.7798, 14.9313, 24.1406, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherProcessArea][0] = CreateDynamicSphere(151.7378, -33.8796, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherProcessArea][1] = CreateDynamicSphere(150.2995, -33.8798, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherProcessArea][2] = CreateDynamicSphere(148.2343, -33.8806, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherProcessArea][3] = CreateDynamicSphere(148.9968, -32.1043, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherPackArea][0] = CreateDynamicSphere(145.8335, -15.4263, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherPackArea][1] = CreateDynamicSphere(145.9137, -17.4716, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherPackArea][2] = CreateDynamicSphere(145.9164, -20.0296, 1.6128, 2.0, 0, 0, playerid); 
    PlayerChickenVars[playerid][ButcherPackArea][3] = CreateDynamicSphere(145.9184, -22.2155, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherPackArea][4] = CreateDynamicSphere(142.2391, -20.4174, 1.6128, 2.0, 0, 0, playerid);
    PlayerChickenVars[playerid][ButcherPackArea][5] = CreateDynamicSphere(141.7883, -19.4372, 1.6128, 2.0, 0, 0, playerid);     

    PlayerChickenVars[playerid][ButcherStartLabel] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Start Job", 0xFFFFFFFF, 1537.7798, 14.9313,  24.1406, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherProcessLabel][0] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Cut Chicken", 0xF5F5F5FF, 151.7378, -33.8796, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherProcessLabel][1] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Cut Chicken", 0xFFFFFFFF, 150.2995, -33.8798, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherProcessLabel][2] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Cut Chicken", 0xFFFFFFFF, 148.2343, -33.8806, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherProcessLabel][3] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Cut Chicken", 0xFFFFFFFF, 148.9968, -32.1043, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherPackLabel][0] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Pack Chicken", 0xFFFFFFFF, 145.8335, -15.4263, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherPackLabel][1] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Pack Chicken", 0xFFFFFFFF, 145.9137, -17.4716, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherPackLabel][2] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Pack Chicken", 0xFFFFFFFF, 145.9164, -20.0296, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherPackLabel][3] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Pack Chicken", 0xFFFFFFFF, 145.9184, -22.2155, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherPackLabel][4] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Pack Chicken", 0xFFFFFFFF, 142.2391, -20.4174, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    PlayerChickenVars[playerid][ButcherPackLabel][5] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE"- Pack Chicken", 0xFFFFFFFF, 141.7883, -19.4372, 1.6128, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 10.0, -1, 0);
    
    PlayerChickenVars[playerid][ButcherIcon][0] = CreateDynamicMapIcon(1551.1194, 38.3770,24.1444, 14, -1, 0, 0, playerid, 5000.0, MAPICON_GLOBAL, -1, 0);
    PlayerChickenVars[playerid][ButcherIcon][1] = CreateDynamicMapIcon(145.8335, -15.4263, 1.6128, 14, -1, 0, 0, playerid, 5000.0, MAPICON_GLOBAL, -1, 0);
    return 1;
}

UnloadVarsButcher(playerid)
{
    if(DestroyDynamicArea(PlayerChickenVars[playerid][ButcherStartArea]))
        PlayerChickenVars[playerid][ButcherStartArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

    if(DestroyDynamic3DTextLabel(PlayerChickenVars[playerid][ButcherStartLabel]))
        PlayerChickenVars[playerid][ButcherStartLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

    if(DestroyDynamicMapIcon(PlayerChickenVars[playerid][ButcherIcon][0]))
        PlayerChickenVars[playerid][ButcherIcon][0] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
    if(DestroyDynamicMapIcon(PlayerChickenVars[playerid][ButcherIcon][1]))
        PlayerChickenVars[playerid][ButcherIcon][1] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;

    for(new x = 0; x < 4; x ++)
    {
        if(DestroyDynamicArea(PlayerChickenVars[playerid][ButcherProcessArea][x]))
            PlayerChickenVars[playerid][ButcherProcessArea][x] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

        if(DestroyDynamic3DTextLabel(PlayerChickenVars[playerid][ButcherProcessLabel][x]))
            PlayerChickenVars[playerid][ButcherProcessLabel][x] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    }

    for(new x = 0; x < 6; x ++) 
    {
        if(DestroyDynamicArea(PlayerChickenVars[playerid][ButcherPackArea][x]))
            PlayerChickenVars[playerid][ButcherPackArea][x] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

        if(DestroyDynamic3DTextLabel(PlayerChickenVars[playerid][ButcherPackLabel][x]))
            PlayerChickenVars[playerid][ButcherPackLabel][x] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    }
    return 1;
}

hook OnPlayerConnect(playerid)
{
    pTimerTakeAyam[playerid] = -1;
    pTimerButcher[playerid] = -1;
    pTimerPackChicken[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerTakeAyam[playerid]);
    KillTimer(pTimerButcher[playerid]);
    KillTimer(pTimerPackChicken[playerid]);
    pTimerTakeAyam[playerid] = -1;
    pTimerButcher[playerid] = -1;
    pTimerPackChicken[playerid] = -1;
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA: areaid)
{
    if(AccountData[playerid][pJob] == JOB_BUTCHER && PlayerChickenVars[playerid][DurringButcher])
    {
        if(areaid == PlayerChickenVars[playerid][ButcherTakeChicken])
        {
            ShowKey(playerid, "Take Chicken", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA: areaid)
{
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_AYAM_START:
        {
            if(!response) return 1;
            if(AccountData[playerid][pJob] != JOB_BUTCHER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a butcher!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured and cannot perform this job!");
            switch(listitem)
            {
                case 0: // start
                {
                    if(PlayerChickenVars[playerid][DurringButcher]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already started this job!");
                    PlayerChickenVars[playerid][DurringButcher] = true;

                    if(DestroyDynamicObject(PlayerChickenVars[playerid][ChickenObject])) PlayerChickenVars[playerid][ChickenObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
                    if(DestroyDynamicArea(PlayerChickenVars[playerid][ButcherTakeChicken])) PlayerChickenVars[playerid][ButcherTakeChicken] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

                    new rand = random(sizeof(ChickenSpawn));
                    PlayerChickenVars[playerid][ChickenObject] = CreateDynamicObject(19078, ChickenSpawn[rand][0], ChickenSpawn[rand][1], ChickenSpawn[rand][2], ChickenSpawn[rand][3], ChickenSpawn[rand][4], ChickenSpawn[rand][5], 0, 0, playerid, 50.0);
                    PlayerChickenVars[playerid][ButcherTakeChicken] = CreateDynamicSphere(ChickenSpawn[rand][0], ChickenSpawn[rand][1], ChickenSpawn[rand][2], 2.0, 0, 0, playerid);
                    Info(playerid, "You are now "GREEN"On Duty"WHITE" as a butcher");
                }
                case 1: // finish
                {
                    if(!PlayerChickenVars[playerid][DurringButcher]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't started this job yet!");
                    PlayerChickenVars[playerid][DurringButcher] = false;
                    if(DestroyDynamicObject(PlayerChickenVars[playerid][ChickenObject])) PlayerChickenVars[playerid][ChickenObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
                    if(DestroyDynamicArea(PlayerChickenVars[playerid][ButcherTakeChicken])) PlayerChickenVars[playerid][ButcherTakeChicken] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
                    Info(playerid, "You are now "RED"Off Duty"WHITE" as a butcher");
                }
            }
        }
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pJob] == JOB_BUTCHER)
        {
            if(IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherStartArea]))
            {
                ShowPlayerDialog(playerid, DIALOG_AYAM_START, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Butcher",
                "Start Job\n"GRAY"Finish Job", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherTakeChicken]) && PlayerChickenVars[playerid][DurringButcher])
            {
                if(!PlayerChickenVars[playerid][DurringButcher]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't started the job yet!");
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");

                if(!IsValidBarQTE(playerid)) BarQTE(playerid, "H-TakeChicken", "ChickenTake");
	            {
	                ApplyAnimation(playerid, "BOMBER", "BOM_PLANT", 4.1, 1, 0, 0, 0, 0, 1);
	               // AccountData[playerid][ActivityTime] = 1;
	            }
                //AccountData[playerid][ActivityTime] = 1;
                //PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "TAKING CHICKEN");
                //ShowProgressBar(playerid);

               // ApplyAnimationEx(playerid, "BOMBER", "BOM_Plant", 4.0, 1, 0, 0, 0, 0, 1);
                //pTimerTakeAyam[playerid] = SetTimerEx("ChickenTake", 1000, true, "d", playerid);
            }

            for(new x = 0; x < 4; x ++)
            {
                if(IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherProcessArea][x]))
                {
                    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
                    if(!PlayerHasItem(playerid, "Live Chicken")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a live chicken!");
                    if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

                    AccountData[playerid][ActivityTime] = 1;
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CUTTING CHICKEN");
                    ShowProgressBar(playerid);

                    ApplyAnimationEx(playerid, "KNIFE", "KILL_Knife_Player", 4.1, 1, 0, 0, 0, 0, 1);
                    SetPlayerAttachedObject(playerid, JOB_SLOT, 335, 6, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0);
                    pTimerButcher[playerid] = SetTimerEx("ChickenProcessed", 1000, true, "dd", playerid, x);
                }
            }

            for(new x = 0; x < 6; x ++)
            {
                if(IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherPackArea][x]))
                {
                    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
                    if(!PlayerHasItem(playerid, "Cut Chicken")) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough cut chicken! (Min: 5)");

                    AccountData[playerid][ActivityTime] = 1;
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PACKING CHICKEN");
                    ShowProgressBar(playerid);

                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                    pTimerPackChicken[playerid] = SetTimerEx("ChickenPacking", 1000, true, "dd", playerid, x);
                }
            }
        }
    }
    return 1;
}

/* Other Functions */
forward ChickenPacking(playerid, x);
public ChickenPacking(playerid, x)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(PlayerChickenVars[playerid][ButcherPackArea][x]))
    {
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherPackArea][x]))
    {
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Cut Chicken"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Cut Chicken! (Min: 1)");
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }    

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 12)
    {
        KillTimer(pTimerPackChicken[playerid]);
        pTimerPackChicken[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Cut Chicken", 1);
        Inventory_Add(playerid, "Packaged Chicken", 2768, 2);
        ShowItemBox(playerid, "Removed 1x", "Cut Chicken", 2804);
        ShowItemBox(playerid, "Received 2x", "Packaged Chicken", 2768);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/12;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ChickenProcessed(playerid, x);
public ChickenProcessed(playerid, x)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerButcher[playerid]);
        pTimerButcher[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(PlayerChickenVars[playerid][ButcherProcessArea][x]))
    {
        KillTimer(pTimerButcher[playerid]);
        pTimerButcher[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherProcessArea][x]))
    {
        KillTimer(pTimerButcher[playerid]);
        pTimerButcher[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Live Chicken"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Live Chicken! (Min: 1)");
        KillTimer(pTimerButcher[playerid]);
        pTimerButcher[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTimerButcher[playerid]);
        pTimerButcher[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerButcher[playerid]);
        pTimerButcher[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT);

        Inventory_Remove(playerid, "Live Chicken");
        Inventory_Add(playerid, "Cut Chicken", 2804, 1);
        ShowItemBox(playerid, "Removed 1x", "Live Chicken", 16776);
        ShowItemBox(playerid, "Received 1x", "Cut Chicken", 2804);

        new rands = RandomEx(1, 51), randbulu = RandomEx(1, 3);
        switch(rands)
        {
            case 1..11:
            {
                Inventory_Add(playerid, "Fur", 19517, randbulu);
                Info(playerid, "You got "YELLOW"Fur"WHITE" as much as "YELLOW"%dx", randbulu);
            }
            case 12..31:
            {
                Inventory_Add(playerid, "Fur", 19517, 2);
                Info(playerid, "You got "YELLOW"Fur"WHITE" as much as "YELLOW"2x");
            }
            case 32..50:
            {
                Inventory_Add(playerid, "Fur", 19517, randbulu);
                Info(playerid, "You got "YELLOW"Fur"WHITE" as much as "YELLOW"%dx", randbulu);
            }
        }
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ChickenTake(playerid);
public ChickenTake(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        //KillTimer(pTimerTakeAyam[playerid]);
        //pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(PlayerChickenVars[playerid][ButcherTakeChicken]))
    {
        //KillTimer(pTimerTakeAyam[playerid]);
       // pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        //HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerChickenVars[playerid][ButcherTakeChicken]))
    {
       // KillTimer(pTimerTakeAyam[playerid]);
      //  pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Live Chicken") >= 50)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Live chicken has reached the maximum limit (M: 50)!");
        //KillTimer(pTimerTakeAyam[playerid]);
        //pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        //HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");
        //KillTimer(pTimerTakeAyam[playerid]);
        pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        //HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    }

    if(GetTotalWeightFloat(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
       //KillTimer(pTimerTakeAyam[playerid]);
        pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
       // HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    //if(AccountData[playerid][ActivityTime] >= 10)
    {
      //  KillTimer(pTimerTakeAyam[playerid]);
       // pTimerTakeAyam[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
      //  HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        if(DestroyDynamicObject(PlayerChickenVars[playerid][ChickenObject])) PlayerChickenVars[playerid][ChickenObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
        if(DestroyDynamicArea(PlayerChickenVars[playerid][ButcherTakeChicken])) PlayerChickenVars[playerid][ButcherTakeChicken] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

        new rand = random(sizeof(ChickenSpawn));
        PlayerChickenVars[playerid][ChickenObject] = CreateDynamicObject(19078, ChickenSpawn[rand][0], ChickenSpawn[rand][1], ChickenSpawn[rand][2], ChickenSpawn[rand][3], ChickenSpawn[rand][4], ChickenSpawn[rand][5], 0, 0, playerid, 50.0);
        PlayerChickenVars[playerid][ButcherTakeChicken] = CreateDynamicSphere(ChickenSpawn[rand][0], ChickenSpawn[rand][1], ChickenSpawn[rand][2], 2.0, 0, 0, playerid);

        Inventory_Add(playerid, "Live Chicken", 16776);
        ShowItemBox(playerid, "Received 1x", "Live Chicken", 16776);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
   /* else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/10;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }*/
    return 1;   
}
