#include <YSI\y_hooks>

enum _EMiningData 
{
    MinerStoneCooldown[23], 
    STREAMER_TAG_AREA:MinerStoneArea[23],
    STREAMER_TAG_OBJECT:MinerStoneObject[23],
    STREAMER_TAG_AREA:MinerStoneWash[3],
    STREAMER_TAG_AREA:MinerStoneLebur[3],
    STREAMER_TAG_MAP_ICON:MinerStoneIcon[3],
    STREAMER_TAG_3D_TEXT_LABEL:MinerLeburText[3]
};
new PlayerMinerVars[MAX_PLAYERS][_EMiningData];

new pTimerMining[MAX_PLAYERS] = {-1, ...};
new pTimerWash[MAX_PLAYERS] = {-1, ...};
new pTimerLebur[MAX_PLAYERS] = {-1, ...};

stock const Float: MinerStonePoint[][] = 
{
    {677.4513, 931.3708, -39.8311},
    {685.1065, 926.2340, -38.9944},
    {688.9966, 920.9736, -38.6610},
    {691.2762, 914.7923, -37.9296},
    {693.8860, 910.6259, -37.8125},
    {700.6276, 899.3886, -36.8463},
    {701.8802, 892.3203, -36.2880},
    {699.7621, 884.3870, -37.1332},
    {699.0755, 875.4838, -39.6770},
    {699.5563, 863.6055, -42.2877},
    {697.8816, 857.2723, -42.9609},
    {695.1887, 851.9564, -42.9609},
    {684.3176, 831.9328, -42.9609},
    {673.0540, 816.6873, -42.9534},
    {665.7634, 808.8113, -42.9609},
    {658.1174, 804.3952, -42.9609},
    {649.3230, 803.0896, -42.9609},
    {640.6305, 803.8066, -42.9609},
    {628.0730, 804.8865, -40.5198},
    {620.2150, 807.2740, -41.0995},
    {601.0188, 810.0604, -40.1107},
    {597.3988, 819.2753, -42.7987},
    {591.0570, 832.0683, -42.4776}
};

stock MinerJobStuffs(playerid) 
{
    UnloadMinerJobStuffs(playerid);

    PlayerMinerVars[playerid][MinerLeburText][0] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Smelt Stone", -1, 1028.5682, -299.7589, 73.9975+0.4, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, playerid);
    PlayerMinerVars[playerid][MinerLeburText][1] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Smelt Stone", -1, 1033.4232, -294.6241, 73.9975+0.4, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, playerid);
    PlayerMinerVars[playerid][MinerLeburText][2] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Smelt Stone", -1, 1046.9198, -299.6190, 73.9975+0.4, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, playerid);

    PlayerMinerVars[playerid][MinerStoneIcon][0] = CreateDynamicMapIcon(686.5589, 896.8207, - 39.5803, 11, -1, 0, 0, playerid, 9999.0, MAPICON_GLOBAL, -1, 1);
    PlayerMinerVars[playerid][MinerStoneIcon][1] = CreateDynamicMapIcon(1392.2047, -317.5911, 3.1937, 11, -1, 0, 0, playerid, 9999.0, MAPICON_GLOBAL, -1, 1);
    PlayerMinerVars[playerid][MinerStoneIcon][2] = CreateDynamicMapIcon(1026.4943, -366.8631, 73.9130, 11, -1, 0, 0, playerid, 9999.0, MAPICON_GLOBAL, -1, 1);

    PlayerMinerVars[playerid][MinerStoneLebur][0] = CreateDynamicSphere(1028.5682,-299.7589,73.9975, 2.0, 0, 0, playerid);
    PlayerMinerVars[playerid][MinerStoneLebur][1] = CreateDynamicSphere(1033.4232, -294.6241, 73.9975, 2.0, 0, 0, playerid);
    PlayerMinerVars[playerid][MinerStoneLebur][2] = CreateDynamicSphere(1046.9198, -299.6190, 73.9975, 2.0, 0, 0, playerid);
    
    PlayerMinerVars[playerid][MinerStoneWash][0] = CreateDynamicRectangle(1385.6378, -280.7106, 0.9959, 2.0, -1, -1, playerid);
    PlayerMinerVars[playerid][MinerStoneWash][1] = CreateDynamicRectangle(1377.3047, -279.9306, 0.3186, 2.0, -1, -1, playerid);
    PlayerMinerVars[playerid][MinerStoneWash][2] = CreateDynamicRectangle(1391.3069, -276.5842, 0.7464, 2.0, -1, -1, playerid);

    for(new x = 0; x < 23; x++)
    {
        PlayerMinerVars[playerid][MinerStoneObject][x] = CreateDynamicObject(3930, MinerStonePoint[x][0], MinerStonePoint[x][1], MinerStonePoint[x][2], 0.000000, 0.000000, 0.000000, -1, 0, playerid, 400.00, 400.00);
        PlayerMinerVars[playerid][MinerStoneArea][x] = CreateDynamicSphere(MinerStonePoint[x][0], MinerStonePoint[x][1], MinerStonePoint[x][2], 1.5, -1, 0, playerid);
    }
    return 1;
}

UnloadMinerJobStuffs(playerid) 
{
    for(new x = 0; x < 3; x ++) 
    {
        if(DestroyDynamicArea(PlayerMinerVars[playerid][MinerStoneLebur][x]))
            PlayerMinerVars[playerid][MinerStoneLebur][x] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(PlayerMinerVars[playerid][MinerStoneIcon][x]))
            PlayerMinerVars[playerid][MinerStoneIcon][x] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        if(DestroyDynamic3DTextLabel(PlayerMinerVars[playerid][MinerLeburText][x]))
            PlayerMinerVars[playerid][MinerLeburText][x] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

    }
    
    if(DestroyDynamicArea(PlayerMinerVars[playerid][MinerStoneWash]))
        PlayerMinerVars[playerid][MinerStoneWash] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    
    for(new x = 0; x < 23; x++)
    {
        if(DestroyDynamicArea(PlayerMinerVars[playerid][MinerStoneArea][x]))
            PlayerMinerVars[playerid][MinerStoneArea][x] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
        
        if(DestroyDynamicObject(PlayerMinerVars[playerid][MinerStoneObject][x]))
            PlayerMinerVars[playerid][MinerStoneObject][x] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
    }
    return 1;
}

hook OnPlayerConnect(playerid)
{
    pTimerMining[playerid] = -1;
    pTimerWash[playerid] = -1;
    pTimerLebur[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerMining[playerid]);
    KillTimer(pTimerWash[playerid]);
    KillTimer(pTimerLebur[playerid]);
    pTimerMining[playerid] = -1;
    pTimerWash[playerid] = -1;
    pTimerLebur[playerid] = -1;
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid) 
{
    if(AccountData[playerid][pJob] == JOB_MINER && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        for(new x = 0; x < 23; x++)
        {
            if(IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneArea][x]))
            {
                if(areaid == PlayerMinerVars[playerid][MinerStoneArea][x])
                {
                    if(PlayerMinerVars[playerid][MinerStoneCooldown][x] == 0)
                    {
                        ShowKey(playerid, "Take Stone", "Y");
                    }
                }
            }
        }

        if(areaid == PlayerMinerVars[playerid][MinerStoneWash])
        {
            ShowKey(playerid, "Wash Stone", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid) 
{
    for(new x = 0; x < 23; x++) 
    {
        if(areaid == PlayerMinerVars[playerid][MinerStoneArea][x]) 
        {
            HideShortKey(playerid);
        }
    }

    if(areaid == PlayerMinerVars[playerid][MinerStoneWash])
    {
        HideShortKey(playerid);
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pJob] == JOB_MINER) 
        {
            for(new x = 0; x < 23; x++) 
            {
                if(IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneArea][x])) 
                {
                    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
                    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
                    if(PlayerMinerVars[playerid][MinerStoneCooldown][x] != 0) return 0;
                    //pTimerMining[playerid] = SetTimerEx("MinerStoneTake", 1000, true, "dd", playerid, x);
                    //PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENAMBANG");
                    //ShowProgressBar(playerid);
                    for(new txd = 0; txd < 2; txd++)
					{
						PlayerTextDrawShow(playerid, NambangBatuTD[playerid][txd]);
					}
                    new randbatu=random(10);
			    	switch(randbatu)
			    	{
						case 0:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][2]);
						}
						case 1:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][3]);
						}
						case 2:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][4]);
						}
						case 3:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][5]);
						}
						case 4:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][6]);
						}
						case 5:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][7]);
						}
						case 6:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][8]);
						}
						case 7:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][9]);
						}
						case 8:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][10]);
						}
						case 9:
						{
							PlayerTextDrawShow(playerid, NambangBatuTD[playerid][11]);
						}
					}
                    HideShortKey(playerid);
                    SelectTextDraw(playerid, COLOR_LOGS);
                    ApplyAnimation(playerid, "RIOT", "RIOT_ANGRY_B", 4.1, 1, 0, 0, 0, 0, 1);
                    SetPlayerAttachedObject(playerid, 9, 19631, 6, 0.028, -0.127, 0.021, 95.800, 94.400, -85.000, 1.000, 1.000, 1.000);
                }
            }

            if(IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneWash]))
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
                if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
                if(Inventory_Count(playerid, "Dirty Stone") < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough dirty stones! (Min: 5)");

                AccountData[playerid][ActivityTime] = 1;
                pTimerWash[playerid] = SetTimerEx("MinerWashing", 1000, true, "d", playerid);
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "WASHING STONE");
                ShowProgressBar(playerid);
                HideShortKey(playerid);
                ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            }

            for(new x = 0; x < 3; x++)
            {
                if(IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneLebur][x]))
                {
                    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
                    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
                    if(!PlayerHasItem(playerid, "Clean Stone")) return ShowTDN(playerid, NOTIFICATION_WARNING, "You don't have any clean stones");

                    AccountData[playerid][ActivityTime] = 1;
                    pTimerLebur[playerid] = SetTimerEx("MinerLebur", 1000, true, "dd", playerid, x);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SMELTING STONE");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
            }
        }
    }
    return 1;
}

forward MinerStoneTake(playerid, t);
public MinerStoneTake(playerid, t) 
{
    if(t < 0 || t >= 31) return 0;
    
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerMining[playerid]);
        pTimerMining[playerid] = -1;
        AccountData[playerid][pNambangBatu] = 0;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }
    
    if(!IsValidDynamicArea(PlayerMinerVars[playerid][MinerStoneArea][t]))
    {
        KillTimer(pTimerMining[playerid]);
        pTimerMining[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        AccountData[playerid][pNambangBatu] = 0;
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneArea][t]))
    {
        KillTimer(pTimerMining[playerid]);
        pTimerMining[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        AccountData[playerid][pNambangBatu] = 0;
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTimerMining[playerid]);
        pTimerMining[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        AccountData[playerid][pNambangBatu] = 0;
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(AccountData[playerid][pInjured]) 
    {
        ShowTDN(playerid, NOTIFICATION_WARNING, "You are unconscious");
        KillTimer(pTimerMining[playerid]);
        pTimerMining[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        AccountData[playerid][pNambangBatu] = 0;
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 10)
    {
        KillTimer(pTimerMining[playerid]);
        pTimerMining[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        AccountData[playerid][pNambangBatu] = 0;
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, 9);

        if(DestroyDynamicArea(PlayerMinerVars[playerid][MinerStoneArea][t]))
            PlayerMinerVars[playerid][MinerStoneArea][t] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
        
        PlayerMinerVars[playerid][MinerStoneCooldown][t] = 45;
        AccountData[playerid][pThirst] --;

        new rands = RandomEx(1, 101), randbatu = RandomEx(1, 3);
        if(GetTotalWeightFloat(playerid) > 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

        switch(rands) 
        {
            case 1..79:
            {
                Inventory_Add(playerid, "Dirty Stone", 3930, randbatu);
                ShowItemBox(playerid, sprintf("Received %dx", randbatu), "Dirty Stone", 3930);
            }
            case 80..100:
            {
                Inventory_Add(playerid, "Dirty Stone", 3930, 1);

                new randv = RandomEx(1, 4);
                Inventory_Add(playerid, "Material", 19843, randv); // Item name is likely a variable, but translating for clarity
                ShowItemBox(playerid, sprintf("Received %dx", randv), "Material", 19843); // Item name is likely a variable, but translating for clarity
                ShowItemBox(playerid, "Received 1x", "Dirty Stone", 3930);
            }
        }
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/10;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        PlayerPlayNearbySound(playerid, 1135);
        return 0;
    }
    return 1;
}

forward MinerWashing(playerid);
public MinerWashing(playerid) 
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerWash[playerid]);
        pTimerWash[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(PlayerMinerVars[playerid][MinerStoneWash]))
    {
        KillTimer(pTimerWash[playerid]);
		pTimerWash[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneWash]))
    {
        KillTimer(pTimerWash[playerid]);
		pTimerWash[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured]) 
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTimerWash[playerid]);
		pTimerWash[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTimerWash[playerid]);
		pTimerWash[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 8)
    {
        KillTimer(pTimerWash[playerid]);
		pTimerWash[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        if(GetTotalWeightFloat(playerid) > 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

        Inventory_Remove(playerid, "Dirty Stone", 5);
        Inventory_Add(playerid, "Clean Stone", 2936, 5);
        ShowItemBox(playerid, "Removed 5x", "Dirty Stone", 3930);
        ShowItemBox(playerid, "Received 5x", "Clean Stone", 2936);
        
        AccountData[playerid][pThirst] --;
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/8;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward MinerLebur(playerid, t);
public MinerLebur(playerid, t)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(PlayerMinerVars[playerid][MinerStoneLebur][t])) 
    {
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerMinerVars[playerid][MinerStoneLebur][t]))
    {
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Clean Stone"))
    {
        ShowTDN(playerid, NOTIFICATION_WARNING, "You don't have any clean stones!");
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 6)
    {
        KillTimer(pTimerLebur[playerid]);
        pTimerLebur[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        new rands = RandomEx(1, 71), randbesi = RandomEx(1, 3);
        new randtembaga = RandomEx(1, 2), randemas = RandomEx(1, 2);
        if(GetTotalWeightFloat(playerid) > 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        switch(rands) 
        {
            case 1..50:
            {
                Inventory_Remove(playerid, "Clean Stone");
                Inventory_Add(playerid, "Iron", 19809, randbesi);
                Inventory_Add(playerid, "Copper", 11748, randtembaga);
                ShowItemBox(playerid, sprintf("Received %dx", randbesi), "Iron", 19809);
                ShowItemBox(playerid, sprintf("Received %dx", randtembaga), "Copper", 11748);
            }
            case 51..55:
            {
                Inventory_Remove(playerid, "Clean Stone");
                Inventory_Add(playerid, "Gold", 19941, randemas);
                ShowItemBox(playerid, sprintf("Received %dx", randemas), "Gold", 19941);
            }
            case 56..58:
            {
                Inventory_Remove(playerid, "Clean Stone");
                Inventory_Add(playerid, "Diamond", 19941, 1);
                ShowItemBox(playerid, "Received 1x", "Diamond", 19941);
            }
            case 59..70:
            {
                Inventory_Remove(playerid, "Clean Stone");
                Inventory_Add(playerid, "Copper", 11748, randtembaga);
                ShowItemBox(playerid, sprintf("Received %dx", randtembaga), "Copper", 11748);
            }
        }
        AccountData[playerid][pThirst] --;
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;
        
        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/6;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

ptask MinerStoneCooldownUpdate[1000](playerid) 
{
    if(AccountData[playerid][pJob] == JOB_MINER) 
    {
        for(new x = 0; x < 23; x++)
        {
            if(PlayerMinerVars[playerid][MinerStoneCooldown][x] > 0)
            {
                PlayerMinerVars[playerid][MinerStoneCooldown][x] --;
                if(PlayerMinerVars[playerid][MinerStoneCooldown][x] == 0)
                {
                    PlayerMinerVars[playerid][MinerStoneArea][x] = CreateDynamicSphere(MinerStonePoint[x][0], MinerStonePoint[x][1], MinerStonePoint[x][2], 1.5, -1, 10, playerid);
                    PlayerMinerVars[playerid][MinerStoneCooldown][x] = 0;
                }
            }
        }
    }
    return 1;
}
