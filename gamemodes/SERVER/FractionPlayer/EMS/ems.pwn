#include <YSI\y_hooks>

new const EMSRank[12][] = {
    "N/A",
    "Trainee",
    "Nurse",
    "General Practitioner",
    "Specialist",
    "Disciplinary Committee",
    "General Committee",
    "General Secretary",
    "HR Director",
    "Medical Director",
    "Deputy Chief Director",
    "Chief Director"
};
enum e_emsstuff
{
    Float:EMSGaragePOS[3],
    Float:EMSSpawnPOS[4],

    STREAMER_TAG_AREA:EMSDuty,
    STREAMER_TAG_AREA:EMSLocker,
    STREAMER_TAG_AREA:EMSGarage,
    STREAMER_TAG_AREA:EMSBrankas,
    STREAMER_TAG_AREA:EMSDesk,
    STREAMER_TAG_AREA:EMSItemsLocker,
    STREAMER_TAG_AREA:EMSHeli,
};
new EMSStuff[e_emsstuff];
new STREAMER_TAG_OBJECT: EMSObject[MAX_PLAYERS][7];
new bool: EMSSpawnHeli[MAX_PLAYERS] = {false, ...};
new EMSHeliVeh[MAX_PLAYERS];

new pTimerReviving[MAX_PLAYERS] = {-1, ...};

VarsDoorEms()
{
    EMSStuff[EMSDuty] = CreateDynamicSphere(1316.4388,-1356.1575,13.6691, 2.0, 0, 0, -1);
    EMSStuff[EMSGarage] = CreateDynamicSphere(1301.2827,-1381.0022,13.5892, 2.0, 0, 0, -1);			
    EMSStuff[EMSBrankas] = CreateDynamicSphere(1295.9595,-1370.5758,13.5799, 2.0, 0, 0, -1);
    EMSStuff[EMSLocker] = CreateDynamicSphere(1294.7867,-1373.3348,13.5779, 2.0, 0, 0, -1);
    EMSStuff[EMSDesk] = CreateDynamicSphere(1283.6329,-1364.8800,13.6691, 2.0, 0, 0, -1);
    EMSStuff[EMSItemsLocker] = CreateDynamicSphere(1285.3368,-1366.9917,13.6691, 2.0, 0, 0, -1);
    EMSStuff[EMSHeli] = CreateDynamicSphere(2065.6079, -1431.7476, 48.3359, 2.0, 0, 0, -1);
    EMSStuff[EMSGaragePOS][0] = 1301.2827 ;
    EMSStuff[EMSGaragePOS][1] = -1381.0022;
    EMSStuff[EMSGaragePOS][2] = 13.6691;
    
    EMSStuff[EMSSpawnPOS][0] = 1302.2544;
    EMSStuff[EMSSpawnPOS][1] = -1386.5707;
    EMSStuff[EMSSpawnPOS][2] = 13.5197;
    EMSStuff[EMSSpawnPOS][3] = 184.0821;
}

hook OnGameModeInit()
{
    VarsDoorEms();
    return 1;
}

hook OnPlayerConnect(playerid)
{
    pTimerReviving[playerid] = -1;
    EMSSpawnHeli[playerid] = false;
    EMSHeliVeh[playerid] = INVALID_VEHICLE_ID;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(EMSSpawnHeli[playerid])
    {
        if(IsValidVehicle(EMSHeliVeh[playerid])) DestroyVehicle(EMSHeliVeh[playerid]);
    }
    KillTimer(pTimerReviving[playerid]);
    pTimerReviving[playerid] = -1;
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pFaction] == FACTION_EMS)
        {
            if(IsPlayerInDynamicArea(playerid, EMSStuff[EMSDuty]))
            {
                if(!AccountData[playerid][pDutyEms])
                {
                    AccountData[playerid][pDutyEms] = true;
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~g~On Duty~w~ as EMS");
                    AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "d", playerid);
                }
                else 
                {
                    AccountData[playerid][pDutyEms] = false;
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~r~Off Duty~w~ as EMS");
                }
                RefreshFactionMap(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, EMSStuff[EMSLocker]) && AccountData[playerid][pDutyEms])
            {
                ShowPlayerDialog(playerid, DIALOG_EMS_LOCKER, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Locker EMS",
                "Normal Clothes\n"GRAY"Duty Clothes", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, EMSStuff[EMSDesk]) && AccountData[playerid][pDutyEms])
            {
                if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the desk!");

                ShowPlayerDialog(playerid, DIALOG_EMS_BOSDESK, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Bos Desk",
                "Invite\
                \n"GRAY"Manage Position\
                \nKick\
                \n"GRAY"View Members\
                \nFinancial Balance\
                \n"GRAY"Deposit Balance\
                \nWithdraw Balance", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, EMSStuff[EMSHeli]) && AccountData[playerid][pDutyEms])
            {
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside a vehicle!");
                if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
                if(!EMSSpawnHeli[playerid])
                {
                    EMSHeliVeh[playerid] = AddStaticVehicleEx(487, 2080.3137, -1424.0839, 51.3115, 358.8177, 3, 1, 60000, 1);
                    VehicleCore[EMSHeliVeh[playerid]][vCoreFuel] = MAX_FUEL_FULL;
                    PutPlayerInVehicle(playerid, EMSHeliVeh[playerid], 0);
                    EMSSpawnHeli[playerid] = true;
                }
                else 
                {
                    if(IsValidVehicle(EMSHeliVeh[playerid])) DestroyVehicle(EMSHeliVeh[playerid]);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Helicopter returned successfully");
                    EMSSpawnHeli[playerid] = false;
                }
            }

            if(IsPlayerInRangeOfPoint(playerid, 2.0, EMSStuff[EMSGaragePOS][0], EMSStuff[EMSGaragePOS][1], EMSStuff[EMSGaragePOS][2]) && AccountData[playerid][pDutyEms])
            {
                ShowPlayerDialog(playerid, DIALOG_EMS_GARAGE, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Garage",
                "Take Out Vehicle\
                \n"GRAY"Store Vehicle\
                \nBuy Vehicle\
                \n"GRAY"Delete Vehicle", "Select", "Cancel");  
            }

            if(IsPlayerInDynamicArea(playerid, EMSStuff[EMSBrankas]) && AccountData[playerid][pDutyEms])
            {
                if(NearPlayerOpenStorage(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "A nearby player is opening the safe!");
                
                AccountData[playerid][menuShowed] = true;
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                "Store Item\n"GRAY"Retrieve Item", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, EMSStuff[EMSItemsLocker]) && AccountData[playerid][pDutyEms])
            {
                if(AccountData[playerid][pFactionRank] < 3) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Dokter untuk akses store!");
                
                new sstr[512];
                format(sstr, sizeof sstr, "Item\tStock\tPrice\n");
                format(sstr, sizeof sstr, "%sBandage\t%d\t$25\n", sstr, Bandage);
                format(sstr, sizeof sstr, "%sMedkit\t%d\t$75\n", sstr, Medkit);
                format(sstr, sizeof sstr, "%sAlprazolam\t%d\t$50\n", sstr, PillStress);
                Dialog_Show(playerid, Brankas_Ems, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", sstr, "Select", "Cancel");
            }
        }
    }
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pFaction] == FACTION_EMS)
    {
        if(areaid == EMSStuff[EMSBrankas] && AccountData[playerid][pDutyEms])
        {
            ShowKey(playerid, "EMS Safe", "Y");
        }

        if(areaid == EMSStuff[EMSDuty])
        {
            if(!AccountData[playerid][pDutyEms])
            {
                ShowKey(playerid, " ~g~On Duty", "Y");
            }
            else
            {
                ShowKey(playerid, " ~r~Off Duty", "Y");
            }
        }

        if(areaid == EMSStuff[EMSLocker] && AccountData[playerid][pDutyEms])
        {
            ShowKey(playerid, "EMS Locker", "Y");
        }
        
        if(areaid == EMSStuff[EMSGarage] && AccountData[playerid][pDutyEms])
        {
            ShowKey(playerid, "EMS Garage", "Y");
        }

        if(areaid == EMSStuff[EMSDesk] && AccountData[playerid][pDutyEms])
        {
            ShowKey(playerid, "EMS Desk", "Y");               
        }
        
        if(areaid == EMSStuff[EMSHeli] && AccountData[playerid][pDutyEms])
        {
            if(!EMSSpawnHeli[playerid])
            {
                ShowKey(playerid, "Spawn Helicopter", "Y");               
            }
            else 
            {
                ShowKey(playerid, "Return Helicopter", "Y");
            }
        }

        if(areaid == EMSStuff[EMSItemsLocker] && AccountData[playerid][pDutyEms])
        {
            ShowKey(playerid, "Store EMS", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == EMSStuff[EMSBrankas])
    {
        HideShortKey(playerid);
    }

    if(areaid == EMSStuff[EMSItemsLocker])
    {
        HideShortKey(playerid);
    }

    if(areaid == EMSStuff[EMSDuty])
    {
        if(!AccountData[playerid][pDutyEms])
        {
            HideShortKey(playerid);
        }
        else
        {
            HideShortKey(playerid);
        }
    }

    if(areaid == EMSStuff[EMSLocker])
    {
        HideShortKey(playerid);
    }
    
    if(areaid == EMSStuff[EMSGarage])
    {
        HideShortKey(playerid);
    }

    if(areaid == EMSStuff[EMSDesk])
    {
        HideShortKey(playerid);         
    }
    
    if(areaid == EMSStuff[EMSHeli])
    {
        HideShortKey(playerid);         
    }
    return 1;
}

Dialog:Brankas_Ems(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                Dialog_Show(playerid, Perban_Ems, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", "Please follow this format:\n[take] [amount] or [deposit] [amount]\nPlease enter without brackets [] in the field below:", "Input", "Cancel");
            }
            case 1:
            {
                Dialog_Show(playerid, Medkit_Ems, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", "Please follow this format:\n[take] [amount] or [deposit] [amount]\nPlease enter without brackets [] in the field below:", "Input", "Cancel");
            }
            case 2:
            {
                Dialog_Show(playerid, Pill_Ems, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", "Please follow this format:\n[take] [amount] or [deposit] [amount]\nPlease enter without brackets [] in the field below:", "Input", "Cancel");
            }
        }
    }
    else ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    return 1;
}
Dialog:Pill_Ems(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext, "s[128]d", option, amount))
        {
            Dialog_Show(playerid, Pill_Ems, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", "Please follow this format:\n[take] [amount] or [deposit] [amount]\nPlease enter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "take", true))
        {
            new harga = 50;
            new bayar = amount * harga;
            if(GetPlayerMoney(playerid) < bayar) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
            if(amount > PillStress) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are not that many in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            PillStress -= amount;
            GivePlayerMoneyEx(playerid, -bayar);
            Inventory_Add(playerid, "Alprazolam", 1241, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully taken Alprazolam");
            BrankasEms_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Bought %d Alprazolam from the Pharmacy", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }

        if(!strcmp(option, "deposit", true))
        {
            new harga = 50;
            if(amount > Inventory_Count(playerid, "Alprazolam")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that many Alprazolam!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input");

            new paydepo = amount * harga;
            PillStress += amount;
            GivePlayerMoneyEx(playerid, paydepo);
            Inventory_Remove(playerid, "Alprazolam", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored Alprazolam");
            BrankasEms_Save();
        }
    }
    else ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    return 1;
}

Dialog:Medkit_Ems(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext, "s[128]d", option, amount))
        {
            Dialog_Show(playerid, Medkit_Ems, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Safe EMS", "Please follow the format below:\n[take] [amount] or [deposit] [amount]\nPlease enter without symbols ][ in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "take", true))
        {
            new harga = 75;
            new bayar = amount * harga;
            if(GetPlayerMoney(playerid) < bayar) return ShowTDN(playerid, NOTIFICATION_ERROR, "You dont have enough money!");
            if(amount > Medkit) return ShowTDN(playerid, NOTIFICATION_ERROR, "There isnt that much stock in the vault!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Medkit -= amount;
            GivePlayerMoneyEx(playerid, -bayar);
            Inventory_Add(playerid, "Medkit", 11738, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully taken a medkit");
            BrankasEms_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Bought %d medkits from the pharmacy", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }

        if(!strcmp(option, "deposit", true))
        {
            new harga = 75;
            if(amount > Inventory_Count(playerid, "Medkit")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have that many medkits!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input");

            new paydepo = amount * harga;
            Medkit += amount;
            GivePlayerMoneyEx(playerid, paydepo);
            Inventory_Remove(playerid, "Medkit", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the medkit");
            BrankasEms_Save();
        }
    }
    else ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection!");
    return 1;
}

Dialog:Perban_Ems(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext, "s[128]d", option, amount))
        {
            Dialog_Show(playerid, Perban_Ems, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", "Please follow this format:\n[take] [amount] or [deposit] [amount]\nPlease enter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "take", true))
        {
            new harga = 25;
            new bayar = amount * harga;
            if(GetPlayerMoney(playerid) < bayar) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
            if(amount > Bandage) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are not that many in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Bandage -= amount;
            GivePlayerMoneyEx(playerid, -bayar);
            Inventory_Add(playerid, "Bandage", 11736, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully taken a bandage");
            BrankasEms_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Bought %d Bandages from the Pharmacy", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }

        if(!strcmp(option, "deposit", true))
        {
            new harga = 25;
            if(amount > Inventory_Count(playerid, "Bandage")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that many bandages!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input");

            new paydepo = amount * harga;
            Bandage += amount;
            GivePlayerMoneyEx(playerid, paydepo);
            Inventory_Remove(playerid, "Bandage", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored a bandage");
            BrankasEms_Save();
        }
    }
    else ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    static icsr[1026];
    switch(dialogid)
    {
        case DIALOG_EMSBRANKAS:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(GetPlayerFaction(playerid) != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0:// bandage
                {
                    ShowPlayerDialog(playerid, DIALOG_EMSBKCONFIRM, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Safe EMS",
                    ""WHITE"You are about to buy a Bandage with:\
                    \n\nMoney: $150\
                    \nCloth: 50x\
                    \nPure Oil: 25x\
                    \nPlastic: 150x\
                    \nRubber: 25x\
                    \n\n"YELLOW"( Enter the amount you want to buy! )", "Input", "Cancel");
                }
                case 1:// medkit 
                {
                    ShowPlayerDialog(playerid, DIALOG_EMSBKCONFIRM, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Safe EMS",
                    ""WHITE"You are about to buy a Medkit with:\
                    \n\nMoney: $150\
                    \nCloth: 20x\
                    \nPure Oil: 10x\
                    \nPlastic: 15x\
                    \nRubber: 10x\
                    \n\n"YELLOW"( Enter the amount you want to buy! )", "Input", "Cancel");
                }
                case 2:// Alprazolam
                {
                    ShowPlayerDialog(playerid, DIALOG_EMSBKCONFIRM, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Safe EMS",
                    ""WHITE"You are about to buy Alprazolam with:\
                    \n\nMoney: $150\
                    \nCloth: 5x\
                    \nPure Oil: 6x\
                    \nPlastic: 7x\
                    \nRubber: 8x\
                    \n\n"YELLOW"( Enter the amount you want to buy! )", "Input", "Cancel");
                }
            }
            AccountData[playerid][pTempSQLFactMemberID] = listitem;
        }
        case DIALOG_EMSBKCONFIRM:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_EMSBKCONFIRM, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Safe EMS",
            "Error: Cannot be empty!\
            \n( Enter the amount you want to buy! )", "Input", "Cancel");
            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_EMSBKCONFIRM, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Safe EMS",
            "Error: Only numbers can be entered!\
            \n( Enter the amount you want to buy! )", "Input", "Cancel");

            static value, sha[168]; 
            value = strval(inputtext);

            if(value < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

            switch(AccountData[playerid][pTempSQLFactMemberID])
            {
                case 0:// bandage
                {
                    new pricing = value * 150;
                    new bahan1 = value * 50;// Cloth
                    new bahan2 = value * 25;// pure oil
                    new bahan3 = value * 150;// Plastic
                    new bahan4 = value * 25;// Rubber
                    if(AccountData[playerid][pMoney] < pricing) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
                    if(Inventory_Count(playerid, "Cloth") < bahan1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough cloth!");
                    if(Inventory_Count(playerid, "Pure Oil") < bahan2) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough Pure Oil!");
                    if(Inventory_Count(playerid, "Plastic") < bahan3) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough plastic!");
                    if(Inventory_Count(playerid, "Rubber") < bahan4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough rubber!");

                    if(GetTotalWeightFloat(playerid) > 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
                    TakePlayerMoneyEx(playerid, pricing);
                    Inventory_Remove(playerid, "Cloth", bahan1);
                    Inventory_Remove(playerid, "Pure Oil", bahan2);
                    Inventory_Remove(playerid, "Plastic", bahan3);
                    Inventory_Remove(playerid, "Rubber", bahan4);
                    EMSMoneyVault += pricing;
                    mysql_format(g_SQL, sha, sizeof(sha), "UPDATE `stuffs` SET `emsmoneyvault`=%d WHERE id=0", EMSMoneyVault);
                    mysql_tquery(g_SQL, sha);
                    Inventory_Add(playerid, "Bandage", 11736, value);
                    ShowItemBox(playerid, sprintf("Recieved %dx", value), "BANDAGE", 11736);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully taken a bandage!");
                }
                case 1://medkit 
                {
                    new pricing = value * 150;
                    new bahan1 = value * 20;// Cloth
                    new bahan2 = value * 10;// pure oil
                    new bahan3 = value * 15;// Plastic
                    new bahan4 = value * 10;// Rubber
                    if(AccountData[playerid][pMoney] < pricing) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
                    if(Inventory_Count(playerid, "Cloth") < bahan1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough cloth!");
                    if(Inventory_Count(playerid, "Pure Oil") < bahan2) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough Pure Oil!");
                    if(Inventory_Count(playerid, "Plastic") < bahan3) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough plastic!");
                    if(Inventory_Count(playerid, "Rubber") < bahan4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough rubber!");

                    if(GetTotalWeightFloat(playerid) > 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
                    TakePlayerMoneyEx(playerid, pricing);
                    Inventory_Remove(playerid, "Cloth", bahan1);
                    Inventory_Remove(playerid, "Pure Oil", bahan2);
                    Inventory_Remove(playerid, "Plastic", bahan3);
                    Inventory_Remove(playerid, "Rubber", bahan4);
                    EMSMoneyVault += pricing;
                    mysql_format(g_SQL, sha, sizeof(sha), "UPDATE `stuffs` SET `emsmoneyvault`=%d WHERE id=0", EMSMoneyVault);
                    mysql_tquery(g_SQL, sha);
                    Inventory_Add(playerid, "Medkit", 11738, value);
                    ShowItemBox(playerid, sprintf("Recieved %dx", value), "MEDKIT", 11738);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully taken a medkit!");
                }
                case 2:// Alprazolam
                {
                    new pricing = value * 150;
                    new bahan1 = value * 5;// Cloth
                    new bahan2 = value * 6;// pure oil
                    new bahan3 = value * 7;// Plastic
                    new bahan4 = value * 8;// Rubber
                    if(AccountData[playerid][pMoney] < pricing) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
                    if(Inventory_Count(playerid, "Cloth") < bahan1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough cloth!");
                    if(Inventory_Count(playerid, "Pure Oil") < bahan2) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough Pure Oil!");
                    if(Inventory_Count(playerid, "Plastic") < bahan3) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough plastic!");
                    if(Inventory_Count(playerid, "Rubber") < bahan4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough rubber!");

                    if(GetTotalWeightFloat(playerid) > 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
                    TakePlayerMoneyEx(playerid, pricing);
                    Inventory_Remove(playerid, "Cloth", bahan1);
                    Inventory_Remove(playerid, "Pure Oil", bahan2);
                    Inventory_Remove(playerid, "Plastic", bahan3);
                    Inventory_Remove(playerid, "Rubber", bahan4);
                    EMSMoneyVault += pricing;
                    mysql_format(g_SQL, sha, sizeof(sha), "UPDATE `stuffs` SET `emsmoneyvault`=%d WHERE id=0", EMSMoneyVault);
                    mysql_tquery(g_SQL, sha);
                    Inventory_Add(playerid, "Alprazolam", 1241, value);
                    ShowItemBox(playerid, sprintf("Recieved %dx", value), "Alprazolam", 1241);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully taken Alprazolam!");
                }
            }
            AccountData[playerid][pTempSQLFactMemberID] = -1;
        }
        case DIALOG_EMS_GARAGE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0: //takeout
                {
                    if(!CountPlayerFactVehInGarage(playerid, FACTION_EMS)) return ShowTDN(playerid, NOTIFICATION_WARNING, "You don't have any vehicles stored here!");

                    new id, count = CountPlayerFactVehInGarage(playerid, FACTION_EMS), lstr[596];
                    format(lstr, sizeof(lstr), "No\tVehicle Model\tPlate Number\n");
                    for(new itt; itt < count; itt++)
                    {
                        id = GetVehicleIDStoredFactGarage(playerid, itt, FACTION_EMS);
                        if(itt == count)
                        {
                            format(lstr, sizeof(lstr), "%s%d\t%s\t%s", lstr, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                        }
                        else format(lstr, sizeof(lstr), "%s%d\t%s\t%s\n", lstr, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                    }
                    ShowPlayerDialog(playerid, DIALOG_EMS_GARAGE_TAKEOUT, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Garage", lstr, "Select", "Cancel");
                }
                case 1:// Store Vehicle
                {
                    new carid = -1, bool: foundnearby = false;
                    if((carid = Vehicle_Nearest(playerid, 12.0)) != -1)
                    {
                        if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
                        if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in the Faction garage!");
                        if(PlayerVehicle[carid][pVehFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not an EMS vehicle!");
                        Vehicle_GetStatus(carid);
                        PlayerVehicle[carid][pVehFactStored] = FACTION_EMS;

                        foundnearby = true;

                        if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
                        {
                            DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
                            SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

                            DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
                            PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
                        }
                    }
                    if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no EMS vehicles of yours nearby!");
                }
                case 2:// Buy Vehicle
                {
                    ShowPlayerDialog(playerid, DIALOG_EMS_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Garage",
                    "Model\
                    \nAmbulance\
                    \n"GRAY"Hearse\
                    \nFBI Rancher\
                    \n"GRAY"Sanchez", "Select", "Cancel");
                }
                case 3:// Hapus Vehicle
                {
                    new frmtdel[158];
                    mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 3 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
                    mysql_query(g_SQL, frmtdel);

                    new rowscount = cache_num_rows();
                    if(rowscount)
                    {
                        new list[255], havpid, havmod;

                        format(list, sizeof(list), "Database ID\tModel\n");
                        for(new x; x < rowscount; ++x)
                        {
                            cache_get_value_name_int(x, "id", havpid);
                            cache_get_value_name_int(x, "PVeh_ModelID", havmod);

                            format(list, sizeof(list), "%s%d\t%s\n", list, havpid, GetVehicleModelName(havmod));
                        }
                        ShowPlayerDialog(playerid, DIALOG_EMS_GARAGE_DELETE, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Delete Vehicle", "You do not have an EMS vehicle.", "Close", "");
                    }
                }
            }
        }
        case DIALOG_EMS_GARAGE_BUY:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(!IsPlayerInDynamicArea(playerid, EMSStuff[EMSGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the EMS Garage!");

            // new count = 0;
            // foreach(new carid : PvtVehicles)
            // {
            //     if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
            //         count ++;
            // }
            // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda sudah penuh!");

            switch(listitem)
            {
                case 0: //ambulance
                {
                    VehicleFaction_Create(playerid, 416, FACTION_EMS, EMSStuff[EMSSpawnPOS][0], EMSStuff[EMSSpawnPOS][1], EMSStuff[EMSSpawnPOS][2], EMSStuff[EMSSpawnPOS][3], 1, 3, 5000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 1: //ambulance
                {
                    VehicleFaction_Create(playerid, 442, FACTION_EMS, EMSStuff[EMSSpawnPOS][0], EMSStuff[EMSSpawnPOS][1], EMSStuff[EMSSpawnPOS][2], EMSStuff[EMSSpawnPOS][3], 0, 0, 8000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 2: //FBI Rancher
                {
                    VehicleFaction_Create(playerid, 490, FACTION_EMS, EMSStuff[EMSSpawnPOS][0], EMSStuff[EMSSpawnPOS][1], EMSStuff[EMSSpawnPOS][2], EMSStuff[EMSSpawnPOS][3], 3, 3, 6000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 3: //Sanchez
                {
                    VehicleFaction_Create(playerid, 468, FACTION_EMS, EMSStuff[EMSSpawnPOS][0], EMSStuff[EMSSpawnPOS][1], EMSStuff[EMSSpawnPOS][2], EMSStuff[EMSSpawnPOS][3], 3, 3, 4000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
            }
        }
        case DIALOG_EMS_GARAGE_TAKEOUT:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            new id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_EMS);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            if(!IsPlayerInDynamicArea(playerid, EMSStuff[EMSGarage])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the EMS Garage!");
            if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
            PlayerVehicle[id][pVehParked] = -1;
            PlayerVehicle[id][pVehHouseGarage] = -1;
            PlayerVehicle[id][pVehHelipadGarage] = -1;
            PlayerVehicle[id][pVehFamiliesGarage] = -1;
            PlayerVehicle[id][pVehFactStored] = -1;

            PlayerVehicle[id][pVehWorld] = GetPlayerVirtualWorld(playerid);
            PlayerVehicle[id][pVehInterior] = GetPlayerInterior(playerid);

            if(PlayerVehicle[id][pVehLocked])
                PlayerVehicle[id][pVehLocked] = false;

            PlayerVehicle[id][pVehPos][0] = EMSStuff[EMSSpawnPOS][0];
            PlayerVehicle[id][pVehPos][1] = EMSStuff[EMSSpawnPOS][1];
            PlayerVehicle[id][pVehPos][2] = EMSStuff[EMSSpawnPOS][2];
            PlayerVehicle[id][pVehPos][3] = EMSStuff[EMSSpawnPOS][3];

            OnPlayerVehicleRespawn(id);

            SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
        }
        case DIALOG_EMS_PANEL:
        {
            if(!response) return 1;
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            new targetid = AccountData[playerid][pTarget];
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious, you cannot use the Panel!");
            switch(listitem)
            {
                case 0: //revive
                {
                    if(!PlayerHasItem(playerid, "Medkit")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a medkit!");
                    if(AccountData[playerid][EMSDuringReviving]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already reviving someone, please wait!");
                    if(!AccountData[targetid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not unconscious!");

                    Inventory_Remove(playerid, "Medkit");
                    SendRPMeAboveHead(playerid, "Revives the victim with a Medkit", X11_PLUM1);

                    ApplyAnimation(playerid, "MEDIC", "CPR", 8.33, 1, 0, 0, 1, 0, 1);

                    AccountData[playerid][ActivityTime] = 1;
                    AccountData[playerid][EMSDuringReviving] = true;
                    pTimerReviving[playerid] = SetTimerEx("EMSReviving", 1000, true, "dd", playerid, targetid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "REVIVING");
                    ShowProgressBar(playerid);
                }
                case 1:// Treatment
                {   
                    if(AccountData[targetid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is currently busy!");
                    
                    SendRPMeAboveHead(playerid, "Provides treatment services", X11_PLUM1);
                    AccountData[targetid][ActivityTime] = 1;
                    pTimerReviving[targetid] = SetTimerEx("EMSTreatment", 1000, true, "d", targetid);
                    PlayerTextDrawSetString(targetid, ProgressBar[targetid][3], "TREATMENT");
                    TogglePlayerControllable(targetid, false);
                    ApplyAnimationEx(targetid, "CRACK", "crckidle1", 4.1, 0, 0, 0, 1, 0, 1);
                    ShowProgressBar(targetid);
                }
                case 2://drag
                {
                    CarryPlayerNearest(playerid, targetid);
                }
                case 3:// undrag
                {
                    new oncarry = IsDragging[playerid];
                    TogglePlayerControllable(oncarry, true);
                    AccountData[oncarry][pDraggedBy] = INVALID_PLAYER_ID;
                    IsDragging[playerid] = INVALID_PLAYER_ID;
                    SendRPMeAboveHead(playerid, "Releases the drag", X11_LIGHTGREEN);
                }
                case 4:// Cuff
                {
                    if(AccountData[targetid][pCuffed])
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already cuffed!");
                    
                    AccountData[targetid][pCuffed] = 1;
                    SetPlayerSpecialAction(targetid, SPECIAL_ACTION_CUFFED);
                    ShowTDN(targetid, NOTIFICATION_WARNING, "You have been cuffed!");
                }
                case 5:// Uncuff
                {
                    if(!AccountData[targetid][pCuffed])
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not cuffed!");
                    
                    AccountData[targetid][pCuffed] = 0;
                    ClearAnimations(targetid, 1);
                    SetPlayerSpecialAction(targetid, SPECIAL_ACTION_NONE);
                    ShowTDN(targetid, NOTIFICATION_WARNING, "Your cuffs have been removed!");
                }
                case 6:// Unpaid Invoice
                {
                    PeriksaInvoice(playerid, targetid);
                }
                case 7:// give manual invoice
                {
                    GivePlayerInvoice(playerid, targetid);
                }
                case 8:// Check health
                {
                    GetBoneStatus(playerid, targetid);
                }
                case 9:// Put victim in vehicle
                {
                    new seatid,
                        vehicleid = GetNearestVehicleToPlayer(playerid, 3.0, false)
                    ;
                    if(!AccountData[targetid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not unconscious!");
                    if(vehicleid == INVALID_VEHICLE_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near a vehicle!");
                    if(GetVehicleModel(vehicleid) == 416)
                    {
                        seatid = GetAvailableSeat(vehicleid, 2);

                        if(seatid == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no empty seats in the vehicle!");
                    
                        ClearAnimations(targetid, 1);
                        AccountData[targetid][pInjured] = 2;

                        PutPlayerInVehicle(targetid, vehicleid, seatid);

                        TogglePlayerControllable(targetid, 0);
                        SetPlayerHealth(targetid, 100.0);
                    }
                    else ShowTDN(playerid, NOTIFICATION_ERROR, "This is not an Ambulance!");
                }
                case 10:// take out
                {
                    new vehicleid = GetNearestVehicleToPlayer(playerid, 3.0, false);
                    if(AccountData[targetid][pInjured] != 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not unconscious!");
                    if(!IsPlayerInVehicle(targetid, vehicleid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not in your vehicle!");

                    RemovePlayerFromVehicle(targetid);
                    AccountData[targetid][pInjured] = 1;
                }
                case 11:// check blacklist
                {
                    ShowDurringBlacklist(playerid, targetid);
                }
            }
        }
        case DIALOG_EMSVAULT:
        {
            if(!response) 
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }
            if(AccountData[playerid][pFaction] != FACTION_EMS)
            {
                AccountData[playerid][menuShowed] = false;   
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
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
                        ShowPlayerDialog(playerid, DIALOG_EMSVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", str, "Select", "Cancel");
                    }
                    else 
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                        "You don't have any items to store!", "Close", "");
                    }
                }
                case 1: //withdraw
                {
                    new str[4036], amounts, itemname[64];
                    format(str, sizeof(str), "Item Name\tAmount\tWeight (-/-)\n");
                    mysql_query(g_SQL, "SELECT * FROM `ems_brankas` WHERE `PID`=0");
                    if(cache_num_rows() > 0)
                    {
                        for(new x; x < cache_num_rows(); ++x)
                        {
                            cache_get_value_name(x, "Item", itemname);
                            cache_get_value_name_int(x, "Quantity", amounts);

                            format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_EMSVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe", str, "Select", "Cancel");
                    }
                    else 
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                        "There are no items in the safe at the moment!", "Close", "");
                    }
                }
            }
        }
        case DIALOG_EMSVAULT_DEPOSIT:
        {
            if(!response) 
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            }

            if(listitem == -1) 
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda belum memilih item!");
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
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
            }
        }
        case DIALOG_EMSVAULT_IN:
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
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext);
            Inventory_Remove(playerid, FactionBrankas[playerid][factionBrankasTemp], quantity);
            ShowItemBox(playerid, sprintf("Removed %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Storing %s amount %d into the safe", FactionBrankas[playerid][factionBrankasTemp], quantity);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], quantity, frmtx);

            new invstr[1028];
            mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `ems_brankas` WHERE `PID`=0 AND `Item` = '%s'", FactionBrankas[playerid][factionBrankasTemp]);
            mysql_query(g_SQL, shstr);
            new rows = cache_num_rows();
            if(rows > 0)
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `ems_brankas` SET `Quantity` = `Quantity` + %d WHERE `PID` = 0 AND `Item`='%s'", quantity, FactionBrankas[playerid][factionBrankasTemp]);
                mysql_tquery(g_SQL, invstr, "OnEMSDeposit", "i", playerid);
            }
            else 
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `ems_brankas` SET `PID`=0, `Item`='%s', `Model`=%d, `Quantity`=%d", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
                mysql_tquery(g_SQL, invstr, "OnEMSDeposit", "i", playerid);
            }
            AccountData[playerid][menuShowed] = false;
        }
        case DIALOG_EMSVAULT_WITHDRAW:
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
            mysql_query(g_SQL, "SELECT * FROM `ems_brankas` WHERE `PID`=0");
            if(cache_num_rows() > 0)
            {
                cache_get_value_name_int(listitem, "ID", FactionBrankas[playerid][factionBrankasID]);
                cache_get_value_name(listitem, "Item", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "Model", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "Quantity", FactionBrankas[playerid][factionBrankasQuant]);

                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
            }
            else 
            {
                AccountData[playerid][menuShowed] = false;
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                "This safe is empty!", "Close", "");
            }
        }
        case DIALOG_EMSVAULT_OUT:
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
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nOnly numbers are allowed!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nInvalid amount!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_EMSVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext), jts[150];

            if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!"), AccountData[playerid][menuShowed] = false;

            FactionBrankas[playerid][factionBrankasQuant] -= quantity;
            if(FactionBrankas[playerid][factionBrankasQuant] > 0)
            {
                mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `ems_brankas` SET `Quantity`=%d WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasQuant], FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            else 
            {
                mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `ems_brankas` WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            Inventory_Add(playerid, FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);
            
            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Retrieving %s amount %d from the safe", FactionBrankas[playerid][factionBrankasTemp], quantity);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], quantity, frmtx);

            FactionBrankas[playerid][factionBrankasID] = 0;
            FactionBrankas[playerid][factionBrankasTemp] = EOS;
            FactionBrankas[playerid][factionBrankasModel] = 0;
            FactionBrankas[playerid][factionBrankasQuant] = 0;
            AccountData[playerid][menuShowed] = false;
        }
        case DIALOG_EMS_GARAGE_DELETE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");

            new frmtdel[151], Cache:execute;
            mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 3 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
            execute = mysql_query(g_SQL, frmtdel, true);
            new rowscount = cache_num_rows();
            if(rowscount)
            {
                new hvid, hvmod, kckstr[225], strgbg[128];

                if(listitem >= 0 && listitem < rowscount)
                {
                    cache_get_value_name_int(listitem, "id", hvid);
                    cache_get_value_name_int(listitem, "PVeh_ModelID", hvmod);

                    format(kckstr, sizeof(kckstr), "You have successfully deleted the vehicle:\
                    \nDatabase ID: %d\
                    \nModel: %s", hvid, GetVehicleModelName(hvmod));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Delete Vehicle", kckstr, "Close", "");

                    new pvid = GetFactionVehicleIDFromListitem(playerid, listitem, FACTION_EMS);

                    PlayerVehicle[pvid][pVehExists] = false;
                    if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                        PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }

                    mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `id` = %d", hvid);
                    mysql_tquery(g_SQL, strgbg);

                    Iter_SafeRemove(PvtVehicles, pvid, pvid);
                }
            }
            cache_delete(execute);
        }
        case DIALOG_EMS_BOSDESK:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot access the Boss Desk!");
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
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Invite", "There are no players nearby!", "Close", "");
                    }

                    ShowPlayerDialog(playerid, DIALOG_EMS_INVITE, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Invite", frmxt, "Select", "Cancel");
                }
                case 1:// Manage Positions
                {
                    mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 3 ORDER BY Char_FactionRank DESC");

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

                            format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, EMSRank[fckrank], fcklastlogin);
                        }
                        ShowPlayerDialog(playerid, DIALOG_EMSSETRANK, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Set Position", shstr, "Select", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Set Position", "No EMS Members!", "Close", "");
                    }
                }
                case 2:// Kick Offline / Online
                {
                    mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 3 ORDER BY Char_FactionRank DESC");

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

                            format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, EMSRank[fckrank], fcklastlogin);
                        }
                        ShowPlayerDialog(playerid, DIALOG_EMSKICKMEMBER, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Kick Member", shstr, "Kick", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Kick Member", "No EMS Members!", "Close", "");
                    }
                }
                case 3:// Anggota Online
                {
                    new duty[128], lstr[1024];
                    format(lstr, sizeof lstr, "Name\tRank\tDuty Status\n");
                    foreach(new i : Player) {
                        if(AccountData[i][pFaction] == 3) {
                            switch(AccountData[i][pDutyEms])
                            {
                                case 0:
                                {
                                    duty = ""RED_E"Off Duty";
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
                    Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Members", lstr, "Close", "");
                }
                case 4:// Saldo Finansial
                {
                    new frmxt[158];
                    format(frmxt, sizeof(frmxt), "The EMS company currently has a balance of:\
                    \n"DARKGREEN"%s", FormatMoney(EMSMoneyVault));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Money", frmxt, "Close", "");
                }
                case 5:// Deposit saldo
                {
                    ShowPlayerDialog(playerid, DIALOG_DEPOSIT_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Deposit",
                    "Please enter the deposit amount for the company balance:", "Input", "Cancel");
                }
                case 6://
                {
                    ShowPlayerDialog(playerid, DIALOG_WITHDRAW_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Withdraw",
                    "Please enter the cash withdrawal amount from the company balance:", "Input", "Cancel");
                }
            }
        }
        case DIALOG_DEPOSIT_EMS:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the Boss Desk!");
            new depocash = strval(inputtext), frmtmny[128];
            if(depocash > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
            if(depocash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for deposit!");
            TakePlayerMoneyEx(playerid, depocash);
            EMSMoneyVault += depocash;
            mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `emsmoneyvault` = %d WHERE `ID` = 0", EMSMoneyVault);
            mysql_tquery(g_SQL, frmtmny);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Anda berhasil deposit %s untuk EMS MHRP", FormatMoney(depocash)));

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Deposited %s into the company", FormatMoney(depocash));
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], depocash, frmtx);
        }
        case DIALOG_WITHDRAW_EMS:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the Boss Desk!");
            new withdrawcash = strval(inputtext), frmtmny[128];
            if(withdrawcash > EMSMoneyVault) return ShowTDN(playerid, NOTIFICATION_ERROR, "The company doesn't have that much money!");
            if(withdrawcash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for withdrawal!");
            EMSMoneyVault -= withdrawcash;
            GivePlayerMoneyEx(playerid, withdrawcash);

            mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `emsmoneyvault` = %d WHERE `ID` = 0", EMSMoneyVault);
            mysql_tquery(g_SQL, frmtmny);

            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], withdrawcash, "EMS");
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully withdrawn %s from EMS", FormatMoney(withdrawcash)));

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "EMS - Withdrew %s from the company", FormatMoney(withdrawcash));
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], withdrawcash, frmtx);
        }
        case DIALOG_EMSKICKMEMBER:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 3 ORDER BY `Char_FactionRank` DESC");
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
                mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 3", pidrow);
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
                                if(PlayerVehicle[pvid][pVehFaction] == FACTION_EMS)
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
                        if(AccountData[i][pDutyEms])
                            AccountData[i][pDutyEms] = false;
                        if(AccountData[i][pUsingUniform])
                            AccountData[i][pUsingUniform] = false;
                        SetPlayerSkin(i, AccountData[i][pSkin]);
                        ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the EMS faction!");
                    }
                }
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
                mysql_tquery(g_SQL, icsr);
                format(kckstr, sizeof(kckstr), "You have successfully kicked a member:\n\
                Nama: %s\n\
                Rank: %s\n\
                Last Online: %s", fckname, EMSRank[fckrank], fcklastlogin);
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Kick Member",
                kckstr, "Close", "");
                
                AccountData[playerid][pTempSQLFactMemberID] = -1;
                AccountData[playerid][pTempSQLFactRank] = 0;
            }
        }
        case DIALOG_EMSSETRANK:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 3 ORDER BY `Char_FactionRank` DESC");
            new rows = cache_num_rows();
            if(rows)
            {
                cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
                cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot set a position for a rank higher than yours!");
                ShowPlayerDialog(playerid, DIALOG_RANK_SET_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Manage Position", \
                "Please select the position to be set (enter numbers only):\n\
                1. Trainee\n\
                2. Nurse\n\
                3. General Practitioner\n\
                4. Specialist\n\
                5. Disciplinary Committee\n\
                6. General Committee\n\
                7. General Secretary\n\
                8. HR Director\n\
                9. Medical Director\n\
                10.Deputy Chief Director\n\
                11.Chief Director", "Set", "Cancel");
            }
        }
        case DIALOG_RANK_SET_EMS:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the Boss Desk!");

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Manage Positions", \
            "Error: Cannot be left empty!\n\
            Please select a position to assign (enter numbers only):\n\
            1. Training\n\
            2. Nurse\n\
            3. General Practitioner\n\
            4. Specialist Doctor\n\
            5. Disciplinary Committee\n\
            6. General Committee\n\
            7. Secretary General\n\
            8. HR Director\n\
            9. Director of Scientific Affairs\n\
            10.Deputy Director General\n\
            11.President Director", "Set", "Cancel");
            
            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Manage Positions", \
            "Error: Numbers only!\n\
            Please select a position to assign (enter numbers only):\n\
            1. Training\n\
            2. Nurse\n\
            3. General Practitioner\n\
            4. Specialist Doctor\n\
            5. Disciplinary Committee\n\
            6. General Committee\n\
            7. Secretary General\n\
            8. HR Director\n\
            9. Director of Scientific Affairs\n\
            10.Deputy Director General\n\
            11.President Director", "Set", "Cancel");

            if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFactionRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Manage Position", \
            "Error: Cannot be set below 1 or higher than your position!\n\
            Please select a position to assign (enter numbers only):\n\
            1. Training\n\
            2. Nurse\n\
            3. General Practitioner\n\
            4. Specialist Doctor\n\
            5. Disciplinary Committee\n\
            6. General Committee\n\
            7. Secretary General\n\
            8. HR Director\n\
            9. Director of Scientific Affairs\n\
            10.Deputy Director General\n\
            11.President Director", "Set", "Cancel");

            new affah[128];
            mysql_format(g_SQL, affah, sizeof(affah), "UPDATE `player_characters` SET `Char_FactionRank`=%d WHERE `pID`=%d", strval(inputtext), AccountData[playerid][pTempSQLFactMemberID]);
            mysql_tquery(g_SQL, affah);

            foreach(new i : Player)
            {
                if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && AccountData[playerid][pTempSQLFactMemberID] == AccountData[i][pID])
                {
                    AccountData[i][pFactionRank] = strval(inputtext);
                    ShowTDN(i, NOTIFICATION_INFO, "Your new position in the faction has been changed");
                }
            }

            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the faction position of that player");
        }
        case DIALOG_EMS_INVITE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Disciplinary Committee rank required to access the boss desk!");

            new targetid = NearestPlayer[playerid][listitem];
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            AccountData[targetid][pFaction] = FACTION_EMS;
            AccountData[targetid][pFactionRank] = 1;
            RefreshFactionMap(targetid);
            mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction` = 3, `Char_FactionRank` = 1 WHERE `pID` = %d", AccountData[targetid][pID]);
            mysql_tquery(g_SQL, icsr);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully invited %s to the faction", AccountData[targetid][pName]));
        }
        case DIALOG_EMS_LOCKER:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");

            switch(listitem)
            {
                case 0:
                {
                    SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
                    AccountData[playerid][pUsingUniform] = false;
                }
                case 1:
                {
                    ShowPlayerDialog(playerid, DIALOG_EMS_CLOTHES, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- EMS Locker",
                    "Doctor 1\
                    \n"GRAY"Doctor 2\
                    \nDoctor 3\
                    \n"GRAY"Doctor 4", "Select", "Cancel");
                }
            }
        }
        case DIALOG_EMS_CLOTHES:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(!AccountData[playerid][pDutyEms]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on EMS duty!");
            if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not an EMS member!");

            switch(listitem)
            {
                case 0: AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (70) : (141);
                case 1: AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (276) : (308);
                case 2: AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (275) : (219);
                case 3: AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (274) : (148);
            }
            SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
            AccountData[playerid][pUsingUniform] = true;
        }
    }
    return 0;
}

forward EMSTreatment(playerid);
public EMSTreatment(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerReviving[playerid]);
        pTimerReviving[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerReviving[playerid]);
        pTimerReviving[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        TogglePlayerControllable(playerid, true);
        ShowPlayerFooter(playerid, "~r~EMS:~w~ Treatment is complete");

        AccountData[playerid][pHead] = 100;
        AccountData[playerid][pPerut] = 100;
        AccountData[playerid][pRHand] = 100;
        AccountData[playerid][pLHand] = 100;
        AccountData[playerid][pRFoot] = 100;
        AccountData[playerid][pLFoot] = 100;
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;
        
        new Float:Health;
        GetPlayerHealth(playerid, Health);

        Health += 10;
        if(Health > 100) {
            Health = 100.0;
        }

        SetPlayerHealthEx(playerid, Health);

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/20;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward EMSReviving(playerid, targetid);
public EMSReviving(playerid, targetid)
{
    if(!IsPlayerConnected(playerid))    
    {
        KillTimer(pTimerReviving[playerid]);
        pTimerReviving[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInjured(targetid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not unconscious!");
        KillTimer(pTimerReviving[playerid]);
        pTimerReviving[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 10)
    {
        KillTimer(pTimerReviving[playerid]);
        pTimerReviving[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
            
        if(AccountData[targetid][pInjured])
        {
            AccountData[targetid][pInjured] = false;
            AccountData[targetid][pInjuredTime] = 0;
            AccountData[targetid][pHunger] = 80;
            AccountData[targetid][pThirst] = 80;
            AccountData[targetid][pStress] = 0;
            SetPlayerHealthEx(targetid, 100.0);

            ClearAnimations(targetid, 1);
            SetPlayerSpecialAction(targetid, SPECIAL_ACTION_NONE);
            StopLoopingAnim(targetid);
            TogglePlayerControllable(playerid, true);

            for(new i; i < 21; i++) PlayerTextDrawHide(targetid, DeathTD[targetid][i]);
            //PlayerTextDrawHide(targetid, NXRP_Injured[targetid][0]);
        }

        AccountData[playerid][EMSDuringReviving] = false;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully revived someone");
        ShowItemBox(playerid, "REMOVED 1x", "MEDKIT", 11738);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/10;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

/*DialogPages:EmsSetRank(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota EMS MHRP!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Disciplinary Committee untuk mengakses Bos Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 3 ORDER BY `Char_FactionRank` DESC");
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
        cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Kamu No dapat mengatur jabatan sendiri!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat mengatur jabatan rank diatasmu!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_EMS, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Manage Positions", \
        "Please select a position to assign (enter numbers only):\n\
        1. Training\n\
        2. Nurse\n\
        3. General Practitioner\n\
        4. Specialist Doctor\n\
        5. Disciplinary Committee\n\
        6. General Committee\n\
        7. Secretary General\n\
        8. HR Director\n\
        9. Director of Scientific Affairs\n\
        10.Deputy Director General\n\
        11.President Director", "Set", "Cancel");
    }
    return 1;
}

DialogPages:EmsKickMember(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota EMS MHRP!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Disciplinary Committee untuk mengakses Bos Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 3 ORDER BY `Char_FactionRank` DESC");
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
        mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 3", pidrow);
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
                        if(PlayerVehicle[pvid][pVehFaction] == FACTION_EMS)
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
                if(AccountData[i][pDutyEms])
                    AccountData[i][pDutyEms] = false;
                if(AccountData[i][pUsingUniform])
                    AccountData[i][pUsingUniform] = false;
                SetPlayerSkin(i, AccountData[i][pSkin]);
                ShowTDN(i, NOTIFICATION_WARNING, "Anda telah dikeluarkan dari faction EMS MHRP!");
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "Anda telah berhasil menendang anggota:\n\
        Nama: %s\n\
        Rank: %s\n\
        Last Online: %s", fckname, EMSRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Kick Anggota",
        kckstr, "Close", "");
        
        AccountData[playerid][pTempSQLFactMemberID] = -1;
        AccountData[playerid][pTempSQLFactRank] = 0;
    }
    return 1;
}*/

forward OnEMSDeposit(playerid);
public OnEMSDeposit(playerid)
{
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    FactionBrankas[playerid][factionBrankasID] = 0;
    FactionBrankas[playerid][factionBrankasTemp] = EOS;
    FactionBrankas[playerid][factionBrankasModel] = 0;
    FactionBrankas[playerid][factionBrankasQuant] = 0;
    return 1;
}
