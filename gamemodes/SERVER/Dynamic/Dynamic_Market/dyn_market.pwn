#include <YSI\y_hooks>
#define MAX_PASAR   20

enum e_pasar
{
    Float:pasarPos[3],
    pasarType,
    pasarInt,
    pasarWorld,
    Text3D:pasarLabel,
    STREAMER_TAG_AREA:pasarArea,
}
new PasarData[MAX_PASAR][e_pasar],
    Iterator:market<MAX_PASAR>;

forward LoadPasar();
public LoadPasar()
{
    new id, rows = cache_num_rows();
    if(rows)
    {
        for(new i = 0; i < rows; i ++)
        {
            id = cache_get_field_int(i, "id");
            PasarData[id][pasarPos][0] = cache_get_field_float(i, "posx");
			PasarData[id][pasarPos][1] = cache_get_field_float(i, "posy");
			PasarData[id][pasarPos][2] = cache_get_field_float(i, "posz");
			PasarData[id][pasarType] = cache_get_field_int(i, "type");
			PasarData[id][pasarInt] = cache_get_field_int(i, "interior");
			PasarData[id][pasarWorld] = cache_get_field_int(i, "world");
            
            Iter_Add(market, id);
            Pasar_Refresh(id);
        }
        printf("[Dynamic Market]: Total loaded Markets %d", rows);
    }
    return 1;
}

Pasar_Refresh(id)
{
    if(id != -1)
    {
        if(PasarData[id][pasarType] == 1)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Processed Milk", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 2)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Mining Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 3)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Packaged Wood", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 4)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Packaged Chicken", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 5)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Recycled Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 6)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell/buy Farm Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 7)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Clothes", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 8)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell GAS", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 9)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Fish", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
        else if(PasarData[id][pasarType] == 10)
        {
            PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Bee Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
        }
    }
    return 1;
}

Pasar_Save(id)
{
    new cQuery[1056];
    format(cQuery, sizeof(cQuery), "UPDATE market SET posx='%f', posy='%f', posz='%f', type='%d', interior='%d', world='%d' WHERE id='%d'",
    PasarData[id][pasarPos][0],
    PasarData[id][pasarPos][1],
    PasarData[id][pasarPos][2],
    PasarData[id][pasarType],
    PasarData[id][pasarInt],
    PasarData[id][pasarWorld],
    id
    );
    return mysql_tquery(g_SQL, cQuery);
}

CMD:createmarket(playerid, params[])
{
    if(CheckAdmin(playerid, 6))
        return PermissionError(playerid);
    
    new id = Iter_Free(market), query[512];
    new type;

    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot add more markets!");
    if(sscanf(params, "d", type))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/createmarket [type] [1 - 10]");
    
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);

    PasarData[id][pasarPos][0] = x;
    PasarData[id][pasarPos][1] = y;
    PasarData[id][pasarPos][2] = z;
    PasarData[id][pasarType] = type;
    PasarData[id][pasarInt] = GetPlayerInterior(playerid);
    PasarData[id][pasarWorld] = GetPlayerVirtualWorld(playerid);
    if(type == 1)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Processed Milk", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 2)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Mining Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 3)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Packaged Wood", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 4)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Packaged Chicken", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 5)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Recycled Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 6)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell/buy Farm Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 7)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Clothes", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 8)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Gas", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 9)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Fish", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else if(type == 10)
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf(""LIGHTGREY"[PID: %d]\n"WHITE"Press"VERONA_GREEN" [Y]"WHITE" to sell Bee Products", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    else
    {
        PasarData[id][pasarLabel] = CreateDynamic3DTextLabel(sprintf("Unknown", id), -1, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    }
    Iter_Add(market, id);

    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has created Dynamic Market ID: %d.", GetAdminName(playerid), id);
    mysql_format(g_SQL, query, sizeof(query), "INSERT INTO market SET id=%d, posx='%f', posy='%f', posz='%f', type='%d', interior=%d, world=%d", id, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2], PasarData[id][pasarType], PasarData[id][pasarInt], PasarData[id][pasarWorld]);
	mysql_tquery(g_SQL, query, "OnPasarCreated", "ii", playerid, id);
	return 1;
}

VRRP::OnPasarCreated(playerid, id)
{
    Pasar_Save(id);
    SendClientMessageEx(playerid, -1, "[!]: You created Dynamic Market ID %d", id);
    return 1;
}

CMD:removemarket(playerid, params[])
{
    if(CheckAdmin(playerid, 6))
        return PermissionError(playerid);
    
    new id;
    if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removemarket [id]");
    if(!Iter_Contains(market, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Market ID not found");

    DestroyDynamic3DTextLabel(PasarData[id][pasarLabel]);
    Iter_Remove(market, id);

    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Deleted Dynamic Market ID: %d.", GetAdminName(playerid), id);
    mysql_tquery(g_SQL, sprintf("DELETE FROM market WHERE id='%d'", id));
    return 1;
}

CMD:gotomarket(playerid, params[])
{
    new id;
    if (CheckAdmin(playerid, 5))
        return PermissionError(playerid);
    
    if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotomarket [id]");
    if(!Iter_Contains(market, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That Market ID does not exist!");

    SetPlayerPos(playerid, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2]);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Teleported to Dynamic Market ID: %d", GetAdminName(playerid), id);
    AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(!IsPlayerConnected(playerid)) return false;
        foreach(new id : market)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, PasarData[id][pasarPos][0], PasarData[id][pasarPos][1], PasarData[id][pasarPos][2]))
            {
                if(PasarData[id][pasarType] == 1)
                {
                    new total = Inventory_Count(playerid, "Processed Milk");
                    new valuepay = total*SusuOlahPrice;
                    if(!PlayerHasItem(playerid, "Processed Milk")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have Processed Milk!");

                    Inventory_Remove(playerid, "Processed Milk", total);
                    GivePlayerMoneyEx(playerid, valuepay);
                    ShowItemBox(playerid, sprintf("REMOVED %dx", total), "PROCESSED MILK", 19570);
                    ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
                }
                else if(PasarData[id][pasarType] == 2)
                {
                    Dialog_Show(playerid, Pasar_HasilTambang, DIALOG_STYLE_TABLIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Sell Mining Products",
                    "Iron\t"GREEN"%s"ARWIN1"/pcs\
                    \n"GRAY"Copper\t"GREEN"%s"ARWIN1"/pcs\
                    \nGold\t"GREEN"%s"ARWIN1"/pcs\
                    \n"GRAY"Diamond\t"GREEN"%s"ARWIN1"/pcs\
                    \nMaterial\t"GREEN"%s"ARWIN1"/pcs", "Select", "Cancel", FormatMoney(BesiPrice), FormatMoney(TembagaPrice), FormatMoney(EmasPrice), FormatMoney(BerlianPrice), FormatMoney(MaterialPrice));
                }
                else if(PasarData[id][pasarType] == 3)
                {
                    new total = Inventory_Count(playerid, "Packed Wood");
                    new valuepay = total*KayuKemasPrice;
                    if(!PlayerHasItem(playerid, "Packed Wood")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have Packaged Wood!");

                    Inventory_Remove(playerid, "Packed Wood", total);
                    GivePlayerMoneyEx(playerid, valuepay);
                    ShowItemBox(playerid, sprintf("REMOVED %dx", total), "PACKAGED WOOD", 2912);
                    ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
                }
                else if(PasarData[id][pasarType] == 4)
                {
                    new total = Inventory_Count(playerid, "Packaged Chicken");
                    new valuepay = total*AyamKemasPrice;
                    if(!PlayerHasItem(playerid, "Packaged Chicken")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have Packaged Chicken!");

                    Inventory_Remove(playerid, "Packaged Chicken", total);
                    GivePlayerMoneyEx(playerid, valuepay);
                    ShowItemBox(playerid, sprintf("REMOVED %dx", total), "PACKAGED CHICKEN", 2768);
                    ShowItemBox(playerid, sprintf("ADDED $%d", valuepay), "Money", 1212);
                }
                else if(PasarData[id][pasarType] == 5)
                {
                    Dialog_Show(playerid, Pasar_HasilDaur, DIALOG_STYLE_TABLIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Sell Recycled Products",
                    "Steel\t"GREEN"%s"ARWIN1"/pcs\
                    \n"GRAY"Glass\t"GREEN"%s"ARWIN1"/pcs\
                    \nRubber\t"GREEN"%s"ARWIN1"/pcs\
                    \n"GRAY"Aluminum\t"GREEN"%s"ARWIN1"/pcs", "Select", "Cancel", FormatMoney(BajaPrice), FormatMoney(KacaPrice), FormatMoney(RubberPrice), FormatMoney(AlumuniumPrice));
                }
                else if(PasarData[id][pasarType] == 7)
                {
                    new total = Inventory_Count(playerid, "Clothing");
                    new valuepay = total*PakaianPrice;
                    if(!PlayerHasItem(playerid, "Clothing")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Clothes!");

                    Inventory_Remove(playerid, "Clothing", total);
                    GivePlayerMoneyEx(playerid, valuepay);
                    ShowItemBox(playerid, sprintf("REMOVED %dx", total), "CLOTHING", 2399);
                    ShowItemBox(playerid, sprintf("ADDED $%d", valuepay), "Money", 1212);
                }
                else if(PasarData[id][pasarType] == 8)
                {
                    new total = Inventory_Count(playerid, "GAS");
                    new hasil = total*GasPrice;
                    if(!PlayerHasItem(playerid, "GAS")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any GAS!");

                    Inventory_Remove(playerid, "GAS", total);
                    GivePlayerMoneyEx(playerid, hasil);
                    ShowItemBox(playerid, sprintf("Removed %dx", total), "GAS", 1650);
                    ShowItemBox(playerid, sprintf("Received %dx", hasil), "Money", 1212);
                }
                else if(PasarData[id][pasarType] == 9)
                {
                    new total = Inventory_Count(playerid, "Freshwater Fish");
                    new hasil = total*8;
                    if(!PlayerHasItem(playerid, "Freshwater Fish")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Fish!");

                    Inventory_Remove(playerid, "Freshwater Fish", total);
                    GivePlayerMoneyEx(playerid, hasil);
                    ShowItemBox(playerid, sprintf("Removed %dx", total), "Fish", 19630);
                    ShowItemBox(playerid, sprintf("Received %s", FormatMoney(hasil)), "Money", 1212);
                }
                else if(PasarData[id][pasarType] == 10)
                {
                    // Bee Products Market
                    Dialog_Show(playerid, BEE_MARKET_SELL, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Sell Bee Products",
                    "Product\tPrice/unit\n\
                    LS Honey\t"GREEN"$100\n\
                    "GRAY"LV Honey\t"GREEN"$120\n\
                    SF Honey\t"GREEN"$130\n\
                    "GRAY"Bee Wax\t"GREEN"$50", "Sell", "Cancel");
                }
            }
        }
    }
    return 1;
}

Dialog:Pasar_HasilDaur(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    switch(listitem)
    {
        case 0://Steel
        {
            new total = Inventory_Count(playerid, "Steel");
            new value = total*BajaPrice;
            if(!PlayerHasItem(playerid, "Steel")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Steel!");

            Inventory_Remove(playerid, "Steel", total);
            GivePlayerMoneyEx(playerid, value);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "STEEL", 19772);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(value)), "MONEY", 1212);
        }
        case 1://Glass
        {
            new total = Inventory_Count(playerid, "Glass");
            new value = total*KacaPrice;
            if(!PlayerHasItem(playerid, "Glass")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Glass!");

            Inventory_Remove(playerid, "Glass", total);
            GivePlayerMoneyEx(playerid, value);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "GLASS", 1649);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(value)), "MONEY", 1212);
        }
        case 2://Rubber
        {
            new total = Inventory_Count(playerid, "Rubber");
            new value = total*RubberPrice;
            if(!PlayerHasItem(playerid, "Rubber")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Rubber!");

            Inventory_Remove(playerid, "Rubber", total);
            GivePlayerMoneyEx(playerid, value);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "RUBBER", 1316);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(value)), "MONEY", 1212);
        }
        case 3://alumunium
        {
            new total = Inventory_Count(playerid, "Alumunium");
            new valuepay = total*AlumuniumPrice;
            if(!PlayerHasItem(playerid, "Alumunium")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Aluminum!");

            Inventory_Remove(playerid, "Alumunium", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "ALUMINUM", 2937);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
        }
    }
    return 1;
}

Dialog:Pasar_HasilTambang(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    switch(listitem)
    {
        case 0://Iron
        {
            new total = Inventory_Count(playerid, "Iron");
            new valuepay = total*BesiPrice;
            if(!PlayerHasItem(playerid, "Iron")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Iron!");

            Inventory_Remove(playerid, "Iron", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "IRON", 19809);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212); 
        }
        case 1://Copper
        {
            new total = Inventory_Count(playerid, "Copper");
            new valuepay = total*TembagaPrice;
            if(!PlayerHasItem(playerid, "Copper")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Copper!");

            Inventory_Remove(playerid, "Copper", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "COPPER", 11748);
            ShowItemBox(playerid, sprintf("ADDED $%d", valuepay), "Money", 1212); 
        }
        case 2://Gold
        {
            new total = Inventory_Count(playerid, "Gold");
            new valuepay = total*EmasPrice;
            if(!PlayerHasItem(playerid, "Gold")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Gold!");

            Inventory_Remove(playerid, "Gold", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "GOLD", 19941);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212); 
        }
        case 3://Diamond
        {
            new total = Inventory_Count(playerid, "Diamond");
            new valuepay = total*BerlianPrice;
            if(!PlayerHasItem(playerid, "Diamond")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Diamonds!");

            Inventory_Remove(playerid, "Diamond", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "DIAMOND", 19941);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212); 
        }
        case 4://Material
        {
            new total = Inventory_Count(playerid, "Material");
            new valuepay = total*MaterialPrice;
            if(!PlayerHasItem(playerid, "Material")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Materials!");

            Inventory_Remove(playerid, "Material", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "MATERIAL", 19843);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
        }
    }
    return 1;
}
