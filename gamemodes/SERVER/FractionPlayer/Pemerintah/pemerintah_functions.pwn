#include <YSI\y_hooks>

enum e_pemerstuff
{
    Float:PemerGaragePOS[3],
    Float:PemerSpawnPOS[4],

    STREAMER_TAG_AREA:PemerDuty,
    STREAMER_TAG_AREA:PemerBrankas,
    STREAMER_TAG_AREA:PemerLocker,
    STREAMER_TAG_AREA:PemerDesk,
    STREAMER_TAG_AREA:PemerGarage,
};
new PemerStuff[e_pemerstuff];
new PemerObject[MAX_PLAYERS][5];

new const PemerintahRank[9][] = {
    "N/A",
    "Intern",
    "Staff",
    "Staff Senior",
    "Deputy Division Head",
    "Division Head",
    "Regional Secretary",
    "Deputy Governor",
    "Governor"
};

VarsDoorPemerintah()
{
    PemerStuff[PemerDuty] = CreateDynamicSphere(1480.8949,-1804.7090,13.6628, 2.0, -1, -1, -1);
    PemerStuff[PemerBrankas] = CreateDynamicSphere(1508.8230,-1812.8845,13.7228, 2.0, -1, -1, -1);
    PemerStuff[PemerLocker] = CreateDynamicSphere(1510.6874,-1810.7745,13.7228, 2.0, -1, -1, -1);
    PemerStuff[PemerDesk] = CreateDynamicSphere(1507.1232,-1812.9769,13.7228, 2.0, -1, -1, -1);
    PemerStuff[PemerGarage] = CreateDynamicSphere(1446.7627,-1778.5876,13.5669, 2.0, -1, -1, -1);
    PemerStuff[PemerGaragePOS][0] = 1446.7627;
    PemerStuff[PemerGaragePOS][1] = -1778.5876;
    PemerStuff[PemerGaragePOS][2] = 13.5669;
    
    PemerStuff[PemerSpawnPOS][0] = 1442.8435;
    PemerStuff[PemerSpawnPOS][1] = -1771.3380;
    PemerStuff[PemerSpawnPOS][2] = 13.5669;
    PemerStuff[PemerSpawnPOS][3] = 273.9699;
}

hook OnGameModeInit()
{
    VarsDoorPemerintah();
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pFaction] == FACTION_GOVERNMENT)
        {
            if(IsPlayerInDynamicArea(playerid, PemerStuff[PemerDuty]))
            {
                if(!AccountData[playerid][pDutyPemerintah])
                {
                    AccountData[playerid][pDutyPemerintah] = true;
                    AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "i", playerid);
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~g~On Duty~w~ as Government Staff");
                }
                else 
                {
                    AccountData[playerid][pDutyPemerintah] = false;
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~r~Off Duty~w~ as Government Staff");
                }
                RefreshFactionMap(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, PemerStuff[PemerLocker]) && AccountData[playerid][pDutyPemerintah])
            {
                ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_LOCKER, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Locker",
                "Civilian Clothes\n"GRAY"Duty Uniform", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PemerStuff[PemerDesk]) && AccountData[playerid][pDutyPemerintah])
            {
                if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Regional Secretary rank required to access the boss desk!");

                ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_BOSDESK, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Bos Desk",
                "Invite\
                \n"GRAY"Manage Position\
                \nKick\
                \n"GRAY"View Members\
                \nFinancial Balance\
                \n"GRAY"Deposit Balance\
                \nWithdraw Balance", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PemerStuff[PemerBrankas]) && AccountData[playerid][pDutyPemerintah])
            {
                if(NearPlayerOpenStorage(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "A nearby player is opening the safe!");
                
                AccountData[playerid][menuShowed] = true;
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                "Store Item\n"GRAY"Retrieve Item", "Select", "Cancel");
            }

            if(IsPlayerInRangeOfPoint(playerid, 2.0, PemerStuff[PemerGaragePOS][0], PemerStuff[PemerGaragePOS][1], PemerStuff[PemerGaragePOS][2]) && AccountData[playerid][pDutyPemerintah])
            {
                ShowPlayerDialog(playerid, DIALOG_PEMER_GARAGE, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Garage",
                "Take Out Vehicle\
                \n"GRAY"Store Vehicle\
                \nBuy Vehicle\
                \n"GRAY"Delete Vehicle", "Select", "Cancel");
            }
        }
    }
    return 1;
}
//----------------------------------------------
hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    static icsr[1024];
    switch(dialogid)
    {
        case DIALOG_PEMER_GARAGE:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the City Government!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0:// Take Out Vehicle
                {
                    if(!CountPlayerFactVehInGarage(playerid, FACTION_GOVERNMENT)) return ShowTDN(playerid, NOTIFICATION_WARNING, "You do not have any vehicles stored in this garage!");

                    new id, count = CountPlayerFactVehInGarage(playerid, FACTION_GOVERNMENT), lstr[596];
                    format(lstr, sizeof(lstr), "No\tVehicle Model\tPlate Number\n");
                    for(new itt; itt < count; itt++)
                    {
                        id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_GOVERNMENT);
                        if(itt == count)
                        {
                            format(lstr, sizeof(lstr), "%s%d\t%s\t%s", lstr, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                        }
                        else format(lstr, sizeof(lstr), "%s%d\t%s\t%s\n", lstr, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                    }
                    ShowPlayerDialog(playerid, DIALOG_PEMER_GARAGE_TAKEOUT, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Garage", lstr, "Select", "Cancel");
                }
                case 1:// Store Vehicle
                {
                    new carid = -1, bool: foundnearby = false;
                    if((carid = Vehicle_Nearest(playerid, 15.0)) != -1)
                    {
                        if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
                        if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in the Faction garage!");
                        if(PlayerVehicle[carid][pVehFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a Government vehicle!");
                        Vehicle_GetStatus(carid);
                        PlayerVehicle[carid][pVehFactStored] = FACTION_GOVERNMENT;

                        foundnearby = true;

                        if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
                        {
                            DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
                            SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

                            DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
                            PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
                        }
                    }
                    if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no Government vehicles of yours nearby!");
                }
                case 2:// Buy Vehicle
                {
                    ShowPlayerDialog(playerid, DIALOG_PEMER_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Buy Vehicle",
                    "Model\
                    \nStretch\
                    \n"GRAY"Stratum\
                    \nHustler", "Select", "Cancel");
                }
                case 3:// Delete Vehicle
                {
                    new frmtdel[158];
                    mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 2 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
                    mysql_query(g_SQL, frmtdel);

                    new rows = cache_num_rows();
                    if(rows)
                    {
                        new list[255], havpid, havmod;
                        
                        format(list, sizeof(list), "Database ID\tModel\n");
                        for(new x; x < rows; ++x)
                        {
                            cache_get_value_name_int(x, "id", havpid);
                            cache_get_value_name_int(x, "PVeh_ModelID", havmod);

                            format(list, sizeof(list), "%s%d\t%s\n", list, havpid, GetVehicleModelName(havmod));
                        }
                        ShowPlayerDialog(playerid, DIALOG_PEMER_GARAGE_DELETE, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Delete Vehicle", "You do not have a Government vehicle.", "Close", "");
                    }
                }
            }
        }
        case DIALOG_PEMER_GARAGE_TAKEOUT:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Government member.");
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out.");

            new id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_GOVERNMENT);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");
            
            if(!IsPlayerInRangeOfPoint(playerid, 3.0, PemerStuff[PemerGaragePOS][0], PemerStuff[PemerGaragePOS][1], PemerStuff[PemerGaragePOS][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Government Garage!");
            if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
            PlayerVehicle[id][pVehParked] = -1;
            PlayerVehicle[id][pVehHouseGarage] = -1;
            PlayerVehicle[id][pVehHelipadGarage] = -1;
            PlayerVehicle[id][pVehFamiliesGarage] = -1;
            PlayerVehicle[id][pVehFactStored] = -1;

            if(PlayerVehicle[id][pVehLocked])
                PlayerVehicle[id][pVehLocked] = false;

            PlayerVehicle[id][pVehPos][0] = PemerStuff[PemerSpawnPOS][0];
            PlayerVehicle[id][pVehPos][1] = PemerStuff[PemerSpawnPOS][1];
            PlayerVehicle[id][pVehPos][2] = PemerStuff[PemerSpawnPOS][2];
            PlayerVehicle[id][pVehPos][3] = PemerStuff[PemerSpawnPOS][3];

            OnPlayerVehicleRespawn(id);

            SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
        }
        case DIALOG_PEMER_GARAGE_DELETE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the City Government!");

            new frmtdel[158], Cache:execute;
            mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 2 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
            execute = mysql_query(g_SQL, frmtdel, true);
            if(cache_num_rows())
            {
                new hapvid, hapmods, kckstr[225], strgbg[128];

                if(listitem >= 0 && listitem < cache_num_rows())
                {
                    cache_get_value_name_int(listitem, "id", hapvid);
                    cache_get_value_name_int(listitem, "PVeh_ModelID", hapmods);

                    format(kckstr, sizeof(kckstr), "You have successfully deleted the vehicle:\
                    \nDatabase ID: %d\
                    \nModel: %s", hapvid, GetVehicleModelName(hapmods));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Delete Vehicle", kckstr, "Close", "");

                    new pvid = GetFactionVehicleIDFromListitem(playerid, listitem, FACTION_GOVERNMENT);

                    PlayerVehicle[pvid][pVehExists] = false;
                    if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                        PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }
                    mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `id` = %d", hapvid);
                    mysql_tquery(g_SQL, strgbg);

                    Iter_SafeRemove(PvtVehicles, pvid, pvid);
                }
            }
            cache_delete(execute);
        }
        case DIALOG_PEMER_GARAGE_BUY:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Government member.");
            if(!IsPlayerInDynamicArea(playerid, PemerStuff[PemerGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Government Garage.");

            // new count = 0;
            // foreach(new carid : PvtVehicles)
            // {
            //     if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
            //         count ++;
            // }
            // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your vehicle slot is full!");

            switch(listitem)
            {
                case 0: //stretch
                {
                    VehicleFaction_Create(playerid, 409, FACTION_GOVERNMENT, PemerStuff[PemerSpawnPOS][0], PemerStuff[PemerSpawnPOS][1], PemerStuff[PemerSpawnPOS][2], PemerStuff[PemerSpawnPOS][3], 6, 6, 8000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 1: //stratum
                {
                    VehicleFaction_Create(playerid, 561, FACTION_GOVERNMENT, PemerStuff[PemerSpawnPOS][0], PemerStuff[PemerSpawnPOS][1], PemerStuff[PemerSpawnPOS][2], PemerStuff[PemerSpawnPOS][3], 6, 6, 5000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 2: //Hustler
                {
                    VehicleFaction_Create(playerid, 545, FACTION_GOVERNMENT, PemerStuff[PemerSpawnPOS][0], PemerStuff[PemerSpawnPOS][1], PemerStuff[PemerSpawnPOS][2], PemerStuff[PemerSpawnPOS][3], 6, 6, 5000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
            }
        }
        case DIALOG_PEMERVAULT:
        {
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) 
            {
                AccountData[playerid][menuShowed] = false;   
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the City Government.");
            }
            switch(listitem)
            {
                case 0: //deposit
                {
                    FactionBrankas[playerid][factionBrankasID] = 0;
                    FactionBrankas[playerid][factionBrankasTemp] = EOS;
                    FactionBrankas[playerid][factionBrankasModel] = 0;
                    FactionBrankas[playerid][factionBrankasQuant] = 0;

                    new str[1218], amounts, itemname[64], tss[125];
                    format(str, sizeof(str), "Item Name\tAmount\tWeight (-/-)\n");
                    mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
                    mysql_query(g_SQL, tss);
                    new rows = cache_num_rows();
                    if(rows) 
                    {
                        for(new x; x < rows; ++x)
                        {
                            cache_get_value_name(x, "invItem", itemname);
                            cache_get_value_name_int(x, "invQuantity", amounts);

                            format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe", str, "Select", "Cancel");
                    }
                    else 
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                        "You don't have any items to store!", "Close", "");
                    }
                }
                case 1: //withdraw
                {
                    new str[4036], amounts, itemname[64];
                    format(str, sizeof(str), "Item Name\tAmount\tWeight (-/-)\n");
                    mysql_query(g_SQL, "SELECT * FROM `pemerintah_brankas` WHERE `PID`=0");
                    if(cache_num_rows() > 0)
                    {
                        for(new x; x < cache_num_rows(); ++x)
                        {
                            cache_get_value_name(x, "Item", itemname);
                            cache_get_value_name_int(x, "Quantity", amounts);

                            format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe", str, "Select", "Cancel");
                    }
                    else 
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                        "There are no items in the safe at the moment!", "Close", "");
                    }
                }
            }
        }
        case DIALOG_PEMERVAULT_DEPOSIT:
        {
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            }

            if(listitem == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item!");
            }

            new tss[128];
            mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID` = %d", AccountData[playerid][pID]);
            mysql_query(g_SQL, tss);
            if(cache_num_rows() > 0)
            {
                cache_get_value_name(listitem, "invItem", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "invModel", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "invQuantity", FactionBrankas[playerid][factionBrankasQuant]);

                new shstr[528];
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
            }
        }
        case DIALOG_PEMERVAULT_IN:
        {
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nCannot be empty!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext);
            Inventory_Remove(playerid, FactionBrankas[playerid][factionBrankasTemp], quantity);
            ShowItemBox(playerid, sprintf("Removed %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

            new invstr[1028];
            mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `pemerintah_brankas` WHERE `PID`=0 AND `Item` = '%s'", FactionBrankas[playerid][factionBrankasTemp]);
            mysql_query(g_SQL, shstr);
            new rows = cache_num_rows();
            if(rows > 0)
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `pemerintah_brankas` SET `Quantity` = `Quantity` + %d WHERE `PID` = 0 AND `Item`='%s'", quantity, FactionBrankas[playerid][factionBrankasTemp]);
                mysql_tquery(g_SQL, invstr, "OnPemerintahDeposit", "i", playerid);
            }
            else 
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `pemerintah_brankas` SET `PID`=0, `Item`='%s', `Model`=%d, `Quantity`=%d", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
                mysql_tquery(g_SQL, invstr, "OnPemerintahDeposit", "i", playerid);
            }
            AccountData[playerid][menuShowed] = false;
        }
        case DIALOG_PEMERVAULT_WITHDRAW:
        {
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            }

            if(listitem == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item!");
            }

            new shstr[1218];
            mysql_query(g_SQL, "SELECT * FROM `pemerintah_brankas` WHERE `PID`=0");
            if(cache_num_rows() > 0)
            {
                cache_get_value_name_int(listitem, "ID", FactionBrankas[playerid][factionBrankasID]);
                cache_get_value_name(listitem, "Item", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "Model", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "Quantity", FactionBrankas[playerid][factionBrankasQuant]);

                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
            }
            else 
            {
                AccountData[playerid][menuShowed] = false;
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                "This safe is empty!", "Close", "");
            }
        }
        case DIALOG_PEMERVAULT_OUT:
        {
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nCannot be empty!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nOnly numbers are allowed!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nInvalid amount!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_PEMERVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext), jts[150];

            if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Inventory anda telah penuh!"), AccountData[playerid][menuShowed] = false;

            FactionBrankas[playerid][factionBrankasQuant] -= quantity;
            if(FactionBrankas[playerid][factionBrankasQuant] > 0)
            {
                mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `pemerintah_brankas` SET `Quantity`=%d WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasQuant], FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            else 
            {
                mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `pemerintah_brankas` WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            Inventory_Add(playerid, FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);
        
            FactionBrankas[playerid][factionBrankasID] = 0;
            FactionBrankas[playerid][factionBrankasTemp] = EOS;
            FactionBrankas[playerid][factionBrankasModel] = 0;
            FactionBrankas[playerid][factionBrankasQuant] = 0;
            AccountData[playerid][menuShowed] = false;
        }
        case DIALOG_PEMERINTAH_BOSDESK:
        {
            if(!response) return 0;
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Nexodus City Government!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0: //invite
                {
                    new frmxt[522], count = 0;

                    foreach(new i : Player) if(i != playerid) if(IsPlayerNearPlayer(playerid, i, 1.5))
                    {
                        format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
                        NearestPlayer[playerid][count++] = i;
                    }
                    
                    if(count == 0)
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Invite",
                        "There is no one around you!", "Close", "");
                    }

                    ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_INVITE, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Invite", frmxt, "Select", "Cancel");
                }
                case 1:// Manage Offline / Online Position
                {
                    mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 2 ORDER BY Char_FactionRank DESC");

                    new rows = cache_num_rows();
                    if(rows)
                    {
                        new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

                        format(shstr, sizeof(shstr), "Nama\tRank\tLast Online\n");
                        for(new i; i < rows; ++i)
                        {
                            cache_get_value_name(i, "Char_Name", fckname);
                            cache_get_value_name_int(i, "Char_FactionRank", fckrank);
                            cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                            format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, PemerintahRank[fckrank], fcklastlogin);
                        }
                        ShowPlayerDialog(playerid, DIALOG_PEMERSETRANK, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Set Position", shstr, "Select", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Set Position", "No Government Members!", "Close", "");
                    }
                }
                case 2:// Kick Offline / Online
                {
                    mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 2 ORDER BY Char_FactionRank DESC");

                    new rows = cache_num_rows();
                    if(rows)
                    {
                        new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

                        format(shstr, sizeof(shstr), "Nama\tRank\tLast Online\n");
                        for(new i; i < rows; ++i)
                        {
                            cache_get_value_name(i, "Char_Name", fckname);
                            cache_get_value_name_int(i, "Char_FactionRank", fckrank);
                            cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                            format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, PemerintahRank[fckrank], fcklastlogin);
                        }
                        ShowPlayerDialog(playerid, DIALOG_PEMERKICKMEMBER, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Kick Member", shstr, "Select", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Kick Member", "No Government Members!", "Close", "");
                    }
                }
                case 3:// Check Duty Members
                {
                    new duty[128], lstr[1024];
                    format(lstr, sizeof lstr, "Nama\tRank\tStatus Duty\n");
                    foreach(new i : Player) {
                        if(AccountData[i][pFaction] == FACTION_GOVERNMENT) {
                            switch(AccountData[i][pDutyPemerintah])
                            {
                                case 0:
                                {
                                    duty = ""ORANGE"Off Duty";
                                }
                                case 1:
                                {
                                    duty = ""GREEN"On Duty";
                                }
                            }
                            format(lstr, sizeof lstr, "%s%s(%d)\t%s\t%s", lstr, GetRPName(i), i, GetFactionRank(i), duty);
                            format(lstr, sizeof lstr, "%s\n", lstr);
                        }
                    }
                    format(lstr, sizeof lstr, "%s\n", lstr);
                    Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Members", lstr, "Close", "");
                }
                case 4: // Check Finances
                {
                    new frmxt[158];
                    format(frmxt, sizeof(frmxt), "The Nexodus Regional Government currently has a balance of:\
                    \n"DARKGREEN"%s", FormatMoney(PemerintahMoneyVault));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Money", frmxt, "Close", "");
                }
                case 5:// Deposit Money
                {
                    ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_DEPOSIT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pemerintah Deposit",
                    "Please enter the deposit amount for the financial balance:", "Input", "Cancel");
                }
                case 6: // Withdraw Money
                {
                    ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_WITHDRAW, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pemerintah Withdraw",
                    "Please enter the cash withdrawal amount from the financial balance:", "Input", "Cancel");
                }
            }
        }
        case DIALOG_PEMERINTAH_DEPOSIT:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Nexodus Government!");
            if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy Governor rank required to access the desk!");
            new depocash = strval(inputtext), frmtmny[128];
            if(depocash > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
            if(depocash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for deposit!");
            TakePlayerMoneyEx(playerid, depocash);
            PemerintahMoneyVault += depocash;
            mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `pemerintahmoneyvault` = %d WHERE `ID` = 0", PemerintahMoneyVault);
            mysql_tquery(g_SQL, frmtmny);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully deposited %s to the Nexodus Government", FormatMoney(depocash)));
        } 
        case DIALOG_PEMERINTAH_WITHDRAW:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Nexodus Government!");
            if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy Governor rank required to access the desk!");
            new withdrawcash = strval(inputtext), frmtmny[128];
            if(withdrawcash > PemerintahMoneyVault) return ShowTDN(playerid, NOTIFICATION_ERROR, "The company does not have that much money!");
            if(withdrawcash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for withdrawal!");
            PemerintahMoneyVault -= withdrawcash;
            GivePlayerMoneyEx(playerid, withdrawcash);

            mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `pemerintahmoneyvault` = %d WHERE `ID` = 0", PemerintahMoneyVault);
            mysql_tquery(g_SQL, frmtmny);

            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], withdrawcash, "Pemerintah");

            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully withdrawn %s from the Nexodus Government", FormatMoney(withdrawcash)));
        }
        case DIALOG_PEMERINTAH_INVITE:
        {
            if(!response) return 0;
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Nexodus City Government!");
            if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy Governor rank required to access the boss desk!");

            new targetid = NearestPlayer[playerid][listitem];
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            AccountData[targetid][pFaction] = FACTION_GOVERNMENT;
            AccountData[targetid][pFactionRank] = 1;
            RefreshFactionMap(targetid);
            mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction` = 2, `Char_FactionRank` = 1 WHERE `pID` = %d", AccountData[targetid][pID]);
            mysql_tquery(g_SQL, icsr);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully invited %s to the faction", AccountData[targetid][pName]));
        }
        case DIALOG_PEMERKICKMEMBER:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Nexodus Government!");
            if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy Governor rank required to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 2 ORDER BY `Char_FactionRank` DESC");
            if(cache_num_rows())
            {
                new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225];

                cache_get_value_name_int(listitem, "pID", pidrow);
                cache_get_value_name(listitem, "Char_Name", fckname);
                cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
                cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot kick a rank higher than yours!");

                /* Vehicle pribadi yg milik faction di cek*/
                new strgbg[158];
                mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 2", pidrow);
                mysql_tquery(g_SQL, strgbg);

                foreach(new i : Player)
                {
                    if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
                    {
                        AccountData[i][pFaction] = 0;
                        AccountData[i][pFactionRank] = 0;

                        //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik dihapus
                        foreach(new pvid : PvtVehicles)
                        {
                            if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                            {
                                if(PlayerVehicle[pvid][pVehFaction] == FACTION_GOVERNMENT)
                                {
                                    PlayerVehicle[pvid][pVehExists] = false;

                                    if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                                    {
                                        DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                                        SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                                        DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                                        PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                                    }

                                    Iter_SafeRemove(PvtVehicles, pvid, pvid);
                                }
                            }
                        }
                        if(AccountData[i][pDutyPemerintah])
                            AccountData[i][pDutyPemerintah] = false;
                        if(AccountData[i][pUsingUniform])
                            AccountData[i][pUsingUniform] = false;
                        SetPlayerSkin(i, AccountData[i][pSkin]);
                        RefreshFactionMap(i);
                        ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the Nexodus Government faction!");
                    }
                }
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
                mysql_tquery(g_SQL, icsr);
                format(kckstr, sizeof(kckstr), "You have successfully kicked a member:\n \
                Name: %s\n\
                Rank: %s\n\
                Last Online: %s", fckname, PemerintahRank[fckrank], fcklastlogin);
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Kick Member",
                kckstr, "Close", "");

                AccountData[playerid][pTempSQLFactMemberID] = -1;
                AccountData[playerid][pTempSQLFactRank] = 0;
            }
        }
        case DIALOG_PEMERSETRANK:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Nexodus Government!");
            if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy Governor rank required to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 2 ORDER BY `Char_FactionRank` DESC");
            new rows = cache_num_rows();
            if(rows)
            {
                cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
                cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot set a position for a rank higher than yours!");
                ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEMERINTAH, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Manage Position", \
                "Please select the position to be set (enter numbers only):\n\
                1. Intern\n\
                2. Staff\n\
                3. Staff Senior\n\
                4. Deputy Division Head\n\
                5. Division Head\n\
                6. Regional Secretary\n\
                7. Deputy Governor\n\
                8. Governor", "Set", "Cancel");
            }
        }
        case DIALOG_RANK_SET_PEMERINTAH:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Nexodus Government!");
            if(AccountData[playerid][pFactionRank] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy Governor Rank required to access the Boss Desk!");

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEMERINTAH, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Manage Position", \
            "Error: Cannot be empty!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Intern\n\
            2. Staff\n\
            3. Staff Senior\n\
            4. Deputy Division Head\n\
            5. Division Head\n\
            6. Regional Secretary\n\
            7. Deputy Governor\n\
            8. Governor", "Set", "Cancel");

            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEMERINTAH, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Manage Position", \
            "Error: Only numbers can be entered!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Intern\n\
            2. Staff\n\
            3. Staff Senior\n\
            4. Deputy Division Head\n\
            5. Division Head\n\
            6. Regional Secretary\n\
            7. Deputy Governor\n\
            8. Governor", "Set", "Cancel");

            if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFactionRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEMERINTAH, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Manage Position", \
            "Error: Cannot be set to a rank lower than 1 or higher than your own!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Intern\n\
            2. Staff\n\
            3. Staff Senior\n\
            4. Deputy Division Head\n\
            5. Division Head\n\
            6. Regional Secretary\n\
            7. Deputy Governor\n\
            8. Governor", "Set", "Cancel");

            new affah[128];
            mysql_format(g_SQL, affah, sizeof(affah), "UPDATE `player_characters` SET `Char_FactionRank`=%d WHERE `pID`=%d", strval(inputtext), AccountData[playerid][pTempSQLFactMemberID]);
            mysql_tquery(g_SQL, affah);

            foreach(new i : Player)
            {
                if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && AccountData[playerid][pTempSQLFactMemberID] == AccountData[i][pID])
                {
                    AccountData[i][pFactionRank] = strval(inputtext);
                    ShowTDN(i, NOTIFICATION_INFO, "Your new position in the faction has been changed.");
                }
            }

            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the faction position of that player.");
            return 1;
        }
        case DIALOG_PEMERINTAH_PANEL:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Nexodus City Government!");
            new targetid = AccountData[playerid][pTarget];
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot use the Panel!");
            switch(listitem)
            {
                case 0:// Identity Card
                {
                    CekIdentitas(playerid, targetid);
                }
                case 1:// Cek Invoice
                {
                    PeriksaInvoice(playerid, targetid);
                }
                case 2:// Give Invoice
                {
                    GivePlayerInvoice(playerid, targetid);
                }
                case 3:// Drag
                {
                    CarryPlayerNearest(playerid, targetid);
                }
                case 4:
                {
                    new oncarry = IsDragging[playerid];
                    TogglePlayerControllable(oncarry, true);
                    AccountData[oncarry][pDraggedBy] = INVALID_PLAYER_ID;
                    IsDragging[playerid] = INVALID_PLAYER_ID;
                    SendRPMeAboveHead(playerid, "releases the drag", X11_LIGHTGREEN);
                }
                case 5:
                {
                    if(!AccountData[targetid][pCuffed])
                    {
                        AccountData[targetid][pCuffed] = true;
                        SetPlayerSpecialAction(targetid, SPECIAL_ACTION_CUFFED);
                        SendRPMeAboveHead(playerid, "cuffs the person in front", X11_PLUM1);
                        ShowTDN(targetid, NOTIFICATION_WARNING, "You are being cuffed");
                    }
                    else ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already cuffed");
                }
                case 6:
                {
                    if(AccountData[targetid][pCuffed])
                    {
                        AccountData[targetid][pCuffed] = 0;
                        SetPlayerSpecialAction(targetid, SPECIAL_ACTION_NONE);
                        ClearAnimations(targetid, 1);
                        SendRPMeAboveHead(playerid, "removes the cuffs", X11_PLUM1);
                        ShowTDN(targetid, NOTIFICATION_WARNING, "Your cuffs have been removed");
                    }
                }
                case 7:// Check blacklist
                {
                    ShowDurringBlacklist(playerid, targetid);
                }
            }
        }
        case DIALOG_PEMERINTAH_LOCKER:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Nexodus City Government!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0://
                {
                    SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
                    AccountData[playerid][pUsingUniform] = false;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "You changed into Civilian Clothes!");
                }
                case 1:// Switch Clothes
                {
                    if(AccountData[playerid][pGender] == 1) {
                        ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_LOCKERMALE, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Duty Uniform", ""WHITE"Government 1\n"GRAY"Government 2\n"WHITE"Government 3", "Select", "Cancel");
                    } else {
                        ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_LOCKERFEMALE, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Clothes Dinas", ""WHITE"Pemerintah 1\n"GRAY"Pemerintah 2", "Select", "Cancel");
                    }
                }
            }
        }
        case DIALOG_PEMERINTAH_LOCKERMALE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Nexodus City Government!");
            
            switch(listitem)
            {
                case 0: AccountData[playerid][pUniform] = 295;
                case 1: AccountData[playerid][pUniform] = 164;
                case 2: AccountData[playerid][pUniform] = 228;
            }
            SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
            AccountData[playerid][pUsingUniform] = true;
        }
        case DIALOG_PEMERINTAH_LOCKERFEMALE:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Nexodus City Government!");
            
            switch(listitem)
            {
                case 0: AccountData[playerid][pUniform] = 150;
                case 1: AccountData[playerid][pUniform] = 141;
            }
            SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
            AccountData[playerid][pUsingUniform] = true;
        }
    }
    return 1;
}

// Command
CMD:ubahnamaktp(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a government member!");
    new otherid, tmp[24];
    if(sscanf(params, "us[24]", otherid, tmp)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/changenameid [name/playerid] [new name]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be used on yourself!");
    if(AccountData[otherid][pFaction] == FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot Abuse!");
    if(strlen(tmp) < 1 || strlen(tmp) > 24) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot enter less than 1 character or more than 24 characters!");
    if(!IsValidName(tmp)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid name format!");

    new query[255];
    mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_Name` FROM `player_characters` WHERE `Char_Name`='%s'", tmp);
    mysql_tquery(g_SQL, query, "OnChangeKtpName", "iis", otherid, playerid, tmp);
    return 1;
}
/* Change Name Callback */
forward OnChangeKtpName(otherPlayer, playerid, const name[]);
public OnChangeKtpName(otherPlayer, playerid, const name[])
{
    if(!cache_num_rows())
	{
		new oldname[24], newname[24], query[255];
		GetPlayerName(otherPlayer, oldname, sizeof(oldname));

		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Name`='%s' WHERE `pID`=%d", name, AccountData[otherPlayer][pID]);
		mysql_tquery(g_SQL, query);

		for(new id; id < MAX_RUMAH; id++) if (HouseData[id][hsOwnerID] == AccountData[otherPlayer][pID]) 
		{
			format(HouseData[id][hsOwner], MAX_PLAYER_NAME, name);
			HouseRefresh(id);
			HouseSave(id);
		}

		for(new id; id < MAX_DYNAMIC_RUSUN; id++) if (RusunData[id][rusunOwnerID] == AccountData[otherPlayer][pID])
		{
			format(RusunData[id][rusunOwner], MAX_PLAYER_NAME, name);
			Rusun_Refresh(id);
			Rusun_Save(id);
		}	

		if(AccountData[playerid][pFamilyRank] == 6)
		{
			mysql_format(g_SQL, query, sizeof(query), "UPDATE `families` SET `F_Leader`='%s' WHERE `F_Leader`='%s'", name, oldname);
			mysql_tquery(g_SQL, query);
		}

		if(AccountData[playerid][PurchasedToy])
		{
			mysql_format(g_SQL, query, sizeof(query), "UPDATE `toys` SET `Owner`='%s' WHERE `Owner`='%s'", name, oldname);
			mysql_tquery(g_SQL, query);
		}
        
        SendClientMessageEx(otherPlayer, X11_SKYBLUE1, "[GOVERNMENT]:"WHITE" Successfully changed ID card name.");
        SendClientMessageEx(otherPlayer, -1, "~> Previous ID Card Name: "YELLOW"%s.", oldname);
        SendClientMessageEx(otherPlayer, -1, "~> New ID Card Name: "YELLOW"%s.", name);
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully changed ID card name.");

		SetPlayerName(otherPlayer, name);
		GetPlayerName(otherPlayer, newname, sizeof(newname));
		AccountData[otherPlayer][pName] = newname;
	}
	else 
	{
		return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("There is already a player with the name %s in the database!", name));
	}
	return 1;
}

CMD:makehuntlic(playerid, params[])
{
    if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota Pemerintahan!");
    if(!AccountData[playerid][pDutyPemerintah]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda belum On Duty!");

    new otherid;
    if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makehuntlic [name/playerid]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No terkoneksi ke server!");
    if(AccountData[otherid][pHuntingLic]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut sudah memilik Lisensi Hunting!");

    AccountData[otherid][pHuntingLic] = 1;
    AccountData[otherid][pHuntingLicTime] = gettime() + (30 * 86400); // 30 Hari waktu internasional
    Info(playerid, "Berhasil membuat Lisensi Hunting selama 30 hari!");
    Info(otherid, "Seseorang telah membuatkan anda Lisensi Hunting");
    return 1;
}

CMD:makektp(playerid, params[])
{
    if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan bagian dari Pemerintah Kota Nexodus!");
    
    new userid;
    if(sscanf(params, "u", userid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makektp [name/playerid]");

    if(!IsPlayerConnected(userid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Player tersebut No terkoneksi kedalam server!");
    if(!IsPlayerNearPlayer(playerid, userid, 8.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No dekat dengan Player tersebut!"); 
    if(AccountData[userid][Ktp] != 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Player tersebut telah memiliki KTP!");

    AccountData[userid][Ktp] = 1;
    ShowTDN(playerid, NOTIFICATION_INFO, "Pembuatan KTP berhasil dilakukan!");
    ShowTDN(userid, NOTIFICATION_INFO, "Pemerintah telah membuatkan anda KTP!");
    return 1;
}

/*DialogPages:PemerintahSetRank(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota Pemerintah Nexodus!");
    if(AccountData[playerid][pFactionRank] < 7) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Wakil Gubernur untuk mengakses Bos Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 2 ORDER BY `Char_FactionRank` DESC");
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
        cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Kamu No dapat mengatur jabatan sendiri!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat mengatur jabatan rank diatasmu!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEMERINTAH, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Kelola Jabatan", \
        "Silahkan Select jabatan untuk ditetapkan (masukkan angka saja):\n\
        1. Magang\n\
        2. Staff\n\
        3. Staff Senior\n\
        4. Wakil Divisi\n\
        5. Kepala Divisi\n\
        6. Sekda\n\
        7. Wakil Gubernur\n\
        8. Gubernur", "Set", "Cancel");
    }
    return 1;
}

DialogPages:PemerintahKickMember(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota Pemerintah Nexodus!");
    if(AccountData[playerid][pFactionRank] < 7) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Wakil Gubernur untuk mengakses Bos Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 2 ORDER BY `Char_FactionRank` DESC");
    if(cache_num_rows())
    {
        new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

        cache_get_value_name_int(listitem, "pID", pidrow);
        cache_get_value_name(listitem, "Char_Name", fckname);
        cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
        cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No dapat kick diri sendiri!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat kick pangkat diatasmu!");

        // Vehicle pribadi yg milik faction di cek
        new strgbg[158];
        mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 2", pidrow);
        mysql_tquery(g_SQL, strgbg);

        foreach(new i : Player)
        {
            if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
            {
                AccountData[i][pFaction] = 0;
                AccountData[i][pFactionRank] = 0;

                //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik dihapus
                foreach(new pvid : PvtVehicles)
                {
                    if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                    {
                        if(PlayerVehicle[pvid][pVehFaction] == FACTION_GOVERNMENT)
                        {
                            PlayerVehicle[pvid][pVehExists] = false;

                            if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                            {
                                DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                                SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                                DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                                PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                            }

                            Iter_SafeRemove(PvtVehicles, pvid, pvid);
                        }
                    }
                }
                if(AccountData[i][pDutyPemerintah])
                    AccountData[i][pDutyPemerintah] = false;
				if(AccountData[i][pUsingUniform])
					AccountData[i][pUsingUniform] = false;
				SetPlayerSkin(i, AccountData[i][pSkin]);
                RefreshFactionMap(i);
                ShowTDN(i, NOTIFICATION_WARNING, "Anda telah dikeluarkan dari faction Pemerintah Nexodus!");
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "Anda telah berhasil menendang anggota:\n \
        Nama: %s\n\
        Rank: %s\n\
        Last Online: %s", fckname, PemerintahRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Kick Anggota",
        kckstr, "Close", "");

        AccountData[playerid][pTempSQLFactMemberID] = -1;
        AccountData[playerid][pTempSQLFactRank] = 0;
    }
    return 1;
}*/

forward OnPemerintahDeposit(playerid);
public OnPemerintahDeposit(playerid)
{
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item.");
    FactionBrankas[playerid][factionBrankasID] = 0;
    FactionBrankas[playerid][factionBrankasTemp] = EOS;
    FactionBrankas[playerid][factionBrankasModel] = 0;
    FactionBrankas[playerid][factionBrankasQuant] = 0;
    return 1;
}