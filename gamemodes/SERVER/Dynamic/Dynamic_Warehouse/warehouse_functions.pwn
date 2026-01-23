#include <YSI\y_hooks>
#define MAX_DYNAMIC_GUDANG  50

enum  e_gudang
{
    gudangName[100],
    Float: gudangPOS[3],
    gudangInterior,
    gudangWorld,
    gudangPrice,

    STREAMER_TAG_MAP_ICON:gudangIcon,
    STREAMER_TAG_PICKUP:gudangPickup,
    STREAMER_TAG_3D_TEXT_LABEL:gudangLabel
};
new GudangData[MAX_DYNAMIC_GUDANG][e_gudang],
    Iterator:Gudang<MAX_DYNAMIC_GUDANG>;

Gudang_Refresh(id)
{
    if(id != -1)
    {
        if(IsValidDynamicPickup(GudangData[id][gudangPickup]))
            DestroyDynamicPickup(GudangData[id][gudangPickup]);
        
        if(IsValidDynamic3DTextLabel(GudangData[id][gudangLabel]))
            DestroyDynamic3DTextLabel(GudangData[id][gudangLabel]);
        
        if(IsValidDynamicMapIcon(GudangData[id][gudangIcon]))
            DestroyDynamicMapIcon(GudangData[id][gudangIcon]);

        if(GudangData[id][gudangPOS][0] != 0.0 || GudangData[id][gudangPOS][1] != 0.0 || GudangData[id][gudangPOS][2] != 0.0)
        {
            static frmtname[128];

            format(frmtname, sizeof(frmtname), "| Warehouse %s |\n[Press "GREEN"Y"WHITE" to access the warehouse]", GudangData[id][gudangName]);
            GudangData[id][gudangLabel] = CreateDynamic3DTextLabel(frmtname, -1, GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2] + 1.2, 4.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
            GudangData[id][gudangIcon] = CreateDynamicMapIcon(GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2], 16, -1, -1, -1, -1, 1000.0, MAPICON_GLOBAL, -1, 1);
            GudangData[id][gudangPickup] = CreateDynamicPickup(19134, 23, GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2], GudangData[id][gudangWorld], GudangData[id][gudangInterior], -1, 4.0, -1, 0);
        }
    }
    return 1;
}

GudangNearest(playerid)
{
    foreach(new i : Gudang) if(IsPlayerInRangeOfPoint(playerid, 2.0, GudangData[i][gudangPOS][0], GudangData[i][gudangPOS][1], GudangData[i][gudangPOS][2]))
    {
        return i;
    }
    return -1;
}

forward LoadGudang();
public LoadGudang()
{
    new id, rows = cache_num_rows();
    if(rows)
    {
        for(new i = 0; i < rows; i ++)
        {
            cache_get_value_name_int(i, "GudangID", id);
            cache_get_value_name(i, "GudangName", GudangData[id][gudangName]);

            cache_get_value_name_int(i, "GudangPrice", GudangData[id][gudangPrice]);
            cache_get_value_name_float(i, "GudangX", GudangData[id][gudangPOS][0]);
            cache_get_value_name_float(i, "GudangY", GudangData[id][gudangPOS][1]);
            cache_get_value_name_float(i, "GudangZ", GudangData[id][gudangPOS][2]);
            
            cache_get_value_name_int(i, "GudangInterior", GudangData[id][gudangInterior]);
            cache_get_value_name_int(i, "GudangWorld", GudangData[id][gudangWorld]);

            Gudang_Refresh(id);
            Iter_Add(Gudang, id);
        }
        printf("[Dynamic Warehouse]: Total loaded Warehouses: %d", rows);
    }
    return 1;
}

GudangSave(id)
{
    new shstr[596];
    format(shstr, sizeof(shstr), "UPDATE `gudang` SET `GudangName`='%s', `GudangPrice`=%d, `GudangX`=%f, `GudangY`=%f, `GudangZ`=%f, `GudangInterior`=%d, `GudangWorld`=%f WHERE `GudangID`=%d",
    GudangData[id][gudangName], GudangData[id][gudangPrice], GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2], GudangData[id][gudangInterior], GudangData[id][gudangWorld], id);
    return mysql_tquery(g_SQL, shstr);
}

CMD:addwarehouse(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    new id = Iter_Free(Gudang),
        frmtname[125],
        price,
        Float:X,
        Float:Y,
        Float:Z;
    
    if(sscanf(params, "ds[125]", price, frmtname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addwarehouse [price 30 days] [warehouse name]");
    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot add more warehouses!");
    
    GetPlayerPos(playerid, X, Y, Z);

    strunpack(GudangData[id][gudangName], frmtname);
    GudangData[id][gudangPOS][0] = X;
    GudangData[id][gudangPOS][1] = Y;
    GudangData[id][gudangPOS][2] = Z;
    GudangData[id][gudangInterior] = GetPlayerInterior(playerid);
    GudangData[id][gudangWorld] = GetPlayerVirtualWorld(playerid);
    GudangData[id][gudangPrice] = price;

    Gudang_Refresh(id);
    Iter_Add(Gudang, id);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" created Dynamic Warehouse ID: %d.", GetAdminName(playerid), id);

    new tss[596];
    mysql_format(g_SQL, tss, sizeof(tss), "INSERT INTO `gudang` SET `GudangID`=%d, `GudangName`='%s', `GudangPrice`=%d, `GudangX`=%f, `GudangY`=%f, `GudangZ`=%f, `GudangInterior`=%d, `GudangWorld`=%d",
    id, GudangData[id][gudangName], GudangData[id][gudangPrice], GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2], GudangData[id][gudangInterior], GudangData[id][gudangWorld]);
    mysql_tquery(g_SQL, tss, "OnGudangCreated", "dd", playerid, id);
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
    if(id < 0 || id >= MAX_DYNAMIC_GUDANG) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Warehouse ID!");
    if(!Iter_Contains(Gudang, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Warehouse ID not found!");
    
    if(!strcmp(type, "price", true))
    {
        new price;
        if(sscanf(frmtx, "d", price)) return Syntax(playerid, "/editwarehouse [id] [price] [new price]");

        GudangData[id][gudangPrice] = price;
        Gudang_Refresh(id);
        GudangSave(id);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the price of Warehouse ID %d to "DARKGREEN"%s", AccountData[playerid][pAdminname], id, FormatMoney(price));
    } 
    else if(!strcmp(type, "name", true))
    {
        new oldname[32], gname[32];
        if(sscanf(frmtx, "s[32]", gname)) return Syntax(playerid, "/editwarehouse [id] [name] [new name]");
        if(strlen(gname) < 1) return Error(playerid, "Name cannot be empty!");

        format(oldname, 32, GudangData[id][gudangName]);
        format(GudangData[id][gudangName], 32, gname);
        Gudang_Refresh(id);
        GudangSave(id);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the name of Warehouse ID %d "YELLOW"%s ~> %s", AccountData[playerid][pAdminname], id, oldname, gname);
    }
    else if(!strcmp(type, "location", true))
    {
        static Float:x, Float:y, Float:z;
        GetPlayerPos(playerid, x, y, z);

        GudangData[id][gudangPOS][0] = x;
        GudangData[id][gudangPOS][1] = y;
        GudangData[id][gudangPOS][2] = z;
        Gudang_Refresh(id);
        GudangSave(id);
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
	if(!Iter_Contains(Gudang, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Warehouse ID not found!");
	if(id < 0 || id > MAX_DYNAMIC_GUDANG) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Warehouse ID!");

	GudangData[id][gudangPOS][0] = GudangData[id][gudangPOS][1] = GudangData[id][gudangPOS][2] = 0.0;
	GudangData[id][gudangInterior] = GudangData[id][gudangWorld] = GudangData[id][gudangPrice] = 0;

	Gudang_Refresh(id);
	Iter_Remove(Gudang, id);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Deleted Dynamic Warehouse ID: %d", GetAdminName(playerid), id);

	mysql_format(g_SQL, icsr, sizeof(icsr), "DELETE FROM `gudang` WHERE `GudangID` = %d", id);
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
	if(!Iter_Contains(Gudang, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Warehouse ID not found!");
	if(id < 0 || id > MAX_DYNAMIC_GUDANG) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Warehouse ID!");

	SetPlayerPos(playerid, GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2]);
	SetPlayerInterior(playerid, GudangData[id][gudangInterior]);
	SetPlayerVirtualWorld(playerid, GudangData[id][gudangWorld]);
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported to Warehouse ID: %d.", GetAdminName(playerid), id);
	return 1;
}

forward OnGudangCreated(playerid, id);
public OnGudangCreated(playerid, id)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Warehouse %s successfully created", GudangData[id][gudangName]));
    GudangSave(id);
	return 1;
}

/* Hooks */
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        new id = GudangNearest(playerid);
        if(id > -1)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, GudangData[id][gudangPOS][0], GudangData[id][gudangPOS][1], GudangData[id][gudangPOS][2]))
            {
                if(AccountData[playerid][pHasGudangID] == id)
                {
                    AccountData[playerid][pTempValue] = id;
                    AccountData[playerid][menuShowed] = true;
                    ShowPlayerDialog(playerid, DIALOG_GUDANG_OPTION, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
                    "Open Warehouse\n"GRAY"Stop renting warehouse\nCheck rental status", "Select", "Cancel");
                }
                else 
                {
                    static shstr[255];
                    format(shstr, sizeof(shstr), "Rent\t"GREEN"%s / month", FormatMoney(GudangData[id][gudangPrice]));

                    AccountData[playerid][pTempValue] = id;
                    ShowPlayerDialog(playerid, DIALOG_GUDANG_BUY, DIALOG_STYLE_LIST, sprintf(""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse %s", GudangData[id][gudangName]),
                    shstr, "Select", "Cancel");
                }
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_GUDANG_BUY)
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

        if(AccountData[playerid][pHasGudangID] != -1)
        {
            AccountData[playerid][pTempValue] = -1;
            return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You are already renting at Warehouse %s", GudangData[AccountData[playerid][pHasGudangID]][gudangName]));
        }

        switch(listitem)
        {
            case 0: //rent
            {
                if(AccountData[playerid][pMoney] < GudangData[AccountData[playerid][pTempValue]][gudangPrice]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
                TakePlayerMoneyEx(playerid, GudangData[AccountData[playerid][pTempValue]][gudangPrice]);

                AccountData[playerid][pHasGudangID] = AccountData[playerid][pTempValue];
                AccountData[playerid][pGudangRentTime] = gettime() + (3600 * 24 * 30); // 30 days rental period
                ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully rented a warehouse for 30 days");

                new icsr[255];
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_HasGudangID`=%d WHERE `pID`=%d", AccountData[playerid][pHasGudangID], AccountData[playerid][pID]);
                mysql_tquery(g_SQL, icsr);

                AccountData[playerid][pTempValue] = -1;
            }
        }
    }
    else if(dialogid == DIALOG_GUDANG_OPTION)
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
        if(AccountData[playerid][pHasGudangID] == -1) 
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a warehouse!"); 
        }

        switch(listitem)
        {
            case 0:// Open warehouse
            {
                AccountData[playerid][menuShowed] = true;
                ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
                "Store Item\n"GRAY"Take Item", "Select", "Cancel");
            }
            case 1: //stop renting
            {
                Dialog_Show(playerid, GUDANG_STOPCONF, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay",
                "Are you sure you want to stop renting the warehouse?\nYour items will be stored safely. They will not be lost", "Yes", "No");
            }
            case 2: //check rental status
            {
                new currentTime = AccountData[playerid][pGudangRentTime] - gettime();
                new days = currentTime / 86400;
                new hours = (currentTime % 86400) / 3600;
                new minutes = (currentTime % 3600) / 60;

                new shstr[258];
                format(shstr, sizeof(shstr), "You have a rental duration for this warehouse for\
                \n"WHITE"%d days %d hours %d minutes", days, hours, minutes);
                
                new gdid = GudangNearest(playerid);
                if(gdid != -1)
                {
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""MHRP"Mallu Hub Roleplay "WHITE"- %s", GudangData[gdid][gudangName]),
                    shstr, "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_GUDANGVAULT)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection"), AccountData[playerid][menuShowed] = false;
        if(AccountData[playerid][pHasGudangID] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a warehouse!"), AccountData[playerid][menuShowed] = false;
        switch(listitem)
        {
            case 0: //deposit
            {
                GudangBrankas[playerid][gudangBrankasID] = 0;
                GudangBrankas[playerid][gudangBrankasTemp] = EOS;
                GudangBrankas[playerid][gudangBrankasModel] = 0;
                GudangBrankas[playerid][gudangBrankasQuant] = 0;

                new str[1218], amounts, itemname[64], tss[125];
                format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/500kg)\n", AccountData[playerid][pGudangCapacity]);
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
                    ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse", str, "Select", "Cancel");
                }
                else
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
                    "You have no items to store!", "Close", "");
                }
            }
            case 1: //withdraw
            {
                new shstr[1218], amounts, itemname[64], jss[255];
                format(shstr, sizeof(shstr), "Item Name\tAmount\tWeight (%.3f/500kg)\n", AccountData[playerid][pGudangCapacity]);
                mysql_format(g_SQL, jss, sizeof(jss), "SELECT * FROM `player_gudang` WHERE `ID`=%d", AccountData[playerid][pID]);
                mysql_query(g_SQL, jss);
                if(cache_num_rows() > 0)
                {
                    for(new x; x < cache_num_rows(); ++x)
                    {
                        cache_get_value_name(x, "itemName", itemname);
                        cache_get_value_name_int(x, "itemQuantity", amounts);

                        format(shstr, sizeof(shstr), "%s%s\t%d\t-\n", shstr, itemname, amounts);
                    }
                    ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse", shstr, "Select", "Cancel");
                }
                else 
                {
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
                    "There are no items in the warehouse at the moment!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_GUDANGVAULT_DEPOSIT)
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
            cache_get_value_name(listitem, "invItem", GudangBrankas[playerid][gudangBrankasTemp]);
            cache_get_value_name_int(listitem, "invModel", GudangBrankas[playerid][gudangBrankasModel]);
            cache_get_value_name_int(listitem, "invQuantity", GudangBrankas[playerid][gudangBrankasQuant]);

            new shstr[526];
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse", shstr, "Input", "Cancel");
        }
    }
    else if(dialogid == DIALOG_GUDANGVAULT_IN)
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
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nCannot be empty!\nPlease enter the amount you want to store:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to store:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > GudangBrankas[playerid][gudangBrankasQuant])
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to store:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_IN, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }
        if(GetTotalWeightGudang(playerid) >= 500) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your warehouse capacity is full!"), AccountData[playerid][menuShowed] = false;

        new quantity = strval(inputtext);
        AddCapacityGudang(playerid, GudangBrankas[playerid][gudangBrankasTemp], quantity);
        Inventory_Remove(playerid, GudangBrankas[playerid][gudangBrankasTemp], quantity);
        ShowItemBox(playerid, sprintf("Removed %dx", quantity), GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasModel]);

        new invstr[1028];
        mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `player_gudang` WHERE `ID`=%d AND `itemName`='%s'", AccountData[playerid][pID], GudangBrankas[playerid][gudangBrankasTemp]);
        mysql_query(g_SQL, shstr);
        if(cache_num_rows() > 0)
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `player_gudang` SET `itemQuantity` = `itemQuantity` + %d WHERE `ID`=%d AND `itemName`='%s'", quantity, AccountData[playerid][pID], GudangBrankas[playerid][gudangBrankasTemp]);
            mysql_tquery(g_SQL, invstr, "OnGudangDeposit", "d", playerid);
        }
        else 
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `player_gudang` SET `ID`=%d, `itemName`='%s', `itemModel`=%d, `itemQuantity`=%d", AccountData[playerid][pID], GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasModel], quantity);
            mysql_tquery(g_SQL, invstr, "OnGudangDeposit", "d", playerid);
        }
    }
    else if(dialogid == DIALOG_GUDANGVAULT_WITHDRAW)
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
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `player_gudang` WHERE `ID`=%d", AccountData[playerid][pID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            cache_get_value_name_int(listitem, "itemID", GudangBrankas[playerid][gudangBrankasID]);
            cache_get_value_name(listitem, "itemName", GudangBrankas[playerid][gudangBrankasTemp]);
            cache_get_value_name_int(listitem, "itemModel", GudangBrankas[playerid][gudangBrankasModel]);
            cache_get_value_name_int(listitem, "itemQuantity", GudangBrankas[playerid][gudangBrankasQuant]);

            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nPlease enter the amount you want to take:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
        }
    }
    else if(dialogid == DIALOG_GUDANGVAULT_OUT)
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
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nCannot be empty!\nPlease enter the amount you want to take:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nOnly numbers are allowed!\nPlease enter the amount you want to take:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > GudangBrankas[playerid][gudangBrankasQuant])
        {
            AccountData[playerid][menuShowed] = true;
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in warehouse: %d\nInvalid amount!\nPlease enter the amount you want to take:", GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_GUDANGVAULT_OUT, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext), jts[255];

        if(GetTotalWeightFloat(playerid) >= 50) 
        {
            AccountData[playerid][menuShowed] = false;
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        }

        GudangBrankas[playerid][gudangBrankasQuant] -= quantity;
        if(GudangBrankas[playerid][gudangBrankasQuant] > 0)
        {
            mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `player_gudang` SET `itemQuantity`=%d WHERE `itemID`=%d", GudangBrankas[playerid][gudangBrankasQuant], GudangBrankas[playerid][gudangBrankasID]);
            mysql_tquery(g_SQL, jts);
        }
        else
        {
            mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `player_gudang` WHERE `itemID`=%d", GudangBrankas[playerid][gudangBrankasID]);
            mysql_tquery(g_SQL, jts);
        }
        Inventory_Add(playerid, GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasModel], quantity);
        ReduceCapacityGudang(playerid, GudangBrankas[playerid][gudangBrankasTemp], quantity);
        ShowItemBox(playerid, sprintf("Received %dx", quantity), GudangBrankas[playerid][gudangBrankasTemp], GudangBrankas[playerid][gudangBrankasModel]);

        GudangBrankas[playerid][gudangBrankasID] = 0;
        GudangBrankas[playerid][gudangBrankasTemp] = EOS;
        GudangBrankas[playerid][gudangBrankasModel] = 0;
        GudangBrankas[playerid][gudangBrankasQuant] = 0;
        AccountData[playerid][menuShowed] = false;
    }
    return 1;
}

Dialog:GUDANG_STOPCONF(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        AccountData[playerid][pHasGudangID] = -1;
        AccountData[playerid][pGudangRentTime] = 0;
        AccountData[playerid][pTempValue] = -1;
        AccountData[playerid][menuShowed] = false;

        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully stopped renting the warehouse!");

        new tss[255];
        mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_characters` SET `Char_HasGudangID`=-1, `Char_GudangRentTime`=0 WHERE `pID`=%d", AccountData[playerid][pID]);
        mysql_tquery(g_SQL, tss);
    }
    else
    {
        return ShowPlayerDialog(playerid, DIALOG_GUDANG_OPTION, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Warehouse",
        "Open Warehouse\n"GRAY"Stop renting warehouse\nCheck rental status", "Select", "Cancel");
    }
    return 1;
}

forward OnGudangDeposit(playerid);
public OnGudangDeposit(playerid)
{
    AccountData[playerid][menuShowed] = false;
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    GudangBrankas[playerid][gudangBrankasID] = 0;
    GudangBrankas[playerid][gudangBrankasTemp] = EOS;
    GudangBrankas[playerid][gudangBrankasModel] = 0;
    GudangBrankas[playerid][gudangBrankasQuant] = 0;
    return 1;
}

AddCapacityGudang(playerid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.06;
    }
    else if(!strcmp(item, "Wood Pieces"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Processed Wood"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Chicken"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Processed Chicken"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Meat"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Animal Horn"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Animal Skin"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Alumunium"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Spray Paint"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pGudangCapacity] += quantity*0.006;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_characters` SET `Char_GudangStorage`=%f WHERE `pID`=%d", AccountData[playerid][pGudangCapacity], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}

ReduceCapacityGudang(playerid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.06;
    }
    else if(!strcmp(item, "Wood Pieces"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Processed Wood"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Chicken"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Processed Chicken"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Raw Meat"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Animal Horn"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Animal Skin"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Alumunium"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Spray Paint"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pGudangCapacity] -= quantity*0.006;
    }
    if(AccountData[playerid][pGudangCapacity] <= 0) {
        AccountData[playerid][pGudangCapacity] = 0;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_characters` SET `Char_GudangStorage`=%f WHERE `pID`=%d", AccountData[playerid][pGudangCapacity], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}
