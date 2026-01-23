#include <YSI\y_hooks>

enum JobLumberStuff {
    LumberCooldown[11],
    STREAMER_TAG_MAP_ICON:LumberIcon,
    STREAMER_TAG_AREA:LumberTakeWood[11],
    STREAMER_TAG_3D_TEXT_LABEL:LumberTreeLabel[11],
    STREAMER_TAG_AREA:LumberPotongWood[2],
    STREAMER_TAG_AREA:LumberKemasWood,

    // STREAMER_TAG_OBJECT:TreeObjects[11],
};
new PlayerVarsLumber[MAX_PLAYERS][JobLumberStuff];

new pTakingWoodTimer[MAX_PLAYERS] = {-1, ...},
    pGergajiWoodTimer[MAX_PLAYERS] = {-1, ...},
    pKemasWoodTimer[MAX_PLAYERS] = {-1, ...};

static Float:TreePos[][] = 
{
    {-1968.7917, -2448.6699, 30.6250, 0.000000, 0.000000, 0.000000},
    {-1963.2325, -2457.0227, 30.6250, 0.000000, 0.000000, 0.000000},
    {-1947.0522, -2471.7917, 31.1088, 0.000000, 0.000000, 0.000000},
    {-1947.9324, -2454.6177, 30.6250, 0.000000, 0.000000, 0.000000},
    {-1938.1716, -2456.8804, 30.7573, 0.000000, 0.000000, 0.000000},
    {-1927.1099, -2461.4458, 30.8800, 0.000000, 0.000000, 0.000000},
    {-1916.4132, -2451.7083, 30.6250, 0.000000, 0.000000, 0.000000},
    {-1933.0839, -2445.1184, 30.6250, -8.099999, 0.000000, 0.000000},
    {-1921.4347, -2436.4990, 30.6250, -8.099999, 0.000000, 0.000000},
    {-1934.6528, -2428.8518, 30.6250, 0.000000, 0.000000, 0.000000},
    {-1943.1697, -2425.9995, 30.6250, 0.000000, 0.000000, 0.000000},
    {-1927.2919, -2420.2439, 30.6250, 0.000000, 0.000000, 0.000000}
};

stock LoadVarsLumber(playerid)
{
    UnloadVarsLumber(playerid);

    PlayerVarsLumber[playerid][LumberIcon] = CreateDynamicMapIcon(-1975.8914, -2422.2649, 30.6250, 60, -1, -1, -1, playerid, 9999.0, MAPICON_GLOBAL, -1, 1);

    PlayerVarsLumber[playerid][LumberPotongWood][0] = CreateDynamicSphere(-1988.6385, -2411.7222, 30.6250, 2.0, -1, -1, playerid);
    PlayerVarsLumber[playerid][LumberPotongWood][1] = CreateDynamicSphere(-1986.2798, -2413.6760, 30.6250, 2.0, -1, -1, playerid);
    PlayerVarsLumber[playerid][LumberKemasWood] = CreateDynamicSphere(-1975.8914, -2422.2649, 30.6250, 3.0, -1, -1, playerid);

    for(new i = 0; i < 11; i++)
    {
        PlayerVarsLumber[playerid][LumberTakeWood][i] = CreateDynamicSphere(TreePos[i][0], TreePos[i][1], TreePos[i][2], 2.0, 0, 0, playerid);
        // PlayerVarsLumber[playerid][TreeObjects][i] = CreateDynamicObject(657, TreePos[i][0], TreePos[i][1], TreePos[i][2], TreePos[i][3], TreePos[i][4], TreePos[i][5], 0, 0, playerid, 300.00, 300.00); 
        PlayerVarsLumber[playerid][LumberTreeLabel][i] = CreateDynamic3DTextLabel(sprintf(""GREEN"[Y]"WHITE" Cut Wood\n%d Seconds", PlayerVarsLumber[playerid][LumberCooldown][i]), -1, TreePos[i][0], TreePos[i][1], TreePos[i][2] + 1.5, 20.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, playerid, 20.0, -1, 0);
    }
    return 1;
}

stock UnloadVarsLumber(playerid)
{
    if(DestroyDynamicMapIcon(PlayerVarsLumber[playerid][LumberIcon]))
        PlayerVarsLumber[playerid][LumberIcon] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
    
    if(DestroyDynamicArea(PlayerVarsLumber[playerid][LumberPotongWood][0]))
        PlayerVarsLumber[playerid][LumberPotongWood][0] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    
    if(DestroyDynamicArea(PlayerVarsLumber[playerid][LumberPotongWood][1]))
        PlayerVarsLumber[playerid][LumberPotongWood][1] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

    if(DestroyDynamicArea(PlayerVarsLumber[playerid][LumberKemasWood]))
        PlayerVarsLumber[playerid][LumberKemasWood] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    
    for(new i = 0; i < 11; i++)
    {
        if(DestroyDynamicArea(PlayerVarsLumber[playerid][LumberTakeWood][i]))
            PlayerVarsLumber[playerid][LumberTakeWood][i] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
        
        if(DestroyDynamic3DTextLabel(PlayerVarsLumber[playerid][LumberTreeLabel][i]))
            PlayerVarsLumber[playerid][LumberTreeLabel][i] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    }
    return 1;
}

Lumber_GergajiArea(playerid)
{
    if(IsPlayerInDynamicArea(playerid, PlayerVarsLumber[playerid][LumberPotongWood][0])) 
        return 1;    
    else if(IsPlayerInDynamicArea(playerid, PlayerVarsLumber[playerid][LumberPotongWood][1])) 
        return 1;
    
    return 0;
}

hook OnPlayerConnect(playerid)
{
    pTakingWoodTimer[playerid] = -1;
    pGergajiWoodTimer[playerid] = -1;
    pKemasWoodTimer[playerid] = -1;
    UnloadVarsLumber(playerid);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTakingWoodTimer[playerid]);
    KillTimer(pGergajiWoodTimer[playerid]);
    KillTimer(pKemasWoodTimer[playerid]);
    pTakingWoodTimer[playerid] = -1;
    pGergajiWoodTimer[playerid] = -1;
    pKemasWoodTimer[playerid] = -1;
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pJob] == JOB_LUMBERJACK)
    {
        if(areaid == PlayerVarsLumber[playerid][LumberPotongWood][0] || areaid == PlayerVarsLumber[playerid][LumberPotongWood][1])
        {
            ShowKey(playerid, "Saw Wood", "Y");
        }

        if(areaid == PlayerVarsLumber[playerid][LumberKemasWood])
        {
            ShowKey(playerid, "Pack Wood", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pJob] == JOB_LUMBERJACK)
    {
        if(areaid == PlayerVarsLumber[playerid][LumberPotongWood][0] || areaid == PlayerVarsLumber[playerid][LumberPotongWood][1])
        {
            HideShortKey(playerid);
        }

        if(areaid == PlayerVarsLumber[playerid][LumberKemasWood])
        {
            HideShortKey(playerid);
        }
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && AccountData[playerid][pJob] == JOB_LUMBERJACK)
    {
        if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            for(new i = 0; i < 11; i ++)
            {
                if(IsPlayerInDynamicArea(playerid, PlayerVarsLumber[playerid][LumberTakeWood][i]))
                {
                    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait until the progress is complete!");
                    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
                    if(PlayerVarsLumber[playerid][LumberCooldown][i] != 0) return 0;

                    AccountData[playerid][ActivityTime] = 1;
                    pTakingWoodTimer[playerid] = SetTimerEx("TakeWood", 1000, true, "dd", playerid, i);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CUTTING WOOD");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "CHAINSAW", "CSAW_G", 4.1, 1, 0, 0, 0, 0, 1); // Chainsaw Animation
                    SetPlayerAttachedObject(playerid, JOB_SLOT, 341, 6, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000); // Attach Chainsaw Object
                }
            }

            if(Lumber_GergajiArea(playerid))
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
                if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

                AccountData[playerid][ActivityTime] = 1;
                pGergajiWoodTimer[playerid] = SetTimerEx("GergajiWood", 1000, true, "d", playerid);
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SAWING WOOD");
                ShowProgressBar(playerid);
                ApplyAnimation(playerid, "CHAINSAW", "CSAW_G", 4.1, 1, 0, 0, 0, 0, 1); // Chainsaw Animation
                SetPlayerAttachedObject(playerid, JOB_SLOT, 341, 6, 0.000, 0.000, 0.000, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000); // Attach Chainsaw Object
            }

            if(IsPlayerInDynamicArea(playerid, PlayerVarsLumber[playerid][LumberKemasWood]))
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
                if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

                AccountData[playerid][ActivityTime] = 1;
                pKemasWoodTimer[playerid] = SetTimerEx("KemasWood", 1000, true, "d", playerid);
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PACKING WOOD");
                ShowProgressBar(playerid);
                ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1); // Hand washing Animation
            }
        }
    }
    return 1;
}

// ----------------------------- CALLBACK FUNCTIONS
forward KemasWood(playerid);
public KemasWood(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerVarsLumber[playerid][LumberKemasWood]))
    {
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = 1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsValidDynamicArea(PlayerVarsLumber[playerid][LumberKemasWood]))
    {
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = 1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = 1;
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
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = 1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Wood Potongan") < 2)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Cut Wood! (Min: 2)");
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = 1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 120)
    {
        KillTimer(pKemasWoodTimer[playerid]);
        pKemasWoodTimer[playerid] = 1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    
        Inventory_Remove(playerid, "Wood Potongan", 2);
        Inventory_Add(playerid, "Wood Kemas", 2912, 2);
        ShowItemBox(playerid, "Removed 2x", "Cut Wood", 1463);
        ShowItemBox(playerid, "Received 2x", "Packed Wood", 2912);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 15;

        new Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/120;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward GergajiWood(playerid);
public GergajiWood(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pGergajiWoodTimer[playerid]);
        pGergajiWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!Lumber_GergajiArea(playerid))
    {
        KillTimer(pGergajiWoodTimer[playerid]);
        pGergajiWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pGergajiWoodTimer[playerid]);
        pGergajiWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pGergajiWoodTimer[playerid]);
        pGergajiWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(!PlayerHasItem(playerid, "Wood"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Wood!");
        KillTimer(pGergajiWoodTimer[playerid]);
        pGergajiWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 150)
    {
        KillTimer(pGergajiWoodTimer[playerid]);
        pGergajiWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        
        Inventory_Remove(playerid, "Wood");
        Inventory_Add(playerid, "Wood Potongan", 1463, 2);
        ShowItemBox(playerid, "Removed 1x", "Wood", 19793);
        ShowItemBox(playerid, "Received 2x", "Cut Wood", 1463);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 15;

        new Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/150;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward TakeWood(playerid, x);
public TakeWood(playerid, x)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTakingWoodTimer[playerid]);
        pTakingWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;    
    }

    if(!IsValidDynamicArea(PlayerVarsLumber[playerid][LumberTakeWood][x]))
    {
        KillTimer(pTakingWoodTimer[playerid]);
        pTakingWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        StopLoopingAnim(playerid);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerVarsLumber[playerid][LumberTakeWood][x]))
    {
        KillTimer(pTakingWoodTimer[playerid]);
        pTakingWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        StopLoopingAnim(playerid);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTakingWoodTimer[playerid]);
        pTakingWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        StopLoopingAnim(playerid);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(GetTotalWeightFloat(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTakingWoodTimer[playerid]);
        pTakingWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        StopLoopingAnim(playerid);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTakingWoodTimer[playerid]);
        pTakingWoodTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        StopLoopingAnim(playerid);
        RemovePlayerAttachedObject(playerid, JOB_SLOT); // Remove Chainsaw Object
        
        PlayerVarsLumber[playerid][LumberCooldown][x] = 45;
        AccountData[playerid][pThirst] --;
        Inventory_Add(playerid, "Wood", 19793, 1);
        ShowItemBox(playerid, "Received 1x", "Wood", 19793);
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

ptask TreeCooldownUpdate[1000](playerid) 
{
    if(AccountData[playerid][pJob] == JOB_LUMBERJACK) 
    {
        for(new x = 0; x < 11; x++)
        {
            if(PlayerVarsLumber[playerid][LumberCooldown][x] > 0)
            {
                PlayerVarsLumber[playerid][LumberCooldown][x] --;
                if(PlayerVarsLumber[playerid][LumberCooldown][x] == 0)
                {
                    PlayerVarsLumber[playerid][LumberCooldown][x] = CreateDynamicSphere(TreePos[x][0],TreePos[x][1],TreePos[x][2], 2.0, -1, 10, playerid);
                    PlayerVarsLumber[playerid][LumberCooldown][x] = 0;
                }
                
                if(IsValidDynamic3DTextLabel(PlayerVarsLumber[playerid][LumberTreeLabel][x]))
                {
                    UpdateDynamic3DTextLabelText(PlayerVarsLumber[playerid][LumberTreeLabel][x], -1, sprintf(""GREEN"[Y]"WHITE" Cut Wood\n%d Seconds", PlayerVarsLumber[playerid][LumberCooldown][x]));
                }
            }
        }
    }
    return 1;
}
