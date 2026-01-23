#include <YSI\y_hooks>
//Business
#define MAX_DYNAMIC_business 1000

enum bisinfo
{
	bOwner[MAX_PLAYER_NAME],
	bName[128],
	bPrice,
	bType,
	bLocked,
	bMoney,
	bProd,
	bP[12],
	bInt,
	Float:bExtposX,
	Float:bExtposY,
	Float:bExtposZ,
	Float:bExtposA,
	Float:bIntposX,
	Float:bIntposY,
	Float:bIntposZ,
	Float:bIntposA,
	bVisit,
	bRestock,
	Float:bPointX,
	Float:bPointY,
	Float:bPointZ,
	bPName0[128],
	bPName1[128],
	bPName2[128],
	bPName3[128],
	bPName4[128],
	bPName5[128],
	bPName6[128],
	bPName7[128],
	bPName8[128],
	bPName9[128],
	bPName10[128],
	bStream[128],
	bExtInt,
	bExtVw,
	//Not Saved
	STREAMER_TAG_PICKUP:bPickPoint,
	STREAMER_TAG_3D_TEXT_LABEL:bLabelPoint,
	STREAMER_TAG_PICKUP:bPickup,
	STREAMER_TAG_3D_TEXT_LABEL:bLabel,
	BiznisID
};

new businessData[MAX_DYNAMIC_business][bisinfo],
	Iterator: business<MAX_DYNAMIC_business>;

business_Save(id)
{
	new cQuery[2248];
	format(cQuery, sizeof(cQuery), "UPDATE business SET owner='%s', name='%s', price='%d', type='%d', locked='%d', money='%d', prod='%d', bprice0='%d', bprice1='%d', bprice2='%d', bprice3='%d', bprice4='%d', bprice5='%d', bprice6='%d', bprice7='%d', bprice8='%d', bprice9='%d', bprice10='%d', bint='%d', extposx='%f', extposy='%f', extposz='%f', extposa='%f', intposx='%f', intposy='%f', intposz='%f', intposa='%f', pointx='%f', pointy='%f', pointz='%f', visit='%d', restock='%d', bpname0='%s', bpname1='%s', bpname2='%s', bpname3='%s', bpname4='%s', bpname5='%s', bpname6='%s', bpname7='%s', bpname8='%s', bpname9='%s', bpname10='%s', stream='%s', extvw='%d', extint='%d' WHERE ID='%d'",
	businessData[id][bOwner],
	businessData[id][bName],
	businessData[id][bPrice],
	businessData[id][bType],
	businessData[id][bLocked],
	businessData[id][bMoney],
	businessData[id][bProd],
	businessData[id][bP][0],
	businessData[id][bP][1],
	businessData[id][bP][2],
	businessData[id][bP][3],
	businessData[id][bP][4],
	businessData[id][bP][5],
	businessData[id][bP][6],
	businessData[id][bP][7],
	businessData[id][bP][8],
	businessData[id][bP][9],
	businessData[id][bP][10],
	businessData[id][bInt],
	businessData[id][bExtposX],
	businessData[id][bExtposY],
	businessData[id][bExtposZ],
	businessData[id][bExtposA],
	businessData[id][bIntposX],
	businessData[id][bIntposY],
	businessData[id][bIntposZ],
	businessData[id][bIntposA],
	businessData[id][bPointX],
	businessData[id][bPointY],
	businessData[id][bPointZ],
	businessData[id][bVisit],
	businessData[id][bRestock],
	businessData[id][bPName0],
	businessData[id][bPName1],
	businessData[id][bPName2],
	businessData[id][bPName3],
	businessData[id][bPName4],
	businessData[id][bPName5],
	businessData[id][bPName6],
	businessData[id][bPName7],
	businessData[id][bPName8],
	businessData[id][bPName9],
	businessData[id][bPName10],
	businessData[id][bStream],
	businessData[id][bExtVw],
	businessData[id][bExtInt],
	id
	);
	return mysql_tquery(g_SQL, cQuery);
}
	
Player_Ownsbusiness(playerid, id)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(id == -1) return 0;
	if(!strcmp(businessData[id][bOwner], AccountData[playerid][pName], true)) return 1;
	return 0;
}

business_Reset(id)
{
	format(businessData[id][bOwner], MAX_PLAYER_NAME, "-");
	businessData[id][bLocked] = 1;
    businessData[id][bMoney] = 0;
	businessData[id][bProd] = 0;
	businessData[id][bVisit] = 0;
	businessData[id][bRestock] = 0;
	business_Refresh(id);
}

// GetOwnedbusiness(playerid)
// {
// 	new tmpcount;
// 	foreach(new bid : business)
// 	{
// 	    if(!strcmp(businessData[bid][bOwner], AccountData[playerid][pName], true))
// 	    {
//      		tmpcount++;
// 		}
// 	}
// 	return tmpcount;
// }

// ReturnPlayerbusinessID(playerid, hslot)
// {
// 	new tmpcount;
// 	if(hslot < 1 && hslot > 2) return -1;
// 	foreach(new bid : business)
// 	{
// 	    if(!strcmp(AccountData[playerid][pName], businessData[bid][bOwner], true))
// 	    {
//      		tmpcount++;
//        		if(tmpcount == hslot)
//        		{
//         		return bid;
//   			}
// 	    }
// 	}
// 	return -1;
// }

// business_BuyMenu(playerid, bizid)
// {
//     if(bizid <= -1 )
//         return 0;

//     static
//         string[512];

//     switch(businessData[bizid][bType])
//     {
// 		case 1:
//         {
//             format(string, sizeof(string), "%s (Menu +12)  - $%s\n%s (Menu +45)  - $%s\n%s (Menu +60)  - $%s\n%s (Energy Drink) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 2:
//         {
//             format(string, sizeof(string), "%s (Snack) - $%s\n%s (Water) - $%s\n%s (Bandage) - $%s\n%s (Pack of Cigaretes) - $%s\n%s (Toll Card (50)) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
// 				FormatMoney(businessData[bizid][bP][4])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 3:
//         {
//             format(string, sizeof(string), "%s (Clothes) - $%s\n%s (Caps) - $%s\n%s (Bandana) - $%s\n%s (Mask) - $%s\n%s (Helmet) - $%s\n%s (Watch) - $%s\n%s (Glasses) - $%s\n%s (Hair) - $%s\n%s (Misc) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
//                 FormatMoney(businessData[bizid][bP][4]),
// 				businessData[bizid][bPName5],
//                 FormatMoney(businessData[bizid][bP][5]),
// 				businessData[bizid][bPName6],
//                 FormatMoney(businessData[bizid][bP][6])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 4:
//         {
//             format(string, sizeof(string), "%s (Baseball bat) - $%s\n%s (Shovel) - $%s\n%s (Cane) - $%s\n%s (Fish Tool)- $%s\n%s (Mask)- $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
//                 FormatMoney(businessData[bizid][bP][4])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
// 		case 5:
//         {
//             format(string, sizeof(string), "%s (Handphone) - $%s\n%s (GPS) - $%s\n%s (Phone Credit (1000)) - $%s\n%s (Walkie Talkie)- $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//     }
//     return 1;
// }

// business_ProductMenu(playerid, bizid)
// {
//     if(bizid <= -1)
//         return 0;

//     static
//         string[512];

//     switch (businessData[bizid][bType])
//     {
//         case 1:
//         {
//             format(string, sizeof(string), "%s (Menu +12)  - $%s\n%s (Menu +45)  - $%s\n%s (Menu +60)  - $%s\n%s (Energy Drink) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 2:
//         {
//             format(string, sizeof(string), "%s (Snack) - $%s\n%s (Water) - $%s\n%s (Bandage) - $%s\n%s (Pack of Cigaretes) - $%s\n%s (Toll Card (50)) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
// 				FormatMoney(businessData[bizid][bP][4])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 3:
//         {
//             format(string, sizeof(string), "%s (Clothes) - $%s\n%s (Caps) - $%s\n%s (Bandana) - $%s\n%s (Mask) - $%s\n%s (Helmet) - $%s\n%s (Watch) - $%s\n%s (Glasses) - $%s\n%s (Hair) - $%s\n%s (Misc) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
//                 FormatMoney(businessData[bizid][bP][4]),
// 				businessData[bizid][bPName5],
//                 FormatMoney(businessData[bizid][bP][5]),
// 				businessData[bizid][bPName6],
//                 FormatMoney(businessData[bizid][bP][6])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 4:
//         {
//             format(string, sizeof(string), "%s (Baseball bat) - $%s\n%s (Shovel) - $%s\n%s (Cane) - $%s\n%s (Fish Tool)- $%s\n%s (Mask)- $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
//                 FormatMoney(businessData[bizid][bP][4])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
// 		case 5:
//         {
//             format(string, sizeof(string), "%s (Handphone) - $%s\n%s (GPS) - $%s\n%s (Phone Credit (1000)) - $%s\n%s (Walkie Talkie)- $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//     }
//     return 1;
// }

// business_ProductMenuName(playerid, bizid)
// {
//     if(bizid <= -1)
//         return 0;

//     static
//         string[512];

//     switch (businessData[bizid][bType])
//     {
//         case 1:
//         {
//             format(string, sizeof(string), "%s (Menu +12)  - $%s\n%s (Menu +45)  - $%s\n%s (Menu +60)  - $%s\n%s (Energy Drink) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 2:
//         {
//             format(string, sizeof(string), "%s (Snack) - $%s\n%s (Water) - $%s\n%s (Bandage) - $%s\n%s (Pack of Cigaretes) - $%s\n%s (Toll Card (50)) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
// 				FormatMoney(businessData[bizid][bP][4])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 3:
//         {
//             format(string, sizeof(string), "%s (Clothes) - $%s\n%s (Caps) - $%s\n%s (Bandana) - $%s\n%s (Mask) - $%s\n%s (Helmet) - $%s\n%s (Watch) - $%s\n%s (Glasses) - $%s\n%s (Hair) - $%s\n%s (Misc) - $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
//                 FormatMoney(businessData[bizid][bP][4]),
// 				businessData[bizid][bPName5],
//                 FormatMoney(businessData[bizid][bP][5]),
// 				businessData[bizid][bPName6],
//                 FormatMoney(businessData[bizid][bP][6])
//             );
//             ShowPlayerDialog(playerid, business_BUYPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//         case 4:
//         {
//             format(string, sizeof(string), "%s (Baseball bat) - $%s\n%s (Shovel) - $%s\n%s (Cane) - $%s\n%s (Fish Tool)- $%s\n%s (Mask)- $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3]),
// 				businessData[bizid][bPName4],
//                 FormatMoney(businessData[bizid][bP][4])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
// 		case 5:
//         {
//             format(string, sizeof(string), "%s (Handphone) - $%s\n%s (GPS) - $%s\n%s (Phone Credit (1000)) - $%s\n%s (Walkie Talkie)- $%s",
//                 businessData[bizid][bPName0],
// 				FormatMoney(businessData[bizid][bP][0]),
// 				businessData[bizid][bPName1],
//                 FormatMoney(businessData[bizid][bP][1]),
// 				businessData[bizid][bPName2],
//                 FormatMoney(businessData[bizid][bP][2]),
// 				businessData[bizid][bPName3],
//                 FormatMoney(businessData[bizid][bP][3])
//             );
//             ShowPlayerDialog(playerid, business_EDITPROD, DIALOG_STYLE_LIST, businessData[bizid][bName], string, "Buy", "Cancel");
//         }
//     }
//     return 1;
// }

business_ProductNameRefresh(id)
{
    if(id != -1)
    {
		switch(businessData[id][bType])
		{
			case 1:
			{
				if(strcmp(businessData[id][bPName0], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName0], 128, "Fried Chicken(+25)");
				}
				if(strcmp(businessData[id][bPName1], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName1], 128, "Pizza Stack(+45)");
				}
				if(strcmp(businessData[id][bPName2], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName2], 128, "Patty Burger(+60)");
				}
				if(strcmp(businessData[id][bPName3], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName3], 128, "Sprunk(+45)");
				}
			}
			case 2:
			{
				if(strcmp(businessData[id][bPName0], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName0], 128, "Snack");
				}
				if(strcmp(businessData[id][bPName1], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName1], 128, "Sprunk");
				}
				if(strcmp(businessData[id][bPName2], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName2], 128, "Bandage");
				}
				if(strcmp(businessData[id][bPName3], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName3], 128, "Cigarretes");
				}
				if(strcmp(businessData[id][bPName4], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName4], 128, "Toll Card");
				}
			}	
			case 3:
			{
				if(strcmp(businessData[id][bPName0], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName0], 128, "Clothes");
				}
				if(strcmp(businessData[id][bPName1], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName1], 128, "Hats");
				}
				if(strcmp(businessData[id][bPName2], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName2], 128, "Glasses");
				}
				if(strcmp(businessData[id][bPName3], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName3], 128, "Helmet");
				}
				if(strcmp(businessData[id][bPName4], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName4], 128, "Accessory");
				}
				if(strcmp(businessData[id][bPName5], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName5], 128, "Mask (Accessory)");
				}
				if(strcmp(businessData[id][bPName6], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName6], 128, "Hairs");
				}
			}
			case 4:
			{	
				if(strcmp(businessData[id][bPName0], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName0], 128, "Baseball Bat");
				}
				if(strcmp(businessData[id][bPName1], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName1], 128, "Shovel");
				}
				if(strcmp(businessData[id][bPName2], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName2], 128, "Cane");
				}
				if(strcmp(businessData[id][bPName3], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName3], 128, "Fishing Tools");
				}
				if(strcmp(businessData[id][bPName4], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName4], 128, "Mask");
				}
			}
			case 5:
			{	
				if(strcmp(businessData[id][bPName0], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName0], 128, "Handphone");
				}
				if(strcmp(businessData[id][bPName1], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName1], 128, "GPS");
				}
				if(strcmp(businessData[id][bPName2], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName2], 128, "Phone credit");
				}
				if(strcmp(businessData[id][bPName3], "-"))
				{
				}
				else
				{
					format(businessData[id][bPName3], 128, "Walkie talkie");
				}
			}
		}	
        
    }
    return 1;
}

business_Type(bisid)
{
	if(businessData[bisid][bType] == 1) // Fast Food
	{
	    switch(random(2))
		{
			case 0:
			{
				businessData[bisid][bIntposX] = 363.22;
				businessData[bisid][bIntposY] = -74.86;
				businessData[bisid][bIntposZ] = 1001.50;
				businessData[bisid][bIntposA] = 319.72;
				businessData[bisid][bInt] = 10;
				businessData[bisid][bPointX] = 376.8142;
				businessData[bisid][bPointY] = -68.0401;
				businessData[bisid][bPointZ] = 1001.5151;
			}
			case 1: // ,,
			{
				businessData[bisid][bIntposX] = 372.34;
				businessData[bisid][bIntposY] = -133.25;
				businessData[bisid][bIntposZ] = 1001.49;
				businessData[bisid][bIntposA] = 4.80;
				businessData[bisid][bInt] = 5;
				businessData[bisid][bPointX] = 375.4402;
				businessData[bisid][bPointY] = -119.9117;
				businessData[bisid][bPointZ] = 1001.4995;
			} 
		}
	}
	if(businessData[bisid][bType] == 2) //Market
	{
	    switch(random(2))
		{
			case 0: // 1.9983,-29.0117,1003.5494
			{
				businessData[bisid][bIntposX] = 5.73;
				businessData[bisid][bIntposY] = -31.04;
				businessData[bisid][bIntposZ] = 1003.54;
				businessData[bisid][bIntposA] = 355.73;
				businessData[bisid][bInt] = 10;
				businessData[bisid][bPointX] = 1.9983;
				businessData[bisid][bPointY] = -29.0117;
				businessData[bisid][bPointZ] = 1003.5494;
			}
			case 1: //-23.4406,-55.6324,1003.5469
			{
				businessData[bisid][bIntposX] = -26.68;
				businessData[bisid][bIntposY] = -57.92;
				businessData[bisid][bIntposZ] = 1003.54;
				businessData[bisid][bIntposA] = 357.58;
				businessData[bisid][bInt] = 6;
				businessData[bisid][bPointX] = -23.4406;
				businessData[bisid][bPointY] = -55.6324;
				businessData[bisid][bPointZ] = 1003.5469;
			}
		}
	}
	if(businessData[bisid][bType] == 3) //Clothes
	{
	    switch(random(2))
		{
			case 0: // 207.5234,-100.7358,1005.2578
			{
				businessData[bisid][bIntposX] = 207.55;
				businessData[bisid][bIntposY] = -110.67;
				businessData[bisid][bIntposZ] = 1005.13;
				businessData[bisid][bIntposA] = 0.16;
				businessData[bisid][bInt] = 15;
				businessData[bisid][bPointX] = 207.5234;
				businessData[bisid][bPointY] = -100.7358;
				businessData[bisid][bPointZ] = 1005.2578;
			}
			case 1: // 204.3724,-159.6976,1000.5234
			{
				businessData[bisid][bIntposX] = 204.49;
				businessData[bisid][bIntposY] = -168.26;
				businessData[bisid][bIntposZ] = 1000.52;
				businessData[bisid][bIntposA] = 358.74;
				businessData[bisid][bInt] = 14;
				businessData[bisid][bPointX] = 204.3724;
				businessData[bisid][bPointY] = -159.6976;
				businessData[bisid][bPointZ] = 1000.5234;
			}
		}
	}
	if(businessData[bisid][bType] == 4) // Sportshop
	{ //203.7197,-50.0292,1001.8047,5.1475
		businessData[bisid][bIntposX] = 203.7197;
		businessData[bisid][bIntposY] = -50.0292;
		businessData[bisid][bIntposZ] = 1001.8047;
		businessData[bisid][bIntposA] = 5.1475;
		businessData[bisid][bInt] = 1;
		businessData[bisid][bPointX] = 203.8431;
		businessData[bisid][bPointY] = -43.2778;
		businessData[bisid][bPointZ] = 1001.8047;
	}
	if(businessData[bisid][bType] == 5) // Electronic
	{ //-2240.468505,137.060440,1035.414062	
		businessData[bisid][bIntposX] = -2240.3938;
		businessData[bisid][bIntposY] = 137.3993;
		businessData[bisid][bIntposZ] = 1035.4141;
		businessData[bisid][bIntposA] = 270.2590;
		businessData[bisid][bInt] = 6;
		businessData[bisid][bPointX] = -2235.4143;
		businessData[bisid][bPointY] = 130.1577;
		businessData[bisid][bPointZ] = 1035.4141;
	}
}

business_Refresh(id)
{
    if(id != -1)
    {
        if(DestroyDynamic3DTextLabel(businessData[id][bLabel]))
            businessData[id][bLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

        if(DestroyDynamicPickup(businessData[id][bPickup]))
            businessData[id][bPickup] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
			
		if(DestroyDynamic3DTextLabel(businessData[id][bLabelPoint]))
            businessData[id][bLabelPoint] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

        if(DestroyDynamicPickup(businessData[id][bPickPoint]))
            businessData[id][bPickPoint] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
	
        static
        string[255], tstr[128];
		
		new type[128];
		if(businessData[id][bType] == 1)
		{
			type= "Fast Food";
		}
		else if(businessData[id][bType] == 2)
		{
			type= "Market";
		}
		else if(businessData[id][bType] == 3)
		{
			type= "Clothes";
		}
		else if(businessData[id][bType] == 4)
		{
			type= "Sports Shop";
		}
		else if(businessData[id][bType] == 5)
		{
			type= "Electronics Store";
		}
		else
		{
			type= "Unknown";
		}
        if(strcmp(businessData[id][bOwner], "-"))
		{
			format(string, sizeof(string), ""LIGHTGREY"[%s]\n"YELLOW"%s\n"WHITE"%s\nMarket\nEntry Fee $50\n%s", type, businessData[id][bName], businessData[id][bOwner], businessData[id][bLocked] == 1 ? ""RED"Closed" : ""GREEN"Open");
			businessData[id][bPickup] = CreateDynamicPickup(19133, 23, businessData[id][bExtposX], businessData[id][bExtposY], businessData[id][bExtposZ]+0.2, 0, 0, _, 8.0);
        }
        else
        {
			format(string, sizeof(string), ""LIGHTGREY"[%s]\n"YELLOW"This business is still sealed\n"WHITE"Unknown\nMarket\nEntry Fee $0\n%s", type, businessData[id][bLocked] == 1 ? ""RED"Closed" : ""GREEN"Open");
            businessData[id][bPickup] = CreateDynamicPickup(19133, 23, businessData[id][bExtposX], businessData[id][bExtposY], businessData[id][bExtposZ]+0.2, 0, 0, _, 8.0);
        }
		businessData[id][bPickPoint] = CreateDynamicPickup(1274, 23, businessData[id][bPointX], businessData[id][bPointY], businessData[id][bPointZ]+0.2, id, businessData[id][bInt], _, 4);
		
		format(tstr, 128, "{00FFFF}[id:%d]\n"RED_E"business Point\n"LG_E"use '/buy' here", id);
		businessData[id][bLabelPoint] = CreateDynamic3DTextLabel(tstr, COLOR_YELLOW, businessData[id][bPointX], businessData[id][bPointY], businessData[id][bPointZ]+0.5, 3.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, id, businessData[id][bInt]);
        businessData[id][bLabel] = CreateDynamic3DTextLabel(string, COLOR_GREEN, businessData[id][bExtposX], businessData[id][bExtposY], businessData[id][bExtposZ]+0.5, 2.5, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0);
	}
    return 1;
}

function Loadbusiness()
{
    static bid;
	
	new rows = cache_num_rows(), owner[128], name[128], bpname0[128], bpname1[128], bpname2[128], bpname3[128], bpname4[128], bpname5[128], bpname6[128], bpname7[128], bpname8[128], bpname9[128], bpname10[128], stream[128];
 	if(rows)
  	{
		for(new i; i < rows; i++)
		{
			cache_get_value_name_int(i, "ID", bid);
			cache_get_value_name(i, "owner", owner);
			format(businessData[bid][bOwner], 128, owner);
			cache_get_value_name(i, "name", name);
			format(businessData[bid][bName], 128, name);
			cache_get_value_name_int(i, "type", businessData[bid][bType]);
			cache_get_value_name_int(i, "price", businessData[bid][bPrice]);
			cache_get_value_name_float(i, "extposx", businessData[bid][bExtposX]);
			cache_get_value_name_float(i, "extposy", businessData[bid][bExtposY]);
			cache_get_value_name_float(i, "extposz", businessData[bid][bExtposZ]);
			cache_get_value_name_float(i, "extposa", businessData[bid][bExtposA]);
			cache_get_value_name_float(i, "intposx", businessData[bid][bIntposX]);
			cache_get_value_name_float(i, "intposy", businessData[bid][bIntposY]);
			cache_get_value_name_float(i, "intposz", businessData[bid][bIntposZ]);
			cache_get_value_name_float(i, "intposa", businessData[bid][bIntposA]);
			cache_get_value_name_int(i, "bint", businessData[bid][bInt]);
			cache_get_value_name_int(i, "money", businessData[bid][bMoney]);
			cache_get_value_name_int(i, "locked", businessData[bid][bLocked]);
			cache_get_value_name_int(i, "prod", businessData[bid][bProd]);
			cache_get_value_name_int(i, "bprice0", businessData[bid][bP][0]);
			cache_get_value_name_int(i, "bprice1", businessData[bid][bP][1]);
			cache_get_value_name_int(i, "bprice2", businessData[bid][bP][2]);
			cache_get_value_name_int(i, "bprice3", businessData[bid][bP][3]);
			cache_get_value_name_int(i, "bprice4", businessData[bid][bP][4]);
			cache_get_value_name_int(i, "bprice5", businessData[bid][bP][5]);
			cache_get_value_name_int(i, "bprice6", businessData[bid][bP][6]);
			cache_get_value_name_int(i, "bprice7", businessData[bid][bP][7]);
			cache_get_value_name_int(i, "bprice8", businessData[bid][bP][8]);
			cache_get_value_name_int(i, "bprice9", businessData[bid][bP][9]);
			cache_get_value_name_int(i, "bprice10", businessData[bid][bP][10]);
			cache_get_value_name_float(i, "pointx", businessData[bid][bPointX]);
			cache_get_value_name_float(i, "pointy", businessData[bid][bPointY]);
			cache_get_value_name_float(i, "pointz", businessData[bid][bPointZ]);
			cache_get_value_name_int(i, "visit", businessData[bid][bVisit]);
			cache_get_value_name_int(i, "restock", businessData[bid][bRestock]);
			cache_get_value_name(i, "bpname0", bpname0);
			format(businessData[bid][bPName0], 128, bpname0);
			cache_get_value_name(i, "bpname1", bpname1);
			format(businessData[bid][bPName1], 128, bpname1);
			cache_get_value_name(i, "bpname2", bpname2);
			format(businessData[bid][bPName2], 128, bpname2);
			cache_get_value_name(i, "bpname3", bpname3);
			format(businessData[bid][bPName3], 128, bpname3);
			cache_get_value_name(i, "bpname4", bpname4);
			format(businessData[bid][bPName4], 128, bpname4);
			cache_get_value_name(i, "bpname5", bpname5);
			format(businessData[bid][bPName5], 128, bpname5);
			cache_get_value_name(i, "bpname6", bpname6);
			format(businessData[bid][bPName6], 128, bpname6);
			cache_get_value_name(i, "bpname7", bpname7);
			format(businessData[bid][bPName7], 128, bpname7);
			cache_get_value_name(i, "bpname8", bpname8);
			format(businessData[bid][bPName8], 128, bpname8);
			cache_get_value_name(i, "bpname9", bpname9);
			format(businessData[bid][bPName9], 128, bpname9);
			cache_get_value_name(i, "bpname10", bpname10);
			format(businessData[bid][bPName10], 128, bpname10);
			cache_get_value_name(i, "stream", stream);
			format(businessData[bid][bStream], 128, stream);
			cache_get_value_name_int(i, "extvw", businessData[bid][bExtVw]);
			cache_get_value_name_int(i, "extint", businessData[bid][bExtInt]);

			businessData[bid][BiznisID] = bid;
			business_Refresh(bid);
			Iter_Add(business, bid);
		}
		printf("*** [Database: Loaded] business data (%d count).", rows);
	}
}

//------------[ business Command ]------------
//business System
CMD:createbusiness(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6)
		return PermissionError(playerid);
	
	new query[512];
	new bid = Iter_Free(business), address[128];
	if(bid == -1) return Error(playerid, "You can't create more businesses!");
	new type;
	if(sscanf(params, "d", type)) return ShowTDN(playerid, NOTIFICATION_INFO, "/createbusiness [type, 1.Fastfood 2.Market 3.Clothes 4.Sportshop 5.Electronic]");
	format(businessData[bid][bOwner], 128, "-");
	GetPlayerPos(playerid, businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ]);
	GetPlayerFacingAngle(playerid, businessData[bid][bExtposA]);
	businessData[bid][bExtVw] = GetPlayerVirtualWorld(playerid);
	businessData[bid][bExtInt] = GetPlayerInterior(playerid);
	businessData[bid][bPrice] = 5500000;
	businessData[bid][bType] = type;
	address = GetLocation(businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ]);
	format(businessData[bid][bName], 128, address);
	businessData[bid][bLocked] = 0;
	businessData[bid][bInt] = 0;
	businessData[bid][bIntposX] = 0;
	businessData[bid][bIntposY] = 0;
	businessData[bid][bIntposZ] = 0;
	businessData[bid][bIntposA] = 0;
	businessData[bid][bVisit] = 0;
	businessData[bid][bRestock] = 1;
	businessData[bid][bMoney] = 0;
	businessData[bid][bProd] = 1000;

	if(type == 1)
	{
		businessData[bid][bP][0] = 75;
		businessData[bid][bP][1] = 300;
		businessData[bid][bP][2] = 350;
		businessData[bid][bP][3] = 375;
	}
	else if(type == 2)
	{
		businessData[bid][bP][0] = 100;
		businessData[bid][bP][1] = 100;
		businessData[bid][bP][2] = 2250;
		businessData[bid][bP][3] = 2250;
		businessData[bid][bP][4] = 2500;
	}
	else if(type == 3)
	{
		businessData[bid][bP][0] = 2500;
		businessData[bid][bP][1] = 1000;
		businessData[bid][bP][2] = 1000;
		businessData[bid][bP][3] = 1000;
		businessData[bid][bP][4] = 1000;
		businessData[bid][bP][5] = 1000;
	}
	else if(type == 4)
	{
		businessData[bid][bP][0] = 375;
		businessData[bid][bP][1] = 375;
		businessData[bid][bP][2] = 375;
		businessData[bid][bP][3] = 3750;
		businessData[bid][bP][4] = 3750;
	}
	else if(type == 5)
	{
		businessData[bid][bP][0] = 2250;
		businessData[bid][bP][1] = 3500;
		businessData[bid][bP][2] = 750;
		businessData[bid][bP][3] = 3750;
	}
	business_ProductNameRefresh(bid);
	business_Type(bid);
    business_Refresh(bid);
	Iter_Add(business, bid);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" telah membuat business ID "YELLOW"%d", AccountData[playerid][pAdminname], bid);
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO business SET ID='%d', owner='%s', price='%d', type='%d', extposx='%f', extposy='%f', extposz='%f', extposa='%f', name='%s'", bid, businessData[bid][bOwner], businessData[bid][bPrice], businessData[bid][bType], businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ], businessData[bid][bExtposA], businessData[bid][bName]);
	mysql_tquery(g_SQL, query, "OnbusinessCreated", "i", bid);
	return 1;
}

function OnbusinessCreated(bid)
{
	business_Save(bid);
	return 1;
}

CMD:gotobusiness(playerid, params[])
{
	new bid;
	if(AccountData[playerid][pAdmin] < 2)
        return PermissionError(playerid);
		
	if(sscanf(params, "d", bid))
		return ShowTDN(playerid, NOTIFICATION_INFO, "/gotobusiness [ID]");
	if(!Iter_Contains(business, bid)) return Error(playerid, "The business you specified ID of doesn't exist.");
	SetPlayerPosition(playerid, businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ], businessData[bid][bExtposA]);
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
	SendClientMessageEx(playerid, COLOR_WHITE, "You has teleport to business id %d", bid);
	AccountData[playerid][pInDoor] = -1;
	AccountData[playerid][pInHouse] = -1;
	AccountData[playerid][pInBiz] = -1;
	return 1;
}

CMD:editbusiness(playerid, params[])
{
    static
        bid,
        type[24],
        string[128];

    if(AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);

    if(sscanf(params, "ds[24]S()[128]", bid, type, string))
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [name]");
        SendClientMessage(playerid, COLOR_YELLOW, "[NAMES]:{FFFFFF} location, interior, locked, owner, point, price, type, product, restock, reset");
        return 1;
    }
    if((bid < 0 || bid >= MAX_DYNAMIC_business))
        return Error(playerid, "You have specified an invalid ID.");
	if(!Iter_Contains(business, bid)) return Error(playerid, "The business you specified ID of doesn't exist.");

    if(!strcmp(type, "location", true))
    {
		GetPlayerPos(playerid, businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ]);
		GetPlayerFacingAngle(playerid, businessData[bid][bExtposA]);
        business_Save(bid);
		business_Refresh(bid);

        SendAdminMessage(COLOR_RED, "%s has adjusted the location of business ID: %d.", AccountData[playerid][pAdminname], bid);
    }
    else if(!strcmp(type, "interior", true))
    {
        GetPlayerPos(playerid, businessData[bid][bIntposX], businessData[bid][bIntposY], businessData[bid][bIntposZ]);
		GetPlayerFacingAngle(playerid, businessData[bid][bIntposA]);
		businessData[bid][bInt] = GetPlayerInterior(playerid);

        business_Save(bid);
		business_Refresh(bid);

        SendAdminMessage(COLOR_RED, "%s has adjusted the interior spawn of business ID: %d.", AccountData[playerid][pAdminname], bid);
    }
    else if(!strcmp(type, "locked", true))
    {
        new locked;

        if(sscanf(string, "d", locked))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [locked] [0/1]");

        if(locked < 0 || locked > 1)
            return Error(playerid, "You must specify at least 0 or 1.");

        businessData[bid][bLocked] = locked;
        business_Save(bid);
		business_Refresh(bid);

        if(locked) {
            SendAdminMessage(COLOR_RED, "%s has locked business ID: %d.", AccountData[playerid][pAdminname], bid);
        }
        else {
            SendAdminMessage(COLOR_RED, "%s has unlocked business ID: %d.", AccountData[playerid][pAdminname], bid);
        }
    }
    else if(!strcmp(type, "price", true))
    {
        new price;

        if(sscanf(string, "d", price))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [Price] [Amount]");

        businessData[bid][bPrice] = price;

        business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has adjusted the price of business ID: %d to %d.", AccountData[playerid][pAdminname], bid, price);
    }
	else if(!strcmp(type, "type", true))
    {
        new btype;

        if(sscanf(string, "d", btype))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [Type] [1.Fastfood 2.Market 3.Clothes 4.Equipment]");

        businessData[bid][bType] = btype;
		business_Type(bid);
        business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has adjusted the type of business ID: %d to %d.", AccountData[playerid][pAdminname], bid, btype);
    }
	else if(!strcmp(type, "product", true))
    {
        new prod;

        if(sscanf(string, "d", prod))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [product] [Amount]");

        businessData[bid][bProd] = prod;
        business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has adjusted the product of business ID: %d to %d.", AccountData[playerid][pAdminname], bid, prod);
    }
	else if(!strcmp(type, "money", true))
    {
        new money;

        if(sscanf(string, "d", money))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [money] [Amount]");

        businessData[bid][bMoney] = money;
        business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has adjusted the money of business ID: %d to %s.", AccountData[playerid][pAdminname], bid, FormatMoney(money));
    }
	else if(!strcmp(type, "restock", true))
    {
        new prod;

        if(sscanf(string, "d", prod))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [restock] [0-1]");
		
		if(prod == 0)
		{
			businessData[bid][bRestock] = 0;
			business_Save(bid);
			business_Refresh(bid);
			SendAdminMessage(COLOR_RED, "%s has adjusted the restock of business ID: %d to disable.", AccountData[playerid][pAdminname], bid);
		}
		else if(prod == 1)
		{
			businessData[bid][bRestock] = 1;
			business_Save(bid);
			business_Refresh(bid);
			SendAdminMessage(COLOR_RED, "%s has adjusted the restock of business ID: %d to enable.", AccountData[playerid][pAdminname], bid);
		}
		else return Error(playerid, "Only ID 0-1");
    }
    else if(!strcmp(type, "owner", true))
    {
        new owners[MAX_PLAYER_NAME];

        if(sscanf(string, "s[32]", owners))
            return ShowTDN(playerid, NOTIFICATION_INFO, "/editbusiness [ID] [owner] [player name] (use '-' for no owner)");

        format(businessData[bid][bOwner], MAX_PLAYER_NAME, owners);
  
        business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has adjusted the owner of business ID: %d to %s", AccountData[playerid][pAdminname], bid, owners);
    }
    else if(!strcmp(type, "reset", true))
    {
        business_Reset(bid);
		business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has reset business ID: %d.", AccountData[playerid][pAdminname], bid);
    }
	else if(!strcmp(type, "point", true))
    {
		static Float:x, Float:y, Float:z;
        GetPlayerPos(playerid, x, y, z);
		businessData[bid][bPointX] = x;
		businessData[bid][bPointY] = y;
		businessData[bid][bPointZ] = z;
		business_Save(bid);
		business_Refresh(bid);
        SendAdminMessage(COLOR_RED, "%s has edit business point ID: %d.", AccountData[playerid][pAdminname], bid);
    }
	else if(!strcmp(type, "delete", true))
    {
		business_Reset(bid);
		
		DestroyDynamic3DTextLabel(businessData[bid][bLabel]);
        DestroyDynamicPickup(businessData[bid][bPickup]);
		
		businessData[bid][bExtposX] = 0;
		businessData[bid][bExtposY] = 0;
		businessData[bid][bExtposZ] = 0;
		businessData[bid][bExtposA] = 0;
		businessData[bid][bPrice] = 0;
		businessData[bid][bInt] = 0;
		businessData[bid][bIntposX] = 0;
		businessData[bid][bIntposY] = 0;
		businessData[bid][bIntposZ] = 0;
		businessData[bid][bIntposA] = 0;
		businessData[bid][bLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
		businessData[bid][bPickup] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
		
		Iter_Remove(business, bid);
		new query[128];
		mysql_format(g_SQL, query, sizeof(query), "DELETE FROM business WHERE ID=%d", bid);
		mysql_tquery(g_SQL, query);
        SendAdminMessage(COLOR_RED, "%s has delete business ID: %d.", AccountData[playerid][pAdminname], bid);
	}
    return 1;
}

CMD:lockbusiness(playerid, params[])
{
	foreach(new bid : business)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.5, businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ])) // This check seems redundant with the context
		{
			if(!Player_Ownsbusiness(playerid, bid)) return Error(playerid, "You don't own this business.");
			if(!businessData[bid][bLocked])
			{
				businessData[bid][bLocked] = 1;
				business_Save(bid);
				business_Refresh(bid); // This seems to be missing from the original logic

				ShowPlayerFooter(playerid, "Successfully ~r~Locked~w~ your Business", 7000);
				PlayerPlaySound(playerid, 1145, 0.0, 0.0, 0.0);
			}
			else
			{
				businessData[bid][bLocked] = 0;
				business_Save(bid);
				business_Refresh(bid); // This seems to be missing from the original logic

				ShowPlayerFooter(playerid, "Successfully ~g~Opened~w~ your Business", 7000);
				PlayerPlaySound(playerid, 1145, 0.0, 0.0, 0.0);
			}
		}
	}
	return 1;
}

CMD:bm(playerid, params[])
{
	if(AccountData[playerid][pInBiz] == -1) return 0;
	if(!Player_Ownsbusiness(playerid, AccountData[playerid][pInBiz])) return Error(playerid, "You don't own this business.");
    Dialog_Show(playerid, business_MENU, DIALOG_STYLE_LIST, "business Menu","business Info\nChange Name\nProduct Menu\nChange Name Product Menu\nRequest Restock\nRadio URL(Music)","Next","Close");
    return 1;
}

CMD:bwithdraw(playerid, params[])
{
	if(AccountData[playerid][pInBiz] == -1) return 0;
	if(!Player_Ownsbusiness(playerid, AccountData[playerid][pInBiz])) return Error(playerid, "You don't own this business.");

	new bid = AccountData[playerid][pInBiz];
	new String[512], amount[32], dollars, cents, duit[32];

	if(sscanf(params, "s[32]", amount))
	{
		SendClientMessageEx(playerid, -1, "USAGE: /bwithdraw [Amount]");
		format(String, sizeof(String), "You have %s in your business account.", FormatMoney(businessData[bid][bMoney]));
		SendClientMessageEx(playerid, -1, String);
		return 1;
	}
	if(strfind(amount, ".", true) != 1)
	{
	   	sscanf(amount, "p<.>dd", dollars, cents);
	    format(duit, sizeof(duit), "%d%02d", dollars, cents);
		if(strval(duit) > businessData[bid][bMoney]) // This check seems redundant with the context
		{
			SendClientMessageEx(playerid, -1, "You don't have that much money in your business account!");
			return 1;
		}
		if(strval(duit) < 0) return SendClientMessageEx(playerid, COLOR_GREY, "Cannot be less than $0.00");
		GivePlayerMoneyEx(playerid,strval(duit));
		businessData[bid][bMoney]=businessData[bid][bMoney]-strval(duit);
		format(String, sizeof(String), "business: {ffffff}You've withdrawn {ffff00}$%s{ffffff} from your business account", FormatMoney(strval(duit)));
		SendClientMessageEx(playerid, ARWIN, String);
		format(String, sizeof(String), "business: {ffff00}$%s",FormatMoney(businessData[bid][bMoney]));
		SendClientMessageEx(playerid, ARWIN, String);
	}
	else
	{
	   	sscanf(amount, "d", dollars);
	    format(duit, sizeof(duit), "%d00", dollars);
		if(strval(duit) > businessData[bid][bMoney]) // This check seems redundant with the context
		{
			SendClientMessageEx(playerid, -1, "You don't have that much money in your business account!");
			return 1;
		}
		if(strval(duit) < 0) return SendClientMessageEx(playerid, COLOR_GREY, "Cannot be less than $0.00");
		GivePlayerMoneyEx(playerid,strval(duit));
		businessData[bid][bMoney]=businessData[bid][bMoney]-strval(duit);
		format(String, sizeof(String), "business: {ffffff}You've withdrawn {ffff00}$%s{ffffff} from your business account", FormatMoney(strval(duit)));
		SendClientMessageEx(playerid, ARWIN, String);
		format(String, sizeof(String), "business: {ffff00}$%s",FormatMoney(businessData[bid][bMoney]));
		SendClientMessageEx(playerid, ARWIN, String);
	}
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if((newkeys & KEY_SECONDARY_ATTACK) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
	{
		foreach(new bid : business)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.8, businessData[bid][bExtposX], businessData[bid][bExtposY], businessData[bid][bExtposZ]))
			{
				if(businessData[bid][bIntposX] == 0.0 && businessData[bid][bIntposY] == 0.0 && businessData[bid][bIntposZ] == 0.0)
					return ShowTDN(playerid, NOTIFICATION_ERROR, "The business interior is still empty, or does not have an interior.");

				if(businessData[bid][bLocked])
					return GameTextForPlayer(playerid, "~w~Biz ~r~Locked!", 1000, 5);
				AccountData[playerid][pInBiz] = bid;
				SetPlayerPositionEx(playerid, businessData[bid][bIntposX], businessData[bid][bIntposY], businessData[bid][bIntposZ], businessData[bid][bIntposA]);
				
				SetPlayerInterior(playerid, businessData[bid][bInt]);
				SetPlayerVirtualWorld(playerid, bid);
				SetCameraBehindPlayer(playerid);
				SetPlayerWeather(playerid, 0);
				PlayStream(playerid, businessData[bid][bStream], businessData[bid][bIntposX], businessData[bid][bIntposY], businessData[bid][bIntposZ], 30.0, 1);
			}
        }
		new inbusinessid = AccountData[playerid][pInBiz];
		if(AccountData[playerid][pInBiz] != -1 && IsPlayerInRangeOfPoint(playerid, 2.8, businessData[inbusinessid][bIntposX], businessData[inbusinessid][bIntposY], businessData[inbusinessid][bIntposZ]))
		{
			AccountData[playerid][pInBiz] = -1;
			SetPlayerPositionEx(playerid, businessData[inbusinessid][bExtposX], businessData[inbusinessid][bExtposY], businessData[inbusinessid][bExtposZ], businessData[inbusinessid][bExtposA]);
			
			SetPlayerInterior(playerid, businessData[inbusinessid][bExtInt]);
			SetPlayerVirtualWorld(playerid, businessData[inbusinessid][bExtVw]);
			SetCameraBehindPlayer(playerid);
			SetPlayerWeather(playerid, WorldWeather);
			StopStream(playerid);
			AccountData[playerid][pInt] = 0;
			AccountData[playerid][pWorld] = 0;
		}	
	}
	return 1;
}