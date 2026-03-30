#include <YSI\y_hooks>

new pTimerDuringBobol[MAX_PLAYERS] = {-1, ...},
    pTimerAsuransikan[MAX_PLAYERS] = {-1, ...},
    pTimerImpound[MAX_PLAYERS] = {-1, ...},
    pTimerMakePlate[MAX_PLAYERS] = {-1, ...},
    pTimerPeleburan[MAX_PLAYERS] = {-1, ...};

new ListedSapdItem[MAX_PLAYERS][100];
new STREAMER_TAG_OBJECT:FirePeleburan[4];

enum e_policevars
{
    STREAMER_TAG_OBJECT: PoliceConeObjid,
    STREAMER_TAG_OBJECT: PoliceRoadBlockObjid,
    STREAMER_TAG_OBJECT: PoliceRanjauObjid,
    Float:PoliceRanjauPos[3]
};
new PlayerFactionPoliceVars[MAX_PLAYERS][e_policevars];

enum e_policestuff
{
    Float:PoldaGaragePOS[3],
    Float:FederalGaragePOS[3],
    Float:PoldaSpawnPOS[4],
    Float:FederalSpawnPOS[4],

    STREAMER_TAG_AREA:PoldaDuty,
    STREAMER_TAG_AREA:PoldaDesk,
    STREAMER_TAG_AREA:PoldaGun,
    STREAMER_TAG_AREA:PoldaBrankas,
    STREAMER_TAG_AREA:PoldaLocker,
    STREAMER_TAG_AREA:PoldaGarage,
    STREAMER_TAG_AREA:PoldaImpound,
    STREAMER_TAG_AREA:PoldaHelipad,
    
    STREAMER_TAG_AREA:FederalGarage,
    STREAMER_TAG_AREA:FederalDuty,
    STREAMER_TAG_AREA:FederalLocker,

    STREAMER_TAG_OBJECT:PoldaObject[11],
}
new PoliceStuff[e_policestuff];
new STREAMER_TAG_OBJECT: PoliceObject[MAX_PLAYERS][11];

new const PolisiRank[16][] = {
    "N/A",
    "Cadet",
    "Officer",
    "Sergeant",
    "Lieutenant",
    "Captain",
    "Major",
    "Colonel",
    "Deputy Commander",
    "Commander",
    "Deputy Chief",
    "Assistant Chief",
    "Deputy Chief of Police",
    "Assistant Chief of Police",
    "Chief of Police",
    "General of Police"
};

VarsDoorPolice()
{
    PoliceStuff[PoldaDuty] = CreateDynamicSphere(1782.2759,-1779.1848,14.1059, 2.0, 0, 0, -1);
    PoliceStuff[PoldaDesk] = CreateDynamicSphere(1779.1835,-1788.7664,14.1069, 2.0, 0, 0, -1);
    PoliceStuff[PoldaGun] = CreateDynamicSphere(1774.3555,-1778.8868,18.9219, 2.0, 0, 0, -1);
    PoliceStuff[PoldaBrankas] = CreateDynamicSphere(1776.0189,-1775.7782,18.9219, 2.0, 0, 0, -1);
    PoliceStuff[PoldaLocker] = CreateDynamicSphere(1770.4396,-1775.2961,18.9229, 2.0, 0, 0, -1);
    PoliceStuff[PoldaGarage] = CreateDynamicSphere(1759.8170,-1785.3849,13.5990, 2.0, 0, 0, -1);
    PoliceStuff[PoldaImpound] = CreateDynamicSphere(1750.6733,-1768.0406,13.6090, 2.0, 0, 0, -1);
    PoliceStuff[PoldaHelipad] = CreateDynamicSphere(1776.3218,-1777.3641,24.6028, 2.0, 0, 0, -1);
    PoliceStuff[FederalDuty] = CreateDynamicSphere(243.8185, 1858.8152, 14.0840, 2.0, 0, 0, -1);
    PoliceStuff[FederalLocker] = CreateDynamicSphere(248.4755, 1859.1525, 14.0840, 2.0, 0, 0, -1);
    PoliceStuff[FederalGarage] = CreateDynamicSphere(249.8746, 1828.6891, 17.6406, 2.0, 0, 0, -1);
    PoliceStuff[PoldaGaragePOS][0] = 1776.2542;
    PoliceStuff[PoldaGaragePOS][1] = -1763.1331;
    PoliceStuff[PoldaGaragePOS][2] = 24.6028;
    PoliceStuff[PoldaSpawnPOS][0] = 1751.9346;
    PoliceStuff[PoldaSpawnPOS][1] = -1782.7773;
    PoliceStuff[PoldaSpawnPOS][2] = 13.5990;
    PoliceStuff[PoldaSpawnPOS][3] = 358.9742;

    PoliceStuff[FederalGaragePOS][0] = 249.9880;
    PoliceStuff[FederalGaragePOS][1] = 1828.5890;
    PoliceStuff[FederalGaragePOS][2] = 17.6406;
    PoliceStuff[FederalSpawnPOS][0] = 165.5784;
    PoliceStuff[FederalSpawnPOS][1] = 1465.7135;
    PoliceStuff[FederalSpawnPOS][2] = 10.5859;
    PoliceStuff[FederalSpawnPOS][3] = 185.8929;
}

AddedKriminal_History(playerid, otherid, string[])
{
    new query[255];
    mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `criminallogs` (`OwnerID`, `Sender`, `History`, `Time`) VALUES ('%d', '%s', '%s', CURRENT_TIMESTAMP())", AccountData[otherid][pID], AccountData[playerid][pName], string);
    mysql_tquery(g_SQL, query);
    return 1;
}

stock Sapd_GedelahFiture(playerid, targetid)
{
    new 
        amount[MAX_INVENTORY],
        str[512],
        string[256],
        count2 = 0;
    
    format(str, sizeof(str), "Item Name\tAmount\n");
    forex(i, MAX_INVENTORY)
    {
        if(InventoryData[targetid][i][invExists])
        {
            strunpack(string, InventoryData[targetid][i][invItem]);
            amount[i] = InventoryData[targetid][i][invQuantity];

            if(InventoryData[targetid][i][invQuantity] > 0)
            {
                format(str, sizeof(str), "%s %s\t%d\n", str, string, amount[i]);
                ListedSapdItem[playerid][count2 ++] = i;
            }
        }
    }
    if(!count2) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have any items!");
    Dialog_Show(playerid, SapdGeledah, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Search", str, "Select", "Cancel");
    return 1;
}

Dialog:SapdGeledah(playerid, response, listitem, inputtext[])
{
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP City Police!");
    if(response)
    {
        new targetid = AccountData[playerid][pTarget];
        AccountData[playerid][pListItemwarehouse] = ListedSapdItem[playerid][listitem];

        new 
            name[48],
            str[128];
        
        strunpack(name, InventoryData[targetid][listitem][invItem]);
        if(InventoryData[targetid][listitem][invExists])
        {
            format(str, sizeof(str), "You are about to take an item:\nName: %s\nAmount: %d\nPlease enter the amount you want to take:", name, InventoryData[targetid][listitem][invQuantity]);
            Dialog_Show(playerid, SapdTakeBarang, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Search", str, "Input", "Cancel");
        }
    }
    return 1;
}

Dialog:SapdTakeBarang(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new targetid = AccountData[playerid][pTarget];
        if(AccountData[targetid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "That player is busy, please wait!");
        if(AccountData[targetid][menuShowed]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is trying to store something!");

        new 
            itemid = -1,
            string[32];
        
        itemid = AccountData[playerid][pListItemwarehouse];
        new model = InventoryData[targetid][itemid][invModel];
        strunpack(string, InventoryData[targetid][itemid][invItem]);

        new amount = floatround(strval(inputtext));

        if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Input!");
        if(amount > InventoryData[targetid][itemid][invQuantity]) return ShowTDN(playerid, NOTIFICATION_ERROR, "The player does not have that many items.");
        if(!strcmp(string, "Radio", true))
        {
            if(ToggleRadio[targetid] || RadioMicOn[targetid])
            {
                ToggleRadio[targetid] = false;
                RadioMicOn[targetid] = false;
                CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", targetid, false);
                CallRemoteFunction("UpdatePlayerVoiceRadioToggle", "dd", targetid, false);
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", targetid, true, 0);
                PlayerTextDrawSetString(targetid, NXRP_RadioTD[targetid][7], "0");
            }
        }
        
        Inventory_Add(playerid, string, InventoryData[targetid][itemid][invModel], amount);
        Inventory_Remove(targetid, string, amount);
        
        ShowItemBox(playerid, sprintf("Received %dx", amount), string, model);
        ShowItemBox(targetid, sprintf("Removed %dx", amount), string, model);
        SendRPMeAboveHead(playerid, "forcibly confiscates an item from the person in front of them", X11_PLUM1);
    }
    return 1;
}

IsMeltingArea(playerid)
{
    if(IsPlayerInRangeOfPoint(playerid, 3.0, 2614.9568, 2831.0708, 13.7874))    
        return 1;
    
    return 0;
}

hook OnPlayerConnect(playerid)
{
    pTimerDuringBobol[playerid] = -1;
    pTimerAsuransikan[playerid] = -1;
    pTimerImpound[playerid] = -1;
    pTimerMakePlate[playerid] = -1;
    pTimerPeleburan[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerDuringBobol[playerid]);
    KillTimer(pTimerAsuransikan[playerid]);
    KillTimer(pTimerImpound[playerid]);
    KillTimer(pTimerMakePlate[playerid]);
    KillTimer(pTimerPeleburan[playerid]);
    pTimerDuringBobol[playerid] = -1;
    pTimerAsuransikan[playerid] = -1;
    pTimerImpound[playerid] = -1;
    pTimerMakePlate[playerid] = -1;
    pTimerPeleburan[playerid] = -1;
    DeletePVar(playerid, "PlayerHaveImpoundVeh");

    if(IsValidDynamicObject(PlayerFactionPoliceVars[playerid][PoliceConeObjid]))
    {
        DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceConeObjid]);
        PlayerFactionPoliceVars[playerid][PoliceConeObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
    }
    if(IsValidDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid]))
    {
        DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid]);
        PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
    }
    if(IsValidDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRanjauObjid]))
    {
        DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRanjauObjid]);
        PlayerFactionPoliceVars[playerid][PoliceRanjauObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
        PlayerFactionPoliceVars[playerid][PoliceRanjauPos][0] = 0.0;
        PlayerFactionPoliceVars[playerid][PoliceRanjauPos][1] = 0.0;
        PlayerFactionPoliceVars[playerid][PoliceRanjauPos][2] = 0.0;
    }
    return 1;
}

hook OnScriptInit()
{
    CreateDynamic3DTextLabel(""YELLOW"[DROP]"WHITE"\nDrop items here to melt them down", -1, 2614.9568, 2831.0708, 13.7874, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    VarsDoorPolice();
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pFaction] == FACTION_POLICE)
    {
        if(areaid == PoliceStuff[PoldaGarage] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Garage", "Y");
        }

        if(areaid == PoliceStuff[PoldaHelipad] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Garage", "Y");
        }

        if(areaid == PoliceStuff[FederalGarage] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Garage", "Y");
        }

        if(areaid == PoliceStuff[PoldaLocker] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Locker", "Y");
        }

        if(areaid == PoliceStuff[PoldaBrankas] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Safe", "Y");
        }
        
        if(areaid == PoliceStuff[PoldaGun] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Weapon Safe", "Y");
        }

        if(areaid == PoliceStuff[FederalLocker] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Locker", "Y");
        }

        if(areaid == PoliceStuff[PoldaDesk] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Police Desk", "Y");
        }

        if(areaid == PoliceStuff[PoldaImpound] && AccountData[playerid][pDutyPD])
        {
            ShowKey(playerid, "Impound", "Y");
        }

        if(areaid == PoliceStuff[PoldaDuty])
        {
            if(!AccountData[playerid][pDutyPD])
            {
                ShowKey(playerid, " ~g~On Duty", "Y");
            }
            else
            {
                ShowKey(playerid, " ~r~Off Duty", "Y");
            }
        }
        
        if(areaid == PoliceStuff[FederalDuty])
        {
            if(!AccountData[playerid][pDutyPD])
            {
                ShowKey(playerid, " ~g~On Duty", "Y");
            }
            else
            {
                ShowKey(playerid, " ~r~Off Duty", "Y");
            }
        }
    }
    else 
    {
        if(areaid == PoliceStuff[PoldaImpound])
        {
            ShowKey(playerid, "Check Your Vehicle", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == PoliceStuff[PoldaGarage])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[PoldaBrankas])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[PoldaHelipad])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[FederalGarage])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[PoldaLocker])
    {
        HideShortKey(playerid);
    }
    
    if(areaid == PoliceStuff[PoldaGun])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[FederalLocker])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[PoldaDesk])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[PoldaImpound])
    {
        HideShortKey(playerid);
    }

    if(areaid == PoliceStuff[PoldaDuty])
    {
        HideShortKey(playerid);
    }
    
    if(areaid == PoliceStuff[FederalDuty])
    {
        HideShortKey(playerid);
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pFaction] == FACTION_POLICE)
        {
            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaDuty]))
            {
                if(AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are still wearing police uniform!");
                if(!AccountData[playerid][pDutyPD])
                {
                    AccountData[playerid][pDutyPD] = true;
                    AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "i", playerid);
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~g~On Duty~w~ as Police");
                }
                else
                {
                    AccountData[playerid][pDutyPD] = false;
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~r~Off Duty~w~ as Police");
                }
                RefreshFactionMap(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[FederalDuty]))
            {
                if(!AccountData[playerid][pDutyPD])
                {
                    AccountData[playerid][pDutyPD] = true;
                    AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "i", playerid);
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~g~On Duty~w~ as Police");
                }
                else
                {
                    AccountData[playerid][pDutyPD] = false;
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~r~Off Duty~w~ as Police");
                }
                RefreshFactionMap(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaImpound]) && AccountData[playerid][pDutyPD])
            {
                ShowPlayerDialog(playerid, DIALOG_POLICE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Impound",
                "Enter the Player ID to check their vehicle", "Submit", "Cancel");
                // Dialog_Show(playerid, DialogCekPlayerImpound, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Impound",
                // "Mohon masukkan ID Pemain yang ingin di cek kendaraannya:", "Input", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaLocker]) && AccountData[playerid][pDutyPD])
            {
                Dialog_Show(playerid, DialogLockerSapd, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Clothing",
                "Civilian Clothes\
                \n"GRAY"Duty Uniform", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[FederalLocker]) && AccountData[playerid][pDutyPD])
            {
                Dialog_Show(playerid, DialogLockerSapd, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Clothing",
                "Civilian Clothes\
                \n"GRAY"Duty Uniform", "Select", "Cancel");
            }

            if(IsPlayerInRangeOfPoint(playerid, 2.5, 1759.8170,-1785.3849,13.5990) && AccountData[playerid][pDutyPD]) // Regional Police Garage
            {
                ShowPlayerDialog(playerid, DIALOG_POLICE_GARAGE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Garage",
                "Take Out Vehicle\n"GRAY"Store Vehicle\nBuy Vehicle\n"GRAY"Delete Vehicle", "Select", "Cancel");
            }

            if(IsPlayerInRangeOfPoint(playerid, 2.5, 249.8746, 1828.6891, 17.6406) && AccountData[playerid][pDutyPD]) // Federal Garage
            {
                ShowPlayerDialog(playerid, DIALOG_FEDERAL_GARAGE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Federal Garage",
                "Take Out Vehicle\
                \n"GRAY"Store Vehicle\
                \nBuy Vehicle\
                \n"GRAY"Delete Vehicle", "Select", "Cancel");
            }

            if(IsPlayerInRangeOfPoint(playerid, 2.5, 1776.3218,-1777.3641,24.6028) && AccountData[playerid][pDutyPD]) // Helipad
            {
                ShowPlayerDialog(playerid, DIALOG_POLICE_HELI_GARAGE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Garage",
                "Take Out Vehicle\
                \n"GRAY"Store Vehicle\
                \nBuy Vehicle\
                \n"GRAY"Delete Vehicle", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaGun]) && AccountData[playerid][pDutyPD])
            {   
                if(!AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must change your clothes first!");
                if(AccountData[playerid][pFactionRank] < 12) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Brigadier General to access weaponry");
                Dialog_Show(playerid, BrankasPolice, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe", "Buy Weapon", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaDesk]))
            {
                if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Commissioner General to access the desk!");
                ShowPlayerDialog(playerid, DIALOG_POLICE_BOSDESK, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Boss Desk",
                "Invite\
                \n"GRAY"Manage Position\
                \nKick\
                \n"GRAY"Financial Balance\
                \nDeposit Balance\
                \n"GRAY"Withdraw Balance", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaBrankas]) && AccountData[playerid][pDutyPD])
            {
                if(NearPlayerOpenStorage(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "A nearby player is opening the safe!");
                
                AccountData[playerid][menuShowed] = true;
                ShowPlayerDialog(playerid, DIALOG_POLVAULT, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe",
                "Store Item\n"GRAY"Retrieve Item", "Select", "Cancel");
            }
        }
        else
        {
            if(IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaImpound]))
            {
                ShowPlayerVehicleImpound(playerid, playerid);
            }
        }
    }
    return 1;
}

Dialog:DIALOG_TENTARA_PANEL(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Army!");
    new targetid = AccountData[playerid][pTarget];
    if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious, you cannot use the Panel!");
    switch(listitem)
    {
        case 0: //revive
        {
            if(!AccountData[targetid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not unconscious!");
            if(!PlayerHasItem(playerid, "Medkit")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a medkit!");
            if(AccountData[playerid][EMSDuringReviving]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are reviving someone, please wait!");

            Inventory_Remove(playerid, "Medkit");
            SendRPMeAboveHead(playerid, "uses a Medkit", X11_PLUM1);

            ApplyAnimation(playerid, "MEDIC", "CPR", 8.33, 1, 0, 0, 1, 0, 1);

            AccountData[playerid][ActivityTime] = 1;
            AccountData[playerid][EMSDuringReviving] = true;
            pTimerReviving[playerid] = SetTimerEx("EMSReviving", 1000, true, "dd", playerid, targetid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "REVIVING");
            ShowProgressBar(playerid);
        }
        case 1:// Treatment
        {   
            GetPlayerHealth(targetid, AccountData[targetid][pHealth]);
            SetPlayerHealthEx(targetid, 100.0);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Treatment Successful!");

            // AccountData[targetid][pHead] = 100;
            // AccountData[targetid][pPerut] = 100;
            // AccountData[targetid][pRHand] = 100;
            // AccountData[targetid][pLHand] = 100;
            // AccountData[targetid][pRFoot] = 100;
            // AccountData[targetid][pLFoot] = 100;
        }
        case 2://seret
        {
            CarryPlayerNearest(playerid, targetid);
        }
        case 3:// uncar
        {
            new oncarry = IsDragging[playerid];
            TogglePlayerControllable(oncarry, true);
            AccountData[oncarry][pDraggedBy] = INVALID_PLAYER_ID;
            IsDragging[playerid] = INVALID_PLAYER_ID;
            SendRPMeAboveHead(playerid, "releases the drag", X11_LIGHTGREEN);
        }
        case 4:// Borgol
        {
            if(AccountData[targetid][pCuffed])
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already cuffed!");
            
            AccountData[targetid][pCuffed] = 1;
            SetPlayerSpecialAction(targetid, SPECIAL_ACTION_CUFFED);
            ShowTDN(targetid, NOTIFICATION_WARNING, "You have been cuffed!");
        }
        case 5:// lepas borgol
        {
            if(!AccountData[targetid][pCuffed])
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not cuffed!");
            
            AccountData[targetid][pCuffed] = 0;
            ClearAnimations(targetid, 1);
            SetPlayerSpecialAction(targetid, SPECIAL_ACTION_NONE);
            ShowTDN(targetid, NOTIFICATION_WARNING, "Your cuffs have been removed!");
        }
        case 6:// Invouce blm terbayar
        {
            PeriksaInvoice(playerid, targetid);
        }
        // case 7:// Periksa kesehatan
        // {
        //     GetBoneStatus(playerid, targetid);
        // }
        case 7:// cek blacklist
        {
            ShowDurringBlacklist(playerid, targetid);
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_POLICE_PANEL)
    {
        if(!response) return 1;
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        new targetid = AccountData[playerid][pTarget];
        if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
        if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot use the Panel!");
        switch(listitem)
        {
            case 0:
            {
                DisplayLicensi(playerid, targetid);
            }
            case 1: // Periksa Invoice 
            {
                PeriksaInvoice(playerid, targetid);
            }
            case 2: // Kartu Identity
            {
                CekIdentitas(playerid, targetid);
            }
            case 3: // search
            {
                if(IsPlayerPlayingAnimation(targetid, "ROB_BANK", "SHP_HandsUp_Scr") || AccountData[targetid][pInjured])
                {
                    Sapd_GedelahFiture(playerid, targetid);
                    SendRPMeAboveHead(playerid, "searches the person in front of them", X11_PLUM1);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 3000, 1);
                }
                else return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not raising their hands!");
            }
            case 4: // Borgol
            {
                AccountData[targetid][pCuffed] = true;
                SetPlayerSpecialAction(targetid, SPECIAL_ACTION_CUFFED);
                SendRPMeAboveHead(playerid, "cuffs the person in front of them", X11_PLUM1);
                ShowTDN(targetid, NOTIFICATION_WARNING, "You have been cuffed by an officer");
            }
            case 5: // Lepas Borgol
            {
                if(AccountData[targetid][pCuffed] == 1)
                {
                    AccountData[targetid][pCuffed] = 0;
                    SetPlayerSpecialAction(targetid, SPECIAL_ACTION_NONE);
                    SendRPMeAboveHead(playerid, "removes the cuffs", X11_PLUM1);
                    ShowTDN(targetid, NOTIFICATION_WARNING, "Your cuffs have been removed");
                }
            }
            case 6: // seret
            {
                CarryPlayerNearest(playerid, targetid);
            }
            case 7: // lepas seret
            {
                new oncarry = IsDragging[playerid];
                TogglePlayerControllable(oncarry, true);
                AccountData[oncarry][pDraggedBy] = INVALID_PLAYER_ID;
                IsDragging[playerid] = INVALID_PLAYER_ID;
                SendRPMeAboveHead(playerid, "releases the drag", X11_LIGHTGREEN);
            }
            case 8: // Masukkan Mobil
            {
                new vehicleid = GetNearestVehicleToPlayer(playerid, 3.0, false);

                if(AccountData[targetid][pCuffed] != 1)	
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "That person is not cuffed!.");
                
                if(vehicleid == INVALID_VEHICLE_ID)
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near any vehicle!.");
                
                if(GetVehicleMaxSeats(vehicleid) < 2)
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "You can't put that player in this vehicle.");

                if(!IsPlayerInVehicle(targetid, vehicleid))
                {
                    new seatid = GetAvailableSeat(vehicleid, 2);

                    if(seatid == -1)
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no empty seats!.");

                    new
                        string[64];

                    format(string, sizeof(string), "You have been forced into a vehicle by officer %s.", ReturnName(playerid));
                    ShowTDN(targetid, NOTIFICATION_WARNING, string);
                    TogglePlayerControllable(targetid, 0);

                    PutPlayerInVehicle(targetid, vehicleid, seatid);

                    SendRPMeAboveHead(playerid, "opens the vehicle door and puts someone inside", X11_PLUM1);
                }
            }
            case 9: // Keluarkan Paksa
            {
                new vehicleid = GetNearestVehicleToPlayer(playerid, 3.0, false);

                if(IsPlayerInVehicle(targetid, vehicleid))
                {
                    TogglePlayerControllable(targetid, 1);

                    RemoveFromVehicle(targetid);
                    SendRPMeAboveHead(playerid, "forcibly removes someone from the vehicle", X11_PLUM1);
                }
            }
            case 10: // Invoice Manual
            {
                GivePlayerInvoice(playerid, targetid);
            }
            case 11:// Penjarakan
            {
                if(!IsPlayerInRangeOfPoint(playerid, 30.0, 296.9771, 1833.0996, 7.7340))
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be inside the federal prison!");

                Dialog_Show(playerid, Dialog_PenjaraFederal, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Imprison", "Enter the number of minutes to be given:", "Input", "Cancel");
            }
            case 12: // bebaskan dari penjara
            {
                if(!AccountData[targetid][pArrest]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not in custody!");

                SetPlayerPositionEx(targetid, 313.5431, 1843.3695, 7.7266, 178.6274, 5000);
                SendClientMessageToAllEx(X11_LIGHTGREY, "[Federal] %s has been released from federal prison", ReturnName(targetid));
                AccountData[targetid][pArrest] = 0;
                AccountData[targetid][pArrestTime] = 0;
            }
            case 13:// take Money Kotor
            {
                if(AccountData[targetid][pRedMoney] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no dirty money!");
                
                AccountData[targetid][pRedMoney] = 0;
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully seized all illegal money");
                ShowTDN(targetid, NOTIFICATION_WARNING, "An officer seized all your red money!");
            }
            case 14:// Lepaskan Karung
            {
                if(AccountData[targetid][pDurringKarung])
                {
                    HideKarungTD(targetid);
                    AccountData[targetid][pDurringKarung] = false;
                    RemovePlayerAttachedObject(targetid, 9);
                    ShowTDN(targetid, NOTIFICATION_WARNING, "A police officer removed the bag from your head");
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully removed the bag");
                }
            }
            case 15:// cek Blacklist
            {
                ShowDurringBlacklist(playerid, targetid);
            }
            case 16: // Lihat Weapon
            {
                CheckTargetWeapon(playerid, targetid);
            }
            case 17: // Cek Riwayat Kriminal
            {
                new query[200], Cache:executee;
                mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `criminallogs` WHERE `OwnerID`=%d ORDER BY `Time` ASC", AccountData[targetid][pID]);
                executee = mysql_query(g_SQL, query, true);
                if(cache_num_rows())
                {
                    new list[2500], sender[24], string[128], date[64];
                    
                    format(list, sizeof(list), "Date\tOfficer\tNote\n");
                    for(new i; i < cache_num_rows(); i ++)
                    {
                        cache_get_value_name(i, "Sender", sender, 24);
                        cache_get_value_name(i, "History", string, 128);
                        cache_get_value_name(i, "Time", date, 64);

                        format(list, sizeof(list), "%s%s\t%s\t%s\n", list, date, sender, string);
                    }
                    new title[100];
                    format(title, sizeof(title), "Criminal Record - %s", AccountData[targetid][pName]);
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Close", "");
                }
                else
                {
                    new list[208], title[100];
                    format(list, sizeof(list), "Date\tOfficer\tNote\n");
                    format(list, sizeof(list), "%sThere are no Criminal Records to display for you.", list);
                    format(title, sizeof(title), "Criminal Record - %s", AccountData[targetid][pName]);
                    ShowPlayerDialog(targetid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Close", "");
                }
                cache_delete(executee);
            }
            case 18: // Buat Note Kriminal
            {
                SetPVarInt(playerid, "IDTarget", targetid);
                ShowPlayerDialog(playerid, DIALOG_ADD_HKRIMINAL, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Criminal Record",
                "Please enter a description of the criminal record to be given to this person below:", "Create", "Cancel");
            }
            case 19: // Delete Note Kriminal
            {
                SetPVarInt(playerid, "IDTarget", targetid);
                ShowPlayerDialog(playerid, DIALOG_REMOVE_HKRIMINAL, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Criminal Record",
                "Are you sure you want to delete all of their criminal records?", "Yes", "No");
            }
        }
    }
    else if(dialogid == DIALOG_REMOVE_HKRIMINAL)
    {
        if(!response)
        {
            DeletePVar(playerid, "IDTarget");
            return 1;
        }
        
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        new targetid = GetPVarInt(playerid, "IDTarget");
        if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        if(!IsPlayerNearPlayer(playerid, targetid, 4.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
        
        new query[200];
        mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `criminallogs` WHERE `OwnerID` = %d", AccountData[targetid][pID]);
        mysql_tquery(g_SQL, query);

        ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully deleted all Criminal Records for %s", ReturnName(targetid)));
        ShowTDN(targetid, NOTIFICATION_INFO, "All your criminal records have been successfully deleted");
        DeletePVar(playerid, "IDTarget");
    }
    else if(dialogid == DIALOG_ADD_HKRIMINAL)
    {
        if(!response)
        {
            DeletePVar(playerid, "IDTarget");
            return 1;
        }
        
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        new targetid = GetPVarInt(playerid, "IDTarget");
        if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        if(!IsPlayerNearPlayer(playerid, targetid, 4.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");

        if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_ADD_HKRIMINAL, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Criminal Record",
        "Error: Cannot be empty!\nPlease enter a description of the criminal record to be given to this person below:", "Create", "Cancel");

        if(IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_ADD_HKRIMINAL, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Criminal Record",
        "Error: Cannot be numbers!\nPlease enter a description of the criminal record to be given to this person below:", "Create", "Cancel");

        if(strlen(inputtext) > 128) return ShowPlayerDialog(playerid, DIALOG_ADD_HKRIMINAL, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Criminal Record",
        "Error: Cannot be more than 128 characters!\nPlease enter a description of the criminal record to be given to this person below:", "Create", "Cancel");

        AddedKriminal_History(playerid, targetid, inputtext);
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully created a criminal record");
        ShowTDN(targetid, NOTIFICATION_INFO, "You have received a criminal record");
        DeletePVar(playerid, "IDTarget");
    }
    else if(dialogid == DIALOG_POLICE_BOSDESK)
    {
        if(!response) return 1;
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        switch(listitem)
        {
            case 0:// Invite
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
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite",
                    "There are no players nearby!", "Close", "");
                }

                ShowPlayerDialog(playerid, DIALOG_POLICE_INVITE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite", frmxt, "Select", "Cancel");
            }
            case 1:// Manage Positions:
            {
                new dbquery[258];
                mysql_format(g_SQL, dbquery, sizeof(dbquery), "SELECT * FROM `player_characters` WHERE `Char_Faction` = 1 ORDER BY `Char_FactionRank` DESC");
                mysql_query(g_SQL, dbquery);

                new rows = cache_num_rows();
                if(rows)
                {
                    new fckname[64], fckrank, fcklastlogin[30], shstr[4046];

                    format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name(i, "Char_Name", fckname);
                        cache_get_value_name_int(i, "Char_FactionRank", fckrank);
                        cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                        format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, PolisiRank[fckrank], fcklastlogin);
                    }
                    ShowPlayerDialog(playerid, DIALOG_POLICESETRANK, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", shstr, "Select", "Cancel");
                    // ShowPlayerDialogPages(playerid, "PolisiSetRank", DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", "Select", "Cancel", 15, ""GREEN">> Lanjut", ""ORANGE"<< Back");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", "No Police Members!", "Close", "");
                }
            }
            case 2://
            {
                mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 1 ORDER BY Char_FactionRank DESC");

                new rows = cache_num_rows();
                if(rows)
                {
                    new fckname[64], fckrank, fcklastlogin[30], shstr[4046];

                    format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name(i, "Char_Name", fckname);
                        cache_get_value_name_int(i, "Char_FactionRank", fckrank);
                        cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                        format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, PolisiRank[fckrank], fcklastlogin);
                    }
                    ShowPlayerDialog(playerid, DIALOG_POLICEKICKMEMBER, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", shstr, "Kick", "Cancel");
                    // ShowPlayerDialogPages(playerid, "PolisiKickMember", DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", "Kick", "Cancel", 15, ""GREEN">> Lanjut", ""ORANGE"<< Back");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", "No Police Members!", "Close", "");
                }
            }
            case 3:// Account Balance
            {
                new frmxt[255];
                format(frmxt, sizeof(frmxt), "The Police Department currently has a balance of:\
                \n"DARKGREEN"%s", FormatMoney(PoliceMoneyVault));
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Money", frmxt, "Close", "");
            }
            case 4:// deposit Saldo 
            {
                ShowPlayerDialog(playerid, DIALOG_DEPOSIT_POLICE, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Deposit",
                "Please enter the deposit amount for the company balance:", "Input", "Cancel");
            }
            case 5:// Withdraw Saldo
            {
                ShowPlayerDialog(playerid, DIALOG_WITHDRAW_POLICE, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Withdraw",
                "Please enter the cash withdrawal amount from the company balance:", "Input", "Cancel");
            }
        }
    }
    else if(dialogid == DIALOG_POLICE_INVITE)
    {
        static icsr[855];
        if(!response) return 1;
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Police member!");
        if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Commissioner General rank required to access the boss desk!");

        new targetid = NearestPlayer[playerid][listitem];
        if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        AccountData[targetid][pFaction] = FACTION_POLICE;
        AccountData[targetid][pFactionRank] = 1;
        RefreshFactionMap(targetid);
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction` = 1, `Char_FactionRank` = 1 WHERE `pID` = %d", AccountData[targetid][pID]);
        mysql_tquery(g_SQL, icsr);
        ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully invited %s to the faction", AccountData[targetid][pName]));
    }
    else if(dialogid == DIALOG_POLICESETRANK)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Commissioner General rank required to access the Boss Desk!");

        mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 1 ORDER BY `Char_FactionRank` DESC");
        new rows = cache_num_rows();
        if(rows)
        {
            cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
            cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
            if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
            if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set a position for a rank higher than yours!");
            ShowPlayerDialog(playerid, DIALOG_RANK_SET_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Position", \
            "Please select the position to be set (enter numbers only):\n\
            1. Cadet\n\
            2. Officer\n\
            3. Sergeant\n\
            4. Lieutenant\n\
            5. Captain\n\
            6. Major\n\
            7. Colonel\n\
            8. Deputy Commander\n\
            9. Commander\n\
            10. Deputy Chief\n\
            11. Assistant Chief\n\
            12. Deputy Chief of Police\n\
            13. Assistant Chief of Police\n\
            14. Chief of Police\n\
            15. General of Police", "Set", "Cancel");
        }
    }
    else if(dialogid == DIALOG_POLICEKICKMEMBER)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Commissioner General rank required to access the Boss Desk!");

        mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 1 ORDER BY `Char_FactionRank` DESC");
        if(cache_num_rows())
        {
            new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

            cache_get_value_name_int(listitem, "pID", pidrow);
            cache_get_value_name(listitem, "Char_Name", fckname);
            cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
            cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

            if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
            if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot kick a rank higher than yours!");

            /* Vehicle pribadi yg milik faction di cek*/
            new strgbg[158];
            mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 1", pidrow);
            mysql_tquery(g_SQL, strgbg);

            foreach(new i : Player)
            {
                if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
                {
                    AccountData[i][pFaction] = 0;
                    AccountData[i][pFactionRank] = 0;

                    //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik diDelete
                    foreach(new pvid : PvtVehicles)
                    {
                        if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                        {
                            if(PlayerVehicle[pvid][pVehFaction] == FACTION_POLICE)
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
                    if(AccountData[i][pDutyPD])
                        AccountData[i][pDutyPD] = false;
                    if(AccountData[i][pUsingUniform])
                        AccountData[i][pUsingUniform] = false;
                    SetPlayerSkin(i, AccountData[i][pSkin]);
                    RefreshFactionMap(i);
                    ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the Police Department faction!");
                }
            }
            mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
            mysql_tquery(g_SQL, icsr);
            format(kckstr, sizeof(kckstr), "You have successfully kicked a member:\n\
            Name: %s\n\
            Rank: %s\n\
            Last Online: %s", fckname, PolisiRank[fckrank], fcklastlogin);
            ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member",
            kckstr, "Close", "");

            AccountData[playerid][pTempSQLFactMemberID] = -1;
            AccountData[playerid][pTempSQLFactRank] = 0;
        }
    }
    else if(dialogid == DIALOG_RANK_SET_POLISI)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police Department!");
        if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Commissioner General rank required to access the Boss Desk!");

        if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Position", \
        "Error: Cannot be empty!\
        \nPlease select the position to be set (enter numbers only):\
        \n1. Cadet\
        \n2. Officer\
        \n3. Sergeant\
        \n4. Lieutenant\
        \n5. Captain\
        \n6. Major\
        \n7. Colonel\
        \n8. Deputy Commander\
        \n9. Commander\
        \n10. Deputy Chief\
        \n11. Assistant Chief\
        \n12. Deputy Chief of Police\
        \n13. Assistant Chief of Police\
        \n14. Chief of Police\
        \n15. General of Police", "Set", "Cancel");

        if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Position", \
        "Error: Only numbers can be entered!\
        \nPlease select the position to be set (enter numbers only):\
        \n1. Cadet\
        \n2. Officer\
        \n3. Sergeant\
        \n4. Lieutenant\
        \n5. Captain\
        \n6. Major\
        \n7. Colonel\
        \n8. Deputy Commander\
        \n9. Commander\
        \n10. Deputy Chief\
        \n11. Assistant Chief\
        \n12. Deputy Chief of Police\
        \n13. Assistant Chief of Police\
        \n14. Chief of Police\
        \n15. General of Police", "Set", "Cancel");

        if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFactionRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Position", \
        "Error: Cannot be set to a rank lower than 1 or higher than your own!\
        \nPlease select the position to be set (enter numbers only):\
        \n1. Cadet\
        \n2. Officer\
        \n3. Sergeant\
        \n4. Lieutenant\
        \n5. Captain\
        \n6. Major\
        \n7. Colonel\
        \n8. Deputy Commander\
        \n9. Commander\
        \n10. Deputy Chief\
        \n11. Assistant Chief\
        \n12. Deputy Chief of Police\
        \n13. Assistant Chief of Police\
        \n14. Chief of Police\
        \n15. General of Police", "Set", "Cancel");

        new affah[200];
        mysql_format(g_SQL, affah, sizeof(affah), "UPDATE `player_characters` SET `Char_FactionRank`=%d WHERE `pID`=%d", strval(inputtext), AccountData[playerid][pTempSQLFactMemberID]);
        mysql_tquery(g_SQL, affah);

        foreach(new i : Player)
        {
            if(IsPlayerConnected(i) && AccountData[i][IsLoggedIn] && AccountData[playerid][pTempSQLFactMemberID] == AccountData[i][pID])
            {
                AccountData[i][pFactionRank] = strval(inputtext);
                ShowTDN(i, NOTIFICATION_INFO, "Your new position in the faction has been changed");
            }
        }
        ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the faction position of that player");
    }
    else if(dialogid == DIALOG_DEPOSIT_POLICE)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Police member!");
        if(AccountData[playerid][pFactionRank] < 13) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Inspector General rank required to access the desk!");
        new depocash = strval(inputtext), frmtmny[128];
        if(depocash > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
        if(depocash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for deposit!");
        TakePlayerMoneyEx(playerid, depocash);
        PoliceMoneyVault += depocash;
        mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `policemoneyvault` = %d WHERE `ID` = 0", PoliceMoneyVault);
        mysql_tquery(g_SQL, frmtmny);
        ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully deposited %s for the Police Department", FormatMoney(depocash)));
    }
    else if(dialogid == DIALOG_WITHDRAW_POLICE)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Police member!");
        if(AccountData[playerid][pFactionRank] < 13) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Inspector General rank required to access the desk!");
        new withdrawcash = strval(inputtext), frmtmny[128];
        if(withdrawcash > PoliceMoneyVault) return ShowTDN(playerid, NOTIFICATION_ERROR, "The company doesn't have that much money!");
        if(withdrawcash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for withdrawal!");
        PoliceMoneyVault -= withdrawcash;
        GivePlayerMoneyEx(playerid, withdrawcash);

        mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `policemoneyvault` = %d WHERE `ID` = 0", PoliceMoneyVault);
        mysql_tquery(g_SQL, frmtmny);

        AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], withdrawcash, "Regional Police");

        ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully withdrawn %s from the Police Department", FormatMoney(withdrawcash)));
    }
    else if(dialogid == DIALOG_POLVAULT)
    {
        if(!response)
        {
            AccountData[playerid][menuShowed] = false;
            return 1;
        }

        if(AccountData[playerid][pFaction] != FACTION_POLICE)
        {
            AccountData[playerid][menuShowed] = false;   
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Police member!");
        }
        switch(listitem)
        {
            case 0: //deposit
            {
                FactionBrankas[playerid][factionBrankasID] = 0;
                FactionBrankas[playerid][factionBrankasTemp] = EOS;
                FactionBrankas[playerid][factionBrankasModel] = 0;
                FactionBrankas[playerid][factionBrankasQuant] = 0;

                new str[1218], amounts, itemname[32], tss[125];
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
                    ShowPlayerDialog(playerid, DIALOG_POLVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police", str, "Select", "Cancel");
                }
                else 
                {
                    AccountData[playerid][menuShowed] = false;
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
                    "You do not have any items to store!", "Close", "");
                }
            }
            case 1: //withdraw
            {
                if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank Commissioner General is required to take items from the safe.");

                new str[4036], amounts, itemname[64];
                format(str, sizeof(str), "Item Name\tamount\tWeight (-/-)\n");
                mysql_query(g_SQL, "SELECT * FROM `police_locker` WHERE `PID`=0");
                if(cache_num_rows() > 0)
                {
                    for(new x; x < cache_num_rows(); ++x)
                    {
                        cache_get_value_name(x, "Item", itemname);
                        cache_get_value_name_int(x, "Quantity", amounts);

                        format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                    }
                    ShowPlayerDialog(playerid, DIALOG_POLVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe", str, "Select", "Cancel");
                }
                else 
                {
                    AccountData[playerid][menuShowed] = false;
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe",
                    "There are no items in the safe at the moment!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_POLVAULT_DEPOSIT)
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
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            cache_get_value_name(listitem, "invItem", FactionBrankas[playerid][factionBrankasTemp]);
            cache_get_value_name_int(listitem, "invModel", FactionBrankas[playerid][factionBrankasModel]);
            cache_get_value_name_int(listitem, "invQuantity", FactionBrankas[playerid][factionBrankasQuant]);

            new shstr[528];
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe",
            shstr, "Input", "Cancel");
        }
    }
    else if(dialogid == DIALOG_POLVAULT_IN)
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
            format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\nCannot be left empty!\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
            shstr, "Input", "Cancel");
            return 1;
        }
        
        if(!IsNumeric(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\nNumbers only!\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\namount No valid!\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext);
        Inventory_Remove(playerid, FactionBrankas[playerid][factionBrankasTemp], quantity);
        ShowItemBox(playerid, sprintf("Removed %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

        new invstr[1028];
        mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `police_locker` WHERE `PID`=0 AND `Item` = '%s'", FactionBrankas[playerid][factionBrankasTemp]);
        mysql_query(g_SQL, shstr);

        static frmtx[178];
        format(frmtx, sizeof(frmtx), "Police â€“ Storing %s with amount %d", FactionBrankas[playerid][factionBrankasTemp], quantity);
        AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], quantity, frmtx);

        new rows = cache_num_rows();
        if(rows > 0)
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `police_locker` SET `Quantity` = `Quantity` + %d WHERE `PID`=0 AND `Item`='%s'", quantity, FactionBrankas[playerid][factionBrankasTemp]);
            mysql_tquery(g_SQL, invstr, "OnPolisiDeposit", "i", playerid);
        }
        else 
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `police_locker` SET `PID`=0, `Item`='%s', `Model`=%d, `Quantity`=%d", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
            mysql_tquery(g_SQL, invstr, "OnBengkelDeposit", "i", playerid);
        }
        AccountData[playerid][menuShowed] = false;
    }
    else if(dialogid == DIALOG_POLVAULT_WITHDRAW)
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
        mysql_query(g_SQL, "SELECT * FROM `police_locker` WHERE `PID`=0");
        if(cache_num_rows() > 0)
        {
            cache_get_value_name_int(listitem, "ID", FactionBrankas[playerid][factionBrankasID]);
            cache_get_value_name(listitem, "Item", FactionBrankas[playerid][factionBrankasTemp]);
            cache_get_value_name_int(listitem, "Model", FactionBrankas[playerid][factionBrankasModel]);
            cache_get_value_name_int(listitem, "Quantity", FactionBrankas[playerid][factionBrankasQuant]);

            format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe",
            shstr, "Input", "Cancel");
        }
        else 
        {
            AccountData[playerid][menuShowed] = false;
            ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Safe",
            "This safe is empty!", "Close", "");
        }
    }
    else if(dialogid == DIALOG_POLVAULT_OUT)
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
            format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\nCannot be left empty!\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\nNumbers only!\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\namount No valid!\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_POLVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Police",
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext), jts[150];

        if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!"), AccountData[playerid][menuShowed] = false;

        FactionBrankas[playerid][factionBrankasQuant] -= quantity;
        if(FactionBrankas[playerid][factionBrankasQuant] > 0)
        {
            mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `police_locker` SET `Quantity`=%d WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasQuant], FactionBrankas[playerid][factionBrankasID]);
            mysql_tquery(g_SQL, jts);
        }
        else 
        {
            mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `police_locker` WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasID]);
            mysql_tquery(g_SQL, jts);
        }
        Inventory_Add(playerid, FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
        ShowItemBox(playerid, sprintf("Received %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

        static frmtx[178];
        format(frmtx, sizeof(frmtx), "POLICE â€“ Taking %s with amount %d", FactionBrankas[playerid][factionBrankasTemp], quantity);
        AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], quantity, frmtx);
    
        FactionBrankas[playerid][factionBrankasID] = 0;
        FactionBrankas[playerid][factionBrankasTemp] = EOS;
        FactionBrankas[playerid][factionBrankasModel] = 0;
        FactionBrankas[playerid][factionBrankasQuant] = 0;
        AccountData[playerid][menuShowed] = false;
    }
    else if(dialogid == DIALOG_POLICE_HELI_GARAGE)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection!");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a police officer!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        switch(listitem)
        {
            case 0:// Take out vehicle
            {
                if(CountPlayerFactVehInGarage(playerid, 8) < 1) return ShowTDN(playerid, NOTIFICATION_WARNING, "You have not stored any vehicle in this garage!");

                new id, count = CountPlayerFactVehInGarage(playerid, 8), list[596];
                format(list,sizeof(list),"No\tVehicle Model\tNumber Plate\n");
                for(new itt = 0; itt < count; itt++)
                {
                    id = GetVehicleIDStoredFactGarage(playerid, itt, 8);
                    if(itt == count)
                    {
                        format(list, sizeof(list), "%s%d\t%s\t%s", list, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                    } else format(list, sizeof(list), "%s%d\t%s\t%s\n", list, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                }
                ShowPlayerDialog(playerid, DIALOG_POLICE_HELI_GARAGE_OUT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Garage", list, "Select", "Cancel");
            }
            case 1:// Store Vehicle
            {
                new carid = -1, bool: foundnearby = false;
                if((carid = Vehicle_Nearest(playerid, 10.0)) != -1)
                {
                    if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
                    if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in faction garages!");
                    if(PlayerVehicle[carid][pVehFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a police vehicle!");
                    Vehicle_GetStatus(carid);
                    PlayerVehicle[carid][pVehFactStored] = 8;

                    foundnearby = true;

                    if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
                        PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }
                }
                if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no KCRP Police vehicle belonging to you nearby!");
            }
            case 2:// Buy Vehicle
            {
                ShowPlayerDialog(playerid, DIALOG_POLICE_HELI_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Headquarters Garage",
                "Model\
                \nMaverick", "Select", "Cancel");
            }
            case 3:// Delete Vehicle
            {
                new frmtdel[151];
                mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 1 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
                mysql_query(g_SQL, frmtdel);

                new rows = cache_num_rows();
                if(rows)
                {
                    new list[522], hkvid, hkvmod;

                    format(list, sizeof(list), "Database ID\tModel\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name_int(i, "id", hkvid);
                        cache_get_value_name_int(i, "PVeh_ModelID", hkvmod);

                        format(list, sizeof(list), "%s%d\t%s\n", list, hkvid, GetVehicleModelName(hkvmod));
                    }
                    ShowPlayerDialog(playerid, DIALOG_POLICE_GARAGE_DEL, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", "You do not have a police vehicle!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_POLICE_HELI_BUY)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(!IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaHelipad])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Police HQ helipad!");

        // new count = 0;
        // foreach(new carid : PvtVehicles)
        // {
        //     if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
        //         count ++;
        // }
        // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda sudah penuh!");

        switch(listitem)
        {
            case 0: //maverick
            {
                VehicleFaction_Create(playerid, 497, FACTION_POLICE, 948.8585, -1733.0096, 26.2472, 88.4399, 36, 36, 15000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
        }
    }
    else if(dialogid == DIALOG_POLICE_HELI_GARAGE_OUT)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havenâ€™t selected a vehicle to take out!");

        new id = GetVehicleIDStoredFactGarage(playerid, listitem, 8);
        if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havenâ€™t selected a vehicle to take out!");

        if(!IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaHelipad])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Police HQ helipad!");
        if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
        PlayerVehicle[id][pVehParked] = -1;
        PlayerVehicle[id][pVehHouseGarage] = -1;
        PlayerVehicle[id][pVehHelipadGarage] = -1;
        PlayerVehicle[id][pVehFamiliesGarage] = -1;
        PlayerVehicle[id][pVehFactStored] = -1;

        PlayerVehicle[id][pVehWorld] = GetPlayerVirtualWorld(playerid);
        PlayerVehicle[id][pVehInterior] = GetPlayerInterior(playerid);

        if(PlayerVehicle[id][pVehLocked])
            PlayerVehicle[id][pVehLocked] = false;

        PlayerVehicle[id][pVehPos][0] = 948.8585;
        PlayerVehicle[id][pVehPos][1] = -1733.0096;
        PlayerVehicle[id][pVehPos][2] = 26.2472;
        PlayerVehicle[id][pVehPos][3] = 88.4399;

        OnPlayerVehicleRespawn(id);

        SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
    }
    else if(dialogid == DIALOG_POLICE_GARAGE)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        switch(listitem)
        {
            case 0:// Take out vehicle
            {
                if(CountPlayerFactVehInGarage(playerid, 9) < 1) return ShowTDN(playerid, NOTIFICATION_WARNING, "You dont have any vehicles stored in this garage!");

                new id, count = CountPlayerFactVehInGarage(playerid, 9), list[596];
                format(list,sizeof(list),"No\tVehicle Model\tNumber Plate\n");
                for(new itt = 0; itt < count; itt++)
                {
                    id = GetVehicleIDStoredFactGarage(playerid, itt, 9);
                    if(itt == count)
                    {
                        format(list, sizeof(list), "%s%d\t%s\t%s", list, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                    } else format(list, sizeof(list), "%s%d\t%s\t%s\n", list, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                }
                ShowPlayerDialog(playerid, DIALOG_POLICE_GARAGE_OUT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Headquarters Garage", list, "Select", "Cancel");
            }
            case 1:// Store Vehicle
            {
                new carid = -1, bool: foundnearby = false;
                if((carid = Vehicle_Nearest(playerid, 10.0)) != -1)
                {
                    if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
                    if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in faction garages!");
                    if(PlayerVehicle[carid][pVehFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a police vehicle!");
                    Vehicle_GetStatus(carid);
                    PlayerVehicle[carid][pVehFactStored] = 9;

                    foundnearby = true;

                    if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
                        PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }
                }
                if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no KCRP Police vehicle belonging to you nearby!");
            }
            case 2:// Buy Vehicle
            {
                ShowPlayerDialog(playerid, DIALOG_POLICE_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- take Vehicle",
                "Model\
                \nSultan Patrol Unit\
                \n"GRAY"Cheetah Speed Hunter\
                \nBullet Speed Hunter\
                \n"GRAY"Sanchez Patrol Unit\
                \nFBI Rancher\
                \n"GRAY"Prisoner Transport Vehicle\
                \nHPV 1000\
                \n"GRAY"Police Escort Vehicle\
                \nBarracuda\
                \n"GRAY"Insurgent", "take", "Cancel");
            }
            case 3:// Delete Vehicle
            {
                new frmtdel[151];
                mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 1 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
                mysql_query(g_SQL, frmtdel);

                new rows = cache_num_rows();
                if(rows)
                {
                    new list[522], hkvid, hkvmod;

                    format(list, sizeof(list), "Database ID\tModel\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name_int(i, "id", hkvid);
                        cache_get_value_name_int(i, "PVeh_ModelID", hkvmod);

                        format(list, sizeof(list), "%s%d\t%s\n", list, hkvid, GetVehicleModelName(hkvmod));
                    }
                    ShowPlayerDialog(playerid, DIALOG_POLICE_GARAGE_DEL, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", "You do not have a police vehicle!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_POLICE_GARAGE_BUY)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(!IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Police Headquarters Garage!");

        // new count = 0;
        // foreach(new carid : PvtVehicles)
        // {
        //     if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
        //         count ++;
        // }
        // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda sudah penuh!");

        switch(listitem)
        {
            case 0: //sultan Patrol Unit
            {
                VehicleFaction_Create(playerid, 560, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 5000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 1: // Cheetah Speed Hunter
            {   
                VehicleFaction_Create(playerid, 415, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 1, 2, 20000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 2: // Bullet Speed Hunter
            {
                VehicleFaction_Create(playerid, 541, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 0, 0, 20000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 3: //sanchez Patrol Unit
            {
                VehicleFaction_Create(playerid, 468, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 4000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 4: // FBI Rancher
            {
                VehicleFaction_Create(playerid, 490, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 6000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 5: //Prisoner Transport Vehicle
            {
                VehicleFaction_Create(playerid, 427, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 8000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 6: //HPV 1000
            {
                VehicleFaction_Create(playerid, 523, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 4000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 7: //Police Escort Vehicle
            {
                VehicleFaction_Create(playerid, 426, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 5000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 8: //Barracuda
            {
                VehicleFaction_Create(playerid, 601, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 10000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 9: //Insurgent
            {
                VehicleFaction_Create(playerid, 528, FACTION_POLICE, PoliceStuff[PoldaSpawnPOS][0], PoliceStuff[PoldaSpawnPOS][1], PoliceStuff[PoldaSpawnPOS][2], PoliceStuff[PoldaSpawnPOS][3], 36, 36, 7000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
        }
    }
    else if(dialogid == DIALOG_FEDERAL_GARAGE_BUY)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(!IsPlayerInDynamicArea(playerid, PoliceStuff[FederalGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Federal Garage!");

        // new count = 0;
        // foreach(new carid : PvtVehicles)
        // {
        //     if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
        //         count ++;
        // }
        // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda sudah penuh!");

        switch(listitem)
        {
            case 0: //sultan Patrol Unit
            {
                VehicleFaction_Create(playerid, 560, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 5000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 1: // Cheetah Speed Hunter
            {
                VehicleFaction_Create(playerid, 415, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 1, 2, 20000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 2: // Bullet Speed Hunter
            {
                VehicleFaction_Create(playerid, 541, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 0, 0, 20000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 3: //sanchez Patrol Unit
            {
                VehicleFaction_Create(playerid, 468, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 4000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 4: // FBI Rancher
            {
                VehicleFaction_Create(playerid, 490, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 6000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 5: //Prisoner Transport Vehicle
            {
                VehicleFaction_Create(playerid, 427, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 8000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 6: //HPV 1000
            {
                VehicleFaction_Create(playerid, 523, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 4000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 7: //Police Escort Vehicle
            {
                VehicleFaction_Create(playerid, 426, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 5000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 8: //Barracuda
            {
                VehicleFaction_Create(playerid, 601, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 10000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
            case 9: //Insurgent
            {
                VehicleFaction_Create(playerid, 528, FACTION_POLICE, PoliceStuff[FederalSpawnPOS][0], PoliceStuff[FederalSpawnPOS][1], PoliceStuff[FederalSpawnPOS][2], PoliceStuff[FederalSpawnPOS][3], 36, 36, 7000);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
            }
        }
    }
    else if(dialogid == DIALOG_FEDERAL_GARAGE)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        switch(listitem)
        {
            case 0:// Take out vehicle
            {
                if(CountPlayerFactVehInGarage(playerid, FACTION_POLICE) < 1) return ShowTDN(playerid, NOTIFICATION_WARNING, "You dont have any vehicles stored in this garage!");

                new id, count = CountPlayerFactVehInGarage(playerid, FACTION_POLICE), list[596];
                format(list,sizeof(list),"No\tVehicle Model\tNumber Plate\n");
                for(new itt = 0; itt < count; itt++)
                {
                    id = GetVehicleIDStoredFactGarage(playerid, itt, FACTION_POLICE);
                    if(itt == count)
                    {
                        format(list, sizeof(list), "%s%d\t%s\t%s", list, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                    } else format(list, sizeof(list), "%s%d\t%s\t%s\n", list, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                }
                ShowPlayerDialog(playerid, DIALOG_FEDERAL_GARAGE_OUT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Federal Garage", list, "Select", "Cancel");
            }
            case 1:// Simpan KendaraanA
            {
                new carid = -1, bool: foundnearby = false;
                if((carid = Vehicle_Nearest(playerid, 10.0)) != -1)
                {
                    if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
                    if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in faction garages!");
                    if(PlayerVehicle[carid][pVehFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a police vehicle!");
                    Vehicle_GetStatus(carid);
                    PlayerVehicle[carid][pVehFactStored] = FACTION_POLICE;

                    foundnearby = true;

                    if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
                        PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }
                }
                if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no KCRP Police vehicle belonging to you nearby!");
            }
            case 2:// Buy Vehicle
            {
                ShowPlayerDialog(playerid, DIALOG_FEDERAL_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- take Vehicle",
                "Model\
                \nSultan Patrol Unit\
                \n"GRAY"Cheetah Speed Hunter\
                \nBullet Speed Hunter\
                \n"GRAY"Sanchez Patrol Unit\
                \nFBI Rancher\
                \n"GRAY"Prisoner Transport Vehicle\
                \nHPV 1000\
                \n"GRAY"Police Escort Vehicle\
                \nBarracuda\
                \n"GRAY"Insurgent", "take", "Cancel");
            }
            case 3:// Delete Vehicle
            {
                new frmtdel[151];
                mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 1 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
                mysql_query(g_SQL, frmtdel);

                new rows = cache_num_rows();
                if(rows)
                {
                    new list[522], hkvid, hkvmod;

                    format(list, sizeof(list), "Database ID\tModel\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name_int(i, "id", hkvid);
                        cache_get_value_name_int(i, "PVeh_ModelID", hkvmod);

                        format(list, sizeof(list), "%s%d\t%s\n", list, hkvid, GetVehicleModelName(hkvmod));
                    }
                    ShowPlayerDialog(playerid, DIALOG_POLICE_GARAGE_DEL, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", "You do not have a police vehicle!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_POLICE_GARAGE_DEL)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");


        new frmtdel[151], Cache:execute;
        mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 1 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
        execute = mysql_query(g_SQL, frmtdel, true);
        new rowscount = cache_num_rows();
        if(rowscount)
        {
            new hvid, hvmod, kckstr[225], strgbg[128];
            if(listitem >= 0 && listitem < rowscount)
            {
                cache_get_value_name_int(listitem, "id", hvid);
                cache_get_value_name_int(listitem, "PVeh_ModelID", hvmod);

                format(kckstr, sizeof(kckstr), "You have successfully deleted the vehicle:\n\
                Database ID: %d\n\
                Model: %s", hvid, GetVehicleModelName(hvmod));
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", kckstr, "Close", "");

                new pvid = GetFactionVehicleIDFromListitem(playerid, listitem, FACTION_POLICE);

                PlayerVehicle[pvid][pVehExists] = false;
                if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                {
                    DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                    SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                    DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                    PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                }
                
                mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `id`=%d", hvid);
                mysql_tquery(g_SQL, strgbg);

                Iter_SafeRemove(PvtVehicles, pvid, pvid);
            }
        }
        cache_delete(execute);
    }
    else if(dialogid == DIALOG_FEDERAL_GARAGE_OUT)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havent selected a vehicle to take out!");

        new id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_POLICE);
        if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havent selected a vehicle to take out!");

        if(!IsPlayerInDynamicArea(playerid, PoliceStuff[FederalGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Federal Garage!");
        if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
        PlayerVehicle[id][pVehParked] = -1;
        PlayerVehicle[id][pVehHouseGarage] = -1;
        PlayerVehicle[id][pVehHelipadGarage] = -1;
        PlayerVehicle[id][pVehFamiliesGarage] = -1;
        PlayerVehicle[id][pVehFactStored] = -1;

        PlayerVehicle[id][pVehWorld] = GetPlayerVirtualWorld(playerid);
        PlayerVehicle[id][pVehInterior] = GetPlayerInterior(playerid);

        if(PlayerVehicle[id][pVehLocked])
            PlayerVehicle[id][pVehLocked] = false;

        PlayerVehicle[id][pVehPos][0] = PoliceStuff[FederalSpawnPOS][0];
        PlayerVehicle[id][pVehPos][1] = PoliceStuff[FederalSpawnPOS][1];
        PlayerVehicle[id][pVehPos][2] = PoliceStuff[FederalSpawnPOS][2];
        PlayerVehicle[id][pVehPos][3] = PoliceStuff[FederalSpawnPOS][3];

        OnPlayerVehicleRespawn(id);

        SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
    }
    else if(dialogid == DIALOG_POLICE_GARAGE_OUT)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
        if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havent selected a vehicle to take out!");

        new id = GetVehicleIDStoredFactGarage(playerid, listitem, 9);
        if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havent selected a vehicle to take out!");

        if(!IsPlayerInDynamicArea(playerid, PoliceStuff[PoldaGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Police Garage!");
        if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
        PlayerVehicle[id][pVehParked] = -1;
        PlayerVehicle[id][pVehHouseGarage] = -1;
        PlayerVehicle[id][pVehHelipadGarage] = -1;
        PlayerVehicle[id][pVehFamiliesGarage] = -1;
        PlayerVehicle[id][pVehFactStored] = -1;

        PlayerVehicle[id][pVehWorld] = GetPlayerVirtualWorld(playerid);
        PlayerVehicle[id][pVehInterior] = GetPlayerInterior(playerid);

        if(PlayerVehicle[id][pVehLocked])
            PlayerVehicle[id][pVehLocked] = false;

        PlayerVehicle[id][pVehPos][0] = PoliceStuff[PoldaSpawnPOS][0];
        PlayerVehicle[id][pVehPos][1] = PoliceStuff[PoldaSpawnPOS][1];
        PlayerVehicle[id][pVehPos][2] = PoliceStuff[PoldaSpawnPOS][2];
        PlayerVehicle[id][pVehPos][3] = PoliceStuff[PoldaSpawnPOS][3];
        OnPlayerVehicleRespawn(id);

        SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
    }
    else if(dialogid == DIALOG_POLICE_IMPOUND)
    {
        if(!response) return 1;

        if(isnull(inputtext))
        {
            ShowPlayerDialog(playerid, DIALOG_POLICE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Impound",
            "Error: Cannot be left empty!\nEnter the player ID whose vehicles you want to check", "Submit", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            ShowPlayerDialog(playerid, DIALOG_POLICE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Impound",
            "Error: Hanya dapat di isi angka!\nEnter the player ID whose vehicles you want to check", "Submit", "Cancel");
            return 1;
        }
        new targetid = strval(inputtext);
        if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        if(!IsPlayerNearPlayer(playerid, targetid, 5.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
        if(CountPlayerVehicleImpound(targetid) < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have any impounded vehicles!"); 
        ShowPlayerVehicleImpound(playerid, targetid);
        SetPVarInt(playerid, "PlayerHaveImpoundVeh", targetid);
    }
    else if(dialogid == DIALOG_POLICE_TAKE_IMPOUND)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the KCRP Police!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        new vehid = ReturnVehicleIDImpounded(GetPVarInt(playerid, "PlayerHaveImpoundVeh"), listitem);

        PlayerVehicle[vehid][pVehParked] = -1;
        PlayerVehicle[vehid][pVehHouseGarage] = -1;
        PlayerVehicle[vehid][pVehHelipadGarage] = -1;
        PlayerVehicle[vehid][pVehFamiliesGarage] = -1;
        PlayerVehicle[vehid][pVehFactStored] = -1;

        PlayerVehicle[vehid][pVehWorld] = GetPlayerVirtualWorld(playerid);
        PlayerVehicle[vehid][pVehInterior] = GetPlayerInterior(playerid);

        PlayerVehicle[vehid][pVehImpounded] = false;
        PlayerVehicle[vehid][pVehImpoundDuration] = 0;
        PlayerVehicle[vehid][pVehImpoundFee] = 0;
        format(PlayerVehicle[vehid][pVehImpoundReason], 32, "N/A");

        PlayerVehicle[vehid][pVehDamage][0] = 0;
        PlayerVehicle[vehid][pVehDamage][1] = 0;
        PlayerVehicle[vehid][pVehDamage][2] = 0;
        PlayerVehicle[vehid][pVehDamage][3] = 0;

        PlayerVehicle[vehid][pVehFuel] = MAX_FUEL_FULL;
        PlayerVehicle[vehid][pVehHealth] = 1000.0;

        PlayerVehicle[vehid][pVehPos][0] = PoliceStuff[PoldaSpawnPOS][0];
        PlayerVehicle[vehid][pVehPos][1] = PoliceStuff[PoldaSpawnPOS][1];
        PlayerVehicle[vehid][pVehPos][2] = PoliceStuff[PoldaSpawnPOS][2];
        PlayerVehicle[vehid][pVehPos][3] = PoliceStuff[PoldaSpawnPOS][3];

        OnPlayerVehicleRespawn(vehid);
        Info(playerid, "Successfully took out the vehicle "YELLOW"%s - %s"WHITE" from Vehicle Registration Office", GetVehicleModelName(PlayerVehicle[vehid][pVehModelID]), PlayerVehicle[vehid][pVehPlate]);
        DeletePVar(playerid, "PlayerHaveImpoundVeh");

        new dbstr[200];
        mysql_format(g_SQL, dbstr, sizeof(dbstr), "UPDATE `player_vehicles` SET `PVeh_Impounded`=0, `PVeh_ImpoundedPrice`=0, `PVeh_ImpoundedTime`=0, `PVeh_ImpoundedReason`='N/A' WHERE `id`=%d", PlayerVehicle[vehid][pVehID]);
        mysql_tquery(g_SQL, dbstr);
        /*if(PlayerVehicle[vehid][pVehImpoundDuration] <= gettime())
        {
            PlayerVehicle[vehid][pVehParked] = -1;
			PlayerVehicle[vehid][pVehHouseGarage] = -1;
            PlayerVehicle[vehid][pVehHelipadGarage] = -1;
			PlayerVehicle[vehid][pVehFamiliesGarage] = -1;
			PlayerVehicle[vehid][pVehFactStored] = -1;

            PlayerVehicle[vehid][pVehWorld] = GetPlayerVirtualWorld(playerid);
            PlayerVehicle[vehid][pVehInterior] = GetPlayerInterior(playerid);

            PlayerVehicle[vehid][pVehImpounded] = false;
            PlayerVehicle[vehid][pVehImpoundDuration] = 0;
            PlayerVehicle[vehid][pVehImpoundFee] = 0;
            format(PlayerVehicle[vehid][pVehImpoundReason], 32, "N/A");

            PlayerVehicle[vehid][pVehDamage][0] = 0;
            PlayerVehicle[vehid][pVehDamage][1] = 0;
            PlayerVehicle[vehid][pVehDamage][2] = 0;
            PlayerVehicle[vehid][pVehDamage][3] = 0;

            PlayerVehicle[vehid][pVehFuel] = MAX_FUEL_FULL;
            PlayerVehicle[vehid][pVehHealth] = 1000.0;

            PlayerVehicle[vehid][pVehPos][0] = PoliceStuff[PoldaSpawnPOS][0];
            PlayerVehicle[vehid][pVehPos][1] = PoliceStuff[PoldaSpawnPOS][1];
            PlayerVehicle[vehid][pVehPos][2] = PoliceStuff[PoldaSpawnPOS][2];
            PlayerVehicle[vehid][pVehPos][3] = PoliceStuff[PoldaSpawnPOS][3];

            OnPlayerVehicleRespawn(vehid);
            Info(playerid, "Successfully took out the vehicle "YELLOW"%s - %s"WHITE" from Vehicle Registration Office", GetVehicleModelName(PlayerVehicle[vehid][pVehModelID]), PlayerVehicle[vehid][pVehPlate]);
        
            new dbstr[200];
            mysql_format(g_SQL, dbstr, sizeof(dbstr), "UPDATE `player_vehicles` SET `PVeh_Impounded`=0, `PVeh_ImpoundedPrice`=0, `PVeh_ImpoundedTime`=0, `PVeh_ImpoundedReason`='N/A' WHERE `id`=%d", PlayerVehicle[vehid][pVehID]);
            mysql_tquery(g_SQL, dbstr);
        }
        else 
        {
            PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
            ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Impound",
            "Vehicle tersebut belum waktunya dikeluarkan!", "Close", "");
        }*/
    }
    else if(dialogid == DIALOG_PDM)
    {
        if(response)
        {
            if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the KCRP Police!");
            if(!AccountData[playerid][pDutyPD]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not ~g~On Duty");
            switch(listitem)
            {
                case 0: // Vehicle Interaction
                {
                    new vehid = GetNearestVehicleToPlayer(playerid, 4.0, false);
                    if(vehid == INVALID_VEHICLE_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near any vehicle!");
                    if(VehicleCore[vehid][vehAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is an admin static vehicle!");

                    foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists] && PlayerVehicle[i][pVehPhysic] == vehid)
                    {
                        NearestVehicleID[playerid] = vehid;
                    }
                    ShowPlayerDialog(playerid, DIALOG_PDM_VEHICLE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Vehicle Interaction",
                    "Vehicle Information\n"GRAY"Break into Vehicle\nSeize Vehicle to Insurance\n"GRAY"Impound Vehicle to Vehicle Registration Office", "Select", "Cancel");
                }
                case 1: // Spawn Object
                {
                    ShowPlayerDialog(playerid, DIALOG_PDM_OBJECT, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Spawn Object",
                    "Cone\n"GRAY"Road Barrier\nVehicle Mine", "Select", "Cancel");
                }
                case 2: // cek tahanan
                {
                    static frmxt[598], count, hours, minutes, seconds;
                    format(frmxt, sizeof(frmxt), "Prisoner Name\tRemaining Time\n");
                    foreach(new i : Player) if (IsPlayerConnected(i)) if (AccountData[i][pArrest])
                    {
                        GetElapsedTime(AccountData[i][pArrestTime]--, hours, minutes, seconds);
                        format(frmxt, sizeof(frmxt), "%s"YELLOW"P%d:"WHITE" %s\t%02d Hour %02d Minutes\n", frmxt, i, AccountData[i][pName], hours, minutes);
                        count ++;
                    }
                    if(count == 0)
                        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Prisoner List", "There are no players currently serving a prison sentence!", "Close", "");
                    else
                        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Prisoner List", frmxt, "Close", "");
                }
            }
        }
        else
        {
            ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }
    }
    else if(dialogid == DIALOG_PDM_OBJECT)
    {
        if(!response) return 1;
        switch(listitem)
        {
            case 0: // Cone
            {
                if(IsValidDynamicObject(PlayerFactionPoliceVars[playerid][PoliceConeObjid]))
                {
                    DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceConeObjid]);
                    PlayerFactionPoliceVars[playerid][PoliceConeObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;

                    SendRPMeAboveHead(playerid, "Pick up traffic cone", X11_PLUM1);
                    return 1;
                }

                if(DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceConeObjid]))
                    PlayerFactionPoliceVars[playerid][PoliceConeObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
                
                new Float:X, Float:Y, Float:Z, Float:Ang;
                GetPlayerPos(playerid, X, Y, Z);
                Ang = GetXYInFrontOfPlayer(playerid, X, Y, 3.0);
                PlayerFactionPoliceVars[playerid][PoliceConeObjid] = CreateDynamicObject(1238, X, Y, Z - 0.8, 0.0, 0.0, Ang, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), -1, 100.0);

                SendRPMeAboveHead(playerid, "Place Cone", X11_PLUM1);
            }
            case 1: //Road Barrier
            {
                if(IsValidDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid]))
                {
                    DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid]);
                    PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;

                    SendRPMeAboveHead(playerid, "Pick up road barrier", X11_PLUM1);
                    return 1;
                }

                if(DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid]))
                    PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
                
                new Float:X, Float:Y, Float:Z, Float:Ang;
                GetPlayerPos(playerid, X, Y, Z);
                Ang = GetXYInFrontOfPlayer(playerid, X, Y, 3.0);
                PlayerFactionPoliceVars[playerid][PoliceRoadBlockObjid] = CreateDynamicObject(1422, X, Y, Z - 0.8, 0.0, 0.0, Ang - 90, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), -1, 100.0);

                SendRPMeAboveHead(playerid, "Place road barrier", X11_PLUM1); 
            }
            case 2: //spike
            {
                if(IsValidDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRanjauObjid]))
                {
                    DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRanjauObjid]);
                    PlayerFactionPoliceVars[playerid][PoliceRanjauObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
                    PlayerFactionPoliceVars[playerid][PoliceRanjauPos][0] = 0.0;                    
                    PlayerFactionPoliceVars[playerid][PoliceRanjauPos][1] = 0.0;
                    PlayerFactionPoliceVars[playerid][PoliceRanjauPos][2] = 0.0;

                    SendRPMeAboveHead(playerid, "Pick up vehicle mine", X11_PLUM1);
                    return 1;
                }

                if(DestroyDynamicObject(PlayerFactionPoliceVars[playerid][PoliceRanjauObjid]))
                    PlayerFactionPoliceVars[playerid][PoliceRanjauObjid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
                
                new Float:X, Float:Y, Float:Z, Float:Ang;
                GetPlayerPos(playerid, X, Y, Z);
                Ang = GetXYInFrontOfPlayer(playerid, X, Y, 3.0);
                PlayerFactionPoliceVars[playerid][PoliceRanjauObjid] = CreateDynamicObject(2899, X, Y, Z - 0.7, 0.0, 0.0, Ang, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), -1, 100.0);
                PlayerFactionPoliceVars[playerid][PoliceRanjauPos][0] = X;                    
                PlayerFactionPoliceVars[playerid][PoliceRanjauPos][1] = Y;
                PlayerFactionPoliceVars[playerid][PoliceRanjauPos][2] = Z - 0.7;
                
                SendRPMeAboveHead(playerid, "Place vehicle mine", X11_PLUM1); 
            }
        }
    }
    else if(dialogid == DIALOG_PDM_VEHICLE)
    {
        if(!response) 
        {
            ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }

        if(AccountData[playerid][pFaction] != FACTION_POLICE) 
        {
            ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the KCRP Police!");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }

        if(!AccountData[playerid][pDutyPD]) 
        {
            ShowTDN(playerid, NOTIFICATION_ERROR, "You are not ~g~On Duty!");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }
        new vehid = NearestVehicleID[playerid];

        if(VehicleCore[vehid][vehAdmin]) 
        {
            ShowTDN(playerid, NOTIFICATION_ERROR, "This is an admin vehicle!");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }

        foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists] && PlayerVehicle[i][pVehPhysic] == vehid)
        {
            AccountData[playerid][pTempVehID] = i;
        }
        switch(listitem)
        {
            case 0: //vehicle info
            {
                static sha[597];

                foreach(new player : Player) if (AccountData[player][IsLoggedIn])
                {
                    if(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehOwnerID] == AccountData[player][pID])
                    {
                        format(sha, sizeof(sha), "Name Vehicle: %s\
                        \nVehicle Plate: %s\nOwner: %s\nVehicle Status: %s", GetVehicleName(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic]),
                        PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPlate], AccountData[player][pName], (PlayerVehicle[AccountData[playerid][pTempVehID]][pVehRental] == -1) ? ""GREEN"Dimiliki" : ""ORANGE"Rental");
                    }
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Vehicle Information", sha, "Close", "");
                }
            }
            case 1: // Bobol
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently doing something, please wait until the process is complete!");
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");
                if(!PlayerVehicle[AccountData[playerid][pTempVehID]][pVehLocked]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not locked!");

                AccountData[playerid][ActivityTime] = 1;
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "LOCKPICK");
                ShowProgressBar(playerid);

                pTimerDuringBobol[playerid] = SetTimerEx("BreachVehicleKey", 1000, true, "dd", playerid, PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic]);
                ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                SendRPMeAboveHead(playerid, "Vehicle Lockpicking", X11_PLUM1);
            }
            case 2: //asuransi
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently doing something, please wait until the process is complete!");
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");
                
                AccountData[playerid][ActivityTime] = 1;
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SEIZE");
                ShowProgressBar(playerid);

                ApplyAnimationEx(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0, 1);
                pTimerAsuransikan[playerid] = SetTimerEx("InsurancedVehicles", 1000, true, "dd", playerid, PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic]);
            }
            case 3: //Impound
            {
                ShowPlayerDialog(playerid, DIALOG_PDM_VEHICLE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Seize Vehicle",
                "Please enter the input using the format below!\n[Impound duration (days)] [fine] [reason]", "Input", "Cancel");
            }
        }
    }
    else if(dialogid == DIALOG_PDM_VEHICLE_IMPOUND)
    {
        if(!response) 
        {
            ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }

        if(AccountData[playerid][pFaction] != FACTION_POLICE) 
        {
            ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the KCRP Police!");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }

        if(!AccountData[playerid][pDutyPD]) 
        {
            ShowTDN(playerid, NOTIFICATION_ERROR, "You are not ~g~On Duty!");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }
        new vehid = NearestVehicleID[playerid];

        if(VehicleCore[vehid][vehAdmin]) 
        {
            ShowTDN(playerid, NOTIFICATION_ERROR, "This is an admin vehicle!");
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }
        
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently doing something, please wait until the process is complete!");
        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");

        if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_PDM_VEHICLE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Seize Vehicle",
        "Error: Cannot be left empty!\nPlease enter the input using the format below!\n[Impound duration (days)] [fine] [reason]", "Input", "Cancel");

        new impoundtime, fee, reason[128];
        if(sscanf(inputtext, "dds[128]", impoundtime, fee, reason)) return ShowPlayerDialog(playerid, DIALOG_PDM_VEHICLE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Seize Vehicle",
        "Please enter the input using the format below!\n[Impound duration (days)] [fine] [reason]", "Input", "Cancel");

        if(impoundtime < 1 || impoundtime > 30) return ShowPlayerDialog(playerid, DIALOG_PDM_VEHICLE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Seize Vehicle",
        "Error: Maximum duration is 30 days!\nPlease enter the input using the format below!\n[Impound duration (days)] [fine] [reason]", "Input", "Cancel");

        if(fee < 1) return ShowPlayerDialog(playerid, DIALOG_PDM_VEHICLE_IMPOUND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Seize Vehicle",
        "Error: You cannot enter an amount less than $1!\nPlease enter the input using the format below!\n[Impound duration (days)] [fine] [reason]", "Input", "Cancel");

        SetPVarString(playerid, "ImpoundReason", reason);
        SetPVarInt(playerid, "ImpoundTime", impoundtime);
        SetPVarInt(playerid, "ImpoundFee", fee);
        
        AccountData[playerid][ActivityTime] = 1;
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SEIZE");
        ShowProgressBar(playerid);

        ApplyAnimationEx(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0, 1);
        foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehPhysic] == vehid)
        {
            if(IsValidVehicle(PlayerVehicle[i][pVehPhysic]))
            {
                pTimerImpound[playerid] = SetTimerEx("ImpoundVehicles", 1000, true, "dd", playerid, PlayerVehicle[i][pVehPhysic]);
            }
        }
    }
    return 1;
}

CheckTargetWeapon(playerid, targetid)
{
    new frmtgun[596], weaponid, ammo, bool: found = false;
    format(frmtgun, sizeof(frmtgun), "Weapon\tAmmo\n");
    for(new i = 1; i < MAX_WEAPON_SLOT; i ++) {
        GetPlayerWeaponData(targetid, i, weaponid, ammo);

        if(weaponid){
            format(frmtgun, sizeof(frmtgun), "%s%s\t%d Ammo\n", frmtgun, ReturnWeaponName(weaponid), ammo);
            found = true;
        }
    }

    if(!found)
    {
        PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Weapon Ownership",
        "That player does not have any weapons!", "Close", "");
    }
    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Weapon Ownership",
    frmtgun, "Close", "");
    return 1;
}

Dialog:Dialog_PenjaraFederal(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP Police");
    new targetid = AccountData[playerid][pTarget];
    if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious. You cannot do this");

    if(!IsNumeric(inputtext))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Number format!");

    if(strval(inputtext) < 1 || strval(inputtext) > 120)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum 1 minute and maximum 120 minutes!");

    AccountData[targetid][pArrest] = 1;
    AccountData[targetid][pArrestTime] = floatround(strval(inputtext)) * 60;

    SetPlayerPosArrest(targetid, 1);
    SendClientMessageToAllEx(X11_LIGHTGREY, "[Federal] %s has been imprisoned for %d months.", GetRPName(targetid), strval(inputtext));
    
    return 1;
}

Dialog:BrankasPolice(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                new xjjs[512];
                format(xjjs, sizeof(xjjs), "Weapon\tAmmo\
                \nDesert Eagle\t100\
                \n"GRAY"M4A1\t500\
                \nShotgun\t100\
                \n"GRAY"MP-5\t150\
                \nSniper\t80\
                \n"GRAY"Spas\t100");
                Dialog_Show(playerid, BRGUNPOLICE, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Weapon Safe", xjjs, "Buy", "Close");
            }
            case 1:// 
            {
                if(AccountData[playerid][pTaserGun]) {
                    AccountData[playerid][pTaserGun] = 0;
                }
                ResetPlayerWeaponsEx(playerid);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You have returned the police weapon!");
            }
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection!");
    }
    return 1;
}

Dialog:BRGUNPOLICE(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    if(GetPlayerFaction(playerid) != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of Regional Police KCRP!");
    switch(listitem)
    {
        case 0:// nDesert Eagle
        {
            new weaponid = 24, ammo = 100;

            GivePlayerWeaponEx(playerid, weaponid, ammo);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Desert Eagle!");
        }
        case 1:// M4A1
        {
            new weaponid = 31, ammo = 500;

            GivePlayerWeaponEx(playerid, weaponid, ammo);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased an M4!");
        }
        case 2:// nShotgun
        {
            new weaponid = 25, ammo = 100;

            GivePlayerWeaponEx(playerid, weaponid, ammo);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Shotgun!");
        }
        case 3:// MP-5
        {
            new weaponid = 29, ammo = 150;

            GivePlayerWeaponEx(playerid, weaponid, ammo);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased an MP-5!");
        }
        case 4:// Sniper
        {
            new weaponid = 34, ammo = 80;

            GivePlayerWeaponEx(playerid, weaponid, ammo);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Sniper!");
        }
        case 5:// Spass
        {
            new weaponid = 27, ammo = 100;

            GivePlayerWeaponEx(playerid, weaponid, ammo);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a SPAS!");
        }
    }
    return 1;
}

Dialog:BrankasWeaponPolice(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                new weaponid = 24, ammo = 80;
                GivePlayerWeapon(playerid, weaponid, ammo);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You took a weapon from the safe");
                foreach(new i : Player) {
                    if(AccountData[i][pFaction] == 1 && IsPlayerConnected(i)) {
                        SendClientMessageEx(i, -1, ""C_POLISI"[LOGS Safe] "WHITE": Officer %s took %s from the Armory", GetRPName(playerid), ReturnWeaponName(weaponid));
                    }
                }
            }
            case 1:
            {
                new weaponid = 31, ammo = 150;
                GivePlayerWeapon(playerid, weaponid, ammo);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You took a weapon from the safe");
                foreach(new i : Player) {
                    if(AccountData[i][pFaction] == 1 && IsPlayerConnected(i)) {
                        SendClientMessageEx(i, -1, ""C_POLISI"[LOGS Safe] "WHITE": Officer %s took %s from the Armory", GetRPName(playerid), ReturnWeaponName(weaponid));
                    }
                }
            }
            case 2:
            {
                new weaponid = 25, ammo = 100;
                GivePlayerWeapon(playerid, weaponid, ammo);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You took a weapon from the safe");
                foreach(new i : Player) {
                    if(AccountData[i][pFaction] == 1 && IsPlayerConnected(i)) {
                        SendClientMessageEx(i, -1, ""C_POLISI"[LOGS Safe] "WHITE": Officer %s took %s from the Armory", GetRPName(playerid), ReturnWeaponName(weaponid));
                    }
                }
            }
            case 3:
            {
                new weaponid = 29, ammo = 200;
                GivePlayerWeapon(playerid, weaponid, ammo);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You took a weapon from the safe");
                foreach(new i : Player) {
                    if(AccountData[i][pFaction] == 1 && IsPlayerConnected(i)) {
                        SendClientMessageEx(i, -1, ""C_POLISI"[LOGS Safe] "WHITE": Officer %s took %s from the Armory", GetRPName(playerid), ReturnWeaponName(weaponid));
                    }
                }
            }
            case 4:
            {
                new weaponid = 34, ammo = 30;
                GivePlayerWeapon(playerid, weaponid, ammo);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You took a weapon from the safe");
                foreach(new i : Player) {
                    if(AccountData[i][pFaction] == 1 && IsPlayerConnected(i)) {
                        SendClientMessageEx(i, -1, ""C_POLISI"[LOGS Safe] "WHITE": Officer %s took %s from the Armory", GetRPName(playerid), ReturnWeaponName(weaponid));
                    }
                }
            }
            case 5://
            {
                if(!AccountData[playerid][pTaserGun])
                {
                    AccountData[playerid][pTaserGun] = 1;
                    new weaponid = 23, ammo = 20000;
                    GivePlayerWeapon(playerid, weaponid, ammo);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "You took a weapon from the safe");
                    foreach(new i : Player) {
                        if(AccountData[i][pFaction] == 1 && IsPlayerConnected(i)) {
                            SendClientMessageEx(i, -1, ""C_POLISI"[LOGS Safe] "WHITE": Officer %s took a Taser pistol from the Armory", GetRPName(playerid));
                        }
                    }
                }
            }
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection!");
    }
    return 1;
}
Dialog:DialogLockerSapd(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP City Police!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot change clothes!");
    switch(listitem)
    {
        case 0://
        {
            SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
            AccountData[playerid][pUsingUniform] = false;
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You changed into regular clothes!");
            SetPlayerArmourEx(playerid, 0);
        }
        case 1:// 
        {
            if(AccountData[playerid][pGender] == 1) {
                Dialog_Show(playerid, Clothes_MaleSAPD, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Duty Uniform", ""WHITE"Patrol Unit\
                \n"GRAY"Traffic Police 1\n"WHITE"Traffic Police 2\n"GRAY"Mobile Police 1\n"WHITE"Mobile Police 2\n"GRAY"Security Division\n"WHITE"General 1\
                \n"GRAY"General 2\n"WHITE"FBI\n"GRAY"Air Division\n"WHITE"Recruit\n"GRAY"Police Vest", "Select", "Cancel");
            } else {
                Dialog_Show(playerid, Clothes_FemaleSAPD, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Duty Uniform", ""WHITE"Patrol Unit\n"GRAY"Traffic Police\n"WHITE"Mobile Police\
                \n"GRAY"Police Vest", "Select", "Cancel");
            }
        }
    }
    return 1;
}
Dialog:Clothes_MaleSAPD(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0: AccountData[playerid][pUniform] = 311; // Patrol Unit
            case 1: AccountData[playerid][pUniform] = 282; // 
            case 2: AccountData[playerid][pUniform] = 284; // 
            case 3: AccountData[playerid][pUniform] = 280; // 
            case 4: AccountData[playerid][pUniform] = 285; // 
            case 5: AccountData[playerid][pUniform] = 304; // 
            case 6: AccountData[playerid][pUniform] = 283; // 
            case 7: AccountData[playerid][pUniform] = 310; // 
            case 8: AccountData[playerid][pUniform] = 286; // 
            case 9: AccountData[playerid][pUniform] = 305; // 
            case 10: AccountData[playerid][pUniform] = 303; // 
            case 11: 
            {
                if(!AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not wearing a uniform yet!");
                SetPlayerArmourEx(playerid, 200); //
            }
        }
        SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
        AccountData[playerid][pUsingUniform] = true;
    }
    return 1;
}
Dialog:Clothes_FemaleSAPD(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0: AccountData[playerid][pUniform] = 309;
            case 1: AccountData[playerid][pUniform] = 306;
            case 2: AccountData[playerid][pUniform] = 307;
            case 3: 
            {
                if(!AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not wearing a uniform yet!");
                SetPlayerArmourEx(playerid, 200); //
            }
        }
        SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
        AccountData[playerid][pUsingUniform] = true;
    }
    return 1;
}

// ----------- COMMAND FACTION Police -----------
CMD:melt(playerid, params[])
{
    if(!IsPlayerConnected(playerid)) return false;
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    if(!PlayerHasItem(playerid, "Lighter")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a lighter!");
    if(!IsMeltingArea(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the item smelting location!");

    ApplyAnimation(playerid, "ped", "Jetpack_Idle", 4.1, 0, 0, 0, 1, 2500, 1);
    SendRPMeAboveHead(playerid, "Lighting a fire using their lighter", X11_PLUM1);
    pTimerPeleburan[playerid] = SetTimerEx("FireOnLebur", 3500, false, "d", playerid);
    return 1;
}

CMD:pdm(playerid, params[])
{
    if(!IsPlayerConnected(playerid)) return false;
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP POLICE!");
    if(!AccountData[playerid][pDutyPD]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not on duty!");

    ShowPlayerDialog(playerid, DIALOG_PDM, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Menu",
    "Vehicle Interaction\
    \n"GRAY"Remove Object\
    \nPrisoner List", "Select", "Cancel");
    return 1;
}

CMD:takegunlic(playerid, params[])
{
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");

    new otherid;
    if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/takegunlic [name/playerid]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!IsPlayerNearPlayer(playerid, otherid, 2.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
    if(!AccountData[otherid][pGunLic]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have a weapon license!");

    AccountData[otherid][pGunLic] = 0;
    AccountData[otherid][pGunLicTime] = 0;
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully seized the weapon license from %s", ReturnName(otherid)));
    ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("%s seized your weapon license", ReturnName(playerid)));
    
    new cQuery[255];
    mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_characters` SET `Char_WeaponLic`=%d, `Char_WeaponLicTime`=%d WHERE `pID`=%d", AccountData[otherid][pGunLic], AccountData[otherid][pGunLicTime], AccountData[otherid][pID]);
    mysql_tquery(g_SQL, cQuery);
    return 1;
}

CMD:takeskck(playerid, params[])
{
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the KCRP Police!");
    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

    new otherid;
    if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/takeskck [name/playerid]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
    if(!AccountData[otherid][pSKCK]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have a Police Clearance Certificate or it has expired!");

    AccountData[otherid][pSKCK] = 0;
    AccountData[otherid][pSKCKTime] = 0;
    ShowTDN(otherid, NOTIFICATION_WARNING, sprintf("Officer %s took your Police Clearance Certificate.", ReturnName(playerid)));
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully taken %sâ€™s Police Clearance Certificate.", ReturnName(otherid)));
    return 1;
}

CMD:takesim(playerid, params[])
{
    if(!IsPlayerConnected(playerid)) return 0;
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP POLICE!");

    new otherid, sim;
    if(sscanf(params, "ud", otherid, sim))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/takesim [playerid/Name] [sim]~n~1. SIM A 2.SIM B 3.SIM C");
    
    if(sim < 1 || sim > 3)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid SIM. Must be between 1 and 3!");
    
    if(otherid == INVALID_PLAYER_ID)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not in the server or has disconnected!");
    
    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not in the server or has disconnected!");

    if(!IsPlayerNearPlayer(playerid, otherid, 3.0))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near that player!");

    switch(sim)
    {
        case 1:
        {
            if(AccountData[otherid][pSimA] != 1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have a Class A driving license!");
            
            AccountData[otherid][pSimA] = 0;
            AccountData[otherid][pSimATime] = 0;
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully taken %ss Class A driving license", GetRPName(otherid)));
            ShowTDN(otherid, NOTIFICATION_INFO, sprintf("Officer %s has taken your Class A driving license", GetRPName(playerid)));
        }
        case 2:
        {
            if(AccountData[otherid][pSimB] != 1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have a Class B driving license!");
            
            AccountData[otherid][pSimB] = 0;
            AccountData[otherid][pSimBTime] = 0;
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully taken %ss Class B driving license", GetRPName(otherid)));
            ShowTDN(otherid, NOTIFICATION_INFO, sprintf("Officer %s has taken your Class B driving license", GetRPName(playerid)));
        }
        case 3:
        {
            if(AccountData[otherid][pSimC] != 1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have a Class C driving license!");
            
            AccountData[otherid][pSimC] = 0;
            AccountData[otherid][pSimCTime] = 0;
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully taken %ss Class C driving license", GetRPName(otherid)));
            ShowTDN(otherid, NOTIFICATION_INFO, sprintf("Officer %s has taken your Class C driving license", GetRPName(playerid)));
        }
    }
    return 1;
}

CMD:makegunlic(playerid, params[])
{
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
    if(AccountData[playerid][pFactionRank] < 12) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank Brigadier General is required to issue a weapon license!");
    
    new otherid;
    if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makegunlic [name/playerid]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(AccountData[otherid][pGunLic]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player already has a gun license!");

    AccountData[otherid][pGunLic] = 1;
    AccountData[otherid][pGunLicTime] = gettime() + (30 * 86400);
    Info(playerid, "Successfully issued a weapon license to %s", ReturnName(otherid));
    Info(otherid, "Officer %s has issued you a weapon license", ReturnName(playerid));

    new cQuery[255];
    mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_characters` SET `Char_WeaponLic`=%d, `Char_WeaponLicTime`=%d WHERE `pID`=%d", AccountData[otherid][pGunLic], AccountData[otherid][pGunLicTime], AccountData[otherid][pID]);
    mysql_tquery(g_SQL, cQuery);
    return 1;
}

CMD:givesim(playerid, params[])
{
    if(!IsPlayerConnected(playerid)) return 0;
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP POLICE!");

    new otherid, sim;
    if(sscanf(params, "ud", otherid, sim))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/givesim [playerid/Name] [type sim]~n~1.SIM A 2.SIM B 3.SIM C");
    
    if(sim < 1 || sim > 3)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid SIM. Must be between 1 and 3!");
    
    if(otherid == INVALID_PLAYER_ID)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not in the server or has disconnected!");
    
    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not in the server or has disconnected!");

    if(!IsPlayerNearPlayer(playerid, otherid, 3.0))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near that player!");
    
    switch(sim)
    {
        case 1:
        {
            if(AccountData[otherid][pSimA] == 1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player already has a Class A driving license!");

            AccountData[otherid][pSimA] = 1;
            AccountData[otherid][pSimATime] = gettime() + (30 * 86400);// 30 Day / 1 bulan
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You gave a Class A driving license to %s", AccountData[otherid][pName]));
            ShowTDN(otherid, NOTIFICATION_INFO, sprintf("%s gave you a Class A driving license", AccountData[playerid][pName]));
        }
        case 2:
        {
            if(AccountData[otherid][pSimB] == 1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player already has a Class B driving license!");

            AccountData[otherid][pSimB] = 1;
            AccountData[otherid][pSimBTime] = gettime() + (30 * 86400);// 30 Day / 1 bulan
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You gave a Class B driving license to %s", AccountData[otherid][pName]));
            ShowTDN(otherid, NOTIFICATION_INFO, sprintf("%s gave you a Class B driving license", AccountData[playerid][pName]));
        }
        case 3:
        {
            if(AccountData[otherid][pSimC] == 1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player already has a Class C driving license!");

            AccountData[otherid][pSimC] = 1;
            AccountData[otherid][pSimCTime] = gettime() + (30 * 86400);// 30 Day / 1 bulan
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You gave a Class C driving license to %s", AccountData[otherid][pName]));
            ShowTDN(otherid, NOTIFICATION_INFO, sprintf("%s gave you a Class C driving license", AccountData[playerid][pName]));
        }
    }
    return 1;
}
CMD:giveplate(playerid, params[])
{
    if(!IsPlayerConnected(playerid) && !AccountData[playerid][IsLoggedIn]) return 0;
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot install a plate!");
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP City Police!");
    if(AccountData[playerid][pActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently doing something, please wait until the process is complete!");

    new vehid;
    if(sscanf(params, "d", vehid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/giveplate [VID]");

    if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");

    if(vehid == INVALID_VEHICLE_ID || !IsValidVehicle(vehid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "VID Vehicle No valid!");

    if(!IsPlayerNearVehicle(playerid, vehid, 3.5))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near that vehicle!");
    
    if(AccountData[playerid][ActivityTime] != 0) 
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are doing something, please wait!");
    
    foreach(new iterid : PvtVehicles)
    {
        if(PlayerVehicle[iterid][pVehPhysic] == vehid && IsValidVehicle(PlayerVehicle[iterid][pVehPhysic]))
        {
            if(PlayerVehicle[iterid][pVehPlateOwn] == 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle already has a license plate installed!");

            AccountData[playerid][ActivityTime] = 1;
            pTimerMakePlate[playerid] = SetTimerEx("MakePlate", 1000, true, "dd", playerid, PlayerVehicle[iterid][pVehPhysic]);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "INSTALLING PLATE");
            ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0, 1);
            ShowProgressBar(playerid);
        }
    }
    return 1;
}

forward FireOnLebur(playerid);
public FireOnLebur(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerPeleburan[playerid]);
        pTimerPeleburan[playerid] = -1;
        for(new i = 0; i != 4; i ++) {
            DestroyDynamicObject(FirePeleburan[i]);
        }
        return 0;
    }
    ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);

    FirePeleburan[0] = CreateDynamicObject(18691, 2619.182861, 2830.873046, 10.587377, 0.000000, 0.000000, 0.000000, 0, 0, -1, 200.00, 200.00); 
	FirePeleburan[1] = CreateDynamicObject(18691, 2618.001708, 2830.873046, 10.587377, 0.000000, 0.000000, 0.000000, 0, 0, -1, 200.00, 200.00); 
	FirePeleburan[2] = CreateDynamicObject(18691, 2618.371582, 2830.042236, 10.587377, 0.000000, 0.000000, 0.000000, 0, 0, -1, 200.00, 200.00); 
	FirePeleburan[3] = CreateDynamicObject(18691, 2618.371582, 2831.503662, 10.587377, 0.000000, 0.000000, 0.000000, 0, 0, -1, 200.00, 200.00);
    SetTimerEx("FireOffLebur", 10000, false, "d", playerid);
    return 1;
}
forward FireOffLebur(playerid);
public FireOffLebur(playerid)
{
    KillTimer(pTimerPeleburan[playerid]);
    pTimerPeleburan[playerid] = -1;
    for(new i = 0; i != 4; i ++) {
        DestroyDynamicObject(FirePeleburan[i]);
    }
    return 1;
}

forward ImpoundVehicles(playerid, VID);
public ImpoundVehicles(playerid, VID)
{
    if(VID == -1) return 0;

    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerImpound[playerid]);
        pTimerImpound[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(GetNearestVehicleToPlayer(playerid, 3.5, false) != VID)
    {
        KillTimer(pTimerImpound[playerid]);
        pTimerImpound[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are too far from the vehicle!");
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pTimerImpound[playerid]);
        pTimerImpound[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerImpound[playerid]);
        pTimerImpound[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        new impoundtime = GetPVarInt(playerid, "ImpoundTime");
        new fee = GetPVarInt(playerid, "ImpoundFee");
        new reason[128];
        GetPVarString(playerid, "ImpoundReason", reason, sizeof(reason));

        foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists] && PlayerVehicle[i][pVehPhysic] == VID)
        {
            foreach(new player : Player)
            {
                if(PlayerVehicle[i][pVehOwnerID] == AccountData[player][pID])
                {
                    SendClientMessageEx(player, X11_ORANGE1, "[IMPOUND] "WHITE": Your vehicle has been impounded for %d days // Fine: %s // Reason: %s", impoundtime, FormatMoney(fee), reason);
                }
            }

            PlayerVehicle[i][pVehImpounded] = true;
            PlayerVehicle[i][pVehImpoundFee] = fee;
            PlayerVehicle[i][pVehImpoundDuration] = gettime() + (3600 * 24 * impoundtime);
            format(PlayerVehicle[i][pVehImpoundReason], sizeof(reason), reason);

            if(IsValidVehicle(PlayerVehicle[i][pVehPhysic])) DestroyVehicle(PlayerVehicle[i][pVehPhysic]);
            PlayerVehicle[i][pVehPhysic] = INVALID_VEHICLE_ID;

            new dbstr[258];
            mysql_format(g_SQL, dbstr, sizeof(dbstr), "UPDATE `player_vehicles` SET `PVeh_Impounded`=1, `PVeh_ImpoundedTime`=%d, `PVeh_ImpoundedPrice`=%d, `PVeh_ImpoundedReason`='%s' WHERE `id`=%d", PlayerVehicle[i][pVehImpoundDuration], PlayerVehicle[i][pVehImpoundFee], PlayerVehicle[i][pVehImpoundReason], PlayerVehicle[i][pVehID]);
            mysql_tquery(g_SQL, dbstr);
        }
        NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
        AccountData[playerid][pTempVehID] = -1;
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward InsurancedVehicles(playerid, VID);
public InsurancedVehicles(playerid, VID)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerAsuransikan[playerid]);
        pTimerAsuransikan[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(GetNearestVehicleToPlayer(playerid, 3.5, false) != VID)
    {
        KillTimer(pTimerAsuransikan[playerid]);
        pTimerAsuransikan[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are too far from the vehicle!");
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pTimerAsuransikan[playerid]);
        pTimerAsuransikan[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 10)
    {
        KillTimer(pTimerAsuransikan[playerid]);
        pTimerAsuransikan[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists] && PlayerVehicle[i][pVehPhysic] == VID)
        {
            PlayerVehicle[i][pVehInsuranced] = true;
            if(IsValidVehicle(PlayerVehicle[i][pVehPhysic])) DestroyVehicle(PlayerVehicle[i][pVehPhysic]);
            PlayerVehicle[i][pVehPhysic] = INVALID_VEHICLE_ID;
        }
        NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
        AccountData[playerid][pTempVehID] = -1;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Vehicle seizure for insurance has been successfully completed");
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/10;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward BreachVehicleKey(playerid, VID);
public BreachVehicleKey(playerid, VID)
{
    if(VID == -1) return 0;

    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerDuringBobol[playerid]);
        pTimerDuringBobol[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(GetNearestVehicleToPlayer(playerid, 3.5, false) != VID)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are too far from the vehicle!");
        KillTimer(pTimerDuringBobol[playerid]);
        pTimerDuringBobol[playerid] = -1;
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
        KillTimer(pTimerDuringBobol[playerid]);
        pTimerDuringBobol[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerDuringBobol[playerid]);
        pTimerDuringBobol[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists] && PlayerVehicle[i][pVehPhysic] == VID)
        {
            PlayerVehicle[i][pVehLocked] = false;
            LockVehicle(PlayerVehicle[i][pVehPhysic], false);
            ToggleVehicleLights(PlayerVehicle[i][pVehPhysic], false);
        }
        NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
        AccountData[playerid][pTempVehID] = -1;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully forced the vehicle lock using a lockpick!");
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward MakePlate(playerid, vehicleid);
public MakePlate(playerid, vehicleid)
{
    if(vehicleid == -1) return false;

    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerMakePlate[playerid]);
        pTimerMakePlate[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTimerMakePlate[playerid]);
        pTimerMakePlate[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetNearestVehicleToPlayer(playerid, 3.5, false) != vehicleid)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the vehicle!");
        KillTimer(pTimerMakePlate[playerid]);
        pTimerMakePlate[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Metal Plate") < 1)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a metal plate!");
        KillTimer(pTimerMakePlate[playerid]);
        pTimerMakePlate[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 130)
    {
        KillTimer(pTimerMakePlate[playerid]);
        pTimerMakePlate[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Metal Plate");
        ShowItemBox(playerid, "Removed 1x", "Metal Plate", 3117);

        foreach(new iterid : PvtVehicles)
        {
            if(PlayerVehicle[iterid][pVehPhysic] == vehicleid && IsValidVehicle(PlayerVehicle[iterid][pVehPhysic]))
            {
                new xd1 = Random(sizeof(g_Alphabet)),
                    xd2 = Random(sizeof(g_Alphabet)),
                    xd3 = Random(sizeof(g_Alphabet));
                
                PlayerVehicle[iterid][pVehPlateOwn] = true;
                format(PlayerVehicle[iterid][pVehPlate], 128, "AE %d%d%d%d %s%s%s", random(10), random(10), random(10), random(10), g_Alphabet[xd1], g_Alphabet[xd2], g_Alphabet[xd3]);
                SavePlayerVehicle(iterid);
                
                RespawnVehicle(PlayerVehicle[iterid][pVehPhysic]);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "The plate has been successfully installed on the vehicle!");
                foreach(new pid : Player) if(PlayerVehicle[iterid][pVehOwnerID] == AccountData[pid][pID])
                {
                    SendClientMessageEx(pid, -1, ""YELLOW"INFORMATION: "WHITE" Officer %s has attached plate %s to your vehicle", ReturnName(playerid), PlayerVehicle[iterid][pVehPlate]);
                }
            }   
        }
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 16.25;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/130;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

/*DialogPages:PolisiSetRank(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan Member Regional Police KCRP!");
    if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank KOMJEN None mengakses Boss Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 1 ORDER BY `Char_FactionRank` DESC");
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
        cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot assign a rank higher than yours!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
        "Please select a position to assign (enter numbers only):\n\
        1. BRIPDA\n\
        2. BRIPTU\n\
        3. BRIPKA\n\
        4. AIPDA\n\
        5. AIPTU\n\
        6. IPDA\n\
        7. IPTU\n\
        8. AKP\n\
        9. KOMPOL\n\
        10. AKPB\n\
        11. KOMBES\n\
        12. BRIGJEN\n\
        13. IRJEN\n\
        14. KOMJEN\n\
        15. JENDPOL", "Set", "Cancel");
    }
    return 1;
}

DialogPages:PolisiKickMember(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan Member Regional Police KCRP!");
    if(AccountData[playerid][pFactionRank] < 14) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank KOMJEN None mengakses Boss Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 1 ORDER BY `Char_FactionRank` DESC");
    if(cache_num_rows())
    {
        new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

        cache_get_value_name_int(listitem, "pID", pidrow);
        cache_get_value_name(listitem, "Char_Name", fckname);
        cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
        cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick someone with a higher rank than yours!");

        // Vehicle pribadi yg milik faction di cek
        new strgbg[158];
        mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 1", pidrow);
        mysql_tquery(g_SQL, strgbg);

        foreach(new i : Player)
        {
            if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
            {
                AccountData[i][pFaction] = 0;
                AccountData[i][pFactionRank] = 0;

                //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik diDelete
                foreach(new pvid : PvtVehicles)
                {
                    if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                    {
                        if(PlayerVehicle[pvid][pVehFaction] == FACTION_POLICE)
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
                if(AccountData[i][pDutyPD])
                    AccountData[i][pDutyPD] = false;
                if(AccountData[i][pUsingUniform])
					AccountData[i][pUsingUniform] = false;
				SetPlayerSkin(i, AccountData[i][pSkin]);
                RefreshFactionMap(i);
                ShowTDN(i, NOTIFICATION_WARNING, "Anda telah dikeluarkan dari faction Police KCRP!");
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "You have successfully kicked the member:\n\
        Name: %s\n\
        Rank: %s\n\
        Last Online: %s", fckname, PolisiRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member",
        kckstr, "Close", "");

        AccountData[playerid][pTempSQLFactMemberID] = -1;
        AccountData[playerid][pTempSQLFactRank] = 0;
    }
    return 1;
}*/

forward OnPolisiDeposit(playerid);
public OnPolisiDeposit(playerid)
{
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    FactionBrankas[playerid][factionBrankasID] = 0;
    FactionBrankas[playerid][factionBrankasTemp] = EOS;
    FactionBrankas[playerid][factionBrankasModel] = 0;
    FactionBrankas[playerid][factionBrankasQuant] = 0;
    return 1;
}

CheckPlayerInSpike(playerid)
{
    if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
    {
        foreach(new i : Player) if(AccountData[i][pSpawned] && AccountData[i][IsLoggedIn])
        {
            if(PlayerFactionPoliceVars[i][PoliceRanjauObjid] && IsPlayerInRangeOfPoint(playerid, 3.5, PlayerFactionPoliceVars[i][PoliceRanjauPos][0], PlayerFactionPoliceVars[i][PoliceRanjauPos][1], PlayerFactionPoliceVars[i][PoliceRanjauPos][2]))
            {
                if(IsPlayerInAnyVehicle(playerid))
				{
					new carid = GetPlayerVehicleID(playerid);
					GetVehicleDamageStatus(carid, PlayerVehicle[carid][pVehDamage][0], PlayerVehicle[carid][pVehDamage][1], PlayerVehicle[carid][pVehDamage][2], PlayerVehicle[carid][pVehDamage][3]);
					PlayerVehicle[carid][pVehDamage][3] = encode_tires(1, 1, 1, 1);
					UpdateVehicleDamageStatus(carid, PlayerVehicle[carid][pVehDamage][0], PlayerVehicle[carid][pVehDamage][1], PlayerVehicle[carid][pVehDamage][2], PlayerVehicle[carid][pVehDamage][3]);
				}
            }
        }
    }
    return 1;
}

encode_tires(tires1, tires2, tires3, tires4) {

	return tires1 | (tires2 << 1) | (tires3 << 2) | (tires4 << 3);
}
