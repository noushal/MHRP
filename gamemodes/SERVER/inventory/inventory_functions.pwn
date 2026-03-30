#include <YSI\y_hooks>
#define MAX_INVENTORY   20

new pUseItemTimer[MAX_PLAYERS] = {-1, ...};
new ListedInventory[MAX_PLAYERS][MAX_INVENTORY];

enum inventoryData
{
	invID,
	invExists,
	invItem[128 char],
	invModel,
	invQuantity
};
new InventoryData[MAX_PLAYERS][MAX_INVENTORY][inventoryData];

enum e_InventoryItems
{
    e_InventoryItem[128],
    e_InventoryModel
};

// Item Name and Model
new const g_aInventoryItems[][e_InventoryItems] =
{
    {"Fried Rice", 2355},
    {"Coffee", 19835},
	{"Dirty Stone", 3930},
	{"Coconut Rice", 19567},
    {"Cannabis", 19473},
	{"Clean Stone", 2936},
	{"Mineral Water", 19570},
	{"Iron", 19809},
	{"Copper", 11748},
	{"Diamond", 19941},
    {"Gold", 19941},
	{"Smartphone", 18870},
    {"Earphone", 19424},
    {"Radio", 19942},
	{"Wood", 19793},
	{"Wood Piece", 1463},
	{"Packaged Wood", 2912},
	{"Marijuana", 1575},
	{"Thread", 1902},
	{"Cloth", 11747},
	{"Clothing", 2399},
	{"Bandage", 11736},
    {"Medkit", 11738},
    {"Alprazolam", 1241},
	{"Cut Chicken", 2804},
	{"Live Chicken", 16776},
	{"Packaged Chicken", 2768},
    {"Food Waste", 2840},
    {"Vest", 19515},
    {"Bottle", 19570},
    {"Petrol", 19621},
    {"Pure Oil", 3632},
    {"GAS", 1650},
    {"Fish", 19630},
    {"Cigarette", 19896},
    {"Fishing Rod", 18632},
    {"Bait", 1603},
    {"Shark", 1608},
    {"Turtle", 1609},
    {"Freshwater Fish", 1599},
   	{"Vape", 19823},
    {"Jerry Can", 1650},
    {"Tools Kit", 19918},
    {"Repair Kit", 19921},
    {"Money RED", 1212},
    {"Crowbar", 18634},
    {"T-Wrench", 334},
    {"Pecel Rice", 2218},
    {"Iced Tea", 1546},
    {"Spicy Porridge", 19568},
    {"Apple Juice", 19564},
    {"Boombox", 2103},
    {"Kebab", 2769},
    {"Choco Drink", 1667},
    {"Meatball", 19567},
    {"Orange Tea", 19563},
    {"Raw Milk", 19570},
    {"Processed Milk", 19570},
    {"Fresh Milk", 19569},
    {"Chili", 2253},
    {"Rice", 804},
    {"Sugarcane", 806},
    {"SaltCrystal", 1611},
    {"Sugar", 1575},
    {"Rice", 2060},
    {"Chili Sauce", 11722},
    {"Salt", 1279},
    {"Meat", 2806},
    {"Horn", 6865},
    {"Leather", 19560},
    {"Feather", 19517},
    {"Boxmats", 2912},
    {"Steel", 19772},
    {"Material", 19843},
    {"Glass", 1649},
    {"Rubber", 1316},
    {"Plastic", 1264},
    {"Aluminium", 2937},
    {"Backpack", 3026},
    {"Mask", 19036},
    {"Metal Plate", 3117},
    {"Lighter", 19998},
    {"Chili Seed", 2663},
    {"Rice Seed", 2663},
    {"Sugarcane Seed", 2663},
    {"Firecracker", 3790},
    {"KTA", 1581},
    {"Round Tofu", 19574},
    {"Spray Can", 365},
    {"Chip", 1915},
    {"Uranium ACD", 3046},
    {"Uranium", 2958},
    {"Flashlight", 18641},
    // Beekeeping Items
    {"Bee House", 2912},
    {"LS Honey", 2958},
    {"LV Honey", 2958},
    {"SF Honey", 2958},
    {"Bee Wax", 1279},
    {"Bee Medicine", 11738},
    {"Queen Bee", 1603},
    {"Worker Bee", 1603}
};

/*Function*/
/*FormatInventoryDigit(amount, const delimiter[2]=",")
{
    #define MAX_Digit_String 16
    new txt[MAX_Digit_String];
    format(txt, MAX_Digit_String, "%d", amount);
    new l = strlen(txt);

    if(l == 1) strins(txt, "0,00", l-1);
    else if(l == 2) strins(txt, "0,0", l-2);
    else if(l == 3) strins(txt, "0,", l-3);
    else if(l > 3) strins(txt,delimiter,l-3);
    return txt;
}

GetItemWeight(const item[])
{
    for (new i; i < sizeof(g_aInventoryItems); i ++) {
        if (strcmp(item, g_aInventoryItems[i][e_InventoryItem], true) == 0)
        {
            return g_aInventoryItems[i][e_InventoryWeight];
        }
    }

    //jika Item Name No ditemukan, kembalikan nilai 0
    return 0;
}*/

FUNC::Inventory_Clear(playerid)
{
    for(new i = 0; i < MAX_INVENTORY; i++)
    {
        InventoryData[playerid][i][invExists] = false;
        InventoryData[playerid][i][invModel] = 0;
        InventoryData[playerid][i][invQuantity] = 0;
        AccountData[playerid][pBeratItem] = 0;
    }
    return mysql_tquery(g_SQL, sprintf("DELETE FROM `inventory` WHERE `ID` = '%d'", AccountData[playerid][pID]));
}

FUNC::Inventory_GetItemID(playerid, item[])
{
	forex(i, MAX_INVENTORY)
	{
	    if (!InventoryData[playerid][i][invExists])
	        continue;
		if (!strcmp(InventoryData[playerid][i][invItem], item)) return i;
	}
	return -1;
}

FUNC::Inventory_GetFreeID(playerid)
{
	if (Inventory_Items(playerid) >= MAX_INVENTORY)
		return -1;
	forex(i, MAX_INVENTORY)
	{
	    if (!InventoryData[playerid][i][invExists])
	        return i;
	}
	return -1;
}

FUNC::Inventory_Items(playerid)
{
    new count;
    for(new i = 0; i < MAX_INVENTORY; i++) if (InventoryData[playerid][i][invExists]) {
        count++;
    }
    return count;
}

FUNC::Inventory_Count(playerid, item[])
{
    new itemid = Inventory_GetItemID(playerid, item);
    if (itemid != -1)
        return InventoryData[playerid][itemid][invQuantity];
    return 0;
}

FUNC::PlayerHasItem(playerid, item[])
{
    return (Inventory_GetItemID(playerid, item) != -1);
}

FUNC::Inventory_Set(playerid, item[], model, amount)
{
    new itemid = Inventory_GetItemID(playerid, item);
    if (itemid == -1 && amount > 0)
        Inventory_Add(playerid, item, model, amount);
    else if (amount > 0 && itemid != -1)
        Inventory_SetQuantity(playerid, item, amount);
    else if (amount < 1 && itemid != -1)
        Inventory_Remove(playerid, item, Inventory_Count(playerid, item));
    return 1;
}

FUNC::Inventory_SetQuantity(playerid, item[], quantity)
{
    new
        itemid = Inventory_GetItemID(playerid, item);
    if (itemid != -1)
    {
        mysql_tquery(g_SQL, sprintf("UPDATE `inventory` SET `invQuantity` = %d WHERE `ID` = '%d' AND `invID` = '%d'", quantity, AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
        InventoryData[playerid][itemid][invQuantity] = quantity;
    }
    return 1;
}

stock Inventory_Remove(playerid, item[], quantity = 1)
{
	new
		itemid = Inventory_GetItemID(playerid, item);

	if (itemid != -1)
	{
	    if (InventoryData[playerid][itemid][invQuantity] > 0)
	    {
            if(!strcmp(item, "Fried Rice"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Coffee"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Dirty Stone"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.030;
            }
            else if(!strcmp(item, "Uduk Rice"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Cannabis"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Clean Stone"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.030;
            }
            else if(!strcmp(item, "Mineral Water"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Iron"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Copper"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Diamond"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.25;
            }
            else if(!strcmp(item, "Gold"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.10;
            }
            else if(!strcmp(item, "Smartphone"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.25;
            }
            else if(!strcmp(item, "Radio"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.15;
            }
            else if(!strcmp(item, "Wood"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.06;
            }
            else if(!strcmp(item, "Wood Piece"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
            else if(!strcmp(item, "Packaged Wood"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.08;
            }
            else if(!strcmp(item, "Marijuana"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Thread"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Fabric"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.04;
            }
            else if(!strcmp(item, "Clothes"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.04;
            }
            else if(!strcmp(item, "Bandage"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Medkit"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
            else if(!strcmp(item, "Alprazolam"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Live Chicken"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.15;
            }
            else if(!strcmp(item, "Cut Chicken"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.10;
            }
            else if(!strcmp(item, "Packaged Chicken"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
            else if(!strcmp(item, "Food Waste"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.005;
            }
            else if(!strcmp(item, "Vest"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.90;
            }
            else if(!strcmp(item, "Bottle"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Petrol"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.50;
            }
            else if(!strcmp(item, "Pure Oil"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.50;
            }
            else if(!strcmp(item, "GAS"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.60;
            }
            else if(!strcmp(item, "Fish"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Cigarette"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Vape"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Fishing Rod"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.08;
            }
            else if(!strcmp(item, "Bait"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Shark"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.90;
            }
            else if(!strcmp(item, "Turtle"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.80;
            }
            else if(!strcmp(item, "Freshwater Fish"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.03;
            }
            else if(!strcmp(item, "Jerry Can"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.25;
            }
            else if(!strcmp(item, "Tools Kit"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.30;
            }
            else if(!strcmp(item, "Repair Kit"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.35;
            }
            else if(!strcmp(item, "Crowbar"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
            else if(!strcmp(item, "T-Wrench"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
            else if(!strcmp(item, "Pecel Rice"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Spicy Porridge"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Iced Tea"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Apple Juice"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Boombox"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.20;
            }
            else if(!strcmp(item, "Kebab"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Meatball"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Choco Drink"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Orange Tea"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Raw Milk"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Processed Milk"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Fresh Milk"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Chili"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Rice"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "SaltCrystal"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.006;
            }
            else if(!strcmp(item, "Sugarcane"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Rice"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.04;
            }
            else if(!strcmp(item, "Chili Sauce"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Sugar"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Salt"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Meat"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.02;
            }
            else if(!strcmp(item, "Horn"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.03;
            }
            else if(!strcmp(item, "Leather"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Fur"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.01;
            }
            else if(!strcmp(item, "Boxmats"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.04;
            }
            else if(!strcmp(item, "Steel"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
            else if(!strcmp(item, "Material"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.025;
            }
            else if(!strcmp(item, "Glass"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.015;
            }
            else if(!strcmp(item, "Rubber"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.006;
            }
            else if(!strcmp(item, "Plastic"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.005;
            }
            else if(!strcmp(item, "Aluminum"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.010;
            }
            else if(!strcmp(item, "Backpack"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.50;
            }
            else if(!strcmp(item, "Mask"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.005;
            }
            else if(!strcmp(item, "Iron Plate"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.025;
            }
            else if(!strcmp(item, "Lighter"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.010;
            }
            else if(!strcmp(item, "Sugarcane Seed"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.015;
            }
            else if(!strcmp(item, "Rice Seed"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.015;
            }
            else if(!strcmp(item, "Chili Seed"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.015;
            }
            else if(!strcmp(item, "Firecracker"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.010;
            }
            else if(!strcmp(item, "KTA"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.005;
            }
            else if(!strcmp(item, "Round Tofu"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.005;
            }
            else if(!strcmp(item, "Spray Can"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.005;
            }
            else if(!strcmp(item, "Uranium ACD"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.020;
            }
            else if(!strcmp(item, "Uranium"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.010;
            }
            else if(!strcmp(item, "Flashlight"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.006;
            }
            // Beekeeping Items
            else if(!strcmp(item, "Bee House"))
            {
                AccountData[playerid][pBeratItem] -= quantity*5.0;
            }
            else if(!strcmp(item, "LS Honey") || !strcmp(item, "LV Honey") || !strcmp(item, "SF Honey"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.5;
            }
            else if(!strcmp(item, "Bee Wax"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.3;
            }
            else if(!strcmp(item, "Bee Medicine"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.2;
            }
            else if(!strcmp(item, "Queen Bee"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.1;
            }
            else if(!strcmp(item, "Worker Bee"))
            {
                AccountData[playerid][pBeratItem] -= quantity*0.05;
            }
	        InventoryData[playerid][itemid][invQuantity] -= quantity;
		}
		if (quantity == -1 || InventoryData[playerid][itemid][invQuantity] < 1)
		{
		    InventoryData[playerid][itemid][invExists] = false;
		    InventoryData[playerid][itemid][invModel] = 0;
		    InventoryData[playerid][itemid][invQuantity] = 0;
	        mysql_tquery(g_SQL, sprintf("DELETE FROM `inventory` WHERE `ID` = '%d' AND `invID` = '%d'", AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
		}
		else if (quantity != -1 && InventoryData[playerid][itemid][invQuantity] > 0)
		{
            mysql_tquery(g_SQL, sprintf("UPDATE `inventory` SET `invQuantity` = `invQuantity` - %d WHERE `ID` = '%d' AND `invID` = '%d'", quantity, AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
		}
		return 1;
	}
	return 0;
}
stock Inventory_Removes(playerid, item[], quantity = 1)
{
	new
		itemid = Inventory_GetItemID(playerid, item);

	if (itemid != -1)
	{
	    if (InventoryData[playerid][itemid][invQuantity] > 0)
	    {
	        InventoryData[playerid][itemid][invQuantity] -= quantity;
	        mysql_tquery(g_SQL, sprintf("UPDATE `inventory` SET `invQuantity` = `invQuantity` - %d WHERE `ID` = '%d' AND `invID` = '%d'", quantity, AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
		}
		if (quantity == -1 || InventoryData[playerid][itemid][invQuantity] < 1)
		{
		    InventoryData[playerid][itemid][invExists] = false;
		    InventoryData[playerid][itemid][invModel] = 0;
		    InventoryData[playerid][itemid][invQuantity] = 0;
	        mysql_tquery(g_SQL, sprintf("DELETE FROM `inventory` WHERE `ID` = '%d' AND `invID` = '%d'", AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
		}
		else if (quantity != -1 && InventoryData[playerid][itemid][invQuantity] > 0)
		{
		    InventoryData[playerid][itemid][invQuantity] -= quantity;
            mysql_tquery(g_SQL, sprintf("UPDATE `inventory` SET `invQuantity` = `invQuantity` - %d WHERE `ID` = '%d' AND `invID` = '%d'", quantity, AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
		}
		return 1;
	}
	return 0;
}
FUNC::TambahkanBerat(playerid, item[], quantity)
{
    if(AccountData[playerid][pBeratItem] >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!"), Inventory_Close(playerid);

    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.030;
    }
    else if(!strcmp(item, "Uduk Rice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.06;
    }
    else if(!strcmp(item, "Wood Piece"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    else if(!strcmp(item, "Packaged Wood"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Fabric"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.04;
    }
    else if(!strcmp(item, "Clothes"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Live Chicken"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.15;
    }
    else if(!strcmp(item, "Cut Chicken"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.08;
    }
    else if(!strcmp(item, "Fabric"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Clothes"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Meat"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.02;
    }
    else if(!strcmp(item, "Horn"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.03;
    }
    else if(!strcmp(item, "Leather"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Fur"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.005;
    }
    else if(!strcmp(item, "Aluminum"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.005;
    }
    else if(!strcmp(item, "Iron Plate"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.010;
    }
    else if(!strcmp(item, "Sugarcane Seed"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.015;
    }
    else if(!strcmp(item, "Rice Seed"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seed"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.015;
    }
    else if(!strcmp(item, "Firecracker"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.010;
    }
    else if(!strcmp(item, "KTA"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.005;
    }
    else if(!strcmp(item, "Round Tofu"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.005;
    }
    else if(!strcmp(item, "Spray Can"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.006;
    }
    // Beekeeping Items
    else if(!strcmp(item, "Bee House"))
    {
        AccountData[playerid][pBeratItem] += quantity*5.0;
    }
    else if(!strcmp(item, "LS Honey") || !strcmp(item, "LV Honey") || !strcmp(item, "SF Honey"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.5;
    }
    else if(!strcmp(item, "Bee Wax"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.3;
    }
    else if(!strcmp(item, "Bee Medicine"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.2;
    }
    else if(!strcmp(item, "Queen Bee"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.1;
    }
    else if(!strcmp(item, "Worker Bee"))
    {
        AccountData[playerid][pBeratItem] += quantity*0.05;
    }
    return 1;
}

stock Inventory_AddID(playerid, item[], model, quantity = 1, itemid)
{
	new
		string[318];

	InventoryData[playerid][itemid][invExists] = true;
	InventoryData[playerid][itemid][invModel] = model;
	InventoryData[playerid][itemid][invQuantity] = quantity;

	strpack(InventoryData[playerid][itemid][invItem], item, 32 char);

	mysql_format(g_SQL, string, sizeof(string), "INSERT INTO inventory SET ID='%d', invItem='%s', invModel='%d', invQuantity='%d'", AccountData[playerid][pID], item, model, quantity);
	mysql_tquery(g_SQL, string, "OnInventoryAdd", "dd", playerid, itemid);
	return 1;
}

stock Inventory_RemoveID(playerid, item[], itemid)
{
	new
		string[128];

	InventoryData[playerid][itemid][invExists] = false;
	InventoryData[playerid][itemid][invModel] = 19300;
	InventoryData[playerid][itemid][invQuantity] = 0;

	//printf("%s dan %d", item, pData[playerid][pID]);
	format(string, sizeof(string), "DELETE FROM `inventory` WHERE `ID` = '%d' AND `invItem` = '%s'", AccountData[playerid][pID], item);
	mysql_tquery(g_SQL, string);
	return 1;
}

stock Inventory_Add(playerid, item[], model, quantity = 1)
{
	new
		itemid = Inventory_GetItemID(playerid, item);

	if (itemid == -1)
	{
	    itemid = Inventory_GetFreeID(playerid);

	    if (itemid != -1)
	    {
            TambahkanBerat(playerid, item, quantity);
	        InventoryData[playerid][itemid][invExists] = true;
	        InventoryData[playerid][itemid][invModel] = model;
	        InventoryData[playerid][itemid][invQuantity] = quantity;

	        strpack(InventoryData[playerid][itemid][invItem], item, 32 char);

            mysql_tquery(g_SQL, sprintf("INSERT INTO `inventory` (`ID`, `invItem`, `invModel`, `invQuantity`) VALUES('%d', '%s', '%d', '%d')", AccountData[playerid][pID], item, model, quantity),"OnInventoryAdd", "dd", playerid, itemid);
	        return itemid;
		}
		return -1;
	}
	else
	{
        if(GetTotalWeightFloat(playerid) > 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!"), Inventory_Close(playerid);
        
        if(!strcmp(item, "Fried Rice"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Coffee"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Dirty Stone"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.030;
        }
        else if(!strcmp(item, "Uduk Rice"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Cannabis"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Clean Stone"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.030;
        }
        else if(!strcmp(item, "Mineral Water"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Iron"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Copper"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Diamond"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.25;
        }
        else if(!strcmp(item, "Gold"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.10;
        }
        else if(!strcmp(item, "Smartphone"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.25;
        }
        else if(!strcmp(item, "Radio"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.15;
        }
        else if(!strcmp(item, "Wood"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.06;
        }
        else if(!strcmp(item, "Wood Piece"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
        else if(!strcmp(item, "Packaged Wood"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.08;
        }
        else if(!strcmp(item, "Marijuana"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Thread"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Fabric"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.04;
        }
        else if(!strcmp(item, "Clothes"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.04;
        }
        else if(!strcmp(item, "Bandage"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Medkit"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
        else if(!strcmp(item, "Alprazolam"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Live Chicken"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.15;
        }
        else if(!strcmp(item, "Cut Chicken"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.10;
        }
        else if(!strcmp(item, "Packaged Chicken"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
        else if(!strcmp(item, "Food Waste"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.005;
        }
        else if(!strcmp(item, "Vest"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.90;
        }
        else if(!strcmp(item, "Bottle"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Petrol"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.50;
        }
        else if(!strcmp(item, "Pure Oil"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.50;
        }
        else if(!strcmp(item, "GAS"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.60;
        }
        else if(!strcmp(item, "Fish"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Fish"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Cigarette"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Vape"))
        {
            AccountData[playerid][pBeratItem] -= quantity*0.01;
        }
        else if(!strcmp(item, "Fishing Rod"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.08;
        }
        else if(!strcmp(item, "Bait"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Shark"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.90;
        }
        else if(!strcmp(item, "Turtle"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.80;
        }
        else if(!strcmp(item, "Freshwater Fish"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.03;
        }
        else if(!strcmp(item, "Diamond"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.25;
        }
        else if(!strcmp(item, "Tools Kit"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.30;
        }
        else if(!strcmp(item, "Repair Kit"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.35;
        }
        else if(!strcmp(item, "Crowbar"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
        else if(!strcmp(item, "T-Wrench"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
        else if(!strcmp(item, "Pecel Rice"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Spicy Porridge"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Iced Tea"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Apple Juice"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Boombox"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.20;
        }
        else if(!strcmp(item, "Kebab"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Meatball"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Choco Drink"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Orange Tea"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Raw Milk"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Processed Milk"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Fresh Milk"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Chili"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Rice"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "SaltCrystal"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.006;
        }
        else if(!strcmp(item, "Sugarcane"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Rice"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.04;
        }
        else if(!strcmp(item, "Chili Sauce"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Sugar"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Salt"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Meat"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.02;
        }
        else if(!strcmp(item, "Horn"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.03;
        }
        else if(!strcmp(item, "Leather"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Fur"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.01;
        }
        else if(!strcmp(item, "Round Tofu"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.04;
        }
        else if(!strcmp(item, "Spray Can"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
        else if(!strcmp(item, "Chili Sauce"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.025;
        }
        else if(!strcmp(item, "Glass"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.015;
        }
        else if(!strcmp(item, "Rubber"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.006;
        }
        else if(!strcmp(item, "Plastic"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.005;
        }
        else if(!strcmp(item, "Aluminum"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.010;
        }
        else if(!strcmp(item, "Backpack"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.50;
        }
        else if(!strcmp(item, "Mask"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.005;
        }
        else if(!strcmp(item, "Iron Plate"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.025;
        }
        else if(!strcmp(item, "Lighter"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.010;
        }
        else if(!strcmp(item, "Sugarcane Seed"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.015;
        }
        else if(!strcmp(item, "Rice Seed"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.015;
        }
        else if(!strcmp(item, "Chili Seed"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.015;
        }
        else if(!strcmp(item, "Firecracker"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.010;
        }
        else if(!strcmp(item, "KTA"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.005;
        }
        else if(!strcmp(item, "Round Tofu"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.005;
        }
        else if(!strcmp(item, "Spray Can"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.005;
        }
        else if(!strcmp(item, "Uranium ACD"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.020;
        }
        else if(!strcmp(item, "Uranium"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.010;
        }
        else if(!strcmp(item, "Flashlight"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.006;
        }
        // Beekeeping Items
        else if(!strcmp(item, "Bee House"))
        {
            AccountData[playerid][pBeratItem] += quantity*5.0;
        }
        else if(!strcmp(item, "LS Honey") || !strcmp(item, "LV Honey") || !strcmp(item, "SF Honey"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.5;
        }
        else if(!strcmp(item, "Bee Wax"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.3;
        }
        else if(!strcmp(item, "Bee Medicine"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.2;
        }
        else if(!strcmp(item, "Queen Bee"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.1;
        }
        else if(!strcmp(item, "Worker Bee"))
        {
            AccountData[playerid][pBeratItem] += quantity*0.05;
        }
	    InventoryData[playerid][itemid][invQuantity] += quantity;
        mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_BackpackWeight = '%.3f' WHERE pID = '%d'", AccountData[playerid][pBeratItem], AccountData[playerid][pID]));

	    mysql_tquery(g_SQL, sprintf("UPDATE `inventory` SET `invQuantity` = `invQuantity` + %d WHERE `ID` = '%d' AND `invID` = '%d'", quantity, AccountData[playerid][pID], InventoryData[playerid][itemid][invID]));
    }
	return itemid;
}

forward OpenInventory(playerid);
public OpenInventory(playerid)
{
    new
        itemname[24],
        shstr[255],
        count = 0;
    
    strcat(shstr, "Item Name\tamount\tWeight (-)\n");
    for (new i = 0; i < MAX_INVENTORY; i ++) if (InventoryData[playerid][i][invExists])
    {
        strunpack(itemname, InventoryData[playerid][i][invItem]);
        strcat(shstr, sprintf("%s\t%d\t-\n", itemname, InventoryData[playerid][i][invQuantity]));
        ListedInventory[playerid][count ++] = i;
    }
    if(count)
    {
        AccountData[playerid][pStorageSelect] = 0;
        ShowPlayerDialog(playerid, DIALOG_INVENTORY, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Inventory", shstr, "Select", "Cancel");
        return 1;
    }
    ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have any items in your inventory!");
    return 1;
}

ItemCantUse(const item[])
{
    if(!strcmp(item, "Dirty Stone", true)) return 1;
    if(!strcmp(item, "Clean Stone", true)) return 1;
    if(!strcmp(item, "Food Waste", true)) return 1;
    if(!strcmp(item, "Shark", true)) return 1;
    if(!strcmp(item, "Bait", true)) return 1;
    if(!strcmp(item, "Iron", true)) return 1;
    if(!strcmp(item, "Copper", true)) return 1;
    if(!strcmp(item, "Gold", true)) return 1;
    if(!strcmp(item, "Diamond", true)) return 1;
    if(!strcmp(item, "Aluminum", true)) return 1;
    if(!strcmp(item, "Plastic", true)) return 1;
    if(!strcmp(item, "Rubber", true)) return 1;
    if(!strcmp(item, "Wood", true)) return 1;
    if(!strcmp(item, "Wood Piece", true)) return 1;
    if(!strcmp(item, "Packaged Wood", true)) return 1;
    if(!strcmp(item, "Thread", true)) return 1;
    if(!strcmp(item, "Fabric", true)) return 1;
    if(!strcmp(item, "Clothes", true)) return 1;
    if(!strcmp(item, "Bottle", true)) return 1;
    if(!strcmp(item, "Petrol", true)) return 1;
    if(!strcmp(item, "Pure Oil", true)) return 1;
    if(!strcmp(item, "GAS", true)) return 1;
    if(!strcmp(item, "Fish", true)) return 1;
    if(!strcmp(item, "Turtle", true)) return 1;
    if(!strcmp(item, "Freshwater Fish", true)) return 1;
    if(!strcmp(item, "Meat", true)) return 1;
    if(!strcmp(item, "Horn", true)) return 1;
    if(!strcmp(item, "Chip", true)) return 1;
    // Beekeeping items that can't be used directly
    if(!strcmp(item, "LS Honey", true)) return 1;
    if(!strcmp(item, "LV Honey", true)) return 1;
    if(!strcmp(item, "SF Honey", true)) return 1;
    if(!strcmp(item, "Bee Wax", true)) return 1;
    if(!strcmp(item, "Bee Medicine", true)) return 1;
    if(!strcmp(item, "Queen Bee", true)) return 1;
    if(!strcmp(item, "Worker Bee", true)) return 1;
    return 0;
}

forward OnPlayerUseItem(playerid, itemid, itemname[]);
public OnPlayerUseItem(playerid, itemid, itemname[])
{
    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
    if(ItemCantUse(itemname)) return ShowTDN(playerid, NOTIFICATION_ERROR, "This item cannot be used!");
    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait until the progress is complete!");
    if(!strcmp(itemname, "Fried Rice", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 45;
        Inventory_Remove(playerid, "Fried Rice");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Fried Rice", 2355);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 2355, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes fried rice and eats it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Firecracker", true))
    {
        if(!PlayerHasItem(playerid, "Lighter")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a lighter!");
        ApplyAnimationEx(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 0, 0, 0, 0, 1);
        new Float:x, Float:y, Float:z;
        GetPlayerPos(playerid, x, y, z);
        
        if(FireworkTimer[playerid] != -1)
        {
            KillTimer(FireworkTimer[playerid]);
            FireworkTimer[playerid] = -1;
            if(DestroyDynamicObject(FireworkObject[playerid])) FireworkObject[playerid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
        }
        FireworkObject[playerid] = CreateDynamicObject(345, x, y, z - 0.4, 90.0, 0.0, 0.0, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), -1, 100.0, 100.0);
        FireworkTimer[playerid] = SetTimerEx("FireUp", 5000, false, "d", playerid);
        SetPVarFloat(playerid, "FireX", x);
        SetPVarFloat(playerid, "FireY", y);
        SetPVarFloat(playerid, "FireZ", z);

        Inventory_Close(playerid);
        Inventory_Remove(playerid, "Firecracker");
    }
    else if(!strcmp(itemname, "Pecel Rice", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 30;
        Inventory_Remove(playerid, "Pecel Rice");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Pecel Rice", 2218);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 2218, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes pecel rice and eats it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Rice Seed", true))
    {
        new wid = Weed_Nearest(playerid);
        new type = 1;

        if(!IsALadangField(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the field!");        
        if(AccountData[playerid][pJob] != JOB_FARMER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a farmer!");
        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on foot!");
        if(wid != -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Too close to other plants!");        
        if(Weed_Count() >= MAX_WEED) return ShowTDN(playerid, NOTIFICATION_ERROR, "The field has reached the maximum plant limit! (M: 1000)");
        
        Inventory_Remove(playerid, "Rice Seed");
        SetTimerEx("PlantWeed", 3000, false, "dd", playerid, type);
        SendRPMeAboveHead(playerid, "plants Rice seeds", X11_PLUM1);
        ApplyAnimation(playerid, "BOMBER", "BOM_Plant_Loop", 4.1, 1, 0, 0, 1, 0, 1);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Sugarcane Seed", true))
    {
        new wid = Weed_Nearest(playerid);
        new type = 2;

        if(!IsALadangField(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the field!");
        if(AccountData[playerid][pJob] != JOB_FARMER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a farmer!");
        
        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on foot!");
        if(wid != -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Too close to other plants!");
        
        if(Weed_Count() >= MAX_WEED) return ShowTDN(playerid, NOTIFICATION_ERROR, "The field has reached the maximum plant limit! (M: 1000)");
        
        Inventory_Remove(playerid, "Sugarcane Seed");
        SetTimerEx("PlantWeed", 3000, false, "dd", playerid, type);
        SendRPMeAboveHead(playerid, "plants SugarcaneSeeds", X11_PLUM1);
        ApplyAnimation(playerid, "BOMBER", "BOM_Plant_Loop", 4.1, 1, 0, 0, 1, 0, 1);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Chili Seed", true))
    {
        new wid = Weed_Nearest(playerid);
        new type = 3;

        if(!IsALadangField(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the field!");
        if(AccountData[playerid][pJob] != JOB_FARMER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a farmer!");
        
        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on foot!");
        if(wid != -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Too close to other plants!");
        
        if(Weed_Count() >= MAX_WEED) return ShowTDN(playerid, NOTIFICATION_ERROR, "The field has reached the maximum plant limit! (M: 1000)");
        
        Inventory_Remove(playerid, "Chili Seed");
        SetTimerEx("PlantWeed", 3000, false, "dd", playerid, type);
        SendRPMeAboveHead(playerid, "plants chili seeds", X11_PLUM1);
        ApplyAnimation(playerid, "BOMBER", "BOM_Plant_Loop", 4.1, 1, 0, 0, 1, 0, 1);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "KTA", true))
    {
        Inventory_Close(playerid);
        SendRPMeAboveHead(playerid, "Shows Membership Card", X11_PLUM1);
        foreach(new i : Player) if (IsPlayerNearPlayer(playerid, i, 2.5))
        {
            ShowKTA(playerid, i);
        }
    }
    else if(!strcmp(itemname, "Smartphone", true))
    {
        Inventory_Close(playerid);
        ShowingSmartphone(playerid);
    }
    else if(!strcmp(itemname, "Flashlight", true))
    {
        if (IsPlayerInAnyVehicle(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside a vehicle!");
        
        if (AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot use this while an activity is in progress!");
        
        if (AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this while unconscious!");
        
        if (AccountData[playerid][phoneShown]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently using your Smartphone!");
        
        switch (AccountData[playerid][pFlashShown])
        {
            case false:
            {
                AccountData[playerid][pFlashShown] = true;
                ApplyAnimationEx(playerid, "ped", "phone_talk", 1.1, 1, 1, 1, 1, 1, 1);
                SetPlayerAttachedObject(playerid, JOB_SLOT, 18641, 6,  0.080999, 0.042000, -0.034000,  0.000000, 0.000000, 0.000000,  1.000000, 1.000000, 1.000000); // FLashlight Objects
                SendRPMeAboveHead(playerid, "takes a flashlight from the bag", X11_PLUM1);
            }
            case true:
            {
                AccountData[playerid][pFlashShown] = false;
                StopLoopingAnim(playerid);
                RemovePlayerAttachedObject(playerid, JOB_SLOT);
                if (AccountData[playerid][pFlashOn]) {
                    AccountData[playerid][pFlashOn] = false;
                    RemovePlayerAttachedObject(playerid, 5);
                }
                SendRPMeAboveHead(playerid, "puts the flashlight into the bag", X11_PLUM1);
            }
        }
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Radio", true))
    {
        if(!PlayerHasItem(playerid, "Radio")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a radio!");
        if(IsPlayerInWater(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot open the Radio in the water!");

        SendRPMeAboveHead(playerid, "opens their radio.", X11_PLUM1);
        if(!IsPlayerInAnyVehicle(playerid))
        {
            ApplyAnimation(playerid, "ped", "Jetpack_Idle", 4.1, 0, 0, 0, 1, 0, 1);
            SetPlayerAttachedObject(playerid, 9, 19942, 5, 0.043000, 0.022999, -0.006000, -112.000022, -34.900020, -8.500002, 1.000000, 1.000000, 1.000000);
        }
        
        Inventory_Close(playerid);
        RadioTextdrawToggle(playerid, true);
        SelectTextDraw(playerid, 0x00EAFFFF);
        return 1;
    }
    else if(!strcmp(itemname, "Backpack", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
        SendRPMeAboveHead(playerid, "opens the backpack and takes out its contents", X11_PLUM1);
    
        AccountData[playerid][ActivityTime] = 1;
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "OPENING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);

        AccountData[playerid][pOpenBackpackTimer] = SetTimerEx("OpeningBackpack", 1000, true, "i", playerid);
    }
    else if(!strcmp(itemname, "Spicy Porridge", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 20;
        Inventory_Remove(playerid, "Spicy Porridge");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Spicy Porridge", 19568);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19568, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes spicy porridge and eats it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Apple Juice", true))
    {
        if(AccountData[playerid][pThirst] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pThirst] += 20;
        Inventory_Remove(playerid, "Apple Juice");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Apple Juice", 19564);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19564, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes apple juice and drinks it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Fresh Milk", true))
    {
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first");

        if(GetPlayerDrunkLevel(playerid) > 0)
        {
            AccountData[playerid][pThirst] += 15;
            SetPlayerDrunkLevel(playerid, 0);
            Inventory_Remove(playerid, "Fresh Milk");
            Inventory_Add(playerid, "Food Waste", 2840);
            ShowItemBox(playerid, "Removed 1x", "Fresh Milk", 19569);
            ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

            ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
            SetPlayerAttachedObject(playerid, 9, 19569, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
            SendRPMeAboveHead(playerid, "takes fresh milk and drinks it", X11_PLUM1);

            AccountData[playerid][ActivityTime] = 1;
            pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
            ShowProgressBar(playerid);
        }
        else 
        {
            AccountData[playerid][pThirst] += 15;
            Inventory_Remove(playerid, "Fresh Milk");
            Inventory_Add(playerid, "Food Waste", 2840);
            ShowItemBox(playerid, "Removed 1x", "Fresh Milk", 19569);
            ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

            ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
            SetPlayerAttachedObject(playerid, 9, 19569, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
            SendRPMeAboveHead(playerid, "takes fresh milk and drinks it", X11_PLUM1);

            AccountData[playerid][ActivityTime] = 1;
            pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
            ShowProgressBar(playerid);
        }
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Iced Tea", true))
    {
        if(AccountData[playerid][pThirst] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pThirst] += 25;
        Inventory_Remove(playerid, "Iced Tea");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Iced Tea", 1546);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 1546, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes iced tea and drinks it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Uduk Rice", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 15;
        Inventory_Remove(playerid, "Uduk Rice");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Uduk Rice", 19567);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19567, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes uduk rice and eats it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Round Tofu", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 5;
        Inventory_Remove(playerid, "Round Tofu");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Round Tofu", 19574);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19574, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes round tofu and eats it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Apple Juice", true))
    {
        if(AccountData[playerid][pThirst] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pThirst] += 45;
        Inventory_Remove(playerid, "Coffee");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Coffee", 19835);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19835, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes coffee and drinks it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Mineral Water", true))
    {
        if(AccountData[playerid][pThirst] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pThirst] += 25;
        Inventory_Remove(playerid, "Mineral Water");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Mineral Water", 19570);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19570, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes mineral water and drinks it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Choco Drink", true))
    {
        if(AccountData[playerid][pThirst] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pThirst] += 20;
        Inventory_Remove(playerid, "Choco Drink");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Choco Drink", 1667);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 1667, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes Choco Drink and drinks it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Coffee", true))
    {
        if(AccountData[playerid][pThirst] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pThirst] += 20;
        Inventory_Remove(playerid, "Orange Tea");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Orange Tea", 19563);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19563, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes orange tea and drinks it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "DRINKING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Meatball", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 20;
        Inventory_Remove(playerid, "Kebab");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Kebab", 2769);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 2769, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes a Kebab and eats it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Meatball", true))
    {
        if(AccountData[playerid][pHunger] >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");
        if(Inventory_Count(playerid, "Food Waste") >= 15) return ShowTDN(playerid, NOTIFICATION_ERROR, "Throw away your trash first!");

        AccountData[playerid][pHunger] += 20;
        Inventory_Remove(playerid, "Meatball");
        Inventory_Add(playerid, "Food Waste", 2840);
        ShowItemBox(playerid, "Removed 1x", "Meatball", 19567);
        ShowItemBox(playerid, "Received 1x", "Food Waste", 2840);

        ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19567, 6, 0.038, 0.014, 0.031, 0.000, 0.000, 0.000, 1.000, 1.000, 1.000);
        SendRPMeAboveHead(playerid, "takes meatballs and eats them", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EATING");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Bandage", true))
    {
        new Float:health;
        GetPlayerHealth(playerid, health);
        
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
        if(health >= 95.0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't need it right now!");

        ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0, 1);
        Inventory_Close(playerid);
        SendRPMeAboveHead(playerid, "takes a bandage and uses it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("UseBandage", 1000, true, "d", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "USE BANDAGE");
        ShowProgressBar(playerid);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Alprazolam", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
        
        ApplyAnimation(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
        SendRPMeAboveHead(playerid, "takes Alprazolam and uses it", X11_PLUM1);

        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("EatingProgress", 1000, true, "i", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "USING");
        ShowProgressBar(playerid);

        Inventory_Remove(playerid, "Alprazolam");
        ShowItemBox(playerid, "Removed 1x", "Alprazolam", 1241);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Marijuana", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
        
        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("UseMarijuana", 1000, true, "i", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "USING");
        ShowProgressBar(playerid);

        ApplyAnimation(playerid, "SMOKING", "M_smk_drag", 4.1, 1, 0, 0, 0, 0, 1);
        SendRPMeAboveHead(playerid, "takes marijuana and smokes it", X11_PLUM1);
        ShowItemBox(playerid, "Removed 1x", "Marijuana", 1575);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Uranium", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, please wait!");
        
        AccountData[playerid][ActivityTime] = 1;
        pUseItemTimer[playerid] = SetTimerEx("UseUranium", 1000, true, "i", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "USING");
        ShowProgressBar(playerid);

        ApplyAnimation(playerid, "VENDING", "VEND_Drink2_P", 4.1, 1, 0, 0, 0, 0, 1);
        SendRPMeAboveHead(playerid, "takes uranium and uses it", X11_PLUM1);
        ShowItemBox(playerid, "Removed 1x", "Uranium", 2958);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Vest", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, please wait!");
        new Float:AM;
        GetPlayerArmour(playerid, AM);
        if(AM >= 95) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your Vest is still at 95%, you can't use it again!");

        pUseItemTimer[playerid] = SetTimerEx("UseKevlar", 1000, true, "i", playerid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "USING Vest");
        ShowProgressBar(playerid);
        
        AccountData[playerid][ActivityTime] = 1;
        ApplyAnimationEx(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 0, 0, 1);
        SendRPMeAboveHead(playerid, "takes Vest and uses it", X11_PLUM1);
        ShowItemBox(playerid, "Removed 1x", "Vest", 19515);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Vape", true))
	{
		if(AccountData[playerid][pIsSmoking]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently smoking. Please finish it or use /stopsmoke to stop!");
		//if(AccountData[playerid][pEatingStep] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda saat ini sedang makan. Selesaikanlah or Use '/stopeating' None berhenti!");
	//	if(AccountData[playerid][pDrinkingStep] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda saat ini sedang minum. Selesaikanlah or Use '/stopdrinking' None berhenti!");

		if(AccountData[playerid][pVip] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");
		
		SendRPMeAboveHead(playerid, "takes out a vape and sets it up.", X11_PLUM1);

		SetPlayerAttachedObject(playerid, 8, 19823, 6, 0.074999, 0.024000, -0.039999, 0.000000, 0.000000, 0.000000, 0.379000, 0.463000, 0.414000);
		ApplyAnimation(playerid, "SMOKING", "M_smk_tap", 4.1, false, false, false, false, 0, true);

		Inventory_Close(playerid);

		pIsVaping[playerid] = true;
		AccountData[playerid][pIsSmoking] = true;
		ShowTDN(playerid, NOTIFICATION_WARNING, "Press ~r~'Y' ~l~to inhale and ~r~'/stopvape' ~l~to stop.");
	}
    else if(!strcmp(itemname, "Cigarette", true))
    {
        if(!PlayerHasItem(playerid, "Lighter")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a lighter!");
        if(AccountData[playerid][pIsSmoking]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently smoking. Finish it or use '/stopvape' to stop!");

        Inventory_Remove(playerid, "Cigarette");
        ShowItemBox(playerid, "Removed 1x", "Cigarette", 19896);
        ApplyAnimation(playerid, "SMOKING", "M_smk_in", 4.1, 0, 0, 0, 0, 0, 1);
        SendRPMeAboveHead(playerid, "takes a cigarette and lights it with a lighter", X11_PLUM1);
        SendClientMessageEx(playerid, -1, ""WHITE"[i] Use "GREEN"`Y`"WHITE" to smoke and "YELLOW"`/stopsmoke'`"WHITE" to discard the cigarette");
        Inventory_Close(playerid);

        IsPlayerSmoking[playerid] = true;
        CountSmoking[playerid] = 10;
    }   
    else if(!strcmp(itemname, "Jerry Can", true))
    {
        new vehid = GetNearestVehicleToPlayer(playerid, 3.0, false);
        if(vehid == INVALID_VEHICLE_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near any vehicle!");
        
        if(DestroyDynamic3DTextLabel(RefillLabel[playerid]))
            RefillLabel[playerid] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

        RefillLabel[playerid] = CreateDynamic3DTextLabel("Press "GREEN"[Y]"WHITE" to refuel", -1, 0.0, 0.0, 1.1, 5.0, INVALID_PLAYER_ID, vehid, 1);
        AccountData[playerid][pJerigenUse] = true;
        AccountData[playerid][pTempVehID] = vehid;

        Inventory_Remove(playerid, "Jerry Can");
        ShowItemBox(playerid, "Removed 1x", "Jerry Can", 1650);
        SetPlayerAttachedObject(playerid, 9, 1650, 6, 0.127, 0.015, 0.042, 0.000, -96.900, -11.000, 1.000, 1.000, 1.000);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Tools Kit", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");

        new vehid = -1, bool: found = false;
        if((vehid = Vehicle_Nearest(playerid)) != -1)
        {
            if(PlayerVehicle[vehid][pVehExists] && IsValidVehicle(PlayerVehicle[vehid][pVehPhysic]))
            {
                AccountData[playerid][ActivityTime] = 1;
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "REPAIRING VEHICLE");
                ShowProgressBar(playerid);

                ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                Inventory_Close(playerid);
                pUseItemTimer[playerid] = SetTimerEx("UsingToolkit", 1000, true, "dd", playerid, PlayerVehicle[vehid][pVehPhysic]);
                found = true;
            }
        }
        if(!found) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no vehicles nearby!");
    }
    else if(!strcmp(itemname, "Repair Kit", true))
    {
        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
        if(AccountData[playerid][pFaction] != FACTION_MECHANIC) return ShowTDN(playerid, NOTIFICATION_ERROR, "Only Workshop members can use this!");

        new vehid = -1, bool: found = false;
        if((vehid = Vehicle_Nearest(playerid)) != -1)
        {
            if(PlayerVehicle[vehid][pVehExists] && IsValidVehicle(PlayerVehicle[vehid][pVehPhysic]))
            {
                AccountData[playerid][ActivityTime] = 1;
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "REPAIRING VEHICLE");
                ShowProgressBar(playerid);

                ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                Inventory_Close(playerid);
                pUseItemTimer[playerid] = SetTimerEx("UsingRepairKit", 1000, true, "dd", playerid, PlayerVehicle[vehid][pVehPhysic]);
                found = true;
            }
        }
        if(!found) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no vehicles nearby!");
    }
    else if(!strcmp(itemname, "Boombox", true))
    {
        new str[128], Float:BBCoord[4], pNames[MAX_PLAYER_NAME];
        GetPlayerPos(playerid, BBCoord[0], BBCoord[1], BBCoord[2]);
        GetPlayerFacingAngle(playerid, BBCoord[3]);
        SetPVarFloat(playerid, "BBX", BBCoord[0]);
        SetPVarFloat(playerid, "BBY", BBCoord[1]);
        SetPVarFloat(playerid, "BBZ", BBCoord[2]);
        GetPlayerName(playerid, pNames, sizeof(pNames));
        BBCoord[0] += (2 * floatsin(-BBCoord[3], degrees));
        BBCoord[1] += (2 * floatcos(-BBCoord[3], degrees));
        BBCoord[2] -= 1.0;
        if(GetPVarInt(playerid, "PlacedBB")) return SendClientMessageEx(playerid, -1, "{00ff00}[!]{ffffff}: You have already placed a Boombox");
        foreach(new i : Player)
        {
            if(GetPVarType(i, "PlacedBB"))
            {
                if(IsPlayerInRangeOfPoint(playerid, 30.0, GetPVarFloat(i, "BBX"), GetPVarFloat(i, "BBY"), GetPVarFloat(i, "BBZ")))
                {
                    SendClientMessageEx(playerid, COLOR_WHITE, "{00ff00}[!]{ffffff}: Cannot place, there is another boombox here");
                    return 1;
                }
            }
        }
        SendRPMeAboveHead(playerid, "takes out a Boombox", X11_PLUM1);
        SetPVarInt(playerid, "PlacedBB", CreateDynamicObject(2103, BBCoord[0], BBCoord[1], BBCoord[2], 0.0, 0.0, 0.0, .worldid = GetPlayerVirtualWorld(playerid), .interiorid = GetPlayerInterior(playerid)));
        format(str, sizeof(str), "{ffffff}Owner: {ffff00}%s", pNames);
        SetPVarInt(playerid, "BBLabel", _:CreateDynamic3DTextLabel(str, COLOR_YELLOW, BBCoord[0], BBCoord[1], BBCoord[2]+0.6, 5, .worldid = GetPlayerVirtualWorld(playerid), .interiorid = GetPlayerInterior(playerid)));
        SetPVarInt(playerid, "BBArea", CreateDynamicSphere(BBCoord[0], BBCoord[1], BBCoord[2], 30.0, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid)));
        SetPVarInt(playerid, "BBInt", GetPlayerInterior(playerid));
        SetPVarInt(playerid, "BBVW", GetPlayerVirtualWorld(playerid));
        ApplyAnimation(playerid,"BOMBER","BOM_Plant",4.0,0,0,0,0,0);
        ApplyAnimation(playerid,"BOMBER","BOM_Plant",4.0,0,0,0,0,0);
        Inventory_Close(playerid);
    }
    else if(!strcmp(itemname, "Bee House", true))
    {
        OnPlayerUseBeeHouse(playerid);
        Inventory_Close(playerid);
    }
    return true;
}

CMD:asetitem(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new
		item[32],
		amount;
	if (sscanf(params, "ds[32]", amount, item))
	    return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setitem [amount] [item name]");
	for (new i = 0; i < sizeof(g_aInventoryItems); i ++) if (!strcmp(g_aInventoryItems[i][e_InventoryItem], item, true))
	{
        Inventory_Add(playerid, g_aInventoryItems[i][e_InventoryItem], g_aInventoryItems[i][e_InventoryModel], amount);
        return SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" set item %s amount %d for themself", AccountData[playerid][pAdminname], item, amount);
        // return SendClientMessageEx(playerid, X11_GRAY, "[AdmCmd] berhasil mengset item %s seamount %d", item, amount);
	}
	ShowTDN(playerid, NOTIFICATION_WARNING, "Invalid Item Name, Check /itemlist");
    PlayerPlaySound(playerid, 5205, 0, 0, 0);
	return 1;
}

CMD:aremoveinv(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    new otherid, itemname[32];
    if(sscanf(params, "us[32]", otherid, itemname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/aremoveinv [name/playerid] [item name]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!PlayerHasItem(otherid, itemname)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have that item!");
    
    Inventory_Remove(otherid, itemname, Inventory_Count(otherid, itemname));
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" removed item %s from "YELLOW"%s's(%d) inventory", AccountData[playerid][pAdminname], itemname, AccountData[otherid][pName], otherid);
    SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" removed item %s from your inventory", AccountData[playerid][pAdminname], itemname, AccountData[otherid][pName], otherid);
    return 1;
}

CMD:giveitem(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    new otherid, itemname[32], amount;
    if(sscanf(params, "uds[32]", otherid, amount, itemname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/giveitem [name/playerid] [amount] [item name]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    for(new i = 0; i < sizeof(g_aInventoryItems); i++) if (!strcmp(g_aInventoryItems[i][e_InventoryItem], itemname, true))
    {
        Inventory_Add(otherid, g_aInventoryItems[i][e_InventoryItem], g_aInventoryItems[i][e_InventoryModel], amount);
        SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has given you "YELLOW"%s"ARWIN1" amount "YELLOW"%d", AccountData[playerid][pAdminname], itemname, amount);
        return SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" gave "YELLOW"%s(%d)"ARWIN1" %s amount %d", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid, itemname, amount);
    }
	ShowTDN(playerid, NOTIFICATION_WARNING, "Invalid Item Name, Check /itemlist");

    static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /giveitem %s(%d amount) to player %s.", itemname, amount, AccountData[otherid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

alias:giveitemall("gim")
CMD:giveitemall(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

    new itemname[32], amounts, bool: found = false;
    if(sscanf(params, "ds[32]", amounts, itemname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/giveitemall [amounts] [item name]");
    for (new i = 0; i < sizeof(g_aInventoryItems); i++)
    {
        if(!strcmp(g_aInventoryItems[i][e_InventoryItem], itemname, true))
        {
            foreach(new player : Player) if (IsPlayerConnected(player) && SQL_IsCharacterLogged(player))
            {
                Inventory_Add(player, g_aInventoryItems[i][e_InventoryItem], g_aInventoryItems[i][e_InventoryModel], amounts);
                ShowItemBox(player, sprintf("Received %dx", amounts), g_aInventoryItems[i][e_InventoryItem], g_aInventoryItems[i][e_InventoryModel]);
            }
            SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" Gave "YELLOW"%s"ARWIN1" amount "YELLOW"%d"ARWIN1" to all online players", AccountData[playerid][pAdminname], g_aInventoryItems[i][e_InventoryItem], amounts);
            found = true;
        }
    }
    if(!found) ShowTDN(playerid, NOTIFICATION_WARNING, "Item not found, use '/itemlist'");

    static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /giveitemall %s(%d) to all online players.", itemname, amounts);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
    return 1;
}

CMD:setitem(playerid, params[])
{
    new 
        userid,
        item[32],
        amount;
    
    if(AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);
    
    if(sscanf(params,"uds[32]", userid, amount, item))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setitem [playerid/Name] [amount] [Item Name]");

    for(new i = 0; i < sizeof(g_aInventoryItems); i ++) if (!strcmp(g_aInventoryItems[i][e_InventoryItem], item, true))
    {
        Inventory_Set(userid, g_aInventoryItems[i][e_InventoryItem], g_aInventoryItems[i][e_InventoryModel], amount);

        SendClientMessageEx(userid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" gave you %s amount %d", AccountData[playerid][pAdminname], item, amount);
        return SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" gave "YELLOW"%s(%d)"ARWIN1" %s amount %d", AccountData[playerid][pAdminname], AccountData[userid][pName], userid, item, amount);
    }
    ShowTDN(playerid, NOTIFICATION_WARNING, "Invalid item name~n~use ~y~'/itemlist'~w~ to see the list");
   
    static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /setitem %s(%d amount) to player %s.", item, amount, AccountData[userid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:clearitems(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    new otherid;
    if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/clearitems [name/playerid]");
    if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

    Inventory_Clear(otherid);
    SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s "ARWIN1"has deleted the items in your inventory.", GetAdminName(playerid));
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has deleted the inventory items of "YELLOW"%s(%d).", GetAdminName(playerid), GetRPName(otherid), otherid);
    return 1;
}

CMD:itemlist(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

    new
        string[1024];

    if (!strlen(string)) {
        for (new i = 0; i < sizeof(g_aInventoryItems); i ++) {
            format(string, sizeof(string), "%s%s\n", string, g_aInventoryItems[i][e_InventoryItem]);
        }
    }
    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Item Name", string, "Select", "Cancel");
}

forward LoadPlayerInventory(playerid);
public LoadPlayerInventory(playerid)
{
    new rows = cache_num_rows(), itemname[128];
    if(rows)
    {
        for(new i = 0; i < rows; i ++)
        {
            InventoryData[playerid][i][invExists] = true;
            cache_get_value_name_int(i, "invID", InventoryData[playerid][i][invID]);
            cache_get_value_name_int(i, "invModel", InventoryData[playerid][i][invModel]);
            cache_get_value_name_int(i, "invQuantity", InventoryData[playerid][i][invQuantity]);
            cache_get_value_name(i, "invItem", itemname, sizeof(itemname));
            strpack(InventoryData[playerid][i][invItem], itemname, 32 char);
        }
    }
    return 1;
}

FUNC::OnInventoryAdd(playerid, itemid)
{
	InventoryData[playerid][itemid][invID] = cache_insert_id();
	return 1;
}


forward OpeningBackpack(playerid);
public OpeningBackpack(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(AccountData[playerid][pOpenBackpackTimer]);
        AccountData[playerid][pOpenBackpackTimer] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        KillTimer(AccountData[playerid][pOpenBackpackTimer]);
        AccountData[playerid][pOpenBackpackTimer] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 115)
    {
        KillTimer(AccountData[playerid][pOpenBackpackTimer]);
        AccountData[playerid][pOpenBackpackTimer] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(playerid, 1);
            StopLoopingAnim(playerid);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        }

        Inventory_Remove(playerid, "Backpack");
        Inventory_Add(playerid, "Smartphone", 18870, 1);
        Inventory_Add(playerid, "Fried Rice", 2355, 10);
        Inventory_Add(playerid, "Iced Tea", 1546, 10);
        ShowItemBox(playerid, "Received 1x", "Smartphone", 18870);
        ShowItemBox(playerid, "Received 10x", "Fried Rice", 2355);
        ShowItemBox(playerid, "Received 10x", "Iced Tea", 1546);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 23;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime]*103/115;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward UseUranium(playerid);
public UseUranium(playerid)
{
    if(!IsPlayerConnected(playerid))
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		return 0;
	}

	if(AccountData[playerid][pInjured])
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		return 0;
	}

	if(AccountData[playerid][ActivityTime] >= 5)
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(playerid, 1);
            StopLoopingAnim(playerid);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        }

        static Float:health;
        GetPlayerHealth(playerid, health);
        health += 40;
        if(health > 100)
        {
            health = 100.0;
        }

        SetPlayerHealthEx(playerid, health);
        AccountData[playerid][pHunger] += 50;
        AccountData[playerid][pThirst] += 50;
        Inventory_Remove(playerid, "Uranium");
        ShowItemBox(playerid, "Removed 1x", "Uranium", 2958);
	}
	else
	{
		AccountData[playerid][ActivityTime] ++;

		new Float: progressvalue;
		progressvalue = AccountData[playerid][ActivityTime] * 103.0/5;
		PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
		PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
		return 0;
	}
	return 1;
}

forward UseMarijuana(playerid);
public UseMarijuana(playerid)
{
	if(!IsPlayerConnected(playerid))
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		return 0;
	}

	if(AccountData[playerid][pInjured])
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		return 0;
	}

	if(AccountData[playerid][ActivityTime] >= 5)
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(playerid, 1);
            StopLoopingAnim(playerid);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        }

		Inventory_Remove(playerid, "Marijuana");
	}
	else
	{
		AccountData[playerid][ActivityTime] ++;

		new Float: progressvalue;
		progressvalue = AccountData[playerid][ActivityTime] * 103.0/5;
		PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
		PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
		return 0;
	}
	return 1;
}

forward UseBandage(playerid);
public UseBandage(playerid)
{
	if(!IsPlayerConnected(playerid))
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		return 0;
	}

	if(AccountData[playerid][pInjured])
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		return 0;
	}

	if(AccountData[playerid][ActivityTime] >= 8)
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

        if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(playerid, 1);
            StopLoopingAnim(playerid);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        }

		new Float: health;
		GetPlayerHealth(playerid, health);
        health += 20;
        if(health > 100.0)
        {
            health = 100.0;
        }
        SetPlayerHealthEx(playerid, health);

		Inventory_Remove(playerid, "Bandage", 1);
	}
	else
	{
		AccountData[playerid][ActivityTime] ++;

		new Float: progressvalue;
		progressvalue = AccountData[playerid][ActivityTime] * 103.0/8;
		PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
		PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
		return 0;
	}
	return 1;
}

forward EatingProgress(playerid);
public EatingProgress(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }
    if(AccountData[playerid][pInjured])
    {
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
		RemovePlayerAttachedObject(playerid, 9);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do that right now!");
        return 0;
    }
    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(playerid, 1);
            StopLoopingAnim(playerid);
            ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        }
        RemovePlayerAttachedObject(playerid, 9);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward UsingRepairKit(playerid, vehicleid);
public UsingRepairKit(playerid, vehicleid)
{
	if(!IsPlayerConnected(playerid))
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		return 0;
	}

	if(vehicleid == INVALID_VEHICLE_ID)
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, "You are too far from the vehicle!");
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		return 0;
	}

	if(AccountData[playerid][pInjured])
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		return 0;
	}

	if(AccountData[playerid][ActivityTime] >= 10)
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        new index = Vehicle_ReturnID(vehicleid);

        ValidRepairVehicle(vehicleid);
        if(PlayerVehicle[index][pVehEngineUpgrade] == 1)
        {
            SetValidVehicleHealth(vehicleid, 2000);
        }
        else if(PlayerVehicle[index][pVehEngineUpgrade] == 0)
        {
            SetValidVehicleHealth(vehicleid, 1000);
        }

        if(PlayerVehicle[index][pVehBodyUpgrade] == 3)
        {
            PlayerVehicle[index][pVehBodyRepair] = 1000.0;
        }

        Inventory_Remove(playerid, "Repair Kit");
        ShowItemBox(playerid, "Removed 1x", "Repair Kit", 19921);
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

forward UsingToolkit(playerid, vehicleid);
public UsingToolkit(playerid, vehicleid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(vehicleid == INVALID_VEHICLE_ID)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are too far from the vehicle!");
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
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
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 130)
    {
        KillTimer(pUseItemTimer[playerid]);
        pUseItemTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        SetValidVehicleHealth(vehicleid, 1000);
        Inventory_Remove(playerid, "Tools Kit");
        ShowItemBox(playerid, "Removed 1x", "Tools Kit", 19918);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 16.25;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/130;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward UseKevlar(playerid);
public UseKevlar(playerid)
{
	if(!IsPlayerConnected(playerid))
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		return 0;
	}

	if(AccountData[playerid][pInjured])
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		return 0;
	}

	if(AccountData[playerid][ActivityTime] >= 3)
	{
		KillTimer(pUseItemTimer[playerid]);
		pUseItemTimer[playerid] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(playerid, 1);
            StopLoopingAnim(playerid);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        }

		new Float: Armour;
		GetPlayerArmour(playerid, Armour);
        Armour += 99.0;
        if(Armour >= 99.0)
        {
            Armour = 99.0;
        }
        SetPlayerArmourEx(playerid, Armour);
		Inventory_Remove(playerid, "Vest");
        ShowItemBox(playerid, "Removed 1x", "Vest", 19515);
	}
	else
	{
		AccountData[playerid][ActivityTime] ++;

		new Float: progressvalue;
		progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
		PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
		PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
		return 0;
	}
	return 1;
}

hook OnPlayerConnect(playerid)
{
    pUseItemTimer[playerid] = -1;
    AccountData[playerid][pOpenBackpackTimer] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pUseItemTimer[playerid]);
    KillTimer(AccountData[playerid][pOpenBackpackTimer]);
    AccountData[playerid][pOpenBackpackTimer] = -1;
    pUseItemTimer[playerid] = -1;
    return 1;
}
