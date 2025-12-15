#include <YSI\y_hooks>

new
    STREAMER_TAG_AREA:NetFisherArea[MAX_PLAYERS],
    STREAMER_TAG_MAP_ICON:NetFisherIcon[MAX_PLAYERS],
    STREAMER_TAG_PICKUP:FishermanBoatPickup[MAX_PLAYERS],
    STREAMER_TAG_3D_TEXT_LABEL:FishermanBoatLabel[MAX_PLAYERS],
    FishermanNetTimer[MAX_PLAYERS] = { -1, ... };

LoadVarsFisherman(playerid)
{
    UnloadVarsFisherman(playerid);

    if(AccountData[playerid][pJob] == JOB_FISHERMAN)
    {
        NetFisherArea[playerid] = CreateDynamicRectangle(288, -2734, 586, -2611, 0, 0, playerid);
        NetFisherIcon[playerid] = CreateDynamicMapIcon(352.4596, -2669.7722, -0.0401, 9, X11_YELLOW, 0, 0, playerid, 2000.0, MAPICON_GLOBAL, -1, 0);
        FishermanBoatPickup[playerid] = CreateDynamicPickup(1239, 23, 111.3999, -1895.6553, 2.9408, 0, 0, playerid, 50.0, -1, 0);
        FishermanBoatLabel[playerid] = CreateDynamic3DTextLabel(""LIGHTGREY"[Vehicle Rental]\n"BLUEJEGE"Boat Rental\n"GREEN"[Y]"WHITE" to take out a fishing boat", -1, 111.3999, -1895.6553, 2.9408 + 0.5, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, playerid, 15.0, -1, 0);
    }
    return 1;
}

UnloadVarsFisherman(playerid)
{
    if(IsValidDynamicArea(NetFisherArea[playerid]))
        DestroyDynamicArea(NetFisherArea[playerid]);
    
    if(IsValidDynamicMapIcon(NetFisherIcon[playerid]))
        DestroyDynamicMapIcon(NetFisherIcon[playerid]);
    
    if(IsValidDynamicPickup(FishermanBoatPickup[playerid]))
        DestroyDynamicPickup(FishermanBoatPickup[playerid]);
    
    if(IsValidDynamic3DTextLabel(FishermanBoatLabel[playerid]))
        DestroyDynamic3DTextLabel(FishermanBoatLabel[playerid]);
    
    NetFisherArea[playerid] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    NetFisherIcon[playerid] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
    FishermanBoatPickup[playerid] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
    FishermanBoatLabel[playerid] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES)
    {
        if(AccountData[playerid][pJob] == JOB_FISHERMAN)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, 111.3999, -1895.6553, 2.9408) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
            {
                Dialog_Show(playerid, FishermanBoatSpawn, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Rent a Boat",
                "Boat Type\tPrice\
                \nReefer\t$150\
                \n"YELLOW"~> Press this when you are done using the rental boat", "Rent", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, NetFisherArea[playerid]))
            {
                if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be driving a boat to cast a net!");
                if(AccountData[playerid][pJob] != JOB_FISHERMAN) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a fisherman!");
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait until the progress is complete!");

                AccountData[playerid][ActivityTime] = 1;
                FishermanNetTimer[playerid] = SetTimerEx("NetFishing", 1000, true, "d", playerid);
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "NET FISHING");
                ShowProgressBar(playerid);
            }
        }
    }
    return 1;
}

forward NetFishing(playerid);
public NetFishing(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(NetFisherArea[playerid]))
    {
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, NetFisherArea[playerid]))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You must be in the anchoring area!");
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You must be driving a boat to cast the anchor!");
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(FishermanNetTimer[playerid]);
        FishermanNetTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        AccountData[playerid][pThirst] --;
        Inventory_Add(playerid, "Ikan", 19630, 1);
        ShowItemBox(playerid, "Received 1x", "Fish", 19630);
        new rands = RandomEx(1, 51), randgaram = RandomEx(1, 3);
        switch(rands)
        {
            case 1..11:
            {
                Inventory_Add(playerid, "Garam Kristal", 1611, randgaram);
                Info(playerid, "You got "YELLOW"Crystal Salt"WHITE" as much as "YELLOW"%dx", randgaram);
            }
            case 12..31:
            {
                Inventory_Add(playerid, "Garam Kristal", 1611, 2);
                Info(playerid, "You got "YELLOW"Crystal Salt"WHITE" as much as "YELLOW"2x");
            }
            case 32..50:
            {
                Inventory_Add(playerid, "Garam Kristal", 1611, randgaram);
                Info(playerid, "You got "YELLOW"Crystal Salt"WHITE" as much as "YELLOW"%dx", randgaram);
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

Dialog:FishermanBoatSpawn(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][pJob] != JOB_FISHERMAN) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a fisherman!");
    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    switch(listitem)
    {
        case 0: // sewa
        {
            if(AccountData[playerid][pMoney] < 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");

            TakePlayerMoneyEx(playerid, 150);
            VehicleRental_Create(playerid, 453, 3600, 1, 115.6808, -1899.8322, -0.2283, 90.2587, random(255), random(255), 150, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid));
            Info(playerid, "You have successfully rented a boat, please go to the "RED"Anchor"WHITE" sign in the middle of the sea");
        }
        case 1: // Kembalikan
        {
            if(Vehicle_RentalCount(playerid) < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any rental vehicles!");
            foreach(new i : PvtVehicles) if(PlayerVehicle[i][pVehExists]) if(IsValidVehicle(PlayerVehicle[i][pVehPhysic]) && IsABoat(PlayerVehicle[i][pVehPhysic]))
            {
                if(PlayerVehicle[i][pVehOwnerID] == AccountData[playerid][pID])
                {
                    if(PlayerVehicle[i][pVehRental] != -1 && PlayerVehicle[i][pVehRentTime] != 0)
                    {
                        PlayerVehicle[i][pVehExists] = false;
                        PlayerVehicle[i][pVehRental] = -1;
                        PlayerVehicle[i][pVehOwnerID] = -1;
                        PlayerVehicle[i][pVehRentTime] = 0;

                        if(IsValidVehicle(PlayerVehicle[i][pVehPhysic])) 
                        {
                            DestroyVehicle(PlayerVehicle[i][pVehPhysic]);
                            PlayerVehicle[i][pVehPhysic] = INVALID_VEHICLE_ID;
                        }
                        
                        mysql_tquery(g_SQL, sprintf("DELETE FROM player_vehicles WHERE id = '%d'", PlayerVehicle[i][pVehID]));
                        
                        Vehicle_ResetVariable(i);
                        Iter_SafeRemove(PvtVehicles, i, i);
                    }
                }
            }

            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully returned your rental boat!");
        }
    }
    return 1;
}
