#include <YSI\y_hooks>
#define MAX_DYNAMIC_warehouse  50

enum  e_warehouse
{
    warehouseName[100],
    Float: warehousePOS[3],
    warehouseInterior,
    warehouseWorld,
    warehousePrice,

    STREAMER_TAG_MAP_ICON:warehouseIcon,
    STREAMER_TAG_PICKUP:warehousePickup,
    STREAMER_TAG_3D_TEXT_LABEL:warehouseLabel
};
new warehouseData[MAX_DYNAMIC_warehouse][e_warehouse],
    Iterator:warehouse<MAX_DYNAMIC_warehouse>;

warehouse_Refresh(id)
{
    if(id != -1)
    {
        if(IsValidDynamicPickup(warehouseData[id][warehousePickup]))
            DestroyDynamicPickup(warehouseData[id][warehousePickup]);
        
        if(IsValidDynamic3DTextLabel(warehouseData[id][warehouseLabel]))
            DestroyDynamic3DTextLabel(warehouseData[id][warehouseLabel]);
        
        if(IsValidDynamicMapIcon(warehouseData[id][warehouseIcon]))
            DestroyDynamicMapIcon(warehouseData[id][warehouseIcon]);

        if(warehouseData[id][warehousePOS][0] != 0.0 || warehouseData[id][warehousePOS][1] != 0.0 || warehouseData[id][warehousePOS][2] != 0.0)
        {
            static frmtname[128];

            format(frmtname, sizeof(frmtname), "| Warehouse %s |\n[Press "GREEN"Y"WHITE" to access the warehouse]", warehouseData[id][warehouseName]);
            warehouseData[id][warehouseLabel] = CreateDynamic3DTextLabel(frmtname, -1, warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2] + 1.2, 4.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
            warehouseData[id][warehouseIcon] = CreateDynamicMapIcon(warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2], 16, -1, -1, -1, -1, 1000.0, MAPICON_GLOBAL, -1, 1);
            warehouseData[id][warehousePickup] = CreateDynamicPickup(19134, 23, warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2], warehouseData[id][warehouseWorld], warehouseData[id][warehouseInterior], -1, 4.0, -1, 0);
        }
    }
    return 1;
}

warehouseNearest(playerid)
{
    foreach(new i : warehouse) if(IsPlayerInRangeOfPoint(playerid, 2.0, warehouseData[i][warehousePOS][0], warehouseData[i][warehousePOS][1], warehouseData[i][warehousePOS][2]))
    {
        return i;
    }
    return -1;
}

forward Loadwarehouse();
public Loadwarehouse()
{
    new id, rows = cache_num_rows();
    if(rows)
    {
        for(new i = 0; i < rows; i ++)
        {
            cache_get_value_name_int(i, "warehouseID", id);
            cache_get_value_name(i, "warehouseName", warehouseData[id][warehouseName]);

            cache_get_value_name_int(i, "warehousePrice", warehouseData[id][warehousePrice]);
            cache_get_value_name_float(i, "warehouseX", warehouseData[id][warehousePOS][0]);
            cache_get_value_name_float(i, "warehouseY", warehouseData[id][warehousePOS][1]);
            cache_get_value_name_float(i, "warehouseZ", warehouseData[id][warehousePOS][2]);
            
            cache_get_value_name_int(i, "warehouseInterior", warehouseData[id][warehouseInterior]);
            cache_get_value_name_int(i, "warehouseWorld", warehouseData[id][warehouseWorld]);

            warehouse_Refresh(id);
            Iter_Add(warehouse, id);
        }
        printf("[Dynamic Warehouse]: Total loaded Warehouses: %d", rows);
    }
    return 1;
}

warehouseSave(id)
{
    new shstr[596];
    format(shstr, sizeof(shstr), "UPDATE `warehouse` SET `warehouseName`='%s', `warehousePrice`=%d, `warehouseX`=%f, `warehouseY`=%f, `warehouseZ`=%f, `warehouseInterior`=%d, `warehouseWorld`=%f WHERE `warehouseID`=%d",
    warehouseData[id][warehouseName], warehouseData[id][warehousePrice], warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2], warehouseData[id][warehouseInterior], warehouseData[id][warehouseWorld], id);
    return mysql_tquery(g_SQL, shstr);
}

CMD:addwarehouse(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    new id = Iter_Free(warehouse),
        frmtname[125],
        price,
        Float:X,
        Float:Y,
        Float:Z;
    
    if(sscanf(params, "ds[125]", price, frmtname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addwarehouse [price 30 days] [warehouse name]");
    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot add more warehouses!");
    
    GetPlayerPos(playerid, X, Y, Z);

    strunpack(warehouseData[id][warehouseName], frmtname);
    warehouseData[id][warehousePOS][0] = X;
    warehouseData[id][warehousePOS][1] = Y;
    warehouseData[id][warehousePOS][2] = Z;
    warehouseData[id][warehouseInterior] = GetPlayerInterior(playerid);
    warehouseData[id][warehouseWorld] = GetPlayerVirtualWorld(playerid);
    warehouseData[id][warehousePrice] = price;

    warehouse_Refresh(id);
    Iter_Add(warehouse, id);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" created Dynamic Warehouse ID: %d.", GetAdminName(playerid), id);

    new tss[596];
    mysql_format(g_SQL, tss, sizeof(tss), "INSERT INTO `warehouse` SET `warehouseID`=%d, `warehouseName`='%s', `warehousePrice`=%d, `warehouseX`=%f, `warehouseY`=%f, `warehouseZ`=%f, `warehouseInterior`=%d, `warehouseWorld`=%d",
    id, warehouseData[id][warehouseName], warehouseData[id][warehousePrice], warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2], warehouseData[id][warehouseInterior], warehouseData[id][warehouseWorld]);
    mysql_tquery(g_SQL, tss, "OnwarehouseCreated", "dd", playerid, id);
    return 1;
}

CMD:editwarehouse(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    static
        id,
        type[24],
        frmtx[128];
    
    if(sscanf(params, "ds[24]S()[128]", id, type, frmtx)) return Syntax(playerid, "/editwarehouse [id] [entity] (price, location)");
    if(id < 0 || id >= MAX_DYNAMIC_warehouse) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Warehouse ID!");
    if(!Iter_Contains(warehouse, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Warehouse ID not found!");
    
    if(!strcmp(type, "price", true))
    {
        new price;
        if(sscanf(frmtx, "d", price)) return Syntax(playerid, "/editwarehouse [id] [price] [new price]");

        warehouseData[id][warehousePrice] = price;
        warehouse_Refresh(id);
        warehouseSave(id);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the price of Warehouse ID %d to "DARKGREEN"%s", AccountData[playerid][pAdminname], id, FormatMoney(price));
    } 
    else if(!strcmp(type, "name", true))
    {
        new oldname[32], gname[32];
        if(sscanf(frmtx, "s[32]", gname)) return Syntax(playerid, "/editwarehouse [id] [name] [new name]");
        if(strlen(gname) < 1) return Error(playerid, "Name cannot be empty!");

        format(oldname, 32, warehouseData[id][warehouseName]);
        format(warehouseData[id][warehouseName], 32, gname);
        warehouse_Refresh(id);
        warehouseSave(id);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the name of Warehouse ID %d "YELLOW"%s ~> %s", AccountData[playerid][pAdminname], id, oldname, gname);
    }
    else if(!strcmp(type, "location", true))
    {
        static Float:x, Float:y, Float:z;
        GetPlayerPos(playerid, x, y, z);

        warehouseData[id][warehousePOS][0] = x;
        warehouseData[id][warehousePOS][1] = y;
        warehouseData[id][warehousePOS][2] = z;
        warehouse_Refresh(id);
        warehouseSave(id);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the location of Warehouse ID %d to X:%.2f Y:%.2f Z:%.2f", AccountData[playerid][pAdminname], id, x, y, z);
    }
    return 1;
}

CMD:removewarehouse(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new id, icsr[255];
	if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removewarehouse [warehouse id]");
	if(!Iter_Contains(warehouse, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Warehouse ID not found!");
	if(id < 0 || id > MAX_DYNAMIC_warehouse) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Warehouse ID!");

	warehouseData[id][warehousePOS][0] = warehouseData[id][warehousePOS][1] = warehouseData[id][warehousePOS][2] = 0.0;
	warehouseData[id][warehouseInterior] = warehouseData[id][warehouseWorld] = warehouseData[id][warehousePrice] = 0;

	warehouse_Refresh(id);
	Iter_Remove(warehouse, id);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Deleted Dynamic Warehouse ID: %d", GetAdminName(playerid), id);

	mysql_format(g_SQL, icsr, sizeof(icsr), "DELETE FROM `warehouse` WHERE `warehouseID` = %d", id);
	mysql_tquery(g_SQL, icsr);
	return 1;
}

CMD:gotowarehouse(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new id;
	if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotowarehouse [id]");
	if(!Iter_Contains(warehouse, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Warehouse ID not found!");
	if(id < 0 || id > MAX_DYNAMIC_warehouse) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Warehouse ID!");

	SetPlayerPos(playerid, warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2]);
	SetPlayerInterior(playerid, warehouseData[id][warehouseInterior]);
	SetPlayerVirtualWorld(playerid, warehouseData[id][warehouseWorld]);
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported to Warehouse ID: %d.", GetAdminName(playerid), id);
	return 1;
}

forward OnwarehouseCreated(playerid, id);
public OnwarehouseCreated(playerid, id)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Warehouse %s successfully created", warehouseData[id][warehouseName]));
    warehouseSave(id);
	return 1;
}

/* Hooks */
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        new id = warehouseNearest(playerid);
        if(id > -1)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, warehouseData[id][warehousePOS][0], warehouseData[id][warehousePOS][1], warehouseData[id][warehousePOS][2]))
            {
                if(AccountData[playerid][pHaswarehouseID] == id)
                {
                    AccountData[playerid][pTempValue] = id;
                    AccountData[playerid][menuShowed] = true;
                    ShowPlayerDialog(playerid, DIALOG_warehouse_OPTION, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
                    "Open Warehouse\n"GRAY"Stop renting warehouse\nCheck rental status", "Select", "Cancel");
                }
                else 
                {
                    static shstr[255];
                    format(shstr, sizeof(shstr), "Rent\t"GREEN"%s / month", FormatMoney(warehouseData[id][warehousePrice]));

                    AccountData[playerid][pTempValue] = id;
                    ShowPlayerDialog(playerid, DIALOG_warehouse_BUY, DIALOG_STYLE_LIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse %s", warehouseData[id][warehouseName]),
                    shstr, "Select", "Cancel");
                }
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_warehouse_BUY)
    {
        if(!response)
        {
            AccountData[playerid][pTempValue] = -1;
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        if(AccountData[playerid][pTempValue] == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not accessing a Warehouse!");
        }

        if(AccountData[playerid][pHaswarehouseID] != -1)
        {
            AccountData[playerid][pTempValue] = -1;
            return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You are already renting at Warehouse %s", warehouseData[AccountData[playerid][pHaswarehouseID]][warehouseName]));
        }

        switch(listitem)
        {
            case 0: //rent
            {
                if(AccountData[playerid][pMoney] < warehouseData[AccountData[playerid][pTempValue]][warehousePrice]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
                TakePlayerMoneyEx(playerid, warehouseData[AccountData[playerid][pTempValue]][warehousePrice]);

                AccountData[playerid][pHaswarehouseID] = AccountData[playerid][pTempValue];
                AccountData[playerid][pwarehouseRentTime] = gettime() + (3600 * 24 * 30); // 30 days rental period
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully rented a warehouse for 30 days");

                new icsr[255];
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_HaswarehouseID`=%d WHERE `pID`=%d", AccountData[playerid][pHaswarehouseID], AccountData[playerid][pID]);
                mysql_tquery(g_SQL, icsr);

                AccountData[playerid][pTempValue] = -1;
            }
        }
    }
    else if(dialogid == DIALOG_warehouse_OPTION)
    {
        if(!response)
        {
            AccountData[playerid][pTempValue] = -1;
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        if(AccountData[playerid][pTempValue] == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not accessing a Warehouse!");
        }
        if(AccountData[playerid][pHaswarehouseID] == -1) 
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a warehouse!"); 
        }

        switch(listitem)
        {
            case 0:// Open warehouse
            {
                AccountData[playerid][menuShowed] = true;
                ShowPlayerDialog(playerid, DIALOG_warehouseVAULT, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
                "Store Item\n"GRAY"Take Item", "Select", "Cancel");
            }
            case 1: //stop renting
            {
                Dialog_Show(playerid, warehouse_STOPCONF, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY",
                "Are you sure you want to stop renting the warehouse?\nYour items will be stored safely. They will not be lost", "Yes", "No");
            }
            case 2: //check rental status
            {
                new currentTime = AccountData[playerid][pwarehouseRentTime] - gettime();
                new days = currentTime / 86400;
                new hours = (currentTime % 86400) / 3600;
                new minutes = (currentTime % 3600) / 60;

                new shstr[258];
                format(shstr, sizeof(shstr), "You have a rental duration for this warehouse for\
                \n"WHITE"%d days %d hours %d minutes", days, hours, minutes);
                
                new gdid = warehouseNearest(playerid);
                if(gdid != -1)
                {
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", warehouseData[gdid][warehouseName]),
                    shstr, "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_warehouseVAULT)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection"), AccountData[playerid][menuShowed] = false;
        if(AccountData[playerid][pHaswarehouseID] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a warehouse!"), AccountData[playerid][menuShowed] = false;
        switch(listitem)
        {
            case 0: //deposit
            {
                warehouseBrankas[playerid][warehouseBrankasID] = 0;
                warehouseBrankas[playerid][warehouseBrankasTemp] = EOS;
                warehouseBrankas[playerid][warehouseBrankasModel] = 0;
                warehouseBrankas[playerid][warehouseBrankasQuant] = 0;

                new str[1218], amounts, itemname[64], tss[125];
                format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/500kg)\n", AccountData[playerid][pwarehouseCapacity]);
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
                    ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse", str, "Select", "Cancel");
                }
                else
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
                    "You have no items to store!", "Close", "");
                }
            }
            case 1: //withdraw
            {
                new shstr[1218], amounts, itemname[64], jss[255];
                format(shstr, sizeof(shstr), "Item Name\tAmount\tWeight (%.3f/500kg)\n", AccountData[playerid][pwarehouseCapacity]);
                mysql_format(g_SQL, jss, sizeof(jss), "SELECT * FROM `player_inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
                mysql_query(g_SQL, jss);
                if(cache_num_rows() > 0)
                {
                    for(new x; x < cache_num_rows(); ++x)
                    {
                        cache_get_value_name(x, "itemName", itemname);
                        cache_get_value_name_int(x, "itemQuantity", amounts);

                        format(shstr, sizeof(shstr), "%s%s\t%d\t-\n", shstr, itemname, amounts);
                    }
                    ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse", shstr, "Select", "Cancel");
                }
                else 
                {
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
                    "There are no items in the warehouse at the moment!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_warehouseVAULT_DEPOSIT)
    {
        if(!response)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        if(listitem == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item yet!");
        }

        new tss[125];
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            cache_get_value_name(listitem, "invItem", warehouseBrankas[playerid][warehouseBrankasTemp]);
            cache_get_value_name_int(listitem, "invModel", warehouseBrankas[playerid][warehouseBrankasModel]);
            cache_get_value_name_int(listitem, "invQuantity", warehouseBrankas[playerid][warehouseBrankasQuant]);

            new shstr[526];
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse", shstr, "Input", "Cancel");
        }
    }
    else if(dialogid == DIALOG_warehouseVAULT_IN)
    {
        if(!response)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        new shstr[526];
        if(isnull(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nCannot be empty!\nPlease enter the amount you want to store:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to store:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > warehouseBrankas[playerid][warehouseBrankasQuant])
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to store:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }
        if(GetTotalWeightwarehouse(playerid) >= 500) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your warehouse capacity is full!"), AccountData[playerid][menuShowed] = false;

        new quantity = strval(inputtext);
        AddCapacitywarehouse(playerid, warehouseBrankas[playerid][warehouseBrankasTemp], quantity);
        Inventory_Remove(playerid, warehouseBrankas[playerid][warehouseBrankasTemp], quantity);
        ShowItemBox(playerid, sprintf("Removed %dx", quantity), warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasModel]);

        new invstr[1028];
        mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `player_inventory` WHERE `ID`=%d AND `itemName`='%s'", AccountData[playerid][pID], warehouseBrankas[playerid][warehouseBrankasTemp]);
        mysql_query(g_SQL, shstr);
        if(cache_num_rows() > 0)
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `player_inventory` SET `itemQuantity` = `itemQuantity` + %d WHERE `ID`=%d AND `itemName`='%s'", quantity, AccountData[playerid][pID], warehouseBrankas[playerid][warehouseBrankasTemp]);
            mysql_tquery(g_SQL, invstr, "OnwarehouseDeposit", "d", playerid);
        }
        else 
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `player_inventory` SET `ID`=%d, `itemName`='%s', `itemModel`=%d, `itemQuantity`=%d", AccountData[playerid][pID], warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasModel], quantity);
            mysql_tquery(g_SQL, invstr, "OnwarehouseDeposit", "d", playerid);
        }
    }
    else if(dialogid == DIALOG_warehouseVAULT_WITHDRAW)
    {
        if(!response)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        if(listitem == -1)
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item yet!");
        }

        new shstr[1218], tss[255];
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `player_inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            cache_get_value_name_int(listitem, "itemID", warehouseBrankas[playerid][warehouseBrankasID]);
            cache_get_value_name(listitem, "itemName", warehouseBrankas[playerid][warehouseBrankasTemp]);
            cache_get_value_name_int(listitem, "itemModel", warehouseBrankas[playerid][warehouseBrankasModel]);
            cache_get_value_name_int(listitem, "itemQuantity", warehouseBrankas[playerid][warehouseBrankasQuant]);

            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nPlease enter the amount you want to take:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
        }
    }
    else if(dialogid == DIALOG_warehouseVAULT_OUT)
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
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nCannot be empty!\nPlease enter the amount you want to take:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nOnly numbers are allowed!\nPlease enter the amount you want to take:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > warehouseBrankas[playerid][warehouseBrankasQuant])
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nInvalid amount!\nPlease enter the amount you want to take:", warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_warehouseVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext), jts[255];

        if(GetTotalWeightFloat(playerid) >= 50) 
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        }

        warehouseBrankas[playerid][warehouseBrankasQuant] -= quantity;
        if(warehouseBrankas[playerid][warehouseBrankasQuant] > 0)
        {
            mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `player_inventory` SET `itemQuantity`=%d WHERE `itemID`=%d", warehouseBrankas[playerid][warehouseBrankasQuant], warehouseBrankas[playerid][warehouseBrankasID]);
            mysql_tquery(g_SQL, jts);
        }
        else
        {
            mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `player_inventory` WHERE `itemID`=%d", warehouseBrankas[playerid][warehouseBrankasID]);
            mysql_tquery(g_SQL, jts);
        }
        Inventory_Add(playerid, warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasModel], quantity);
        ReduceCapacitywarehouse(playerid, warehouseBrankas[playerid][warehouseBrankasTemp], quantity);
        ShowItemBox(playerid, sprintf("Received %dx", quantity), warehouseBrankas[playerid][warehouseBrankasTemp], warehouseBrankas[playerid][warehouseBrankasModel]);

        warehouseBrankas[playerid][warehouseBrankasID] = 0;
        warehouseBrankas[playerid][warehouseBrankasTemp] = EOS;
        warehouseBrankas[playerid][warehouseBrankasModel] = 0;
        warehouseBrankas[playerid][warehouseBrankasQuant] = 0;
        AccountData[playerid][menuShowed] = false;
    }
    return 1;
}

Dialog:warehouse_STOPCONF(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        AccountData[playerid][pHaswarehouseID] = -1;
        AccountData[playerid][pwarehouseRentTime] = 0;
        AccountData[playerid][pTempValue] = -1;
        AccountData[playerid][menuShowed] = false;

        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully stopped renting the warehouse!");

        new tss[255];
        mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_characters` SET `Char_HaswarehouseID`=-1, `Char_warehouseRentTime`=0 WHERE `pID`=%d", AccountData[playerid][pID]);
        mysql_tquery(g_SQL, tss);
    }
    else
    {
        return ShowPlayerDialog(playerid, DIALOG_warehouse_OPTION, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Warehouse",
        "Open Warehouse\n"GRAY"Stop renting warehouse\nCheck rental status", "Select", "Cancel");
    }
    return 1;
}

forward OnwarehouseDeposit(playerid);
public OnwarehouseDeposit(playerid)
{
    AccountData[playerid][menuShowed] = false;
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    warehouseBrankas[playerid][warehouseBrankasID] = 0;
    warehouseBrankas[playerid][warehouseBrankasTemp] = EOS;
    warehouseBrankas[playerid][warehouseBrankasModel] = 0;
    warehouseBrankas[playerid][warehouseBrankasQuant] = 0;
    return 1;
}

AddCapacitywarehouse(playerid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.06;
    }
    else if(!strcmp(item, "Wood Pieces"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Processed Wood"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Chicken"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Processed Chicken"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Meat"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Animal Horn"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Animal Skin"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Alumunium"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Spray Paint"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pwarehouseCapacity] += quantity*0.006;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_characters` SET `Char_warehouseStorage`=%f WHERE `pID`=%d", AccountData[playerid][pwarehouseCapacity], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}

ReduceCapacitywarehouse(playerid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.06;
    }
    else if(!strcmp(item, "Wood Pieces"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Processed Wood"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Chicken"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Processed Chicken"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Raw Meat"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Animal Horn"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Animal Skin"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Alumunium"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Spray Paint"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pwarehouseCapacity] -= quantity*0.006;
    }
    if(AccountData[playerid][pwarehouseCapacity] <= 0) {
        AccountData[playerid][pwarehouseCapacity] = 0;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_characters` SET `Char_warehouseStorage`=%f WHERE `pID`=%d", AccountData[playerid][pwarehouseCapacity], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}
