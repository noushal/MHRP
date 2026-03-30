#include <YSI\y_hooks>

#define MAX_LISTED_ITEMS 9
#define MAX_DROPPED_ITEMS 1000
#define index_dbox 125
#define index_dmodel 143
#define index_dnama 152
#define index_damount 134

new NearestItems[MAX_PLAYERS][MAX_LISTED_ITEMS];
enum droppedItems
{
    droppedID,
	droppedItem[32],
	droppedPlayer[24],
	droppedModel,
	droppedQuantity,
	Float:droppedPos[3],
	droppedInt,
	droppedWorld,
    bool:droppedExists,
	STREAMER_TAG_OBJECT:droppedObject,
	STREAMER_TAG_3D_TEXT_LABEL:droppedText3D
};

new DroppedItems[MAX_DROPPED_ITEMS][droppedItems];

Float: GetItemWeight(itemname[], quantity)
{
	new Float: weight = 0.0; // inisialisasi Weight awal adalah 0.0

	if(!strcmp(itemname, "Fried Rice"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Coffee"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Dirty Stone"))
    {
        weight = quantity*0.030;
    }
    else if(!strcmp(itemname, "Coconut Rice"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Cannabis"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Clean Stone"))
    {
        weight = quantity*0.030;
    }
    else if(!strcmp(itemname, "Mineral Water"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Iron"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Copper"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Diamond"))
    {
        weight = quantity*0.25;
    }
    else if(!strcmp(itemname, "Gold"))
    {
        weight = quantity*0.10;
    }
    else if(!strcmp(itemname, "Smartphone"))
    {
        weight = quantity*0.25;
    }
    else if(!strcmp(itemname, "Radio"))
    {
        weight = quantity*0.15;
    }
    else if(!strcmp(itemname, "Wood"))
    {
        weight = quantity*0.06;
    }
    else if(!strcmp(itemname, "Wood Piece"))
    {
        weight = quantity*0.05;
    }
    else if(!strcmp(itemname, "Packaged Wood"))
    {
        weight = quantity*0.08;
    }
    else if(!strcmp(itemname, "Marijuana"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Thread"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Fabric"))
    {
        weight = quantity*0.04;
    }
    else if(!strcmp(itemname, "Clothes"))
    {
        weight = quantity*0.04;
    }
    else if(!strcmp(itemname, "Bandage"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Medkit"))
    {
        weight = quantity*0.05;
    }
    else if(!strcmp(itemname, "Alprazolam"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Live Chicken"))
    {
        weight = quantity*0.15;
    }
    else if(!strcmp(itemname, "Cut Chicken"))
    {
        weight = quantity*0.10;
    }
    else if(!strcmp(itemname, "Packaged Chicken"))
    {
        weight = quantity*0.05;
    }
    else if(!strcmp(itemname, "Food Waste"))
    {
        weight = quantity*0.005;
    }
    else if(!strcmp(itemname, "Vest"))
    {
        weight = quantity*0.90;
    }
    else if(!strcmp(itemname, "Bottle"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Petrol"))
    {
        weight = quantity*0.50;
    }
    else if(!strcmp(itemname, "Pure Oil"))
    {
        weight = quantity*0.50;
    }
    else if(!strcmp(itemname, "GAS"))
    {
        weight = quantity*0.60;
    }
    else if(!strcmp(itemname, "Fish"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Cigarette"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Fishing Rod"))
    {
        weight = quantity*0.08;
    }
    else if(!strcmp(itemname, "Bait"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Shark"))
    {
        weight = quantity*0.90;
    }
    else if(!strcmp(itemname, "Turtle"))
    {
        weight = quantity*0.80;
    }
    else if(!strcmp(itemname, "Freshwater Fish"))
    {
        weight = quantity*0.03;
    }
    else if(!strcmp(itemname, "Jerry Can"))
    {
        weight = quantity*0.25;
    }
    else if(!strcmp(itemname, "Tools Kit"))
    {
        weight = quantity*0.30;
    }
    else if(!strcmp(itemname, "Repair Kit"))
    {
        weight = quantity*0.35;
    }
    else if(!strcmp(itemname, "Crowbar"))
    {
        weight = quantity*0.05;
    }
    else if(!strcmp(itemname, "T-Wrench"))
    {
        weight = quantity*0.05;
    }
    else if(!strcmp(itemname, "Pecel Rice"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Spicy Porridge"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Iced Tea"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Apple Juice"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Boombox"))
    {
        weight = quantity*0.20;
    }
    else if(!strcmp(itemname, "Kebab"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Meatball"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Choco Drink"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Orange Tea"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Raw Milk"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Processed Milk"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Fresh Milk"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Chili"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Rice"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "SaltCrystal"))
    {
        weight = quantity*0.006;
    }
    else if(!strcmp(itemname, "Sugarcane"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Rice"))
    {
        weight = quantity*0.04;
    }
    else if(!strcmp(itemname, "Chili Sauce"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Sugar"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Salt"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Meat"))
    {
        weight = quantity*0.02;
    }
    else if(!strcmp(itemname, "Horn"))
    {
        weight = quantity*0.03;
    }
    else if(!strcmp(itemname, "Leather"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Fur"))
    {
        weight = quantity*0.01;
    }
    else if(!strcmp(itemname, "Boxmats"))
    {
        weight = quantity*0.04;
    }
    else if(!strcmp(itemname, "Steel"))
    {
        weight = quantity*0.05;
    }
    else if(!strcmp(itemname, "Material"))
    {
        weight = quantity*0.025;
    }
    else if(!strcmp(itemname, "Glass"))
    {
        weight = quantity*0.015;
    }
    else if(!strcmp(itemname, "Rubber"))
    {
        weight = quantity*0.006;
    }
    else if(!strcmp(itemname, "Plastic"))
    {
        weight = quantity*0.005;
    }
    else if(!strcmp(itemname, "Aluminum"))
    {
        weight = quantity*0.010;
    }
    else if(!strcmp(itemname, "Backpack"))
    {
        weight = quantity*0.50;
    }
    else if(!strcmp(itemname, "Mask"))
    {
        weight = quantity*0.005;
    }
    else if(!strcmp(itemname, "Iron Plate"))
    {
        weight = quantity*0.025;
    }
    else if(!strcmp(itemname, "Lighter"))
    {
        weight = quantity*0.010;
    }
    else if(!strcmp(itemname, "Rice Seed"))
    {
        weight = quantity*0.015;
    }
    else if(!strcmp(itemname, "Sugarcane Seed"))
    {
        weight = quantity*0.015;
    }
    else if(!strcmp(itemname, "Chili Seed"))
    {
        weight = quantity*0.015;
    }
    else if(!strcmp(itemname, "Spray Can"))
    {
        weight = quantity*0.005;
    }
    else if(!strcmp(itemname, "Uranium ACD"))
    {
        weight = quantity*0.020;
    }
    else if(!strcmp(itemname, "Uranium"))
    {
        weight = quantity*0.010;
    }
    else if(!strcmp(itemname, "Flashlight"))
    {
        weight = quantity*0.006;
    }
    // Beekeeping Items
    else if(!strcmp(itemname, "Bee House"))
    {
        weight = quantity*5.0;
    }
    else if(!strcmp(itemname, "LS Honey") || !strcmp(itemname, "LV Honey") || !strcmp(itemname, "SF Honey"))
    {
        weight = quantity*0.5;
    }
    else if(!strcmp(itemname, "Bee Wax"))
    {
        weight = quantity*0.3;
    }
    else if(!strcmp(itemname, "Bee Medicine"))
    {
        weight = quantity*0.2;
    }
    else if(!strcmp(itemname, "Queen Bee"))
    {
        weight = quantity*0.1;
    }
    else if(!strcmp(itemname, "Worker Bee"))
    {
        weight = quantity*0.05;
    }

	return weight;
}

stock Item_Delete(itemid)
{
    new
	    query[64];

    if (itemid != -1 && DroppedItems[itemid][droppedModel])
	{
        DroppedItems[itemid][droppedExists] = false;
        DroppedItems[itemid][droppedModel] = 0;
		DroppedItems[itemid][droppedQuantity] = 0;
	    DroppedItems[itemid][droppedPos][0] = 0.0;
	    DroppedItems[itemid][droppedPos][1] = 0.0;
	    DroppedItems[itemid][droppedPos][2] = 0.0;
	    DroppedItems[itemid][droppedInt] = 0;
	    DroppedItems[itemid][droppedWorld] = 0;

	    DestroyDynamicObject(DroppedItems[itemid][droppedObject]);
	    DestroyDynamic3DTextLabel(DroppedItems[itemid][droppedText3D]);

	    mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `dropped` WHERE `ID` = '%d'", DroppedItems[itemid][droppedID]);
	    mysql_tquery(g_SQL, query);
	}
	return 1;
}

stock Item_Nearest(playerid)
{
    for (new i = 0; i != MAX_DROPPED_ITEMS; i ++) if (DroppedItems[i][droppedModel] && IsPlayerInRangeOfPoint(playerid, 1.5, DroppedItems[i][droppedPos][0], DroppedItems[i][droppedPos][1], DroppedItems[i][droppedPos][2]))
	{
	    if (GetPlayerInterior(playerid) == DroppedItems[i][droppedInt] && GetPlayerVirtualWorld(playerid) == DroppedItems[i][droppedWorld])
	        return i;
	}
	return -1;
}

stock PickupItem(playerid, itemid)
{
	if (itemid != -1 && DroppedItems[itemid][droppedModel])
	{
	    new id = Inventory_Add(playerid, DroppedItems[itemid][droppedItem], DroppedItems[itemid][droppedModel], DroppedItems[itemid][droppedQuantity]);
		new str[32];
		new model = DroppedItems[itemid][droppedModel];
		strunpack(str, DroppedItems[itemid][droppedItem]);
		ShowItemBox(playerid, sprintf("Received %dx", DroppedItems[itemid][droppedQuantity]), str, model);

	    if (id == -1)
	        return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

	    Item_Delete(itemid);
        Inventory_Close(playerid);
        //ShowInventory(playerid);
	}
	return 1;
}
forward Dropped_Load();
public Dropped_Load()
{
	new rows = cache_num_rows();
 	if(rows > 0)
  	{
    	forex(i, rows)
		{
		    cache_get_value_name_int(i, "ID", DroppedItems[i][droppedID]);

			cache_get_value_name(i, "itemName", DroppedItems[i][droppedItem]);
			cache_get_value_name(i, "itemPlayer", DroppedItems[i][droppedPlayer]);

			cache_get_value_name_int(i, "itemModel", DroppedItems[i][droppedModel]);
			cache_get_value_name_int(i, "itemQuantity", DroppedItems[i][droppedQuantity]);
			cache_get_value_name_float(i, "itemX", DroppedItems[i][droppedPos][0]);
			cache_get_value_name_float(i, "itemY", DroppedItems[i][droppedPos][1]);
			cache_get_value_name_float(i, "itemZ", DroppedItems[i][droppedPos][2]);
			cache_get_value_name_int(i, "itemInt", DroppedItems[i][droppedInt]);
			cache_get_value_name_int(i, "itemWorld", DroppedItems[i][droppedWorld]);

            new shstr[255];
            format(shstr, sizeof(shstr), ""PINK1"%s | %d | (%.3f kg)", DroppedItems[i][droppedItem], DroppedItems[i][droppedQuantity], GetItemWeight(DroppedItems[i][droppedItem], DroppedItems[i][droppedQuantity]));
			DroppedItems[i][droppedObject] = CreateDynamicObject(DroppedItems[i][droppedModel], DroppedItems[i][droppedPos][0], DroppedItems[i][droppedPos][1], DroppedItems[i][droppedPos][2], 0.0, 0.0, 0.0, DroppedItems[i][droppedWorld], DroppedItems[i][droppedInt]);
			DroppedItems[i][droppedText3D] = CreateDynamic3DTextLabel(shstr, -1, DroppedItems[i][droppedPos][0], DroppedItems[i][droppedPos][1], DroppedItems[i][droppedPos][2]+0.60, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, DroppedItems[i][droppedWorld], DroppedItems[i][droppedInt]);
		}
		printf("[Drop Item] Total number of Dropped Items loaded: %d.", rows);
	}
	return 1;
}

DropItem(item[], player[], model, quantity, Float:x, Float:y, Float:z, interior, world)
{
	new
	    query[300], string[256];

	forex(i, MAX_DROPPED_ITEMS) if (!DroppedItems[i][droppedModel])
	{
	    format(DroppedItems[i][droppedItem], 32, item);
	    format(DroppedItems[i][droppedPlayer], 24, player);


        DroppedItems[i][droppedExists] = true;
		DroppedItems[i][droppedModel] = model;
		DroppedItems[i][droppedQuantity] = quantity;
		DroppedItems[i][droppedPos][0] = x;
		DroppedItems[i][droppedPos][1] = y;
		DroppedItems[i][droppedPos][2] = z;

		DroppedItems[i][droppedInt] = interior;
		DroppedItems[i][droppedWorld] = world;

		DroppedItems[i][droppedObject] = CreateDynamicObject(2663, x, y, z + 0.2, 0.0, 0.0, 0.0, world, interior);

		strunpack(string, DroppedItems[i][droppedItem]);

		new Float:Weight = GetItemWeight(string, quantity);
		DroppedItems[i][droppedText3D] = CreateDynamic3DTextLabel(sprintf(""PINK1"%s | %dx | (%.3f kg)", string, quantity, Weight), -1, x, y, z + 0.60, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, world, interior);

 		format(query, sizeof(query), "INSERT INTO `dropped` (`itemName`, `itemPlayer`, `itemModel`, `itemQuantity`, `itemX`, `itemY`, `itemZ`, `itemInt`, `itemWorld`) VALUES('%s', '%s', '%d', '%d', '%.4f', '%.4f', '%.4f', '%d', '%d')", item, player, model, quantity, x, y, z, interior, world);
		mysql_tquery(g_SQL, query, "OnDroppedItem", "d", i);
		return i;
	}
	return -1;
}

FUNC::OnDroppedItem(itemid)
{
	if (itemid == -1 || !DroppedItems[itemid][droppedModel])
	    return 0;

	DroppedItems[itemid][droppedID] = cache_insert_id();
	return 1;
}

DropPlayerItem(playerid, itemid, quantity = 1)
{
	if (itemid == -1 || !InventoryData[playerid][itemid][invExists])
	    return 0;

    new
		Float:x,
  		Float:y,
    	Float:z,
		Float:angle,
		string[32];

	strunpack(string, InventoryData[playerid][itemid][invItem]);

    if(Inventory_Count(playerid, string) < AccountData[playerid][pAmountInv]) return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You donâ€™t have that many %s!", string));
	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, angle);

	DropItem(string, ReturnName(playerid), InventoryData[playerid][itemid][invModel], quantity, x, y, z - 0.9, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
 	Inventory_Remove(playerid, string, quantity);

	ApplyAnimation(playerid, "CARRY", "putdwn", 4.1, 0, 0, 0, 0, 0, 1);
	Inventory_Close(playerid);
    if(AccountData[playerid][menuShowed])
    {
        ShowPlayerDialog(playerid, -1, DIALOG_STYLE_MSGBOX, "", "", "", "");
    }

	SendRPMeAboveHead(playerid, sprintf("Dropping %s on the ground", string), X11_PLUM1);
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	switch(dialogid)
	{
		case DialogDropItem:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection");
			new 
				itemid = AccountData[playerid][pSelectItem],
				str[32],
				string[256];

			strunpack(string, InventoryData[playerid][itemid][invItem]);

			if(response)
			{
				if(isnull(inputtext))
				return format(str, sizeof str, "Item: %s - amount : %dx\n\nPlease enter the amount you want to drop:", string, InventoryData[playerid][itemid][invQuantity]);
				ShowPlayerDialog(playerid, DialogDropItem, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Drop Item", str, "Drop", "Cancel");

				if(strval(inputtext) < 1 || strval(inputtext) > InventoryData[playerid][itemid][invQuantity])
				return format(str, sizeof str, "ERROR: You donâ€™t have that many items!\n\nItem: %s - amount : %dx\n\nPlease enter the amount you want to drop:", string, InventoryData[playerid][itemid][invQuantity]);
				ShowPlayerDialog(playerid, DialogDropItem, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Drop Item", str, "Drop", "Cancel");

				DropPlayerItem(playerid, itemid, strval(inputtext));
			}
		}
		case DIALOG_ITEM_PICKUP:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");

            new id = NearestItems[playerid][listitem];
            if(id != -1 && DroppedItems[id][droppedModel])
            {
                if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
                if(Inventory_Items(playerid) >= MAX_INVENTORY) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Your inventory is full!");
                
                if(PickupItem(playerid, id))
                {
                    SendRPMeAboveHead(playerid, "picks something up from the ground", X11_PLUM1);
                    ApplyAnimation(playerid, "CARRY", "liftup", 3.1, 0, 0, 0, 0, 0, 1);
                }
                else ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            }
            else ShowTDN(playerid, NOTIFICATION_ERROR, "That item is no longer there!");
		}
	}
	return 0;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_WALK && GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_DUCK)
    {
        new count = 0, id, shstr[320];

        id = Item_Nearest(playerid);
        if(id != -1)
        {
            if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            if(Inventory_Items(playerid) >= MAX_INVENTORY) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Your inventory is full!");
            shstr = "";

            format(shstr, sizeof(shstr), "Item Name\tamount Item\tWeight Item (kg)\n");
            for(new i = 0; i < MAX_DROPPED_ITEMS; i++) if (count < MAX_LISTED_ITEMS && DroppedItems[i][droppedModel] && IsPlayerInRangeOfPoint(playerid, 1.5, DroppedItems[i][droppedPos][0], DroppedItems[i][droppedPos][1], DroppedItems[i][droppedPos][2]) && GetPlayerInterior(playerid) == DroppedItems[i][droppedInt] && GetPlayerVirtualWorld(playerid) == DroppedItems[i][droppedWorld])
            {
                format(shstr, sizeof(shstr), "%s%s\t%d\t%.3f kg\n", shstr, DroppedItems[i][droppedItem], DroppedItems[i][droppedQuantity], GetItemWeight(DroppedItems[i][droppedItem], DroppedItems[i][droppedQuantity]));
                NearestItems[playerid][count++] = i;
            }
            if(count == 1)
            {
                if(PickupItem(playerid, id))
                {
                    SendRPMeAboveHead(playerid, "picks something up from the ground", X11_PLUM1);
                    ApplyAnimation(playerid, "CARRY", "liftup", 3.1, 0, 0, 0, 0, 0, 1);
                }
                else ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            }
            else ShowPlayerDialog(playerid, DIALOG_ITEM_PICKUP, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Pickup Item", shstr, "take", "Cancel");
        }
    }
	return 1;
}

stock OpenDropItemTD(playerid)
{
    if(IsPlayerInAnyVehicle(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot open this menu while in a vehicle!");
    new count = 0, id;
    for(new txd = 119; txd < 161; txd++)
    {
        PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][txd]);
    }
    for(new i = 0; i < 9; i++)
    {
        PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][index_dbox + i]);
        PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][index_dmodel + i]);
        PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][index_dnama + i]);
        PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][index_damount + i]);
    }
    id = Item_Nearest(playerid);
    if(id != -1)
    {
        for(new i = 0; i < MAX_DROPPED_ITEMS; i++) 
        {
            if (count < MAX_LISTED_ITEMS && DroppedItems[i][droppedModel] && IsPlayerInRangeOfPoint(playerid, 1.5, DroppedItems[i][droppedPos][0], DroppedItems[i][droppedPos][1], DroppedItems[i][droppedPos][2]) && GetPlayerInterior(playerid) == DroppedItems[i][droppedInt] && GetPlayerVirtualWorld(playerid) == DroppedItems[i][droppedWorld])
            {
                NearestItems[playerid][count] = i;

                //format(shstr, sizeof(shstr), "%s%s\t%d\t%.3f kg\n", shstr, DroppedItems[i][droppedItem], DroppedItems[i][droppedQuantity], GetItemWeight(DroppedItems[i][droppedItem], DroppedItems[i][droppedQuantity]));
                PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][index_dnama + count], sprintf("%s", DroppedItems[i][droppedItem]));
                PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][index_damount + count], sprintf("%d", DroppedItems[i][droppedQuantity]));
                PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][index_dmodel + count], DroppedItems[i][droppedModel]);

                PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][index_dbox+ count]);
                PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][index_dmodel + count]);
                PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][index_dnama + count]);
                PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][index_damount + count]);

                count++;
            }
        }
    }

    return 1;
}

FUNC::TakeItems(playerid, listitem)
{
    SendClientMessageEx(playerid, -1, "Drop index: %d", listitem);
    if(listitem != -1)
    {
        SendClientMessageEx(playerid, -1, "%s", DroppedItems[listitem][droppedExists] ? "Drop index is filled" : "Empty!");
    }
    if(listitem != -1)
    {
        if(DroppedItems[listitem][droppedExists])
        {
            if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            if(Inventory_Items(playerid) >= MAX_INVENTORY) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Your inventory is full!");
            
            if(PickupItem(playerid, listitem))
            {
                SendRPMeAboveHead(playerid, "Picking something up from the ground", X11_PLUM1);
                ApplyAnimation(playerid, "CARRY", "liftup", 3.1, 0, 0, 0, 0, 0, 1);
            }
            else ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        }
        else
        {
            new itemid = AccountData[playerid][pSelectItem];
            if(itemid != -1)
            {
                new string[64],
                bnk = InventoryData[playerid][itemid][invQuantity], 
                giveAmount = AccountData[playerid][pGiveAmount]; 
                strunpack(string, InventoryData[playerid][itemid][invItem]);     
                if (IsPlayerInAnyVehicle(playerid) || !AccountData[playerid][pSpawned]) 
                {
                    return Error(playerid, "You cannot drop an item right now.");
                }
                if (giveAmount > bnk || giveAmount < 1) 
                {
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "The amount of items you entered does not match your items.");
                }
                DropPlayerItem(playerid, itemid, giveAmount);
                AccountData[playerid][pSelectItem] = -1;
            }
        }
    }
    else
    {
        new itemid = AccountData[playerid][pSelectItem];
        if(itemid != -1)
        {
            new string[64],
            bnk = InventoryData[playerid][itemid][invQuantity], 
            giveAmount = AccountData[playerid][pGiveAmount]; 
            strunpack(string, InventoryData[playerid][itemid][invItem]);     
            if (IsPlayerInAnyVehicle(playerid) || !AccountData[playerid][pSpawned]) 
            {
                return Error(playerid, "You cannot drop an item right now.");
            }
            if (giveAmount > bnk || giveAmount < 1) 
            {
                return ShowTDN(playerid, NOTIFICATION_ERROR, "The amount of items you entered does not match your items.");
            }
            DropPlayerItem(playerid, itemid, giveAmount);
            AccountData[playerid][pSelectItem] = -1;
        }
    }
    return 1;
}
