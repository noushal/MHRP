#include <YSI\y_hooks>
#define MAX_WARUNG 50
#define MAX_ITEM_ELEKTRONIK 4
#define MAX_ITEM_TOKO 11

enum 	e_warung
{
	warungType,
	Float:warungPOS[3],
	warungInterior,
	warungWorld,
	STREAMER_TAG_MAP_ICON:warungMap,
	STREAMER_TAG_PICKUP:warungPickup,
	STREAMER_TAG_3D_TEXT_LABEL:warungLabel,
};

new WarungData[MAX_WARUNG][e_warung],
	Iterator:Warung<MAX_WARUNG>;

new PlayerText: WarungBiasaTD[MAX_PLAYERS][51];
new PlayerText: ElektronikTD[MAX_PLAYERS][23];

enum tokossData
{
	ID,
	Exists,
	Item[128 char],
	Model,
	Quantity
};
new TokoMartData[MAX_PLAYERS][MAX_ITEM_TOKO][tokossData];

stock TokoMart_AddID(playerid, item[], model, quantity = 1)
{
	new itemid = TokoMart_GetItemID(playerid, item);

	if (itemid == -1)
	{
	    itemid = TokoMart_GetFreeID(playerid);

	    if (itemid != -1)
	    {
			TokoMartData[playerid][itemid][Exists] = true;
			TokoMartData[playerid][itemid][Model] = model;
			TokoMartData[playerid][itemid][Quantity] = quantity;

			strpack(TokoMartData[playerid][itemid][Item], item, 32 char);

		}
		return 1;
	}
	return 1;
}

FUNC::TokoMart_GetItemID(playerid, item[])
{
	forex(i, MAX_ITEM_TOKO)
	{
	    if (!TokoMartData[playerid][i][Exists])
	        continue;
		if (!strcmp(TokoMartData[playerid][i][Item], item)) return i;
	}
	return -1;
}

FUNC::TokoMart_GetFreeID(playerid)
{
	if (TokoMart_Items(playerid) >= MAX_ITEM_TOKO)
		return -1;
	forex(i, MAX_ITEM_TOKO)
	{
	    if (!TokoMartData[playerid][i][Exists])
	        return i;
	}
	return -1;
}

FUNC::TokoMart_Items(playerid)
{
    new count;
    for(new i = 0; i < MAX_ITEM_TOKO; i++) if (TokoMartData[playerid][i][Exists]) {
        count++;
    }
    return count;
}


enum electData
{
	eltID,
	eltExists,
	eltItem[128 char],
	eltModel,
	eltQuantity
};
new ElektronicData[MAX_PLAYERS][MAX_ITEM_ELEKTRONIK][electData];


stock Electronic_AddID(playerid, item[], model, quantity = 1)
{
	new itemid = Electronic_GetItemID(playerid, item);

	if (itemid == -1)
	{
	    itemid = Electronic_GetFreeID(playerid);

	    if (itemid != -1)
	    {
			ElektronicData[playerid][itemid][eltExists] = true;
			ElektronicData[playerid][itemid][eltModel] = model;
			ElektronicData[playerid][itemid][eltQuantity] = quantity;

			strpack(ElektronicData[playerid][itemid][eltItem], item, 32 char);

		}
		return 1;
	}
	return 1;
}

FUNC::Electronic_GetItemID(playerid, item[])
{
	forex(i, MAX_ITEM_ELEKTRONIK)
	{
	    if (!ElektronicData[playerid][i][eltExists])
	        continue;
		if (!strcmp(ElektronicData[playerid][i][eltItem], item)) return i;
	}
	return -1;
}

FUNC::Electronic_GetFreeID(playerid)
{
	if (Electronic_Items(playerid) >= MAX_ITEM_ELEKTRONIK)
		return -1;
	forex(i, MAX_ITEM_ELEKTRONIK)
	{
	    if (!ElektronicData[playerid][i][eltExists])
	        return i;
	}
	return -1;
}

FUNC::Electronic_Items(playerid)
{
    new count;
    for(new i = 0; i < MAX_ITEM_ELEKTRONIK; i++) if (ElektronicData[playerid][i][eltExists]) {
        count++;
    }
    return count;
}

Warung_Refresh(id)
{
	if(id != -1)
	{
		if(DestroyDynamic3DTextLabel(WarungData[id][warungLabel]))
			WarungData[id][warungLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
		
		if(DestroyDynamicPickup(WarungData[id][warungPickup]))
			WarungData[id][warungPickup] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;

		if(DestroyDynamicMapIcon(WarungData[id][warungMap]))
			WarungData[id][warungMap] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;

		if(WarungData[id][warungType] == 1) // shop
		{
			WarungData[id][warungLabel] = CreateDynamic3DTextLabel("Press "GREEN"[Y]"WHITE" to buy", -1, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2] + 0.55, 3.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, WarungData[id][warungWorld], WarungData[id][warungInterior]);
			WarungData[id][warungMap] = CreateDynamicMapIcon(WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], 17, -1, WarungData[id][warungWorld], WarungData[id][warungInterior], -1, 1500.0, MAPICON_LOCAL, -1, 1);
			WarungData[id][warungPickup] = CreateDynamicPickup(2992, 23, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungWorld], WarungData[id][warungInterior], -1, 2.5, -1, 0);
		}
		else if(WarungData[id][warungType] == 2) // elektronik
		{
			WarungData[id][warungLabel] = CreateDynamic3DTextLabel("Press "GREEN"[Y]"WHITE" to buy", -1, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2] + 0.55, 3.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, WarungData[id][warungWorld], WarungData[id][warungInterior]);
			WarungData[id][warungMap] = CreateDynamicMapIcon(WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], 48, -1, WarungData[id][warungWorld], WarungData[id][warungInterior], -1, 1500.0, MAPICON_LOCAL, -1, 1);
			WarungData[id][warungPickup] = CreateDynamicPickup(1277, 23, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungWorld], WarungData[id][warungInterior], -1, 2.5, -1, 0);
		}
		else if(WarungData[id][warungType] == 3) // Clothes
		{
			WarungData[id][warungLabel] = CreateDynamic3DTextLabel("Press "GREEN"[Y]"WHITE" to buy clothes", -1, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2] + 0.55, 4.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, WarungData[id][warungWorld], WarungData[id][warungInterior]);
			WarungData[id][warungMap] = CreateDynamicMapIcon(WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], 45, -1, WarungData[id][warungWorld], WarungData[id][warungInterior], -1, 1500.0, MAPICON_LOCAL, -1, 1);
			WarungData[id][warungPickup] = CreateDynamicPickup(1275, 23, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungWorld], WarungData[id][warungInterior], -1, 3.0, -1, 0);
		}
	}
	return 1;
}

Warung_Nearest(playerid)
{
	foreach(new i : Warung) if (IsPlayerInRangeOfPoint(playerid, 3.0, WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2]))
	{
		return i;
	}
	return -1;
}

WarungNearby(playerid)
{
	foreach(new i : Warung) if (WarungData[i][warungType] == 1)
	{
		static Float:X, Float:Y, Float:Z, Float:dist;
		GetPlayerPos(playerid, X, Y, Z);

		dist = GetDistanceBetweenPoints(WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2], X, Y, Z);

		if(dist <= 350.0)
		{
			return i;
		}
	}
	return -1;
}

ClothesStoreNearby(playerid)
{
	foreach(new i : Warung) if (WarungData[i][warungType] == 3)
	{
		static Float:X, Float:Y, Float:Z, Float:dist;
		GetPlayerPos(playerid, X, Y, Z);

		dist = GetDistanceBetweenPoints(WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2], X, Y, Z);

		if(dist <= 350.0)
		{
			return i;
		}
	}
	return -1;
}

ElectronicStoreNearby(playerid)
{
	foreach(new i : Warung) if (WarungData[i][warungType] == 2)
	{
		static Float:X, Float:Y, Float:Z, Float:dist;
		GetPlayerPos(playerid, X, Y, Z);

		dist = GetDistanceBetweenPoints(WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2], X, Y, Z);

		if(dist <= 350.0)
		{
			return i;
		}
	}
	return -1;
}

forward LoadWarung();
public LoadWarung()
{
	new id, rows = cache_num_rows();
	if(rows)
	{
		for(new i = 0; i < rows; i ++)
		{
			id = cache_get_field_int(i, "ShopID");
			WarungData[id][warungPOS][0] = cache_get_field_float(i, "ShopX");
			WarungData[id][warungPOS][1] = cache_get_field_float(i, "ShopY");
			WarungData[id][warungPOS][2] = cache_get_field_float(i, "ShopZ");
			WarungData[id][warungInterior] = cache_get_field_int(i, "ShopInterior");
			WarungData[id][warungWorld] = cache_get_field_int(i, "ShopWorld");
			WarungData[id][warungType] = cache_get_field_int(i, "ShopType");
			
			Warung_Refresh(id);
			Iter_Add(Warung, id);
		}
		printf("[Dynamic Warung]: Total number of loaded shops: %d.", rows);
	}
	return 1;
}
Warung_Save(id)
{
	new cQuery[525];
	format(cQuery, sizeof(cQuery), "UPDATE `warung` SET \
	`ShopX` = %f, `ShopY` = %f, `ShopZ` = %f, `ShopInterior` = %d, `ShopWorld` = %d \
	WHERE `ShopID` = %d", WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2],
	WarungData[id][warungWorld], WarungData[id][warungInterior], id);
	return mysql_tquery(g_SQL, cQuery);
}

CMD:addwarung(playerid, params[])
{
	if(CheckAdmin(playerid, 6)) return PermissionError(playerid);

	new
		id = Iter_Free(Warung),
		type,
		tss[525],
		Float:x,
		Float:y,
		Float:z
	;
	GetPlayerPos(playerid, x, y, z);

	if(sscanf(params, "d", type)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addshop [type]~n~1. Shop 2. Electronics 3. Clothes");
	if(type < 1 || type > 3) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Type!");
	if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot add more shops!");

	if(type == 1)
	{
		WarungData[id][warungPOS][0] = x;
		WarungData[id][warungPOS][1] = y;
		WarungData[id][warungPOS][2] = z;
		WarungData[id][warungType] = 1;
		WarungData[id][warungInterior] = GetPlayerInterior(playerid);
		WarungData[id][warungWorld] = GetPlayerVirtualWorld(playerid);

		Warung_Refresh(id);
		SendStaffMessage(X11_ARWIN, ""RED"%s"ARWIN1" has created a Dynamic Shop ID: %d", GetAdminName(playerid), id);
	}
	else if(type == 2)
	{
		WarungData[id][warungPOS][0] = x;
		WarungData[id][warungPOS][1] = y;
		WarungData[id][warungPOS][2] = z;
		WarungData[id][warungType] = 2;
		WarungData[id][warungInterior] = GetPlayerInterior(playerid);
		WarungData[id][warungWorld] = GetPlayerVirtualWorld(playerid);

		Warung_Refresh(id);
		SendStaffMessage(X11_ARWIN, ""RED"%s"ARWIN1" has created a Dynamic Electronics Shop ID: %d", GetAdminName(playerid), id);
	}
	else if(type == 3)
	{
		WarungData[id][warungPOS][0] = x;
		WarungData[id][warungPOS][1] = y;
		WarungData[id][warungPOS][2] = z;
		WarungData[id][warungType] = 3;
		WarungData[id][warungInterior] = GetPlayerInterior(playerid);
		WarungData[id][warungWorld] = GetPlayerVirtualWorld(playerid);

		Warung_Refresh(id);
		SendStaffMessage(X11_ARWIN, ""RED"%s"ARWIN1" created a Dynamic Clothes Shop ID: %d", GetAdminName(playerid), id);
	}
	Iter_Add(Warung, id);

	mysql_format(g_SQL, tss, sizeof(tss), "INSERT INTO `warung` SET `ShopID`=%d, `ShopX`=%f, `ShopY`=%f, `ShopZ`=%f, `ShopInterior`=%d, `ShopWorld`=%d, `ShopType`=%d",
	id, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungInterior], WarungData[id][warungWorld], WarungData[id][warungType]);
	mysql_tquery(g_SQL, tss, "OnWarungCreated", "dd", playerid, id);
	return 1;
}

CMD:removewarung(playerid, params[])
{
	if(CheckAdmin(playerid, 6)) return PermissionError(playerid);

	new id, icsr[255];
	if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removewarung [id]");
	if(!Iter_Contains(Warung, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Shop ID does not exist!");
	if(id < 0 || id > MAX_WARUNG) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Shop ID!");

	WarungData[id][warungPOS][0] = WarungData[id][warungPOS][1] = WarungData[id][warungPOS][2] = 0.0;
	WarungData[id][warungInterior] = WarungData[id][warungWorld] = WarungData[id][warungType] = 0;

	Warung_Refresh(id);
	SendStaffMessage(X11_ARWIN, ""RED"%s"ARWIN1" has deleted Dynamic Shop ID: %d", GetAdminName(playerid), id);

	Iter_Remove(Warung, id);
	mysql_format(g_SQL, icsr, sizeof(icsr), "DELETE FROM `warung` WHERE `ShopID` = %d", id);
	mysql_tquery(g_SQL, icsr);
	return 1;
}
CMD:gotowarung(playerid, params[])
{
	if(CheckAdmin(playerid, 6)) return PermissionError(playerid);

	new id;
	if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotowarung [id]");
	if(!Iter_Contains(Warung, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Shop ID does not exist!");
	if(id < 0 || id > MAX_WARUNG) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Shop ID!");

	SetPlayerPos(playerid, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2]);
	SetPlayerInterior(playerid, WarungData[id][warungInterior]);
	SetPlayerVirtualWorld(playerid, WarungData[id][warungWorld]);
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	SendStaffMessage(X11_ARWIN, ""RED"%s"ARWIN1" teleported to Shop ID:%d", GetAdminName(playerid), id);
	return 1;
}

forward OnWarungCreated(playerid, id);
public OnWarungCreated(playerid, id)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully created shop!");
	Warung_Save(id);
	return 1;
}


CMD:editlokasiwarung(playerid, params[])
{
	if(CheckAdmin(playerid, 6)) return PermissionError(playerid);

	new id;
	if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/editlocationwarung [id]");
    if(id < 0 || id >= MAX_WARUNG) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Shop ID!");
    if(!Iter_Contains(Warung, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Shop ID does not exist!");	
	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y, z);
	WarungData[id][warungPOS][0] = x;
	WarungData[id][warungPOS][1] = y;
	WarungData[id][warungPOS][2] = z;
//	WarungData[id][warungType] = 1;
	WarungData[id][warungInterior] = GetPlayerInterior(playerid);
	WarungData[id][warungWorld] = GetPlayerVirtualWorld(playerid);
	Warung_Refresh(id);
	Warung_Save(id);
	SendStaffMessage(X11_ARWIN, ""RED"%s"ARWIN1" has changed the position of shop ID: %d", GetAdminName(playerid), id);
	return 1;
}

/* Hook */
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
	{
		new id = Warung_Nearest(playerid);
		if(id > -1)
		{
			if(IsPlayerInRangeOfPoint(playerid, 1.5, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2]))
			{
				//if(WarungData[id][warungOwnerID] != 0 && WarungData[id][warungStock] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Stok warung ini sedang kosong!");
				if(WarungData[id][warungType] == 1) 
				{
					ShowTokotd(playerid);
				}
				else if(WarungData[id][warungType] == 2)
				{
					ShowElektronictd(playerid);
				}
				else if(WarungData[id][warungType] == 3)
				{
					SetPlayerCameraFacingStore(playerid);
				}
			}
		}
	}
	return 1;
}
//yesir
stock ShowTokotd(playerid)
{
	if(!IsPlayerConnected(playerid))
		return 0;
		
	AccountData[playerid][pBukaWarung] = 1;
	ShowInventory(playerid);
	forex(is, 51)
	{
 		PlayerTextDrawShow(playerid, WarungBiasaTD[playerid][is]);
 	}
  	SelectTextDraw(playerid, COLOR_GREY);
	return 1;
}

stock Toko_Close(playerid)
{
    forex(i, 50)
    {
        PlayerTextDrawHide(playerid, WarungBiasaTD[playerid][i]);
    }
    AccountData[playerid][pBukaWarung] = 0;
    CancelSelectTextDraw(playerid);
    AccountData[playerid][pSelectItem] = -1;
    return 1;
}
//yessir
stock ShowElektronictd(playerid)
{
	if(!IsPlayerConnected(playerid))
		return 0;

    AccountData[playerid][pBukaElektronik] = 1;
    ShowInventory(playerid);
    forex(i, 23)
	{
        PlayerTextDrawShow(playerid, ElektronikTD[playerid][i]);
    }
    SelectTextDraw(playerid, COLOR_GREY);
	return 1;
}

stock Electronic_Close(playerid)
{
    AccountData[playerid][pBukaElektronik] = 0;
    forex(i, 23)
    {
        PlayerTextDrawHide(playerid, ElektronikTD[playerid][i]);
    }
    CancelSelectTextDraw(playerid);
    AccountData[playerid][pSelectItem] = -1;
    return 1;
}
 
hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	switch(dialogid)
	{
		case DIALOG_WARUNG_ELEKTRONIK:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			new id = Warung_Nearest(playerid);
			if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no shops around you!");					
			//if(WarungData[id][warungOwnerID] != 0 && WarungData[id][warungStock] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Stok warung ini sedang kosong!");
			switch(listitem)
			{
				case 0: //smartphone
				{
					if(AccountData[playerid][pMoney] < 1800) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 1800);

					Inventory_Add(playerid, "Smartphone", 18870);
					ShowItemBox(playerid, "Received 1x", "Smartphone", 18870);
				}
				case 1: // Radio
				{
					if(AccountData[playerid][pMoney] < 950) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 950);

					Inventory_Add(playerid, "Radio", 19942);
					ShowItemBox(playerid, "Received 1x", "Radio", 19942);
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful");
				}
				case 2: //Earphone
				{
					if(AccountData[playerid][pEarphone]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You already have earphones!");	
					if(AccountData[playerid][pMoney] < 300) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 300);

					AccountData[playerid][pEarphone] = 1;
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful");
					new icsr[125];
					mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Earphone`=1 WHERE `pID`=%d", AccountData[playerid][pID]);
					mysql_tquery(g_SQL, icsr);
				}
				case 3: //bomboox
				{
					if(AccountData[playerid][pVip] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");
					if(AccountData[playerid][pMoney] < 500) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					if(PlayerHasItem(playerid, "Boombox")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You already have a boombox!");

					TakePlayerMoneyEx(playerid, 500);
					Inventory_Add(playerid, "Boombox", 2103);
					ShowItemBox(playerid, "Received 1x", "Boombox", 2103);
				}
			}
		}
		case DIALOG_WARUNG:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			new id = Warung_Nearest(playerid);
			if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no shops around you!");					
			//if(WarungData[id][warungOwnerID] != 0 && WarungData[id][warungStock] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Stok warung ini sedang kosong!");
			switch(listitem)
			{
				case 0: // nasi uduk
				{
					ShowPlayerDialog(playerid, DIALOG_BUY_NASIUDUK, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
					"You are about to buy nasi uduk for "GREEN"$250/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
				}
				case 1: //airmineral
				{
					ShowPlayerDialog(playerid, DIALOG_BUY_AIRMINERAL, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
					"You are about to buy mineral water for "GREEN"$200/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
				}
				case 2: //Rokok
				{
					if(AccountData[playerid][pMoney] < 55) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 55);

					Inventory_Add(playerid, "Rokok", 19896, 12);
					Inventory_Update(playerid);
					ShowItemBox(playerid, "Received 12x", "Rokok", 19896);
				}
				case 3: //Korek api
				{
					if(AccountData[playerid][pMoney] < 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 150);

                    Inventory_Update(playerid);
					Inventory_Add(playerid, "Korek Api", 19998);
					ShowItemBox(playerid, "Received 1x", "Korek Api", 19998);
				}
				case 4: // Pancingan
				{
					if(AccountData[playerid][pMoney] < 80) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 80);

					Inventory_Add(playerid, "Pancingan", 18632);
					Inventory_Update(playerid);
					ShowItemBox(playerid, "Received 1x", "Pancingan", 18632);
				}
				case 5: // Umpan
				{
					ShowPlayerDialog(playerid, DIALOG_BUY_UMPAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
					"You are about to buy bait for "GREEN"$18/bait\n"YELLOW"(Enter how many you want to buy)", "Buy", "Cancel");
				}
				case 6: //Helm
				{
					if(AccountData[playerid][pHelmet]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You already have a helmet!");
					if(AccountData[playerid][pMoney] < 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 150);
					AccountData[playerid][pHelmet] = 1;
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful");	
				}
				case 7: // masker
				{
					if(AccountData[playerid][pMoney] < 650) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 650);

					Inventory_Add(playerid, "Masker", 19036);
					ShowItemBox(playerid, "Received 1x", "Masker", 19036);
				}
				case 8:
				{
					if(AccountData[playerid][pMoney] < 10000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 10000);

					Inventory_Add(playerid, "Pilox", 365);
					ShowItemBox(playerid, "Received 1x", "Pilox", 365);
				}
				case 9:
				{
					if(AccountData[playerid][pMoney] < 1000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 1000);

					Inventory_Add(playerid, "Senter", 18641);
					ShowItemBox(playerid, "Received 1x", "Senter", 18641);
				}
			}
		}
		case DIALOG_BUY_NASIUDUK:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
			new id = Warung_Nearest(playerid);
			if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no shops around you!");					
			//if(WarungData[id][warungOwnerID] != 0 && WarungData[id][warungStock] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Stok warung ini sedang kosong!");

			if(isnull(inputtext))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_NASIUDUK, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: No dapat diisi kosong!\nAnda akan membeli nasi uduk seharga "GREEN"$250/pcs\n"YELLOW"(Masukkan berapa banyak yang ingin anda beli):", "Beli", "Cancel");
			}

			if(!IsNumeric(inputtext))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_NASIUDUK, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: Only numbers can be entered!\nYou are about to buy nasi uduk for "GREEN"$250/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
			}

			if(strval(inputtext) < 1 || strval(inputtext) > (strval(inputtext) * 250))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_NASIUDUK, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: Invalid amount!\nYou are about to buy nasi uduk for "GREEN"$250/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
			}
			new quantity = strval(inputtext);
			new value = quantity * 250;

			if(value > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
			if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
			TakePlayerMoneyEx(playerid, value);
			Inventory_Update(playerid);

			Inventory_Add(playerid, "Nasi Uduk", 19567, quantity);
			ShowItemBox(playerid, sprintf("Received %dx", quantity), "Nasi Uduk", 19567);
		}
		case DIALOG_BUY_AIRMINERAL:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
			new id = Warung_Nearest(playerid);
			if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no shops around you!");					
			//if(WarungData[id][warungOwnerID] != 0 && WarungData[id][warungStock] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Stok warung ini sedang kosong!");

			if(isnull(inputtext))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_AIRMINERAL, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: No dapat diisi kosong!\nAnda akan membeli air mineral seharga "GREEN"$200/pcs\n"YELLOW"(Masukkan berapa banyak yang ingin anda beli):", "Beli", "Cancel");
			}

			if(!IsNumeric(inputtext))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_AIRMINERAL, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: Only numbers can be entered!\nYou are about to buy mineral water for "GREEN"$200/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
			}

			if(strval(inputtext) < 1 || strval(inputtext) > (strval(inputtext) * 200))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_AIRMINERAL, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: Invalid amount!\nYou are about to buy mineral water for "GREEN"$200/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
			}
			new quantity = strval(inputtext);
			new value = quantity * 200;

			if(value > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
			if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
			TakePlayerMoneyEx(playerid, value);
			Inventory_Update(playerid);

			Inventory_Add(playerid, "Air Mineral", 19570, quantity);
			ShowItemBox(playerid, sprintf("Received %dx", quantity), "Air Mineral", 19570);
		}
		case DIALOG_BUY_UMPAN:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
			new id = Warung_Nearest(playerid);
			if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no shops around you!");					
			//if(WarungData[id][warungOwnerID] != 0 && WarungData[id][warungStock] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Stok warung ini sedang kosong!");
					
			if(isnull(inputtext))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_UMPAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: No dapat diisi kosong!\nAnda akan membeli umpan seharga "GREEN"$18/pcs\n"YELLOW"(Masukkan berapa banyak yang ingin anda beli):", "Beli", "Cancel");
			}

			if(!IsNumeric(inputtext))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_UMPAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: Only numbers can be entered!\nYou are about to buy bait for "GREEN"$18/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
			}

			if(strval(inputtext) < 1 || strval(inputtext) > (strval(inputtext) * 18))
			{
				return ShowPlayerDialog(playerid, DIALOG_BUY_UMPAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warung",
				"Error: Invalid amount!\nYou are about to buy bait for "GREEN"$18/pcs\n"YELLOW"(Enter how many you want to buy):", "Buy", "Cancel");
			}
			new quantity = strval(inputtext);
			new value = quantity * 18;

			if(AccountData[playerid][pMoney] < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
			if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
			TakePlayerMoneyEx(playerid, value);
			Inventory_Update(playerid);

			Inventory_Add(playerid, "Umpan", 1603, quantity);
			ShowItemBox(playerid, sprintf("Received %dx", quantity), "Umpan", 1603);
		}
	}
	return 1;
}

CreateTokoMartTextdraw(playerid)
{
	WarungBiasaTD[playerid][0] = CreatePlayerTextDraw(playerid, 270.000, 500.000, "New textdraw");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][0], 0.300, 1.500);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][0], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][0], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][0], 1);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][0], 1);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][0], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][0], 1);

	WarungBiasaTD[playerid][1] = CreatePlayerTextDraw(playerid, 367.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][1], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][1], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][1], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][1], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][1], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][1], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][1], 2768);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][1], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][1], 0, 0);

	WarungBiasaTD[playerid][2] = CreatePlayerTextDraw(playerid, 403.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][2], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][2], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][2], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][2], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][2], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][2], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][2], 19835);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][2], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][2], 0, 0);

	WarungBiasaTD[playerid][3] = CreatePlayerTextDraw(playerid, 440.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][3], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][3], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][3], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][3], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][3], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][3], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][3], 19896);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][3], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][3], 0, 0);

	WarungBiasaTD[playerid][4] = CreatePlayerTextDraw(playerid, 475.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][4], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][4], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][4], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][4], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][4], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][4], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][4], 19998);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][4], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][4], 0, 0);

	WarungBiasaTD[playerid][5] = CreatePlayerTextDraw(playerid, 367.000, 194.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][5], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][5], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][5], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][5], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][5], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][5], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][5], 18641);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][5], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][5], 0, 0);

	WarungBiasaTD[playerid][6] = CreatePlayerTextDraw(playerid, 403.000, 194.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][6], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][6], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][6], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][6], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][6], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][6], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][6], 18632);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][6], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][6], 0, 0);

	WarungBiasaTD[playerid][7] = CreatePlayerTextDraw(playerid, 439.000, 194.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][7], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][7], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][7], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][7], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][7], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][7], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][7], 1603);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][7], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][7], 0, 0);

	WarungBiasaTD[playerid][8] = CreatePlayerTextDraw(playerid, 475.000, 194.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][8], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][8], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][8], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][8], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][8], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][8], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][8], 19036);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][8], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][8], 0, 0);

	WarungBiasaTD[playerid][9] = CreatePlayerTextDraw(playerid, 366.000, 237.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][9], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][9], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][9], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][9], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][9], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][9], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][9], 19823);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][9], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][9], 0, 0);

	WarungBiasaTD[playerid][10] = CreatePlayerTextDraw(playerid, 404.000, 234.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][10], 30.000, 37.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][10], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][10], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][10], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][10], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][10], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][10], 365);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][10], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][10], 0, 0);

	WarungBiasaTD[playerid][11] = CreatePlayerTextDraw(playerid, 439.000, 237.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][11], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][11], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][11], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][11], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][11], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][11], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][11], 18977);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][11], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][11], 0, 0);

	WarungBiasaTD[playerid][12] = CreatePlayerTextDraw(playerid, 364.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][12], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][12], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][12], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][12], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][12], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][12], 1);

	WarungBiasaTD[playerid][13] = CreatePlayerTextDraw(playerid, 400.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][13], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][13], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][13], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][13], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][13], 1);

	WarungBiasaTD[playerid][14] = CreatePlayerTextDraw(playerid, 436.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][14], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][14], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][14], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][14], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][14], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][14], 1);

	WarungBiasaTD[playerid][15] = CreatePlayerTextDraw(playerid, 472.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][15], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][15], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][15], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][15], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][15], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][15], 1);

	WarungBiasaTD[playerid][16] = CreatePlayerTextDraw(playerid, 364.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][16], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][16], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][16], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][16], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][16], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][16], 1);

	WarungBiasaTD[playerid][17] = CreatePlayerTextDraw(playerid, 400.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][17], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][17], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][17], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][17], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][17], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][17], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][17], 1);

	WarungBiasaTD[playerid][18] = CreatePlayerTextDraw(playerid, 436.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][18], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][18], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][18], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][18], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][18], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][18], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][18], 1);

	WarungBiasaTD[playerid][19] = CreatePlayerTextDraw(playerid, 472.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][19], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][19], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][19], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][19], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][19], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][19], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][19], 1);

	WarungBiasaTD[playerid][20] = CreatePlayerTextDraw(playerid, 364.000, 235.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][20], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][20], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][20], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][20], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][20], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][20], 1);

	WarungBiasaTD[playerid][21] = CreatePlayerTextDraw(playerid, 400.000, 235.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][21], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][21], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][21], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][21], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][21], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][21], 1);

	WarungBiasaTD[playerid][22] = CreatePlayerTextDraw(playerid, 436.000, 235.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][22], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][22], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][22], 49);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][22], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][22], 1);
	PlayerTextDrawSetSelectable(playerid, WarungBiasaTD[playerid][22], 1);

	WarungBiasaTD[playerid][23] = CreatePlayerTextDraw(playerid, 358.000, 117.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][23], 18.000, 28.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][23], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][23], 16423468);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][23], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][23], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][23], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][23], 2751);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][23], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][23], 0, 0);

	WarungBiasaTD[playerid][24] = CreatePlayerTextDraw(playerid, 359.000, 119.000, "_");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][24], 16.000, 25.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][24], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][24], 16423517);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][24], 0);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][24], 5);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][24], 0);
	PlayerTextDrawSetPreviewModel(playerid, WarungBiasaTD[playerid][24], 2751);
	PlayerTextDrawSetPreviewRot(playerid, WarungBiasaTD[playerid][24], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, WarungBiasaTD[playerid][24], 0, 0);

	WarungBiasaTD[playerid][25] = CreatePlayerTextDraw(playerid, 365.000, 129.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][25], 4.000, 5.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][25], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][25], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][25], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][25], 1);

	WarungBiasaTD[playerid][26] = CreatePlayerTextDraw(playerid, 364.000, 133.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, WarungBiasaTD[playerid][26], 6.000, 4.000);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][26], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][26], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][26], 255);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][26], 1);

	WarungBiasaTD[playerid][27] = CreatePlayerTextDraw(playerid, 374.000, 129.000, "Player");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][27], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][27], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][27], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][27], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][27], 1);

	WarungBiasaTD[playerid][28] = CreatePlayerTextDraw(playerid, 373.000, 137.000, "Market");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][28], 0.119, 0.698);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][28], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][28], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][28], 1);

	WarungBiasaTD[playerid][29] = CreatePlayerTextDraw(playerid, 373.000, 182.000, "Nasi Uduk");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][29], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][29], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][29], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][29], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][29], 1);

	WarungBiasaTD[playerid][30] = CreatePlayerTextDraw(playerid, 410.000, 182.000, "Mineral Water");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][30], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][30], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][30], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][30], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][30], 1);

	WarungBiasaTD[playerid][31] = CreatePlayerTextDraw(playerid, 446.000, 182.000, "Cigarette");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][31], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][31], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][31], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][31], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][31], 1);

	WarungBiasaTD[playerid][32] = CreatePlayerTextDraw(playerid, 481.000, 182.000, "Lighter");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][32], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][32], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][32], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][32], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][32], 1);

	WarungBiasaTD[playerid][33] = CreatePlayerTextDraw(playerid, 373.000, 226.000, "Flashlight");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][33], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][33], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][33], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][33], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][33], 1);

	WarungBiasaTD[playerid][34] = CreatePlayerTextDraw(playerid, 410.000, 226.000, "Fishing Rod");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][34], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][34], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][34], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][34], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][34], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][34], 1);

	WarungBiasaTD[playerid][35] = CreatePlayerTextDraw(playerid, 445.000, 226.000, "Bait");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][35], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][35], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][35], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][35], 1);

	WarungBiasaTD[playerid][36] = CreatePlayerTextDraw(playerid, 481.000, 226.000, "Mask");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][36], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][36], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][36], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][36], 1);

	WarungBiasaTD[playerid][37] = CreatePlayerTextDraw(playerid, 377.000, 269.000, "Vape");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][37], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][37], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][37], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][37], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][37], 1);

	WarungBiasaTD[playerid][38] = CreatePlayerTextDraw(playerid, 413.000, 269.000, "Spray Can");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][38], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][38], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][38], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][38], 1);

	WarungBiasaTD[playerid][39] = CreatePlayerTextDraw(playerid, 449.000, 269.000, "Helm");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][39], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][39], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][39], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][39], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][39], 1);

	WarungBiasaTD[playerid][40] = CreatePlayerTextDraw(playerid, 389.000, 149.000, "$250");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][40], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][40], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][40], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][40], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][40], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][40], 1);

	WarungBiasaTD[playerid][41] = CreatePlayerTextDraw(playerid, 425.000, 149.000, "$200");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][41], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][41], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][41], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][41], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][41], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][41], 1);

	WarungBiasaTD[playerid][42] = CreatePlayerTextDraw(playerid, 460.000, 149.000, "$150");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][42], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][42], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][42], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][42], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][42], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][42], 1);
	//yesir
	WarungBiasaTD[playerid][43] = CreatePlayerTextDraw(playerid, 496.000, 149.000, "$150");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][43], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][43], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][43], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][43], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][43], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][43], 1);

	WarungBiasaTD[playerid][44] = CreatePlayerTextDraw(playerid, 389.000, 192.000, "$1000");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][44], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][44], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][44], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][44], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][44], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][44], 1);

	WarungBiasaTD[playerid][45] = CreatePlayerTextDraw(playerid, 425.000, 192.000, "$80");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][45], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][45], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][45], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][45], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][45], 1);

	WarungBiasaTD[playerid][46] = CreatePlayerTextDraw(playerid, 461.000, 192.000, "$18");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][46], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][46], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][46], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][46], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][46], 1);

	WarungBiasaTD[playerid][47] = CreatePlayerTextDraw(playerid, 497.000, 192.000, "$650");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][47], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][47], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][47], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][47], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][47], 1);

	WarungBiasaTD[playerid][48] = CreatePlayerTextDraw(playerid, 388.000, 237.000, "$500");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][48], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][48], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][48], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][48], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][48], 1);

	WarungBiasaTD[playerid][49] = CreatePlayerTextDraw(playerid, 424.000, 236.000, "$1000");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][49], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][49], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][49], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][49], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][49], 1);

	WarungBiasaTD[playerid][50] = CreatePlayerTextDraw(playerid, 461.000, 236.000, "$150");
	PlayerTextDrawLetterSize(playerid, WarungBiasaTD[playerid][50], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, WarungBiasaTD[playerid][50], 1);
	PlayerTextDrawColor(playerid, WarungBiasaTD[playerid][50], 16423679);
	PlayerTextDrawSetShadow(playerid, WarungBiasaTD[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, WarungBiasaTD[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, WarungBiasaTD[playerid][50], 150);
	PlayerTextDrawFont(playerid, WarungBiasaTD[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, WarungBiasaTD[playerid][50], 1);
}

CreateElektronikTextdraw(playerid)
{
	ElektronikTD[playerid][0] = CreatePlayerTextDraw(playerid, 270.000, 500.000, "New textdraw");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][0], 0.300, 1.500);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][0], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][0], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][0], 1);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][0], 1);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][0], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][0], 1);

	ElektronikTD[playerid][1] = CreatePlayerTextDraw(playerid, 367.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][1], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][1], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][1], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][1], 0);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][1], 5);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][1], 0);
	PlayerTextDrawSetPreviewModel(playerid, ElektronikTD[playerid][1], 18870);
	PlayerTextDrawSetPreviewRot(playerid, ElektronikTD[playerid][1], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, ElektronikTD[playerid][1], 0, 0);

	ElektronikTD[playerid][2] = CreatePlayerTextDraw(playerid, 403.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][2], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][2], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][2], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][2], 0);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][2], 5);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][2], 0);
	PlayerTextDrawSetPreviewModel(playerid, ElektronikTD[playerid][2], 2103);
	PlayerTextDrawSetPreviewRot(playerid, ElektronikTD[playerid][2], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, ElektronikTD[playerid][2], 0, 0);

	ElektronikTD[playerid][3] = CreatePlayerTextDraw(playerid, 440.000, 151.000, "_");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][3], 28.000, 34.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][3], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][3], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][3], 0);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][3], 5);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][3], 0);
	PlayerTextDrawSetPreviewModel(playerid, ElektronikTD[playerid][3], 19942);
	PlayerTextDrawSetPreviewRot(playerid, ElektronikTD[playerid][3], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, ElektronikTD[playerid][3], 0, 0);

	ElektronikTD[playerid][4] = CreatePlayerTextDraw(playerid, 465.000, 126.000, "_");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][4], 52.000, 53.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][4], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][4], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][4], 0);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][4], 5);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][4], 0);
	PlayerTextDrawSetPreviewModel(playerid, ElektronikTD[playerid][4], 19424);
	PlayerTextDrawSetPreviewRot(playerid, ElektronikTD[playerid][4], 80.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, ElektronikTD[playerid][4], 0, 0);

	ElektronikTD[playerid][5] = CreatePlayerTextDraw(playerid, 364.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][5], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][5], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][5], 49);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][5], 255);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][5], 1);
	PlayerTextDrawSetSelectable(playerid, ElektronikTD[playerid][5], 1);

	ElektronikTD[playerid][6] = CreatePlayerTextDraw(playerid, 400.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][6], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][6], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][6], 49);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][6], 255);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][6], 1);
	PlayerTextDrawSetSelectable(playerid, ElektronikTD[playerid][6], 1);

	ElektronikTD[playerid][7] = CreatePlayerTextDraw(playerid, 436.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][7], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][7], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][7], 49);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][7], 255);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][7], 1);
	PlayerTextDrawSetSelectable(playerid, ElektronikTD[playerid][7], 1);

	ElektronikTD[playerid][8] = CreatePlayerTextDraw(playerid, 472.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][8], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][8], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][8], 49);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][8], 255);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][8], 1);
	PlayerTextDrawSetSelectable(playerid, ElektronikTD[playerid][8], 1);

	ElektronikTD[playerid][9] = CreatePlayerTextDraw(playerid, 358.000, 117.000, "_");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][9], 18.000, 28.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][9], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][9], 16423468);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][9], 0);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][9], 5);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][9], 0);
	PlayerTextDrawSetPreviewModel(playerid, ElektronikTD[playerid][9], 2751);
	PlayerTextDrawSetPreviewRot(playerid, ElektronikTD[playerid][9], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, ElektronikTD[playerid][9], 0, 0);

	ElektronikTD[playerid][10] = CreatePlayerTextDraw(playerid, 359.000, 119.000, "_");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][10], 16.000, 25.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][10], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][10], 16423517);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][10], 0);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][10], 5);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][10], 0);
	PlayerTextDrawSetPreviewModel(playerid, ElektronikTD[playerid][10], 2751);
	PlayerTextDrawSetPreviewRot(playerid, ElektronikTD[playerid][10], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, ElektronikTD[playerid][10], 0, 0);

	ElektronikTD[playerid][11] = CreatePlayerTextDraw(playerid, 365.000, 129.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][11], 4.000, 5.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][11], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][11], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][11], 255);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][11], 1);

	ElektronikTD[playerid][12] = CreatePlayerTextDraw(playerid, 364.000, 133.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, ElektronikTD[playerid][12], 6.000, 4.000);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][12], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][12], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][12], 255);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][12], 1);

	ElektronikTD[playerid][13] = CreatePlayerTextDraw(playerid, 374.000, 129.000, "Player");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][13], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][13], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][13], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][13], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][13], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][13], 1);

	ElektronikTD[playerid][14] = CreatePlayerTextDraw(playerid, 373.000, 137.000, "Electronics");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][14], 0.119, 0.698);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][14], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][14], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][14], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][14], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][14], 1);

	ElektronikTD[playerid][15] = CreatePlayerTextDraw(playerid, 373.000, 182.000, "Smartphone");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][15], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][15], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][15], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][15], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][15], 1);

	ElektronikTD[playerid][16] = CreatePlayerTextDraw(playerid, 410.000, 182.000, "Boombox");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][16], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][16], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][16], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][16], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][16], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][16], 1);

	ElektronikTD[playerid][17] = CreatePlayerTextDraw(playerid, 446.000, 182.000, "Radio");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][17], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][17], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][17], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][17], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][17], 1);

	ElektronikTD[playerid][18] = CreatePlayerTextDraw(playerid, 482.000, 182.000, "Earphone");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][18], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][18], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][18], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][18], 1);
	//yessir
	ElektronikTD[playerid][19] = CreatePlayerTextDraw(playerid, 389.000, 149.000, "$1800");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][19], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][19], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][19], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][19], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][19], 1);

	ElektronikTD[playerid][20] = CreatePlayerTextDraw(playerid, 425.000, 149.000, "$500");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][20], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][20], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][20], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][20], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][20], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][20], 1);

	ElektronikTD[playerid][21] = CreatePlayerTextDraw(playerid, 460.000, 149.000, "$950");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][21], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][21], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][21], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][21], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][21], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][21], 1);

	ElektronikTD[playerid][22] = CreatePlayerTextDraw(playerid, 497.000, 149.000, "$300");
	PlayerTextDrawLetterSize(playerid, ElektronikTD[playerid][22], 0.090, 0.699);
	PlayerTextDrawAlignment(playerid, ElektronikTD[playerid][22], 1);
	PlayerTextDrawColor(playerid, ElektronikTD[playerid][22], 16423679);
	PlayerTextDrawSetShadow(playerid, ElektronikTD[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, ElektronikTD[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, ElektronikTD[playerid][22], 150);
	PlayerTextDrawFont(playerid, ElektronikTD[playerid][22], 1);
	PlayerTextDrawSetProportional(playerid, ElektronikTD[playerid][22], 1);
}

hook OnPlayerConnect(playerid)
{
    CreateElektronikTextdraw(playerid);
	CreateTokoMartTextdraw(playerid);
    return 1;
}
