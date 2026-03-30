#include <YSI\y_hooks>
hook OnPlayerDisconnect(playerid, reason)
{
    if(AccountData[playerid][pTempVehID] != INVALID_VEHICLE_ID)
    {
        new vehicleid = AccountData[playerid][pTempVehID];
        if(AccountData[playerid][menuShowed] && IsBagasiOpened[vehicleid])
        {
            IsBagasiOpened[vehicleid] = false;
            SwitchVehicleBoot(vehicleid, false);
        }
    }

    if (GetPVarInt(playerid, "PlayerInTrunk") && TrunkVehEntered[AccountData[playerid][pTempVehID]] == playerid)
    {
        new vehicleid = AccountData[playerid][pTempVehID];
        new driver = GetVehicleDriver(vehicleid);
        if (driver != INVALID_PLAYER_ID) Info(driver, "The passenger in the trunk has left the server.");
        TrunkVehEntered[vehicleid] = INVALID_PLAYER_ID;
        DeletePVar(playerid, "PlayerInTrunk");
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_BAGASI)
    {
        if(AccountData[playerid][pTempVehID] == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not checking the trunk!");
        }
        new vehid = AccountData[playerid][pTempVehID];

        if(!response)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false; 
            SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
            return 1;
        }

        switch(listitem)
        {
            case 0: //deposit
            {
                VehicleBagasi[playerid][vehiclebagasiID] = 0;
                VehicleBagasi[playerid][vehiclebagasiTemp] = EOS;
                VehicleBagasi[playerid][vehiclebagasiModel] = 0;
                VehicleBagasi[playerid][vehiclebagasiQuant] = 0;
                
                new str[1218], amounts, itemname[32], tss[128], Cache:execute;
                format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/30kg)\n", PlayerVehicle[vehid][pVehCapacity]);
                mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
                execute = mysql_query(g_SQL, tss, true);
                new rows = cache_num_rows();
                if(rows)
                {
                    for(new x; x < rows; ++x)
                    {
                        cache_get_value_name(x, "invItem", itemname);
                        cache_get_value_name_int(x, "invQuantity", amounts);
                        format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                    }
                    ShowPlayerDialog(playerid, DIALOG_BAGASI_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, sprintf("Trunk %s", PlayerVehicle[vehid][pVehPlate]), str, "Store", "Cancel");
                }
                else 
                {
                    AccountData[playerid][menuShowed] = false;
                    IsBagasiOpened[vehid] = false;
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
                    "You have no items to store!", "Close", "");
                }

                cache_delete(execute);
            }
            case 1: //withdraw
            {
                Vehicle_ShowBagasi(playerid, vehid);
            }
        }
    }
    else if(dialogid == DIALOG_BAGASI_DEPOSIT)
    {
        if(AccountData[playerid][pTempVehID] == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not checking the trunk!");
        }
        new vehid = AccountData[playerid][pTempVehID];

        if(!response)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
            return 1;
        }

        if(listitem == -1)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item yet!");
        }

        new tss[188], Cache:execute;
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
        execute = mysql_query(g_SQL, tss, true);
        if(cache_num_rows() > 0)
        {
            if(listitem >= 0 && listitem < cache_num_rows())
            {
                cache_get_value_name(listitem, "invItem", VehicleBagasi[playerid][vehiclebagasiTemp]);
                cache_get_value_name_int(listitem, "invModel", VehicleBagasi[playerid][vehiclebagasiModel]);
                cache_get_value_name_int(listitem, "invQuantity", VehicleBagasi[playerid][vehiclebagasiQuant]);

                new shstr[528];
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to put in the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
                ShowPlayerDialog(playerid, DIALOG_BAGASI_IN, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
                shstr, "Input", "Cancel");
            }
        }

        cache_delete(execute);
    }
    else if(dialogid == DIALOG_BAGASI_IN)
    {
        if(AccountData[playerid][pTempVehID] == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not checking the trunk!");
        }
        new vehid = AccountData[playerid][pTempVehID];

        if(!response)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
            return 1;
        }

        if(AccountData[playerid][ActivityTime] != 0)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            AccountData[playerid][pTempVehID] = -1;
            return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is finished!");
        }

        new shstr[512];
        if(isnull(inputtext))
        {
            IsBagasiOpened[vehid] = true;
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nCannot be empty!\nPlease enter the amount you want to put in the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
            ShowPlayerDialog(playerid, DIALOG_BAGASI_IN, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            IsBagasiOpened[vehid] = true;
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to put in the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
            ShowPlayerDialog(playerid, DIALOG_BAGASI_IN, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > VehicleBagasi[playerid][vehiclebagasiQuant])
        {
            IsBagasiOpened[vehid] = true;
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to put in the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
            ShowPlayerDialog(playerid, DIALOG_BAGASI_IN, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext);

        if(PlayerVehicle[vehid][pVehCapacity] >= 30) 
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your trunk is full!");
        }

        SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
        Inventory_Remove(playerid, VehicleBagasi[playerid][vehiclebagasiTemp], quantity);
        ShowItemBox(playerid, sprintf("Removed %dx", quantity), VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiModel]);
        
        AddCapacityVehicle(vehid, VehicleBagasi[playerid][vehiclebagasiTemp], quantity);
        new invstr[1028], Cache:execute;
        mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `vehicle_storage` WHERE `vID`=%d AND `Item`='%s'", PlayerVehicle[vehid][pVehID], VehicleBagasi[playerid][vehiclebagasiTemp]);
        execute = mysql_query(g_SQL, shstr, true);
        new rows = cache_num_rows();
        if(rows > 0)
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `vehicle_storage` SET `Quantity` = `Quantity` + %d WHERE `vID` = %d AND `Item` = '%s'", quantity, PlayerVehicle[vehid][pVehID], VehicleBagasi[playerid][vehiclebagasiTemp]);
            mysql_tquery(g_SQL, invstr, "OnBagasiDeposit", "i", playerid);
        }
        else 
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `vehicle_storage` SET `vID`=%d, `Item`='%s', `Model`=%d, `Quantity`=%d", PlayerVehicle[vehid][pVehID], VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiModel], quantity);
            mysql_tquery(g_SQL, invstr, "OnBagasiDeposit", "i", playerid);
        }
        
        IsBagasiOpened[vehid] = false;
        cache_delete(execute);
    }
    else if(dialogid == DIALOG_BAGASI_WITHDRAW)
    {
        if(AccountData[playerid][pTempVehID] == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not checking the trunk!");
        }
        new vehid = AccountData[playerid][pTempVehID];

        if(!response)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
            return 1;
        }

        if(listitem == -1)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item yet!");
        }

        new tss[100];
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `vehicle_storage` WHERE `vID`=%d", PlayerVehicle[vehid][pVehID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            if(listitem >= 0 && listitem < cache_num_rows())
            {
                cache_get_value_name_int(listitem, "ID", VehicleBagasi[playerid][vehiclebagasiID]);
                cache_get_value_name(listitem, "Item", VehicleBagasi[playerid][vehiclebagasiTemp]);
                cache_get_value_name_int(listitem, "Model", VehicleBagasi[playerid][vehiclebagasiModel]);
                cache_get_value_name_int(listitem, "Quantity", VehicleBagasi[playerid][vehiclebagasiQuant]);

                new shstr[512];
                format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in trunk: %d\nPlease enter the amount you want to take from the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
                ShowPlayerDialog(playerid, DIALOG_BAGASI_OUT, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
                shstr, "Input", "Cancel");
            }
        }
    }
    else if(dialogid == DIALOG_BAGASI_OUT)
    {
        if(AccountData[playerid][pTempVehID] == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not checking the trunk!");
        }
        new vehid = AccountData[playerid][pTempVehID];

        if(!response)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
            return 1;
        }

        if(!IsValidVehicle(PlayerVehicle[vehid][pVehPhysic]))
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            VehicleBagasi[playerid][vehiclebagasiID] = 0;
            VehicleBagasi[playerid][vehiclebagasiTemp] = EOS;
            VehicleBagasi[playerid][vehiclebagasiModel] = 0;
            VehicleBagasi[playerid][vehiclebagasiQuant] = 0;
            ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not valid!");
            return 1;
        }

        if(GetNearestVehicle(playerid) != PlayerVehicle[vehid][pVehPhysic])
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;
            VehicleBagasi[playerid][vehiclebagasiID] = 0;
            VehicleBagasi[playerid][vehiclebagasiTemp] = EOS;
            VehicleBagasi[playerid][vehiclebagasiModel] = 0;
            VehicleBagasi[playerid][vehiclebagasiQuant] = 0;
            ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the trunk!");
            return 1;
        }

        new shstr[512];
        if(isnull(inputtext))
        {
            IsBagasiOpened[vehid] = true;
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in trunk: %d\nCannot be empty!\nPlease enter the amount you want to take from the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
            ShowPlayerDialog(playerid, DIALOG_BAGASI_OUT, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            IsBagasiOpened[vehid] = true;
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in trunk: %d\nOnly numbers are allowed!\nPlease enter the amount you want to take from the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
            ShowPlayerDialog(playerid, DIALOG_BAGASI_OUT, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > VehicleBagasi[playerid][vehiclebagasiQuant])
        {
            IsBagasiOpened[vehid] = true;
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in trunk: %d\nInvalid amount!\nPlease enter the amount you want to take from the trunk:", VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiQuant]);
            ShowPlayerDialog(playerid, DIALOG_BAGASI_OUT, DIALOG_STYLE_INPUT, sprintf("Bagasi %s", PlayerVehicle[vehid][pVehPlate]),
            shstr, "Input", "Cancel");
            return 1;
        }
        new quantity = strval(inputtext), jts[150];

        if(GetTotalWeightFloat(playerid) >= 150)
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;   
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        }

        if(Inventory_Items(playerid) >= MAX_INVENTORY) 
        {
            IsBagasiOpened[vehid] = false;
            AccountData[playerid][menuShowed] = false;   
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        }

        VehicleBagasi[playerid][vehiclebagasiQuant] -= quantity;
        if(VehicleBagasi[playerid][vehiclebagasiQuant] > 0)
        {
            mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `vehicle_storage` SET `Quantity`=%d WHERE `ID`=%d", VehicleBagasi[playerid][vehiclebagasiQuant], VehicleBagasi[playerid][vehiclebagasiID]);
            mysql_tquery(g_SQL, jts);
        }
        else 
        {
            mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `vehicle_storage` WHERE `ID`=%d", VehicleBagasi[playerid][vehiclebagasiID]);
            mysql_tquery(g_SQL, jts);
        }
        SwitchVehicleBoot(PlayerVehicle[vehid][pVehPhysic], false);
        Inventory_Add(playerid, VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiModel], quantity);
        ShowItemBox(playerid, sprintf("Received %dx", quantity), VehicleBagasi[playerid][vehiclebagasiTemp], VehicleBagasi[playerid][vehiclebagasiModel]);
        ReduceCapacityVehicle(vehid, VehicleBagasi[playerid][vehiclebagasiTemp], quantity);

        IsBagasiOpened[vehid] = false;
        AccountData[playerid][menuShowed] = false;
        VehicleBagasi[playerid][vehiclebagasiID] = 0;
        VehicleBagasi[playerid][vehiclebagasiTemp] = EOS;
        VehicleBagasi[playerid][vehiclebagasiModel] = 0;
        VehicleBagasi[playerid][vehiclebagasiQuant] = 0;
    }
    if(dialogid == DIALOG_VHOLSTER)
    {
        if(!response)
        {
            SwitchVehicleBoot(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic], false);
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            AccountData[playerid][pTempVehID] = INVALID_VEHICLE_ID;
            return 1;
        }
        if(response)
        {
            switch(listitem)
            {
                case 0: //simpan
                {
                    if(NearestVehicleID[playerid] == PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic]) // This check seems redundant with the context
                    {
                        new 
                            weaponid = GetPlayerWeaponEx(playerid),
                            ammo = GetPlayerAmmoEx(playerid);
                        
                        if(!weaponid)
                            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not holding a weapon!");

                        if(!PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][0])
                        {
                            PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][0] = weaponid;
                            PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][0] += ammo;
                        }
                        else if(!PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][1])
                        {
                            PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][1] = weaponid;
                            PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][1] += ammo;
                        }
                        else if(!PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][2])
                        {
                            PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][2] = weaponid;
                            PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][2] += ammo;
                        }
                        else 
                        {
                            SwitchVehicleBoot(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic], false);
                            return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle's holster is full!");
                        }

                        ResetWeapon(playerid, weaponid);
                        ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully stored %s in the trunk", ReturnWeaponName(weaponid)));
                        SwitchVehicleBoot(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic], false);
                        SavePlayerVehicle(AccountData[playerid][pTempVehID]);
                        SavePlayerWeapon(playerid);
                    }
                    NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
                    AccountData[playerid][pTempVehID] = -1;
                    return 1;
                }
                case 1: //take
                {
                    if(NearestVehicleID[playerid] == PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic])
                    {
                        new xjjs[528], count;
                        format(xjjs, sizeof(xjjs), "#\tWeapon\tAmmo\n");
                        for(new id; id < 3; id ++)
                        {
                            if(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][id])
                            {
                                format(xjjs, sizeof(xjjs), "%s"GREEN"%d\t"GREEN"%s\t"GREEN"%d\n", xjjs, id, ReturnWeaponName(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][id]), PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][id]);
                                ListHolster[playerid][count++] = id;
                            }
                        }
                        if(!count)
                        {
                            SwitchVehicleBoot(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic], false);
                            ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle's holster is empty!"); 
                            return 1;
                        }
                        ShowPlayerDialog(playerid, DIALOG_VHOLSTER_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, sprintf("Holster %s", PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPlate]), xjjs, "take", "Cancel");
                    }
                }
            }
        }
    }
    else if(dialogid == DIALOG_VHOLSTER_WITHDRAW)
    {
        new id = ListHolster[playerid][listitem];
        if(!response)
        {
            SwitchVehicleBoot(NearestVehicleID[playerid], false);
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            AccountData[playerid][pTempVehID] = -1;
            return 1;
        }

        if(NearestVehicleID[playerid] == PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic])
        {
            if(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][id] != 0)
            {
                GivePlayerWeaponEx(playerid, PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][id], PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][id]);

                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully took %s with %d ammo", ReturnWeaponName(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][id]), PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][id]));

                PlayerVehicle[AccountData[playerid][pTempVehID]][pVehWeapon][id] = 0;
                PlayerVehicle[AccountData[playerid][pTempVehID]][pVehAmmo][id] = 0;
                SavePlayerVehicle(AccountData[playerid][pTempVehID]);
                SavePlayerWeapon(playerid);
            }
            SwitchVehicleBoot(PlayerVehicle[AccountData[playerid][pTempVehID]][pVehPhysic], false);
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            AccountData[playerid][pTempVehID] = -1;
            return 1;
        }
    }
    else if(dialogid == DIALOG_PLAYER_MENU)
    {
        if(!response) return 1;
        switch(listitem)
        {
            case 0: // View ID Card
            {
                if(!AccountData[playerid][Ktp]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have an ID card!");
                ShowKTPTD(playerid);
            }
            case 1: // Show ID card
            {
                if(!AccountData[playerid][Ktp]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have an ID card!");
                foreach(new i : Player) if (IsPlayerConnected(i)) if (i != playerid)
                {
                    if(IsPlayerNearPlayer(playerid, i, 3.0))
                    {
                        ShowMyKTPTD(playerid, i);
                    }
                }
            }
            case 2: // Show driving license
            {
                DisplayLicensi(playerid, playerid);
            }
            case 3: // Tunjukan SIM
            {
                foreach(new i : Player) if (IsPlayerConnected(i)) if (i != playerid)
                {
                    if(IsPlayerNearPlayer(playerid, i, 3.0))
                    {
                        DisplayLicensi(i, playerid);
                    }
                }
            }
            case 4: // View Resident Certificate
            {
                if (!AccountData[playerid][pSKWB]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a SKWB!");

                DisplaySKWB(playerid, playerid);
            }
            case 5: // Show Resident Certificate
            {
                if(!AccountData[playerid][pSKWB]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a SKWB!");
                
                foreach(new i : Player) if (IsPlayerConnected(i))
                {
                    if(IsPlayerNearPlayer(playerid, i, 3.0))
                    {
                        DisplaySKWB(playerid, i);
                    }
                }
            }
        }
    }
    else if(dialogid == DIALOG_PLAYER_DOKUMENT)
    {
        if(!response) return 1;
        switch(listitem)
        {
            case 0: //View health insurance
            {
                if(!AccountData[playerid][pBPJS]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have BPJS/Expired!");
                DisplayBPJS(playerid, playerid);
            }
            case 1: //tunjukan bpjs
            {
                if(!AccountData[playerid][pBPJS]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have BPJS/Expired!");
                foreach(new i : Player) if (IsPlayerConnected(i)) if (i != playerid)
                {   
                    if(IsPlayerNearPlayer(playerid, i, 3.0))
                    {
                        DisplayBPJS(i, playerid);
                    }
                }
            }
            case 2: //View Police Clearance Certificate
            {
                if(!AccountData[playerid][pSKCK]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have Police Clearance Certificate/Expired!");
                DisplaySKCK(playerid, playerid);
            }
            case 3: //tunjuk Police Clearance Certificate
            {
                if(!AccountData[playerid][pSKCK]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have Police Clearance Certificate/Expired!");
                foreach(new i : Player) if (IsPlayerConnected(i)) if (i != playerid)
                {   
                    if(IsPlayerNearPlayer(playerid, i, 3.0))
                    {
                        DisplaySKCK(i, playerid);
                    }
                }
            }
            case 4: //View Credit Hour
            {
                if(!AccountData[playerid][pSKS]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Credit Hours/Expired!");
                DisplaySKS(playerid, playerid);
            }
            case 5: //tunjuk Credit Hour
            {
                if(!AccountData[playerid][pSKS]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Credit Hours/Expired!");
                foreach(new i : Player) if (IsPlayerConnected(i)) if (i != playerid)
                {   
                    if(IsPlayerNearPlayer(playerid, i, 3.0))
                    {
                        DisplaySKS(i, playerid);
                    }
                }
            }
        }
    }
    else if(dialogid == DIALOG_VEHICLE_MENU)
    {
        if(!response) 
        {
            NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
            return 1;
        }

        new vehid = NearestVehicleID[playerid];
        if(SidejobVehicles(vehid) || VehicleCore[vehid][vehAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "The vehicle is static/sidejob!");
        switch(listitem)
        {
            case 0: { //mesin
                if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
                {
                    if(!IsEngineVehicle(vehid))
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "This is not a motorized vehicle!");
                    
                    if(GetEngineStatus(vehid))
                    {
                        SwitchVehicleEngine(vehid, false);
                        SendRPMeAboveHead(playerid, "Engine off", X11_LIGHTGREEN);
                    }
                    else 
                    {
                        SendRPMeAboveHead(playerid, "Trying to start the vehicles engine", X11_PLUM1);
                        AccountData[playerid][pTurningEngine] = true;
                        SetTimerEx("EngineStatus", 2500, false, "id", playerid, vehid);
                    }
                }
                else ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside any vehicle!");
            }
            case 1: //kunci
            {
                foreach(new iterpv : PvtVehicles)
                {
                    if(PlayerVehicle[iterpv][pVehExists])
                    {
                        if(PlayerVehicle[iterpv][pVehPhysic] == vehid)
                        {
                            if(PlayerVehicle[iterpv][pVehOwnerID] != AccountData[playerid][pID])
                            {
                                NearestVehicleID[playerid] = INVALID_VEHICLE_ID;
                                return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
                            }

                            PlayerPlaySound(playerid, 1145, 0.0, 0.0, 0.0);
                            ApplyAnimation(playerid, "WEAPONS", "SHP_Ar_Ret_S", 2.0, 0, 0, 0, 0, 0);
                            PlayerVehicle[iterpv][pVehLocked] = !(PlayerVehicle[iterpv][pVehLocked]);
                            
                            PlayerPlayNearbySound(playerid, SOUND_LOCK_CAR_DOOR);
                            LockVehicle(PlayerVehicle[iterpv][pVehPhysic], PlayerVehicle[iterpv][pVehLocked]);
                            ToggleVehicleLights(PlayerVehicle[iterpv][pVehPhysic], PlayerVehicle[iterpv][pVehLocked]);
                            GameTextForPlayer(playerid, sprintf("~w~%s %s", GetVehicleName(PlayerVehicle[iterpv][pVehPhysic]), PlayerVehicle[iterpv][pVehLocked] ? ("~r~Locked") : ("~g~Unlocked")), 4000, 4);
                            return 1;
                        }
                    }
                }

                if(AccountData[playerid][pJobVehicle] != 0)
                {
                    if(vehid == JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle])
                    {
                        PlayerPlaySound(playerid, 1145, 0.0, 0.0, 0.0);
                        ApplyAnimation(playerid, "WEAPONS", "SHP_Ar_Ret_S", 2.0, 0, 0, 0, 0, 0);
                        JobVehicle[AccountData[playerid][pJobVehicle]][Locked] = !(JobVehicle[AccountData[playerid][pJobVehicle]][Locked]);

                        PlayerPlayNearbySound(playerid, SOUND_LOCK_CAR_DOOR);
                        LockVehicle(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], JobVehicle[AccountData[playerid][pJobVehicle]][Locked]);
                        ToggleVehicleLights(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle], JobVehicle[AccountData[playerid][pJobVehicle]][Locked]);
                        GameTextForPlayer(playerid, sprintf("~w~%s %s", GetVehicleName(JobVehicle[AccountData[playerid][pJobVehicle]][Vehicle]), JobVehicle[AccountData[playerid][pJobVehicle]][Locked] ? ("~r~Locked") : ("~g~Unlocked")), 4000, 4);
                    }
                    return 1;
                }

                if(PlayerElectricJob[playerid][ElectricVehicle] == vehid)
                {
                    PlayerPlaySound(playerid, 1147, 0.0, 0.0, 0.0);
                    PlayerElectricJob[playerid][ElectricLocked] = !(PlayerElectricJob[playerid][ElectricLocked]);

                    PlayerPlayNearbySound(playerid, SOUND_LOCK_CAR_DOOR);
                    LockVehicle(PlayerElectricJob[playerid][ElectricVehicle], PlayerElectricJob[playerid][ElectricLocked]);
                    ToggleVehicleLights(PlayerElectricJob[playerid][ElectricVehicle], PlayerElectricJob[playerid][ElectricLocked]);
                    GameTextForPlayer(playerid, sprintf("~w~%s %s", GetVehicleName(PlayerElectricJob[playerid][ElectricVehicle]), PlayerElectricJob[playerid][ElectricLocked] ? ("~r~Locked") : ("~g~Unlocked")), 4000, 4);
                    return 1;
                }
            }
            case 2: //lampu
            {
                if(!IsEngineVehicle(vehid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a motorized vehicle!");

                new lightstatus = GetLightStatus(vehid);
                foreach(new i : PvtVehicles)
                {
                    if(vehid == PlayerVehicle[i][pVehPhysic])
                    {
                        if(lightstatus)
                        {
                            if(PlayerVehicle[i][pVehNeon] > 0)
                            {
                                SetVehicleNeonLights(PlayerVehicle[i][pVehPhysic], false, PlayerVehicle[i][pVehNeon], 0);
                            }
                        }
                        else 
                        {
                            if(PlayerVehicle[i][pVehNeon] > 0)
                            {
                                SetVehicleNeonLights(PlayerVehicle[i][pVehPhysic], true, PlayerVehicle[i][pVehNeon], 0);
                            }
                        }
                    }
                }
                // mati or nyalakan lampu sesuai status yang didapatkan
                SwitchVehicleLight(vehid, !lightstatus);
            }
            case 3: //hood
            {
                static Float:x, Float:y, Float:z;
                GetVehicleHood(vehid, x, y, z);

                if(!IsPlayerInRangeOfPoint(playerid, 2.0, x, y, z)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the hood!");
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");
                switch (GetHoodStatus(vehid))
                {
                    case false:
                    {
                        SwitchVehicleBonnet(vehid, true);
                    }
                    case true:
                    {
                        SwitchVehicleBonnet(vehid, false);
                    }
                }
            }
            case 4: // trunk
            {
                static Float:x, Float:y, Float:z;
                GetVehicleBoot(vehid, x, y, z);

                if(!IsPlayerInRangeOfPoint(playerid, 2.0, x, y, z)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the trunk!");
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");
                switch (GetTrunkStatus(vehid))
                {
                    case false:
                    {
                        SwitchVehicleBoot(vehid, true);
                    }
                    case true:
                    {
                        SwitchVehicleBoot(vehid, false);
                    }
                }
            }
            case 5: //bagasi
            {
                static Float:x, Float:y, Float:z;
                GetVehicleBoot(vehid, x, y, z);

                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must get out of the vehicle!");
                if(IsABike(vehid) || !IsAVehicleStorage(vehid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not have a trunk!");
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is finished!");
                if(!IsPlayerInRangeOfPoint(playerid, 1.8, x, y, z)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the trunk!");
                
                foreach(new carid : PvtVehicles)
                {
                    if(vehid == PlayerVehicle[carid][pVehPhysic]) 
                    {
                        if(PlayerVehicle[carid][pVehLocked]) return ShowTDN(playerid, NOTIFICATION_ERROR, "The vehicle is locked!");
                        if(IsBagasiOpened[carid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Someone is checking this trunk!");

                        IsBagasiOpened[carid] = true;
                        AccountData[playerid][menuShowed] = true;
                        AccountData[playerid][pTempVehID] = carid;
                        SwitchVehicleBoot(PlayerVehicle[carid][pVehPhysic], true);
                        SendRPMeAboveHead(playerid, "Opens his vehicle's trunk", X11_PLUM1);
                        ShowPlayerDialog(playerid, DIALOG_BAGASI, DIALOG_STYLE_LIST, sprintf("Trunk %s", PlayerVehicle[carid][pVehPlate]), "Store item\n"GRAY"Take item", "Select", "Cancel");
                    }
                }
            }
            case 6: // Holster
            {
                static Float:x, Float:y, Float:z;
                GetVehicleBoot(vehid, x, y, z);
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");
                if(IsABike(vehid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not have a trunk!");
                if(!IsPlayerInRangeOfPoint(playerid, 1.8, x, y, z)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the trunk!");

                foreach(new carid : PvtVehicles)
                {
                    if(vehid == PlayerVehicle[carid][pVehPhysic])
                    {
                        if(PlayerVehicle[carid][pVehLocked]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is locked!");

                        AccountData[playerid][pTempVehID] = carid;
                        SwitchVehicleBoot(vehid, true);
                        ShowPlayerDialog(playerid, DIALOG_VHOLSTER, DIALOG_STYLE_LIST, sprintf("Holster %s", PlayerVehicle[carid][pVehPlate]), "Store weapon\n"GRAY"Take weapon", "Select", "Cancel");
                    }
                }
            }
            case 7: // Masuk Ke Trunk
            {
                static Float:x, Float:y, Float:z;
                GetVehicleBoot(vehid, x, y, z);
                if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside the vehicle!");
                if(IsABike(vehid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not have a trunk!");
                if(!IsPlayerInRangeOfPoint(playerid, 1.8, x, y, z)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the trunk!");
                if(TrunkVehEntered[vehid] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "The trunk has been entered by someone! (Max)");

                foreach(new carid : PvtVehicles)
                {
                    if(vehid == PlayerVehicle[carid][pVehPhysic])
                    {
                        if(PlayerVehicle[carid][pVehLocked]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is locked!");
                    }
                }

                TogglePlayerSpectating(playerid, true);
                PlayerSpectateVehicle(playerid, vehid);
                TrunkVehEntered[vehid] = playerid;
                
                AccountData[playerid][pTempVehID] = vehid;
                Info(playerid, "You entered the trunk of the "YELLOW"%s"WHITE" vehicle, use '"YELLOW"/exittrunk"WHITE"' to Exit", GetVehicleName(vehid));
                SetPVarInt(playerid, "PlayerInTrunk", 1);
            }
        }
    }
    else if(dialogid == DIALOG_CHANGE_PASSWORD)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled changing the password for your account!");
        if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_CHANGE_PASSWORD, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Ubah Password",
        "Error: Cannot be empty!\nPlease enter the new password you want to apply:", "Change", "Cancel");

        if(IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_CHANGE_PASSWORD, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Ubah Password",
        "Error: Cannot be numbers only!\nPlease enter the new password you want to apply:", "Change", "Cancel");

        if(strlen(inputtext) < 7 || strlen(inputtext) > 24) return ShowPlayerDialog(playerid, DIALOG_CHANGE_PASSWORD, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Ubah Password",
        "Error: Cannot be less than 7 characters or more than 24 characters!\nPlease enter the new password you want to apply:", "Change", "Cancel");

        for (new i = 0; i < 16; i++) AccountData[playerid][pSalt][i] = random(94) + 33;
		SHA256_PassHash(inputtext, AccountData[playerid][pSalt], AccountData[playerid][pPassword], 65);

        new query[255];
        mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Password`='%s', `Char_Salt`='%e' WHERE `Char_Name`='%s'", AccountData[playerid][pPassword], AccountData[playerid][pSalt], AccountData[playerid][pName]);
        mysql_tquery(g_SQL, query);
        ShowTDN(playerid, NOTIFICATION_INFO, sprintf("You have successfully changed your password. New Password "YELLOW"(%s)", inputtext));
    }
    /*else if(dialogid == DIALOG_MODSHOP)
    {
        if(response)
        {
            switch(listitem)
            {
                case 0:
				{   
					ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_Transfender, "MODSHOP:", transfender, sizeof(transfender));
				}
				case 1:
				{   
					ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_Waa, "MODSHOP:", waa, sizeof(waa));
			    }
				case 2:
				{   
					ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_Loco, "MODSHOP:", loco, sizeof(loco));
			    }
				case 3:
				{
				    if(AccountData[playerid][pVip] < 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");
				    static 
				        vehicle;
				    
				    vehicle = Vehicle_Nearest(playerid);
				    if(vehicle != INVALID_VEHICLE_ID) 
				    {
				    	Vehicle_TextAdd(playerid, vehicle, 18661, OBJECT_TYPE_TEXT);
				    	return 1;
				    } 
				    else ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid vehicle id.");
				    
				}
				case 4:
				{
				    if(AccountData[playerid][pVip] < 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");
				    static 
				        vehicle;
				    
				    vehicle = Vehicle_Nearest(playerid);
				    if(vehicle != INVALID_VEHICLE_ID) 
				    {
				    	Vehicle_SpotLightAdd(playerid, vehicle, 19281, OBJECT_TYPE_LIGHT);
				    	return 1;
				    } 
				    else ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid vehicle id.");
				}
            }
        }
    }*/
    return 1;
}

AddCapacityVehicle(vehicleid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.06;
    }
    else if(!strcmp(item, "Wood Piece"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Packaged Wood"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Live Chicken"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Cut Chicken"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Meat"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Horn"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Leather"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Aluminium"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Spray Can"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] += quantity*0.006;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_vehicles` SET `PVeh_Capacity`=%f WHERE `id`=%d", PlayerVehicle[vehicleid][pVehCapacity], PlayerVehicle[vehicleid][pVehID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}

ReduceCapacityVehicle(vehicleid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.06;
    }
    else if(!strcmp(item, "Wood Piece"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Packaged Wood"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Live Chicken"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Cut Chicken"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Meat"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Horn"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Leather"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Aluminium"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Spray Can"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        PlayerVehicle[vehicleid][pVehCapacity] -= quantity*0.006;
    }

    if(PlayerVehicle[vehicleid][pVehCapacity] < 0) {
        PlayerVehicle[vehicleid][pVehCapacity] = 0;}
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_vehicles` SET `PVeh_Capacity`=%f WHERE `id`=%d", PlayerVehicle[vehicleid][pVehCapacity], PlayerVehicle[vehicleid][pVehID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}
