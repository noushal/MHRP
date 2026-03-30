#include <YSI\y_hooks>
#define MAX_FAMILIES 20

new ListedFamItem[MAX_PLAYERS][100];
new pTimerWashRedMoney[MAX_PLAYERS] = {-1, ...};
new pTimerJualMarijuana[MAX_PLAYERS] = {-1, ...};

enum familiesData {
    famID,
    famName[50],
    famLeader[MAX_PLAYER_NAME],
    famMoney,
    STREAMER_TAG_3D_TEXT_LABEL:famBrankasLabel,
    STREAMER_TAG_3D_TEXT_LABEL:famBosDeskLabel,

    Float:famBosDeskPos[3],
    Float:famBrankasPos[3],
    Float:famExtPos[4],
    Float:famIntPos[4],
    STREAMER_TAG_AREA:famDoorArea,
    famIcon,
    famPickExt,
    famPickInt,
    famInterior,
    Text3D:famLabelExt,
    Text3D:famLabelInt,

    famWeapon[5],
    famAmmo[5],
    famRedMoney,

    Float:famgaragePos[3],
    Float:famgaragespawnPos[4],
    STREAMER_TAG_OBJECT:famgarageObject,
    STREAMER_TAG_AREA:famgarageArea,
    famgarageInt,
    famgarageWorld,
    famColor[8],
};
new FamData[MAX_FAMILIES][familiesData],
    Iterator:Gangs<MAX_FAMILIES>;

enum e_familiesstuffs
{
    STREAMER_TAG_AREA:JualMarijuana,
    STREAMER_TAG_AREA:WashRedMoney,
    STREAMER_TAG_AREA:BlackmarketArea,
    STREAMER_TAG_3D_TEXT_LABEL:BlackmarketLabel,
    STREAMER_TAG_OBJECT:WashObjects,
};
new Families_Stuffs[e_familiesstuffs];

static const FamiliesRank[7][] = {
    "N/A",
    "Associate",
    "Outsider",
    "Insider",
    "Right Hand",
    "Deputy Leader",
    "Leader"
};

ShowFamiliesWeapon(playerid, famid)
{
    if(famid == -1) return 0;

    static shstr[596];

    shstr[0] = 0;

    format(shstr, sizeof(shstr), "#\tWeapon\tAmmo\n");
    for (new i = 0; i < 5; i ++) 
    {
        if(!FamData[famid][famWeapon][i])
            format(shstr, sizeof(shstr), "%s"ORANGE"%d\t"ORANGE"Empty\t"ORANGE"-\n", shstr, i);
        
        else 
            format(shstr, sizeof(shstr), "%s"ORANGE"%d\t"ORANGE"%s\t"ORANGE"%d\n", shstr, i, ReturnWeaponName(FamData[famid][famWeapon][i]), FamData[famid][famAmmo][i]);
    }
    ShowPlayerDialog(playerid, DIALOG_FAMS_WEAPON, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Weapon Chest", shstr, "Select", "Cancel");
    return 1;
}

GetFamiliesName(playerid)
{
    new frmtname[100];
    format(frmtname, sizeof(frmtname), "%s", FamData[AccountData[playerid][pFamily]][famName]);
    return frmtname;
}

IsPlayerNearGarageFamily(playerid)
{
    foreach(new i : Gangs) if (IsPlayerInRangeOfPoint(playerid, 2.0, FamData[i][famgaragePos][0], FamData[i][famgaragePos][1], FamData[i][famgaragePos][2]))
    {
        return i;
    }
    return -1;
}

Families_Save(famid)
{
    new query[2046];
    format(query, sizeof(query), "UPDATE families SET F_Name='%s', F_Leader='%s', F_Money='%d', F_Icon='%d', F_BrankasX='%f', F_BrankasY='%f', F_BrankasZ='%f', F_BosDeskX='%f', F_BosDeskY='%f', F_BosDeskZ='%f', F_ExtPosX='%f', F_ExtPosY='%f', F_ExtPosZ='%f', F_ExtPosA='%f', F_IntPosX='%f', F_IntPosY='%f', F_IntPosZ='%f', F_IntPosA='%f', F_Interior='%d', F_Weapon1='%d', F_Weapon2='%d', F_Weapon3='%d', F_Weapon4='%d', F_Weapon5='%d', F_Ammo1='%d', F_Ammo2='%d', F_Ammo3='%d', F_Ammo4='%d', F_Ammo5='%d', F_RedMoney='%d', \
    F_GarageX=%f, F_GarageY=%f, F_GarageZ=%f,  F_GarageSpawnX=%f, F_GarageSpawnY=%f, F_GarageSpawnZ=%f, F_GarageSpawnA=%f, F_GarageInterior=%d, F_GarageWorld=%d, F_Color='%s' WHERE F_ID='%d'",
    FamData[famid][famName],
    FamData[famid][famLeader],
    FamData[famid][famMoney],
    FamData[famid][famIcon],
    FamData[famid][famBrankasPos][0],
    FamData[famid][famBrankasPos][1],
    FamData[famid][famBrankasPos][2],
    FamData[famid][famBosDeskPos][0],
    FamData[famid][famBosDeskPos][1],
    FamData[famid][famBosDeskPos][2],
    FamData[famid][famExtPos][0],
    FamData[famid][famExtPos][1],
    FamData[famid][famExtPos][2],
    FamData[famid][famExtPos][3],
    FamData[famid][famIntPos][0],
    FamData[famid][famIntPos][1],
    FamData[famid][famIntPos][2],
    FamData[famid][famIntPos][3],
    FamData[famid][famInterior],
    FamData[famid][famWeapon][0],
    FamData[famid][famWeapon][1],
    FamData[famid][famWeapon][2],
    FamData[famid][famWeapon][3],
    FamData[famid][famWeapon][4],
    FamData[famid][famAmmo][0],
    FamData[famid][famAmmo][1],
    FamData[famid][famAmmo][2],
    FamData[famid][famAmmo][3],
    FamData[famid][famAmmo][4],
    FamData[famid][famRedMoney],
    FamData[famid][famgaragePos][0],
    FamData[famid][famgaragePos][1],
    FamData[famid][famgaragePos][2],
    FamData[famid][famgaragespawnPos][0],
    FamData[famid][famgaragespawnPos][1],
    FamData[famid][famgaragespawnPos][2],
    FamData[famid][famgaragespawnPos][3],
    FamData[famid][famgarageInt],
    FamData[famid][famgarageWorld],
    FamData[famid][famColor],
    famid);
    return mysql_tquery(g_SQL, query);
}

IsDoorMyFamilie(playerid)
{
    foreach(new famid : Gangs) 
    {
        if(IsPlayerInRangeOfPoint(playerid, 2.0, FamData[famid][famExtPos][0], FamData[famid][famExtPos][1], FamData[famid][famExtPos][2])) {
            return famid;
        }
    }
    return -1;
}

Families_Refresh(id)
{
    if(id != -1)
    {
        if(DestroyDynamicArea(FamData[id][famgarageArea]))
            FamData[id][famgarageArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
        
        if(DestroyDynamicObject(FamData[id][famgarageObject]))
            FamData[id][famgarageObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
        
        if(DestroyDynamic3DTextLabel(FamData[id][famBrankasLabel]))
            FamData[id][famBrankasLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
            
        if(DestroyDynamic3DTextLabel(FamData[id][famBosDeskLabel]))
            FamData[id][famBosDeskLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

        if(DestroyDynamic3DTextLabel(FamData[id][famLabelExt]))
            FamData[id][famLabelExt] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
            
        if(DestroyDynamic3DTextLabel(FamData[id][famLabelInt]))
            FamData[id][famLabelInt] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

        if(DestroyDynamicPickup(FamData[id][famPickExt]))
            FamData[id][famPickExt] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
            
        if(DestroyDynamicPickup(FamData[id][famPickInt]))
            FamData[id][famPickInt] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;

        new minsty[512];
        format(minsty, sizeof(minsty), "DO NOT ENTER!");
        FamData[id][famPickExt] = CreateDynamicPickup(FamData[id][famIcon], 23, FamData[id][famExtPos][0], FamData[id][famExtPos][1], FamData[id][famExtPos][2], 0, 0, -1, 50);
        FamData[id][famLabelExt] = CreateDynamic3DTextLabel(minsty, COLOR_WHITE, FamData[id][famExtPos][0], FamData[id][famExtPos][1], FamData[id][famExtPos][2] + 0.35, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0);
        FamData[id][famDoorArea] = CreateDynamicSphere(FamData[id][famExtPos][0], FamData[id][famExtPos][1], FamData[id][famExtPos][2], 2.5, 0, 0);

        if(FamData[id][famIntPos][0] != 0.0 && FamData[id][famIntPos][1] != 0.0 && FamData[id][famIntPos][2] != 0.0)
        {
            format(minsty, sizeof(minsty), "DO NOT ENTER!");

            FamData[id][famLabelInt] = CreateDynamic3DTextLabel(minsty, COLOR_WHITE, FamData[id][famIntPos][0], FamData[id][famIntPos][1], FamData[id][famIntPos][2]+0.35, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, id, FamData[id][famInterior], -1, 5.0, -1, 0);
            FamData[id][famPickInt] = CreateDynamicPickup(FamData[id][famIcon], 23, FamData[id][famIntPos][0], FamData[id][famIntPos][1], FamData[id][famIntPos][2], id, FamData[id][famInterior], -1, 50);
        }

        if(FamData[id][famBrankasPos][0] != 0.0)
        {
            FamData[id][famBrankasLabel] = CreateDynamic3DTextLabel(""YELLOW"[Y]"WHITE" Safe", -1, FamData[id][famBrankasPos][0], FamData[id][famBrankasPos][1],FamData[id][famBrankasPos][2] + 0.25, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, id, FamData[id][famInterior], -1);
        }

        if(FamData[id][famBosDeskPos][0] != 0.0 && FamData[id][famBosDeskPos][1] != 0.0 && FamData[id][famBosDeskPos][2] != 0.0)
        {
            FamData[id][famBosDeskLabel] = CreateDynamic3DTextLabel(""YELLOW"[Y]"WHITE" Gangs Desk", -1, FamData[id][famBosDeskPos][0], FamData[id][famBosDeskPos][1], FamData[id][famBosDeskPos][2] + 0.25, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, id, FamData[id][famInterior], -1);
        }

        if(FamData[id][famgaragePos][0] != 0.0)
        {
            FamData[id][famgarageObject] = CreateCirclePickup(0xFFFF99CC, FamData[id][famgaragePos][0], FamData[id][famgaragePos][1], FamData[id][famgaragePos][2], FamData[id][famgarageWorld], FamData[id][famgarageInt], -1); 

            FamData[id][famgarageArea] = CreateDynamicSphere(FamData[id][famgaragePos][0], FamData[id][famgaragePos][1], FamData[id][famgaragePos][2], 2.0, FamData[id][famgarageWorld], FamData[id][famgarageInt], -1, 0);
        }
    }
    return 1;
}
//yesir
stock Families_GedelahFiture(playerid, targetid)
{
    new 
        amount[MAX_INVENTORY],
        str[512],
        string[256],
        count2 = 0;
    //Name Barang = Item Name, amount = Amount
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
                ListedFamItem[playerid][count2 ++] = i;
            }
        }
    }
    if(!count2) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player doesn't have any items!");
    Dialog_Show(playerid, FamiliesGeledah, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Search", str, "Select", "Close");
    return 1;
}

forward OnFamiliesCreated(id);
public OnFamiliesCreated(id)
{
    Families_Save(id);
    Families_Refresh(id);
    return 1;
}
forward Families_Load();
public Families_Load()
{
    new rows;
    cache_get_row_count(rows);
    if(rows)
    {
        new fid, name[50], leader[MAX_PLAYER_NAME], i = 0;
        while(i < rows)
        {
            cache_get_value_name_int(i, "F_ID", fid);
            cache_get_value_name(i, "F_Name", name);
            format(FamData[fid][famName], 50, name);
            cache_get_value_name(i, "F_Leader", leader);
            format(FamData[fid][famLeader], MAX_PLAYER_NAME, leader);
            cache_get_value_name_int(i, "F_Money", FamData[fid][famMoney]);
            cache_get_value_name_int(i, "F_Icon", FamData[fid][famIcon]);
            cache_get_value_name_float(i, "F_BrankasX", FamData[fid][famBrankasPos][0]);
            cache_get_value_name_float(i, "F_BrankasY", FamData[fid][famBrankasPos][1]);
            cache_get_value_name_float(i, "F_BrankasZ", FamData[fid][famBrankasPos][2]);
            cache_get_value_name_float(i, "F_BosDeskX", FamData[fid][famBosDeskPos][0]);
            cache_get_value_name_float(i, "F_BosDeskY", FamData[fid][famBosDeskPos][1]);
            cache_get_value_name_float(i, "F_BosDeskZ", FamData[fid][famBosDeskPos][2]);
            cache_get_value_name_float(i, "F_ExtPosX", FamData[fid][famExtPos][0]);
            cache_get_value_name_float(i, "F_ExtPosY", FamData[fid][famExtPos][1]);
            cache_get_value_name_float(i, "F_ExtPosZ", FamData[fid][famExtPos][2]);
            cache_get_value_name_float(i, "F_ExtPosA", FamData[fid][famExtPos][3]);
            cache_get_value_name_float(i, "F_IntPosX", FamData[fid][famIntPos][0]);
            cache_get_value_name_float(i, "F_IntPosY", FamData[fid][famIntPos][1]);
            cache_get_value_name_float(i, "F_IntPosZ", FamData[fid][famIntPos][2]);
            cache_get_value_name_float(i, "F_IntPosA", FamData[fid][famIntPos][3]);
            cache_get_value_name_int(i, "F_Interior", FamData[fid][famInterior]);
            cache_get_value_name_int(i, "F_Weapon1", FamData[fid][famWeapon][0]);
            cache_get_value_name_int(i, "F_Weapon2", FamData[fid][famWeapon][1]);
            cache_get_value_name_int(i, "F_Weapon3", FamData[fid][famWeapon][2]);
            cache_get_value_name_int(i, "F_Weapon4", FamData[fid][famWeapon][3]);
            cache_get_value_name_int(i, "F_Weapon5", FamData[fid][famWeapon][4]);
            cache_get_value_name_int(i, "F_Ammo1", FamData[fid][famAmmo][0]);
            cache_get_value_name_int(i, "F_Ammo2", FamData[fid][famAmmo][1]);
            cache_get_value_name_int(i, "F_Ammo3", FamData[fid][famAmmo][2]);
            cache_get_value_name_int(i, "F_Ammo4", FamData[fid][famAmmo][3]);
            cache_get_value_name_int(i, "F_Ammo5", FamData[fid][famAmmo][4]);
            cache_get_value_name_int(i, "F_RedMoney", FamData[fid][famRedMoney]);

            cache_get_value_name_float(i, "F_GarageX", FamData[fid][famgaragePos][0]);
            cache_get_value_name_float(i, "F_GarageY", FamData[fid][famgaragePos][1]);
            cache_get_value_name_float(i, "F_GarageZ", FamData[fid][famgaragePos][2]);
            cache_get_value_name_float(i, "F_GarageSpawnX", FamData[fid][famgaragespawnPos][0]);
            cache_get_value_name_float(i, "F_GarageSpawnY", FamData[fid][famgaragespawnPos][1]);
            cache_get_value_name_float(i, "F_GarageSpawnZ", FamData[fid][famgaragespawnPos][2]);
            cache_get_value_name_float(i, "F_GarageSpawnA", FamData[fid][famgaragespawnPos][3]);
            cache_get_value_int(i, "F_GarageWorld", FamData[fid][famgarageWorld]);
            cache_get_value_int(i, "F_GarageInterior", FamData[fid][famgarageInt]);
            new colorBuf[8];
            cache_get_value_name(i, "F_Color", colorBuf);
            if(strlen(colorBuf) < 1) format(colorBuf, 8, "FF4500");
            format(FamData[fid][famColor], 8, colorBuf);

            Iter_Add(Gangs, fid); //
            Families_Refresh(fid);
            i++;
        }
        printf("[Gangs]: Total number of Gangs loaded: %d", rows);
    }
}

CMD:setgang(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);
    
    new otherid, famid, rank;
    if(sscanf(params, "udd", otherid, famid, rank))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setgang [playerid/Name] [Gang ID] [Rank 1 - 6]");
    if(!Iter_Contains(Gangs, famid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Gang ID does not exist!");
    if(famid >= MAX_FAMILIES) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Gang ID!");
    if(rank < 1 || rank > 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rank cannot be less than 1 or more than 6!");
    if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(AccountData[otherid][pFaction] != 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already in a good-side faction!");

    if(famid == -1)
    {
        AccountData[otherid][pFamily] = -1;
        AccountData[otherid][pFamilyRank] = rank;
    }
    else 
    {
        AccountData[otherid][pFamily] = famid;
        AccountData[otherid][pFamilyRank] = rank;
    }

    SendClientMessageEx(playerid, -1, ""VERONADOT"You have set %s as a member of Gang: %s with Rank: %s", ReturnName(otherid), FamData[famid][famName], GetFamilyRank(rank));
    SendClientMessageEx(otherid, -1, ""VERONADOT"Admin %s has made you a part of Gang: %s with Rank: %s", GetAdminName(playerid), FamData[famid][famName], GetFamilyRank(rank));
    return 1;
}

CMD:setgangcolor(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    new famid, hexcolor[8];
    if(sscanf(params, "ds[8]", famid, hexcolor))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setgangcolor [Gang ID] [HexColor - e.g. FF0000]");
    if(!Iter_Contains(Gangs, famid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Gang ID does not exist!");
    if(strlen(hexcolor) < 6 || strlen(hexcolor) > 6)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Color must be exactly 6 hex characters (e.g. FF0000)!");

    format(FamData[famid][famColor], 8, hexcolor);
    Families_Save(famid);
    SendClientMessageEx(playerid, -1, ""VERONADOT"Gang '%s' color set to {%s}#%s"WHITE".", FamData[famid][famName], hexcolor, hexcolor);
    return 1;
}

CMD:gangcreate(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);
    
    new id = Iter_Free(Gangs);
    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot create any more gangs!");
    new name[50], otherid, query[200];
    if(sscanf(params, "us[50]", otherid, name)) 
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangcreate [playerid/Name] [Gang Name]");
    
    if(otherid == INVALID_PLAYER_ID)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    
    if(AccountData[otherid][pFamily] != -1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already in a gang!");
    
    if(AccountData[otherid][pFaction] != 0)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already in a Faction!");

    AccountData[otherid][pFamily] = id;
    AccountData[otherid][pFamilyRank] = 6;

    format(FamData[id][famName], 50, name);
    format(FamData[id][famLeader], 50, AccountData[otherid][pName]);
    FamData[id][famBrankasPos][0] = 0.0;
    FamData[id][famBrankasPos][1] = 0.0;
    FamData[id][famBrankasPos][2] = 0.0;
    
    FamData[id][famBosDeskPos][0] = 0.0;
    FamData[id][famBosDeskPos][1] = 0.0;
    FamData[id][famBosDeskPos][2] = 0.0;

    FamData[id][famExtPos][0] = 0.0;
    FamData[id][famExtPos][1] = 0.0;
    FamData[id][famExtPos][2] = 0.0;
    FamData[id][famExtPos][3] = 0.0;

    FamData[id][famIntPos][0] = 0.0;
    FamData[id][famIntPos][1] = 0.0;
    FamData[id][famIntPos][2] = 0.0;
    FamData[id][famIntPos][3] = 0.0;
    
    FamData[id][famgaragePos][0] = 0.0;
    FamData[id][famgaragePos][1] = 0.0;
    FamData[id][famgaragePos][2] = 0.0;
    FamData[id][famgaragespawnPos][0] = 0.0;
    FamData[id][famgaragespawnPos][1] = 0.0;
    FamData[id][famgaragespawnPos][2] = 0.0;
    FamData[id][famgaragespawnPos][3] = 0.0;
    FamData[id][famgarageWorld] = 0;
    FamData[id][famgarageInt] = 0;
    
    FamData[id][famIcon] = 1330;
    FamData[id][famMoney] = 0;
    FamData[id][famRedMoney] = 0;

    forex(i, 5)
    {
        FamData[id][famWeapon][i] = 0;
        FamData[id][famAmmo][i] = 0;
    }

    Iter_Add(Gangs, id);
    SendClientMessageEx(otherid, -1, ""VERONADOT"Admin %s has created Gang: %s, and you are the Leader.", GetAdminName(playerid), name);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" created Gang ID: "YELLOW"%d %s"ARWIN1" with "YELLOW"%s"ARWIN1" as its leader.", AccountData[playerid][pAdminname], id, name, AccountData[otherid][pName]);

    new icsr[200];
    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Family`=%d, `Char_FamilyRank`=6 WHERE `pID`=%d", id, AccountData[otherid][pID]);
    mysql_tquery(g_SQL, icsr);

    mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `families` SET `F_ID` = '%d', `F_Name` = '%s', `F_Leader` = '%s'", id, name, AccountData[otherid][pName]);
	mysql_tquery(g_SQL, query, "OnFamiliesCreated", "d", id);
	return 1;
}

CMD:gangedit(playerid, params[])
{
    static 
        fid,
        type[24],
        string[128],
        otherid;
    
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    if(sscanf(params, "ds[24]S()[128]", fid, type, string))
    {
        // ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangedit [id] [name]~n~location, interior, name, leader, safe, money");
        Syntax(playerid, "/gangedit [id] [entity] (location, interior, name, leader, bosdesk, Safe, money, garage, garagespawn)");
        return 1;
    }
    if(fid < 0 || fid >= MAX_FAMILIES)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Input!");
    if(!Iter_Contains(Gangs, fid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Gang ID does not exist!");
    
    if(!strcmp(type, "location", true))
    {
        GetPlayerPos(playerid, FamData[fid][famExtPos][0], FamData[fid][famExtPos][1], FamData[fid][famExtPos][2]);
        GetPlayerFacingAngle(playerid, FamData[fid][famExtPos][3]);

        Families_Save(fid);
        Families_Refresh(fid);

        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the Exterior Door for Gang: %s ID: %d", GetAdminName(playerid), FamData[fid][famName], fid);
    }
    else if(!strcmp(type, "interior", true))
    {
        GetPlayerPos(playerid, FamData[fid][famIntPos][0], FamData[fid][famIntPos][1], FamData[fid][famIntPos][2]);
        GetPlayerFacingAngle(playerid, FamData[fid][famIntPos][3]);

        FamData[fid][famInterior] = GetPlayerInterior(playerid);
        Families_Save(fid);
        Families_Refresh(fid);

        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the Interior Door for Gang: %s ID: %d", GetAdminName(playerid), FamData[fid][famName], fid);
    }
    else if(!strcmp(type, "name", true))
    {
        new name[50];

        if(sscanf(string, "s[50]", name))
            return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangedit [id] [name] [fam name]");
        
        format(FamData[fid][famName], 50, name);
        Families_Save(fid);
        Families_Refresh(fid);

        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the name of Gang ID: %d to %s", GetAdminName(playerid), fid, name);
    }
    else if(!strcmp(type, "leader", true))
    {
        if(sscanf(string, "u", otherid))
            return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangedit [id] [leader] [playerid]");
        
        if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid))
            return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        
        format(FamData[fid][famLeader], MAX_PLAYER_NAME, AccountData[otherid][pName]);
        Families_Save(fid);
        Families_Refresh(fid);

        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the Leader of Gang: %s to %s", GetAdminName(playerid), FamData[fid][famName], AccountData[otherid][pName]);
    }
    else if(!strcmp(type, "Safe", true))
    {
        GetPlayerPos(playerid, FamData[fid][famBrankasPos][0], FamData[fid][famBrankasPos][1], FamData[fid][famBrankasPos][2]);

        Families_Save(fid);
        Families_Refresh(fid);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the safe for Gang ID: %d", GetAdminName(playerid), fid);
    }
    else if(!strcmp(type, "bosdesk", true))
    {
        GetPlayerPos(playerid, FamData[fid][famBosDeskPos][0], FamData[fid][famBosDeskPos][1], FamData[fid][famBosDeskPos][2]);

        Families_Save(fid);
        Families_Refresh(fid);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the boss desk for Gang ID: %d", GetAdminName(playerid), fid);
    }
    else if(!strcmp(type, "icon", true))
    {
        new icon;

        if(sscanf(string, "d", icon))
            return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangedit [id] [icon] [icon id]");
        
        FamData[fid][famIcon] = icon;
        Families_Save(fid);
        Families_Refresh(fid);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the icon for Gang ID: %s to %d", GetAdminName(playerid), FamData[fid][famName], icon);
    }
    else if(!strcmp(type, "money", true))
    {
        new money;

        if(sscanf(string, "d", money))
            return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangedit [id] [money] [ammount]");

        FamData[fid][famMoney] = money;

        Families_Save(fid);
        Families_Refresh(fid);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the money for Gang ID: %s to %s", GetAdminName(playerid), FamData[fid][famName], FormatMoney(money));
    }
    else if(!strcmp(type, "garage", true))
    {
        new Float:x, Float:y, Float:z;
        GetPlayerPos(playerid, x, y, z);

        FamData[fid][famgaragePos][0] = x;
        FamData[fid][famgaragePos][1] = y;
        FamData[fid][famgaragePos][2] = z;
        FamData[fid][famgarageInt] = GetPlayerInterior(playerid);
        FamData[fid][famgarageWorld] = GetPlayerVirtualWorld(playerid);

        Families_Save(fid);
        Families_Refresh(fid);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the Gang Garage for ID: %d", AccountData[playerid][pAdminname], fid);
    }
    else if(!strcmp(type, "garagespawn", true))
    {
        new vehicleid = GetPlayerVehicleID(playerid);
        new Float:x, Float:y, Float:z, Float:a;
        if(IsPlayerInAnyVehicle(playerid))
        {
            GetVehiclePos(vehicleid, x, y, z);
            GetVehicleZAngle(vehicleid, a);

            FamData[fid][famgaragespawnPos][0] = x;
            FamData[fid][famgaragespawnPos][1] = y;
            FamData[fid][famgaragespawnPos][2] = z;
            FamData[fid][famgaragespawnPos][3] = a;

            Families_Save(fid);
            Families_Refresh(fid);
            SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the Garage Spawn for Gang ID: %d", AccountData[playerid][pAdminname], fid);
        }
        else 
        {
            GetPlayerPos(playerid, x, y, z);
            GetPlayerFacingAngle(playerid, a);

            FamData[fid][famgaragespawnPos][0] = x;
            FamData[fid][famgaragespawnPos][1] = y;
            FamData[fid][famgaragespawnPos][2] = z;
            FamData[fid][famgaragespawnPos][3] = a;

            Families_Save(fid);
            Families_Refresh(fid);
            SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the Garage Spawn for Gang ID: %d", AccountData[playerid][pAdminname], fid);
        }
    }
    else if(!strcmp(type, "garagedelete", true))
    {
        if(DestroyDynamicObject(FamData[fid][famgarageObject])) FamData[fid][famgarageObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
        if(DestroyDynamicArea(FamData[fid][famgarageArea])) FamData[fid][famgarageArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

        FamData[fid][famgaragePos][0] = FamData[fid][famgaragePos][1] = FamData[fid][famgaragePos][2] = 0.0;
        FamData[fid][famgaragespawnPos][0] = FamData[fid][famgaragespawnPos][1] = FamData[fid][famgaragespawnPos][2] = FamData[fid][famgaragespawnPos][3] = 0.0;
        
        Families_Save(fid);
        Families_Refresh(fid);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has deleted the Garage for Gang ID: %d", AccountData[playerid][pAdminname], fid);
    }
    return 1;
}
CMD:gotogangdoor(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);
    
    new fdid;
    if(sscanf(params, "d", fdid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotogangdoor [id]");
    
    if(fdid == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Gang ID!");
    if(!Iter_Contains(Gangs, fdid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Gang ID not found!");
    
    if(FamData[fdid][famExtPos][0] == 0.0 && FamData[fdid][famExtPos][1] == 0.0 && FamData[fdid][famExtPos][2] == 0.0)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "That Gang does not have an exterior door set!");
        return 1;
    }
    else 
    {
        SetPlayerPos(playerid, FamData[fdid][famExtPos][0], FamData[fdid][famExtPos][1], FamData[fdid][famExtPos][2]);
        SetPlayerFacingAngle(playerid, FamData[fdid][famExtPos][3]);

        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported to the door of Gang: %s, Gang ID: %d", GetAdminName(playerid), FamData[fdid][famName], fdid);
        SetPlayerVirtualWorldEx(playerid, 0);
        SetPlayerInteriorEx(playerid, 0);
        AccountData[playerid][pInFamily] = -1;
        AccountData[playerid][pInRusun] = -1;
        AccountData[playerid][pInHouse] = -1;
        AccountData[playerid][pInDoor] = -1;
        AccountData[playerid][pInBiz] = -1;
    }
    return 1;
}

CMD:gangdelete(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);
    
    new fid, query[128];
    if(sscanf(params, "i", fid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gangdelete [gangs id]");
    if(!Iter_Contains(Gangs, fid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Gang ID!");

    format(FamData[fid][famName], 50, "N/A");
    format(FamData[fid][famLeader], 50, "N/A");

    DestroyDynamicArea(FamData[fid][famDoorArea]);
    DestroyDynamic3DTextLabel(FamData[fid][famBrankasLabel]);
    DestroyDynamic3DTextLabel(FamData[fid][famBosDeskLabel]);
    DestroyDynamicPickup(FamData[fid][famPickExt]);
    DestroyDynamicPickup(FamData[fid][famPickInt]);
    DestroyDynamic3DTextLabel(FamData[fid][famLabelExt]);
    DestroyDynamic3DTextLabel(FamData[fid][famLabelInt]);
    DestroyDynamicObject(FamData[fid][famgarageObject]);
    DestroyDynamicArea(FamData[fid][famgarageArea]);

    FamData[fid][famgaragePos][0] = 0.0;
    FamData[fid][famgaragePos][1] = 0.0;
    FamData[fid][famgaragePos][2] = 0.0;
    FamData[fid][famgaragespawnPos][0] = 0.0;
    FamData[fid][famgaragespawnPos][1] = 0.0;
    FamData[fid][famgaragespawnPos][2] = 0.0;
    FamData[fid][famgaragespawnPos][3] = 0.0;

    FamData[fid][famBrankasPos][0] = 0.0;
    FamData[fid][famBrankasPos][1] = 0.0;
    FamData[fid][famBrankasPos][2] = 0.0;
    
    FamData[fid][famBosDeskPos][0] = 0.0;
    FamData[fid][famBosDeskPos][1] = 0.0;
    FamData[fid][famBosDeskPos][2] = 0.0;
    
    FamData[fid][famExtPos][0] = 0.0;
    FamData[fid][famExtPos][1] = 0.0;
    FamData[fid][famExtPos][2] = 0.0;
    FamData[fid][famExtPos][3] = 0.0;
    
    FamData[fid][famIntPos][0] = 0.0;
    FamData[fid][famIntPos][1] = 0.0;
    FamData[fid][famIntPos][2] = 0.0;
    FamData[fid][famIntPos][3] = 0.0;
    FamData[fid][famInterior] = 0;
    FamData[fid][famMoney] = 0;

    Iter_Remove(Gangs, fid);

    foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pSpawned])
    {
        if(AccountData[i][pFamily] == fid)
        {
            AccountData[i][pFamily] = -1;
            AccountData[i][pFamilyRank] = 0;
        }
    }

    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Family`=-1, `Char_FamilyRank`=0 WHERE `Char_Family`=%d", fid);
    mysql_tquery(g_SQL, query);

    mysql_format(g_SQL, query, sizeof(query), "DELETE FROM families WHERE F_ID ='%d'", fid);
    mysql_tquery(g_SQL, query);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has deleted Gang: "YELLOW"%s"GRAY" Gang ID: "YELLOW"%d.", GetAdminName(playerid), FamData[fid][famName], fid);
    return 1;
}

CMD:removegang(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    new otherid;
    if(!sscanf(params, "u", otherid) && IsPlayerConnected(otherid))
    {
        // Online player
        if(AccountData[otherid][pFamily] == -1)
            return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not in any gang!");

        new gangName[50], query[128];
        format(gangName, sizeof(gangName), "%s", FamData[AccountData[otherid][pFamily]][famName]);

        AccountData[otherid][pFamily] = -1;
        AccountData[otherid][pFamilyRank] = 0;
        RefreshFactionMap(otherid);

        mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Family`=-1, `Char_FamilyRank`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
        mysql_tquery(g_SQL, query);

        SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has removed you from gang "YELLOW"%s"ARWIN1".", GetAdminName(playerid), gangName);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has removed "YELLOW"%s(%d)"ARWIN1" from gang "YELLOW"%s"ARWIN1".", GetAdminName(playerid), AccountData[otherid][pName], otherid, gangName);
        return 1;
    }

    // Offline player
    new offname[MAX_PLAYER_NAME];
    if(sscanf(params, "s[24]", offname))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removegang [name/playerid]");

    new query[178];
    mysql_format(g_SQL, query, sizeof(query), "SELECT `pID`, `Char_Name`, `Char_Family` FROM `player_characters` WHERE `Char_Name`='%s'", offname);
    mysql_tquery(g_SQL, query, "RemoveGangOffline", "ds", playerid, offname);
    return 1;
}

forward RemoveGangOffline(adminid, const name[]);
public RemoveGangOffline(adminid, const name[])
{
    if(!cache_num_rows())
        return ShowTDN(adminid, NOTIFICATION_ERROR, sprintf("No account found with the name %s!", name));

    new dbID, dbFamid, query[128];
    cache_get_value_name_int(0, "pID", dbID);
    cache_get_value_name_int(0, "Char_Family", dbFamid);

    if(dbFamid == -1)
        return ShowTDN(adminid, NOTIFICATION_ERROR, sprintf("%s is not in any gang!", name));

    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Family`=-1, `Char_FamilyRank`=0 WHERE `pID`=%d", dbID);
    mysql_tquery(g_SQL, query);

    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has removed (offline) "YELLOW"%s"ARWIN1" from their gang.", GetAdminName(adminid), name);
    return 1;
}

GetFamiliesOnlineCount(famid)
{
    new onlinecount = 0;

    foreach(new i : Player)
    {
        if(IsPlayerConnected(i) && AccountData[i][pFamily] == famid)
        {
            onlinecount ++;
        }
    }

    return onlinecount;
}

alias:gangs("ganglist")
CMD:gangs(playerid, params[])
{
    new id, famname[126], famleader[MAX_PLAYER_NAME], famonline, Cache:execute;
    execute = mysql_query(g_SQL, sprintf("SELECT `F_ID`, `F_Name`, `F_Leader` FROM `families` ORDER BY `F_ID` ASC"), true);
    if(cache_num_rows())
    {
        new list[2500];

        format(list, sizeof(list), "FID\tName\tOnline\tLeader\n");
        for(new i = 0; i < cache_num_rows(); i ++)
        {
            cache_get_value_name_int(i, "F_ID", id);
            cache_get_value_name(i, "F_Name", famname);
            cache_get_value_name(i, "F_Leader", famleader);

            famonline = GetFamiliesOnlineCount(id);

            format(list, sizeof(list), "%s%d\t%s\t%d\t%s\n", list, id, famname, famonline, famleader);
        }
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY"WHITE" - Fam List", list, "Close", "");
    }
    else 
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Official Gang", "There are currently no official gangs in the city.", "Close", "");
    
    cache_delete(execute);
    return 1;
}

hook OnScriptInit()
{
    Families_Stuffs[JualMarijuana] = CreateDynamicSphere(-1435.9803,-964.6420,201.0257, 2.0, 0, 0, -1, 0);
    Families_Stuffs[WashRedMoney] = CreateDynamicSphere(-1499.9821, 1960.0963, 49.0234, 3.0, 0, 0, -1, 0);
    Families_Stuffs[BlackmarketArea] = CreateDynamicSphere(263.6431, 2895.4861, 10.5314, 2.0, 0, 0, -1, 0);
    Families_Stuffs[BlackmarketLabel] = CreateDynamic3DTextLabel(""RED"[Y]"WHITE" Blackmarket", -1, 263.6431, 2895.4861, 10.5314, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, -1, 15.0, -1, 0);
    Families_Stuffs[WashObjects] = CreateDynamicObject(1317, -1499.9821, 1960.0963, 49.0234 - 1.2, 0.000000, 0.000000, 0.000000, 0, 0, -1, 300.00, 300.00); 
    SetDynamicObjectMaterial(Families_Stuffs[WashObjects], 0, 10765, "airportgnd_sfse", "white", 0xE16AF6E6);
}

hook OnPlayerConnect(playerid)
{
    pTimerJualMarijuana[playerid] = -1;
    pTimerWashRedMoney[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerWashRedMoney[playerid]);
    KillTimer(pTimerJualMarijuana[playerid]);
    pTimerJualMarijuana[playerid] = -1;
    pTimerWashRedMoney[playerid] = -1;
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == Families_Stuffs[JualMarijuana])
    {
        ShowKey(playerid, "Sell Marijuana", "Y");
    }

    if(areaid == Families_Stuffs[WashRedMoney])
    {
        ShowKey(playerid, "Wash Money", "Y");
    }
    
    foreach(new i : Gangs) if (areaid == FamData[i][famgarageArea])
    {
        if(IsPlayerInAnyVehicle(playerid))
        {
            ShowKey(playerid, "Garage Gangs", "H");
        }
        else
        {
            ShowKey(playerid, "Gang Garage", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == Families_Stuffs[JualMarijuana])
    {
        HideShortKey(playerid);
    }
    
    if(areaid == Families_Stuffs[WashRedMoney])
    {
        HideShortKey(playerid);
    }

    foreach(new i : Gangs) if (areaid == FamData[i][famgarageArea])
    {
        HideShortKey(playerid);
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_CROUCH && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
    {
        new gid = IsPlayerNearGarageFamily(playerid);
        if(gid > -1)
        {
            if(AccountData[playerid][pFamily] != gid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this Gang!");
            new carid = -1, bool: found = false;
            if((carid = Vehicle_Nearest2(playerid)) != -1)
            {
                if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is not your vehicle!");
                if(PlayerVehicle[carid][pVehRental] != -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored!");

                HideShortKey(playerid);
                Vehicle_GetStatus(carid);
                PlayerVehicle[carid][pVehFamiliesGarage] = gid;
                found = true;

                RemovePlayerFromVehicle(playerid);
                SetTimerEx("InputVehicleToGarage", 2000, false, "d", carid);
            }
            if(!found) return false;
        }
    }
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        new gid = IsPlayerNearGarageFamily(playerid);
        if(gid > -1)
        {
            if(AccountData[playerid][pFamily] != gid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this Gang!");
            if(CountPlayerVehicleFamilies(playerid, gid) < 1) return ShowTDN(playerid, NOTIFICATION_WARNING, "You do not have any vehicles stored in this garage!");
            
            new vehid, count = CountPlayerVehicleFamilies(playerid, gid), list[598];
            format(list, sizeof(list), "No\tVehicle Model\tNumber Plate\n");
            for(new itt; itt < count; itt ++)
            {
                vehid = ReturnAnyVehicleFamilies(playerid, itt, gid);
                if(itt == count)
                {
                    format(list, sizeof(list), "%s%d\t%s\t%s", list, itt+1, GetVehicleModelName(PlayerVehicle[vehid][pVehModelID]), PlayerVehicle[vehid][pVehPlate]);
                } else format(list, sizeof(list), "%s%d\t%s\t%s\n", list, itt+1, GetVehicleModelName(PlayerVehicle[vehid][pVehModelID]), PlayerVehicle[vehid][pVehPlate]);
            }
            AccountData[playerid][pPark] = gid;
            ShowPlayerDialog(playerid, DIALOG_FAMGARAGE_OUT, DIALOG_STYLE_TABLIST_HEADERS, sprintf(""KCRP"KRYPTON CITY ROLEPLAY"WHITE" - %s Garage", FamData[gid][famName]), list, "Select", "Cancel");
            HideShortKey(playerid);
        }

        if(IsPlayerInDynamicArea(playerid, Families_Stuffs[WashRedMoney]))
        {
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");
            
            new countpd, countems;
            foreach(new i : Player) if (AccountData[i][IsLoggedIn])
            {
                if(AccountData[i][pDutyPD]) countpd ++;
                if(AccountData[i][pDutyEms]) countems ++;
            }
            if(countpd <= 4 && countems <= 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "A minimum of 4 on-duty police officers and 2 on-duty EMS personnel are required!");

            if(AccountData[playerid][pRedMoney] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You donâ€™t have Red Money!");
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently doing something, please wait until the process is complete!");

            AccountData[playerid][ActivityTime] = 1;
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "WASHING");
            ShowProgressBar(playerid);

            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            pTimerWashRedMoney[playerid] = SetTimerEx("WashingRedMoney", 1000, true, "d", playerid);
        }

        if(IsPlayerInDynamicArea(playerid, Families_Stuffs[BlackmarketArea]))
        {
            if(AccountData[playerid][newCitizen]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are a new citizen.");
            ShowPlayerDialog(playerid, DIALOG_BLACKMARKET, DIALOG_STYLE_TABLIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- BlackMarket Store",
            "Desert Eagle\t"RED"$80,000\
            \n"GRAY"Shotgun\t"RED"$100,000\
            \nTec 9\t"RED"$145,000\
            \n"GRAY"Mp 5\t"RED"$180,000\
            \nAK 47\t"RED"$250,000", "Select", "Cancel");
        }

        if(IsPlayerInDynamicArea(playerid, Families_Stuffs[JualMarijuana]))
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait!");
            if(!PlayerHasItem(playerid, "Marijuana")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have any Marijuana!");

            AccountData[playerid][ActivityTime] = 1;
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SELLING MARIJUANA");
            ShowProgressBar(playerid);

            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            pTimerJualMarijuana[playerid] = SetTimerEx("SellMarjun", 1000, true, "d", playerid);
        }

        new bosid = AccountData[playerid][pFamily];
        if(bosid > -1)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, FamData[bosid][famBosDeskPos][0], FamData[bosid][famBosDeskPos][1], FamData[bosid][famBosDeskPos][2]))
            {
                if(AccountData[playerid][pFamily] == bosid)
                {
                    if(AccountData[playerid][pFamilyRank] >= 4)
                    {
                        Dialog_Show(playerid, Bosdesk_Family, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Boss Desk", ""WHITE"Invite\n"VERONA_ARWIN"Manage Positions\n"WHITE"Kick\n"WHITE"Check Finances\n"VERONA_ARWIN"Deposit/Withdraw Money", "Select", "Cancel");
                    }
                    else ShowTDN(playerid, NOTIFICATION_ERROR, "Your rank is too low!");
                }
                else ShowTDN(playerid, NOTIFICATION_ERROR, "Only associated gang members can open the safe!");
            }
        }

        new fid = AccountData[playerid][pFamily];
        if(fid > -1)
        {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, FamData[fid][famBrankasPos][0], FamData[fid][famBrankasPos][1], FamData[fid][famBrankasPos][2]))
            {
                if(AccountData[playerid][pFamily] == fid)
                {
                    if(AccountData[playerid][pFamilyRank] < 3) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Insider required to access the safe!");
                    
                    ShowPlayerDialog(playerid, DIALOG_FAMSBRANKAS, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Gangs",
                    "Red Money Storage\
                    \n"GRAY"Weapon Storage\
                    \nItem Storage", "Select", "Cancel");
                    SetPVarInt(playerid, "FamiliesID", fid);
                } else ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of this Gang!");
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_FAMGARAGE_OUT:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");
        
            new id = ReturnAnyVehicleFamilies(playerid, listitem, AccountData[playerid][pPark]);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            if(!IsPlayerInRangeOfPoint(playerid, 2.0, FamData[AccountData[playerid][pPark]][famgaragePos][0], FamData[AccountData[playerid][pPark]][famgaragePos][1], FamData[AccountData[playerid][pPark]][famgaragePos][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near the Gang Garage!");
            if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is not your vehicle!");
            PlayerVehicle[id][pVehParked] = -1;
			PlayerVehicle[id][pVehHouseGarage] = -1;
            PlayerVehicle[id][pVehHelipadGarage] = -1;
			PlayerVehicle[id][pVehFamiliesGarage] = -1;
			PlayerVehicle[id][pVehFactStored] = -1;

            if(PlayerVehicle[id][pVehLocked])
				PlayerVehicle[id][pVehLocked] = false;

			PlayerVehicle[id][pVehPos][0] = FamData[AccountData[playerid][pPark]][famgaragespawnPos][0];
			PlayerVehicle[id][pVehPos][1] = FamData[AccountData[playerid][pPark]][famgaragespawnPos][1];
			PlayerVehicle[id][pVehPos][2] = FamData[AccountData[playerid][pPark]][famgaragespawnPos][2];
			PlayerVehicle[id][pVehPos][3] = FamData[AccountData[playerid][pPark]][famgaragespawnPos][3];
            
            PlayerVehicle[id][pVehWorld] = FamData[AccountData[playerid][pPark]][famgarageWorld];
            PlayerVehicle[id][pVehInterior] = FamData[AccountData[playerid][pPark]][famgarageInt];

			OnPlayerVehicleRespawn(id);

            AccountData[playerid][pPark] = -1;
			SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
        }
        case DIALOG_FAMSBRANKAS:
        {
            new famid = AccountData[playerid][pFamily];
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this gang!");
            if(!response) return 1;
            switch(listitem)
            {
                case 0: // Money RED
                {       
                    ShowPlayerDialog(playerid, DIALOG_FAMSRM_VAULT, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Red Money Storage",
                    "Check Red Money\
                    \n"GRAY"Deposit\
                    \nWithdraw", "Select", "Cancel");
                }
                case 1: //Weapon
                {
                    ShowFamiliesWeapon(playerid, famid);
                }
                case 2: //take
                {
                    if(NearPlayerOpenStorage(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "A nearby player is using the safe!");
                    
                    AccountData[playerid][menuShowed] = true;
                    ShowPlayerDialog(playerid, DIALOG_FAMSVAULT, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Gang Safe",
                    "Store Item\n"GRAY"Retrieve Item", "Select", "Cancel");
                }
            }
        }
        case DIALOG_FAMSRM_VAULT:
        {
            new famid = AccountData[playerid][pFamily];
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this gang!");
            if(!response) return 1;
            switch(listitem)
            {
                case 0: // cek
                {
                    static frmtmoney[255];
                    format(frmtmoney, sizeof(frmtmoney), "Currently, the %s Gang has\
                    \n"RED"%s in red money.", FamData[famid][famName], FormatMoney(FamData[famid][famRedMoney]));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Red Money", frmtmoney, "Close", "");
                }
                case 1: //
                {
                    ShowPlayerDialog(playerid, DIALOG_FAMSRM_DEPOSIT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                    "Please enter the amount of red money you want to store in the gang safe:", "Input", "Cancel");
                }
                case 2: //
                {
                    ShowPlayerDialog(playerid, DIALOG_FAMSRM_WITHDRAW, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                    "Please enter the amount of red money you want to take from the gang safe:", "Input", "Cancel");
                }
            }
        }
        case DIALOG_FAMSRM_WITHDRAW:
        {
            new famid = AccountData[playerid][pFamily];
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this gang!");
            if(!response) return 1;

            if(isnull(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_FAMSRM_WITHDRAW, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                "Error: Cannot be empty!\nPlease enter the amount of red money you want to take from the gang safe:", "Input", "Cancel");
                return 1;
            }
            
            if(!IsNumeric(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_FAMSRM_WITHDRAW, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                "Error: Only numbers can be entered!\nPlease enter the amount of red money you want to take from the gang safe:", "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FamData[famid][famRedMoney])
            {
                ShowPlayerDialog(playerid, DIALOG_FAMSRM_WITHDRAW, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                "Error: Invalid amount or not enough red money in the safe!\nPlease enter the amount of red money you want to take from the gang safe:", "Input", "Cancel");
                return 1;
            }

            new quants = strval(inputtext);

            AccountData[playerid][pRedMoney] += quants;
            FamData[famid][famRedMoney] -= quants;
            Families_Save(famid);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have taken %s in red money.", FormatMoney(quants)));
        }
        case DIALOG_FAMSRM_DEPOSIT:
        {
            new famid = AccountData[playerid][pFamily];
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this gang!");
            if(!response) return 1;

            if(isnull(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_FAMSRM_DEPOSIT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                "Error: Cannot be empty!\nPlease enter the amount of red money you want to store in the gang safe:", "Input", "Cancel");
                return 1;
            }
            
            if(!IsNumeric(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_FAMSRM_DEPOSIT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                "Error: Only numbers can be entered!\nPlease enter the amount of red money you want to store in the gang safe:", "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pRedMoney])
            {
                ShowPlayerDialog(playerid, DIALOG_FAMSRM_DEPOSIT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Deposit",
                "Error: Invalid amount or you do not have that much red money!\nPlease enter the amount of red money you want to store in the gang safe:", "Input", "Cancel");
                return 1;
            }

            new quants = strval(inputtext);

            AccountData[playerid][pRedMoney] -= quants;
            FamData[famid][famRedMoney] += quants;
            Families_Save(famid);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have deposited %s in red money.", FormatMoney(quants)));
        }
        case DIALOG_FAMS_WEAPON:
        {
            new famid = AccountData[playerid][pFamily];
            if(!response) return 1;

            if(FamData[famid][famWeapon][listitem] != 0)
            {
                GivePlayerWeaponEx(playerid, FamData[famid][famWeapon][listitem], FamData[famid][famAmmo][listitem]);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You took a %s from the chest!", ReturnWeaponName(FamData[famid][famWeapon][listitem])));
                FamData[famid][famWeapon][listitem] = 0;
                FamData[famid][famAmmo][listitem] = 0;

                Families_Save(famid);
                ShowFamiliesWeapon(playerid, famid);
            }
            else 
            {
                new 
                    weaponid = GetPlayerWeapon(playerid),
                    ammo = GetPlayerAmmo(playerid);
                
                if(!weaponid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not holding any weapon or the chest slot is empty!");

                ResetWeapon(playerid, weaponid);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have stored a %s in the chest!", ReturnWeaponName(weaponid)));

                FamData[famid][famWeapon][listitem] = weaponid;
                FamData[famid][famAmmo][listitem] = ammo;

                Families_Save(famid);
                ShowFamiliesWeapon(playerid, famid);
            }
        }
        case DIALOG_BLACKMARKET:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            if(!IsPlayerInDynamicArea(playerid, Families_Stuffs[BlackmarketArea])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the Black Market area!");
            if(AccountData[playerid][newCitizen]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are a new citizen.");
            switch(listitem)
            {
                case 0: // DE
                {
                    if(AccountData[playerid][pRedMoney] < 80000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have enough red money!");
                    AccountData[playerid][pRedMoney] -= 80000;
                    GivePlayerWeaponEx(playerid, 24, 250);
                    ShowItemBox(playerid, "Removed $80,000", "Red Money", 1212);
                    ShowItemBox(playerid, "Received 1x", "Desert Eagle", 348);
                }
                case 1: // Shotgun
                {
                    if(AccountData[playerid][pRedMoney] < 100000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have enough red money!");
                    AccountData[playerid][pRedMoney] -= 100000;
                    GivePlayerWeaponEx(playerid, 25, 100);
                    ShowItemBox(playerid, "Removed $100,000", "Red Money", 1212);
                    ShowItemBox(playerid, "Received 1x", "Shotgun", 349);
                }
                case 2: //TEC 9
                {
                    if(AccountData[playerid][pRedMoney] < 145000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have enough red money!");
                    AccountData[playerid][pRedMoney] -= 145000;
                    GivePlayerWeaponEx(playerid, 32, 300);
                    ShowItemBox(playerid, "Removed $145,000", "Red Money", 1212);
                    ShowItemBox(playerid, "Received 1x", "TEC 9", 372);
                }
                case 3: //MP 5
                {
                    if(AccountData[playerid][pRedMoney] < 180000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have enough red money!");
                    AccountData[playerid][pRedMoney] -= 180000;
                    GivePlayerWeaponEx(playerid, 29, 250);
                    ShowItemBox(playerid, "Removed $180,000", "Red Money", 1212);
                    ShowItemBox(playerid, "Received 1x", "MP 5", 353);
                }
                case 4: //AK 47
                {
                    if(AccountData[playerid][pRedMoney] < 250000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have enough red money!");
                    AccountData[playerid][pRedMoney] -= 250000;
                    GivePlayerWeaponEx(playerid, 30, 250);
                    ShowItemBox(playerid, "Removed $250,000", "Red Money", 1212);
                    ShowItemBox(playerid, "Received 1x", "AK 47", 355);
                }
            }
        }
        case DIALOG_FAMSTAKE_MONEY:
        {
            if(!response)
            {
                SetPVarInt(playerid, "TargetFamsID", INVALID_PLAYER_ID);
                ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
                return 1;
            }
            new targetid = GetPVarInt(playerid, "TargetFamsID");

            if(!IsPlayerConnected(targetid))
            {
                SetPVarInt(playerid, "TargetFamsID", INVALID_PLAYER_ID);
                ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
                return 1;
            }

            if(!IsPlayerNearPlayer(playerid, targetid, 3.0))
            {
                SetPVarInt(playerid, "TargetFamsID", INVALID_PLAYER_ID);
                ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
                return 1;
            }

            if(isnull(inputtext)) 
            {
                new frmxt[225];
                format(frmxt, sizeof(frmxt), ""WHITE"Error: Cannot be empty!\nAmount of money owned: "DARKGREEN"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pMoney]));
                return ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_MONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Money", frmxt, "Input", "Cancel");
            }

            if(!IsNumeric(inputtext))
            {
                new frmxt[225];
                format(frmxt, sizeof(frmxt), ""WHITE"Error: Only numbers can be entered!\nAmount of money owned: "DARKGREEN"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pMoney]));
                return ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_MONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Money", frmxt, "Input", "Cancel");
            }

            if(strval(inputtext) < 1 || strval(inputtext) >= AccountData[targetid][pMoney])
            {
                new frmxt[225];
                format(frmxt, sizeof(frmxt), ""WHITE"Error: Invalid amount/exceeds the amount the player has!\nAmount of money owned: "DARKGREEN"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pMoney]));
                return ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_MONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Money", frmxt, "Input", "Cancel");
            }
            new value = strval(inputtext);

            AccountData[playerid][pMoney] += value;
            AccountData[targetid][pMoney] -= value;
            SendRPMeAboveHead(playerid, "forcibly takes money.", X11_PLUM1);
            Warning(targetid, "(Player ID: %d) has taken "RED"%s"WHITE" from you.", FormatMoney(value));

            new frmxt[268];
            format(frmxt, sizeof(frmxt), "Took %s cash from %s", FormatMoney(value), AccountData[targetid][pName]);
            AddFamiliesLog(AccountData[playerid][pName], AccountData[playerid][pUCP], frmxt, GetFamiliesName(playerid));
        }
        case DIALOG_FAMSTAKE_REDMONEY:
        {
            if(!response)
            {
                SetPVarInt(playerid, "TargetFamsID", INVALID_PLAYER_ID);
                ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
                return 1;
            }
            new targetid = GetPVarInt(playerid, "TargetFamsID");

            if(!IsPlayerConnected(targetid))
            {
                SetPVarInt(playerid, "TargetFamsID", INVALID_PLAYER_ID);
                ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
                return 1;
            }

            if(!IsPlayerNearPlayer(playerid, targetid, 3.0))
            {
                SetPVarInt(playerid, "TargetFamsID", INVALID_PLAYER_ID);
                ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
                return 1;
            }

            if(isnull(inputtext)) 
            {
                new frmxt[225];
                format(frmxt, sizeof(frmxt), ""WHITE"Error: Cannot be empty!\nAmount of red money owned: "RED"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pRedMoney]));
                return ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_REDMONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Red Money", frmxt, "Input", "Cancel");
            }

            if(!IsNumeric(inputtext))
            {
                new frmxt[225];
                format(frmxt, sizeof(frmxt), ""WHITE"Error: Only numbers can be entered!\nAmount of red money owned: "RED"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pRedMoney]));
                return ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_REDMONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Red Money", frmxt, "Input", "Cancel");
            }

            if(strval(inputtext) < 1 || strval(inputtext) >= AccountData[targetid][pRedMoney])
            {
                new frmxt[225];
                format(frmxt, sizeof(frmxt), ""WHITE"Error: Invalid amount/exceeds the amount the player has!\nAmount of red money owned: "RED"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pRedMoney]));
                return ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_REDMONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Red Money", frmxt, "Input", "Cancel");
            }
            new value = strval(inputtext);

            AccountData[playerid][pRedMoney] += value;
            AccountData[targetid][pRedMoney] -= value;
            SendRPMeAboveHead(playerid, "forcibly takes dirty money.", X11_PLUM1);
            Warning(targetid, "(Player ID: %d) has taken "RED"%s"WHITE" of your dirty money.", FormatMoney(value));

            new frmxt[268];
            format(frmxt, sizeof(frmxt), "Took %s of Red Money from %s", FormatMoney(value), AccountData[targetid][pName]);
            AddFamiliesLog(AccountData[playerid][pName], AccountData[playerid][pUCP], frmxt, GetFamiliesName(playerid));
        }
        case DIALOG_FAMSVAULT:
        {
            if(!response) 
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            }

            if(AccountData[playerid][pFamily] == -1) 
            {
                AccountData[playerid][menuShowed] = false;    
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gang member!");
            }

            switch(listitem)
            {
                case 0: //deposit
                {
                    if(AccountData[playerid][pFamilyRank] < 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Outsider required to store items!");

                    FactionBrankas[playerid][factionBrankasID] = 0;
                    FactionBrankas[playerid][factionBrankasTemp] = EOS;
                    FactionBrankas[playerid][factionBrankasModel] = 0;
                    FactionBrankas[playerid][factionBrankasQuant] = 0;

                    new str[1218], amounts, itemname[64], tss[128];
                    format(str, sizeof(str), "Item Name\tAmount\tWeight (0.000/-)\n");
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
                        ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, sprintf("%s Safe", FamData[AccountData[playerid][pFamily]][famName]), str, "Select", "Cancel");
                    }
                    else
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf("%s Safe", FamData[AccountData[playerid][pFamily]][famName]), 
                        "You do not have any items to store!", "Close", "");
                    }
                }
                case 1: //withdraw
                {
                    if(AccountData[playerid][pFamilyRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Right Hand required to retrieve items!");

                    new list[4036], amounts, itemname[64], icsr[125];
                    format(list, sizeof(list), "Item Name\tAmount\tWeight (0.000/-)\n");
                    mysql_format(g_SQL, icsr, sizeof(icsr), "SELECT * FROM `illegal_safe` WHERE `ID`=%d", AccountData[playerid][pFamily]);
                    mysql_query(g_SQL, icsr);
                    if(cache_num_rows() > 0)
                    {
                        for(new x; x < cache_num_rows(); ++x)
                        {
                            cache_get_value_name(x, "fItemName", itemname);
                            cache_get_value_name_int(x, "fItemQuantity", amounts);
                            
                            format(list, sizeof(list), "%s%s\t%d\t-\n", list, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, sprintf("%s Safe", FamData[AccountData[playerid][pFamily]][famName]), list, "Select", "Cancel");
                    }
                    else
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf("%s Safe", FamData[AccountData[playerid][pFamily]][famName]),
                        "There are no items in the safe at the moment!", "Close", "");
                    }
                }
            }
        }
        case DIALOG_FAMSVAULT_DEPOSIT:
        {
            if(AccountData[playerid][pFamily] == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gang member!");
            }
            new famid = AccountData[playerid][pFamily];
            
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            }

            new tss[188];
            mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
            mysql_query(g_SQL, tss);
            if(cache_num_rows() > 0)
            {
                if(listitem >= 0 && listitem < cache_num_rows())
                {
                    cache_get_value_name(listitem, "invItem", FactionBrankas[playerid][factionBrankasTemp]);
                    cache_get_value_name_int(listitem, "invModel", FactionBrankas[playerid][factionBrankasModel]);
                    cache_get_value_name_int(listitem, "invQuantity", FactionBrankas[playerid][factionBrankasQuant]);

                    new shstr[528];
                    format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in inventory: %d\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                    ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_IN, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]), 
                    shstr, "Input", "Cancel");
                }
            }
        }
        case DIALOG_FAMSVAULT_IN:
        {
            if(AccountData[playerid][pFamily] == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gang member!");
            }
            new famid = AccountData[playerid][pFamily];
            
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in inventory: %d\nCannot be empty!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_IN, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]), 
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in inventory: %d\nOnly numbers can be entered!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_IN, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]), 
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in inventory: %d\nInvalid amount!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_IN, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]), 
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext);

            Inventory_Remove(playerid, FactionBrankas[playerid][factionBrankasTemp], quantity);
            ShowItemBox(playerid, sprintf("Removed %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

            new invstr[1028];
            mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `illegal_safe` WHERE `ID`=%d AND `fItemName`='%s'", AccountData[playerid][pFamily], FactionBrankas[playerid][factionBrankasTemp]);
            mysql_query(g_SQL, shstr);
            new rows = cache_num_rows();
            if(rows > 0)
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `illegal_safe` SET `fItemQuantity` = `fItemQuantity` + %d WHERE `ID`=%d AND `fItemName`='%s'", quantity, AccountData[playerid][pFamily], FactionBrankas[playerid][factionBrankasTemp]);
                mysql_tquery(g_SQL, invstr, "OnBadsideDeposit", "i", playerid);
            }
            else 
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `illegal_safe` SET `ID`=%d, `fItemName`='%s', `fItemModel`=%d, `fItemQuantity`=%d", AccountData[playerid][pFamily], FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
                mysql_tquery(g_SQL, invstr, "OnBadsideDeposit", "i", playerid);
            }
            AccountData[playerid][menuShowed] = false;
        }
        case DIALOG_FAMSVAULT_WITHDRAW:
        {
            if(AccountData[playerid][pFamily] == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gang member!");
            }
            
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            }

            if(listitem == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected an item!");
            }

            new tss[188];
            mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `illegal_safe` WHERE `ID`=%d", AccountData[playerid][pFamily]);
            mysql_query(g_SQL, tss);
            if(cache_num_rows() > 0)
            {
                cache_get_value_name_int(listitem, "fItemID", FactionBrankas[playerid][factionBrankasID]);
                cache_get_value_name(listitem, "fItemName", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "fItemModel", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "fItemQuantity", FactionBrankas[playerid][factionBrankasQuant]);

                new shstr[528];
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_OUT, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[AccountData[playerid][pFamily]][famName]),
                shstr, "Input", "Cancel");
            }
        }
        case DIALOG_FAMSVAULT_OUT:
        {
            if(AccountData[playerid][pFamily] == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gang member!");
            }
            new famid = AccountData[playerid][pFamily];
            
            if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nCannot be empty!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_OUT, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]),
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nOnly numbers can be entered!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_OUT, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]),
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nInvalid amount!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_FAMSVAULT_OUT, DIALOG_STYLE_INPUT, sprintf("%s Safe", FamData[famid][famName]),
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext), jts[155];

            if(GetTotalWeightFloat(playerid) >= 50) 
            {
                AccountData[playerid][menuShowed] = false; //
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            }
            
            FactionBrankas[playerid][factionBrankasQuant] -= quantity;
            if(FactionBrankas[playerid][factionBrankasQuant] > 0)
            {
                mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `illegal_safe` SET `fItemQuantity`=%d WHERE `fItemID`=%d", FactionBrankas[playerid][factionBrankasQuant], FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            else 
            {
                mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `illegal_safe` WHERE `fItemID`=%d", FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            Inventory_Add(playerid, FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);
            
            new frmxt[268];
            format(frmxt, sizeof(frmxt), "Took %d %s from the gang safe", quantity, FactionBrankas[playerid][factionBrankasTemp]);
            AddFamiliesLog(AccountData[playerid][pName], AccountData[playerid][pUCP], frmxt, GetFamiliesName(playerid));
            
            FactionBrankas[playerid][factionBrankasID] = 0;
            FactionBrankas[playerid][factionBrankasTemp] = EOS;
            FactionBrankas[playerid][factionBrankasModel] = 0;
            FactionBrankas[playerid][factionBrankasQuant] = 0;
            AccountData[playerid][menuShowed] = false;
        }
        case DIALOG_FAMILIESSETRANK:
        {
            new famid = AccountData[playerid][pFamily];
            if(famid == -1) return false;

            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this gang!");
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");

            mysql_query(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Family` = %d ORDER BY `Char_FamilyRank` DESC", famid));
            new rows = cache_num_rows();
            if(rows)
            {
                cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFamMemberID]);
                cache_get_value_name_int(listitem, "Char_FamilyRank", AccountData[playerid][pTempSQLFamRank]);
                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFamMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
                if(AccountData[playerid][pTempSQLFamRank] >= AccountData[playerid][pFamilyRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set a position for a rank higher than or equal to yours!");
                ShowPlayerDialog(playerid, DIALOG_RANK_SET_FAMILIES, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position",
                "Please select the position to be set (enter numbers only):\n\
                1. Associate\n\
                2. Outsider\n\
                3. Insider\n\
                4. Right Hand\n\
                5. Deputy Leader\n\
                6. Leader", "Set", "Cancel");
            }
        }
        case DIALOG_FAMILIESKICKMEMBER:
        {
            new famid = AccountData[playerid][pFamily];
            if(famid == -1) return false;

            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of this gang!");
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");

            mysql_query(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Family` = %d ORDER BY `Char_FamilyRank` DESC", famid));
            if(cache_num_rows())
            {
                new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

                cache_get_value_name_int(listitem, "pID", pidrow);
                cache_get_value_name(listitem, "Char_Name", fckname);
                cache_get_value_name_int(listitem, "Char_FamilyRank", fckrank);
                cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFamMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
                if(AccountData[playerid][pTempSQLFamRank] >= AccountData[playerid][pFamilyRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick a member with a rank higher than or equal to yours!");

                foreach(new i : Player) 
                {
                    if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
                    {
                        AccountData[i][pFamily] = -1;
                        AccountData[i][pFamilyRank] = 0;

                        ShowTDN(i, NOTIFICATION_WARNING, sprintf("You have been removed from the %s Gang.", FamData[famid][famName]));
                    }
                }
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Family`=-1, `Char_FamilyRank`=0 WHERE `pID`=%d", pidrow);
                mysql_tquery(g_SQL, icsr);
                format(kckstr, sizeof(kckstr), "You have successfully kicked the following member:\n\
                Name: %s\n\
                Rank: %s\n\
                Last Online: %s", fckname, FamiliesRank[fckrank], fcklastlogin);
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member",
                kckstr, "Close", "");
            }
        }
        case DIALOG_RANK_SET_FAMILIES:
        {
            new famid = AccountData[playerid][pFamily];
            if(famid == -1) return false;

            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of this Gang!");
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any Gang!");
            if(AccountData[playerid][pFamilyRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Deputy Leader required to access the Boss Desk!");

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_FAMILIES, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
            "Error: Cannot be empty!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Associate\n\
            2. Outsider\n\
            3. Insider\n\
            4. Right Hand\n\
            5. Deputy Leader\n\
            6. Leader", "Set", "Cancel");

            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_FAMILIES, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
            "Error: Only numbers can be entered!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Associate\n\
            2. Outsider\n\
            3. Insider\n\
            4. Right Hand\n\
            5. Deputy Leader\n\
            6. Leader", "Set", "Cancel");

            if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFamilyRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_FAMILIES, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
            "Error: Cannot be set to a rank lower than 1 or higher than your own!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Associate\n\
            2. Outsider\n\
            3. Insider\n\
            4. Right Hand\n\
            5. Deputy Leader\n\
            6. Leader", "Set", "Cancel");

            new affah[128];
            mysql_format(g_SQL, affah, sizeof(affah), "UPDATE `player_characters` SET `Char_FamilyRank`=%d WHERE `pID`=%d", strval(inputtext), AccountData[playerid][pTempSQLFamMemberID]);
            mysql_tquery(g_SQL, affah);

            foreach(new i : Player)
            {
                if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && AccountData[playerid][pTempSQLFamMemberID] == AccountData[i][pID])
                {
                    AccountData[i][pFamilyRank] = strval(inputtext);
                    ShowTDN(i, NOTIFICATION_INFO, "Your position in the gang has been changed.");
                }
            }

            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the player's gang position.");
        }
        case DIALOG_FAMILY_PANEL:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any gang!");
            if(IsPlayerInjured(playerid) == 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured and cannot use the panel!");
            new targetid = AccountData[playerid][pTarget];
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
            switch(listitem)
            {
                case 0:// search
                {
                    if(AccountData[playerid][pFamilyRank] < 3) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Insider required to search!");
                    if(IsPlayerPlayingAnimation(targetid, "ROB_BANK", "SHP_HandsUp_Scr") || AccountData[targetid][pInjured])
                    {
                        Families_GedelahFiture(playerid, targetid);
                        SendRPMeAboveHead(playerid, "Forcibly searching the person in front of you", X11_PLUM1);
                        ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 3000, 1);
                    }
                    else return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have their hands up!");
                }
                case 1:// Ikat
                {
                    AccountData[targetid][pCuffed] = 1;
                    SetPlayerSpecialAction(targetid, SPECIAL_ACTION_CUFFED);
                    SendRPMeAboveHead(playerid, "ties the person in front of them with a rope.", X11_PLUM1);
                    ShowTDN(targetid, NOTIFICATION_WARNING, "You have been tied up!");
                }
                case 2:// Lepas Ikatan
                {
                    AccountData[targetid][pCuffed] = 0;
                    SetPlayerSpecialAction(targetid, SPECIAL_ACTION_NONE);
                    SendRPMeAboveHead(playerid, "unties the person in front of them.", X11_PLUM1);
                    ShowTDN(targetid, NOTIFICATION_WARNING, "Your restraints have been removed!");
                }
                case 3:// Seret
                {
                    if(AccountData[targetid][pCuffed] != 1)
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "That person is not tied up!");

                    CarryPlayerNearest(playerid, targetid);
                    SendRPMeAboveHead(playerid, "forcibly drags the person in front of them.", X11_PLUM1);
                }
                case 4:// Lepas Seret
                {
                    new oncarry = IsDragging[playerid];
                    TogglePlayerControllable(oncarry, true);
                    AccountData[oncarry][pDraggedBy] = INVALID_PLAYER_ID;
                    IsDragging[playerid] = INVALID_PLAYER_ID;
                    SendRPMeAboveHead(playerid, "releases the person they were dragging.", X11_LIGHTGREEN);
                }
                case 5:// Masukkan kedalam mobil
                {
                    new vehicleid = GetNearestVehicleToPlayer(playerid, 3.0, false);

                    if(AccountData[targetid][pCuffed] != 1)	
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "That person is not tied up!");
                    
                    if(vehicleid == INVALID_VEHICLE_ID)
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near any vehicle!");
                    
                    if(GetVehicleMaxSeats(vehicleid) < 2)
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot put someone in this vehicle!");

                    if(!IsPlayerInVehicle(targetid, vehicleid))
                    {
                        new seatid = GetAvailableSeat(vehicleid, 2);

                        if(seatid == -1)
                            return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no empty seats!");

                        new
                            string[64];

                        format(string, sizeof(string), "You have been forced into a vehicle by someone.");
                        ShowTDN(targetid, NOTIFICATION_WARNING, string);
                        TogglePlayerControllable(targetid, 0);

                        PutPlayerInVehicle(targetid, vehicleid, seatid);
                    }
                }
                case 6:// Keluarkan paksa dari mobil
                {
                    new vehicleid = GetNearestVehicleToPlayer(playerid, 3.0, false);

                    if(IsPlayerInVehicle(targetid, vehicleid))
                    {
                        TogglePlayerControllable(targetid, 1);

                        RemovePlayerFromVehicle(targetid);
                        SendRPMeAboveHead(playerid, "forcibly removes someone from the vehicle.", X11_PLUM1);
                    }
                }
                case 7:// karung
                {
                    if(AccountData[targetid][pDurringKarung]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already bagged!");

					SendRPMeAboveHead(playerid, "puts a bag over the head of the person in front of them.", X11_PLUM1);
					SetPlayerAttachedObject(targetid, 9, 2060, 2, -0.096, 0.000, -0.017, -101.300, 0.000, -5.600, 0.623, 1.000, 1.302);
					ShowKarungTD(targetid);
					AccountData[targetid][pDurringKarung] = true;
                }
                case 8:// Lepas Karung
                {
                    if(!AccountData[targetid][pDurringKarung]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not bagged!");

					if(AccountData[targetid][pDurringKarung]) {
						HideKarungTD(targetid);
						AccountData[targetid][pDurringKarung] = false;
						RemovePlayerAttachedObject(targetid, 9);
					}
					SendRPMeAboveHead(playerid, "removes the bag from the head of the person in front of them.", X11_PLUM1);
                }
                case 9: // take Money Kotor
                {
                    if(AccountData[targetid][pRedMoney] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have any dirty money!");
                    
                    new frmxt[225];
                    format(frmxt, sizeof(frmxt), ""WHITE"Amount of red money owned: "RED"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pRedMoney]));
                    ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_REDMONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Red Money", frmxt, "Input", "Cancel");
                    SetPVarInt(playerid, "TargetFamsID", targetid);
                }
                case 10: // take Money
                {
                    if(AccountData[targetid][pMoney] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have any money!");

                    new frmxt[225];
                    format(frmxt, sizeof(frmxt), ""WHITE"Amount of money owned: "DARKGREEN"%s"WHITE"\nPlease enter the amount you want to forcibly take:", FormatMoney(AccountData[targetid][pMoney]));
                    ShowPlayerDialog(playerid, DIALOG_FAMSTAKE_MONEY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Take Money", frmxt, "Input", "Cancel");
                    SetPVarInt(playerid, "TargetFamsID", targetid);
                }
                case 11: // Cek Weapon
                {
                    CheckTargetWeapon(playerid, targetid);
                }
            }
        }
    }
    return 1;
}

Dialog:FamiliesKantongList(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        for (new i = 0; i < MAX_PLAYERS; i++)
            NearestPlayer[playerid][i] = INVALID_PLAYER_ID;
        return 1;
    }
    
    new targetid = NearestPlayer[playerid][listitem];
    if (!IsPlayerConnected(targetid)) 
    {
        for (new i = 0; i < MAX_PLAYERS; i ++)
            NearestPlayer[playerid][i] = INVALID_PLAYER_ID;
        
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    }

    if (targetid != INVALID_PLAYER_ID)
    {
        AccountData[playerid][pTarget] = targetid;
        DisplayFactionMenu(playerid);
    }
    return 1;
}

Dialog:Bosdesk_Family(playerid, response, listitem, inputtext[])
{
    new id = AccountData[playerid][pFamily];
    if(id == -1) return 0;

    if(!response) return 1; //
    if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any Gang!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured and cannot do this!");
    switch(listitem)
    {
        case 0:// Invite
        {
            new str[512], sstr[512], count = 0;
            foreach(new i : Player) if (i != playerid && IsPlayerConnected(i)) { //
                if(IsPlayerNearPlayer(playerid, i, 3.0)) {
                    format(str, sizeof(str), "Pocket: %d\n", i);
                    strcat(sstr, str, sizeof(sstr));
                    ListBosDesk[playerid][count ++] = i;
                }
            }
            if(!count) return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite", "There is no one near you!", "Close", "");
            Dialog_Show(playerid, FamiliesInvite, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite", sstr, "Select", "Cancel");
        }
        case 1:// Manage Positions Online / Offline
        {
            mysql_query(g_SQL, sprintf("SELECT * FROM player_characters WHERE Char_Family = %d ORDER BY Char_FamilyRank DESC", AccountData[playerid][pFamily]));

            new rows = cache_num_rows();
            if(rows)
            {
                new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

                format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
                for(new i; i < rows; ++i)
                {
                    cache_get_value_name(i, "Char_Name", fckname);
                    cache_get_value_name_int(i, "Char_FamilyRank", fckrank);
                    cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                    format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, FamiliesRank[fckrank], fcklastlogin);
                }
                ShowPlayerDialog(playerid, DIALOG_FAMILIESSETRANK, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", shstr, "Select", "Cancel");
            }
            else 
            {
                PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", "No Gang Members!", "Close", "");
            }
        }
        case 2:// Offline Kick / Online
        {
            mysql_query(g_SQL, sprintf("SELECT * FROM player_characters WHERE Char_Family = %d ORDER BY Char_FamilyRank DESC", AccountData[playerid][pFamily]));

            new rows = cache_num_rows();
            if(rows)
            {
                new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

                format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
                for(new i; i < rows; ++i)
                {
                    cache_get_value_name(i, "Char_Name", fckname);
                    cache_get_value_name_int(i, "Char_FamilyRank", fckrank);
                    cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                    format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, FamiliesRank[fckrank], fcklastlogin);
                }
                ShowPlayerDialog(playerid, DIALOG_FAMILIESKICKMEMBER, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member", shstr, "Kick", "Cancel");
            }
            else 
            {
                PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member", "No Gang Members!", "Close", "");
            }
        }
        case 3:// cek keMoneyan
        {
            new sstr[512];
            format(sstr, sizeof(sstr), "Our gang currently has %s\nAnyone who takes money without mutual consent will be punished.", FormatMoney(FamData[id][famMoney]));
            Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Gang Finances", sstr, "Close", "");
        }
        case 4:// take or taruh Money
        {
            new sstr[512];
            format(sstr, sizeof sstr, "Please follow this format:\nUse 'take [amount]' or 'deposit [amount]' to withdraw or deposit money.\nUse without brackets [] in the field below:");
            Dialog_Show(playerid, FamiliesKeMoneyan, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Gang Finances", sstr, "Input", "Cancel");
        }
    }
    return 1;
}
Dialog:FamiliesKeMoneyan(playerid, response, listitem, inputtext[])
{
    new id = AccountData[playerid][pFamily];
    if(id == -1) return 0;
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext, "s[128]d", option, amount))
        {
            new sstr[512];
            format(sstr, sizeof sstr, "Please follow this format:\nUse 'take [amount]' or 'deposit [amount]' to withdraw or deposit money.\nUse without brackets [] in the field below:");
            Dialog_Show(playerid, FamiliesKeMoneyan, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Gang Finances", sstr, "Input", "Cancel");
        }

        if(!strcmp(option, "take", true))
        {
            if(amount > FamData[id][famMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much money in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Input");

            FamData[id][famMoney] -= amount;
            GivePlayerMoneyEx(playerid, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took money from the safe.");
            Families_Save(id);
        }
        else if(!strcmp(option, "deposit", true))
        {
            if(amount > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            FamData[id][famMoney] += amount;
            TakePlayerMoneyEx(playerid, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have stored money in the safe.");
            Families_Save(id);
        }
    }
    return 1;
}

Dialog:FamiliesInvite(playerid, response, listitem, inputtext[])
{
    new id = ListBosDesk[playerid][listitem];
    if(response) 
    {
        if(AccountData[id][pFaction] != 0)
            return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is in another Faction!");
        if(AccountData[id][pFamily] != -1)
            return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is already in a Gang!");
        
        AccountData[id][pFamily] = AccountData[playerid][pFamily];
        AccountData[id][pFamilyRank] = 1;
        ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have made %s a part of the gang!", GetRPName(id)));
        ShowTDN(id, NOTIFICATION_INFO, sprintf("%s has made you a part of their gang.", GetRPName(playerid)));
        
        new icsr[200];
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Family`=%d, `Char_FamilyRank`=1 WHERE `pID`=%d", AccountData[playerid][pFamily], AccountData[id][pID]);
        mysql_tquery(g_SQL, icsr);
    }
    return 1;
}

Dialog:FamiliesGeledah(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new targetid = AccountData[playerid][pTarget];
        AccountData[playerid][pListItemwarehouse] = ListedFamItem[playerid][listitem];

        new 
            name[48],
            str[128];
        
        strunpack(name, InventoryData[targetid][listitem][invItem]);
        if(InventoryData[targetid][listitem][invExists])
        {
            format(str, sizeof(str), "You are about to take an item:\nName: %s\nAmount: %d\nPlease enter the amount you want to take:", name, InventoryData[targetid][listitem][invQuantity]);
            Dialog_Show(playerid, FamiliesTakeBarang, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Search", str, "Input", "Back");
        }
    }
    return 1;
}

Dialog:FamiliesTakeBarang(playerid, response, listitem, inputtext[])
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

        if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Input");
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
        SendRPMeAboveHead(playerid, "forcibly takes an item from the person in front of them.", X11_PLUM1);
        SendClientMessageEx(targetid, -1, "[i] "YELLOW"%s(%d)"WHITE" took your "ORANGE"%s"WHITE" (x%d).", AccountData[playerid][pName], playerid, string, amount);

        new frmxt[268];
        format(frmxt, sizeof(frmxt), "Took %d %s from %s", amount, string, AccountData[targetid][pName]);
        AddFamiliesLog(AccountData[playerid][pName], AccountData[playerid][pUCP], frmxt, GetFamiliesName(playerid));
    }
    return 1;
}

forward SellMarjun(playerid);
public SellMarjun(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerJualMarijuana[playerid]);
        pTimerJualMarijuana[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Marijuana"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have any Marijuana!");
        KillTimer(pTimerJualMarijuana[playerid]);
        pTimerJualMarijuana[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerJualMarijuana[playerid]);
        pTimerJualMarijuana[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        new total = Inventory_Count(playerid, "Marijuana");
        new pay = total * 25;

        Inventory_Remove(playerid, "Marijuana", total);
        GivePlayerMoneyEx(playerid, pay);
        ShowItemBox(playerid, sprintf("Removed %dx", total), "MARIJUANA", 1575);
        ShowItemBox(playerid, sprintf("Received %s", FormatMoney(pay)), "Money", 1212);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward WashingRedMoney(playerid);
public WashingRedMoney(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerWashRedMoney[playerid]);
        pTimerWashRedMoney[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
    }

    if(!IsValidDynamicArea(Families_Stuffs[WashRedMoney]))
    {
        KillTimer(pTimerWashRedMoney[playerid]);
        pTimerWashRedMoney[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Families_Stuffs[WashRedMoney]))
    {
        KillTimer(pTimerWashRedMoney[playerid]);
        pTimerWashRedMoney[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");
        KillTimer(pTimerWashRedMoney[playerid]);
        pTimerWashRedMoney[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pRedMoney] < 1)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have any Red Money!");
        KillTimer(pTimerWashRedMoney[playerid]);
        pTimerWashRedMoney[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerWashRedMoney[playerid]);
        pTimerWashRedMoney[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        new value = (AccountData[playerid][pRedMoney] / 100) * 85;
        AccountData[playerid][pRedMoney] = 0;
        GivePlayerMoneyEx(playerid, value);
        ShowItemBox(playerid, sprintf("Received %s", FormatMoney(value)), "Money", 1212);
        Info(playerid, "You received "GREEN"%s"WHITE" (85 percent) from the money laundering.", FormatMoney(value));
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

/*DialogPages:FamiliesSetRank(playerid, response, listitem, inputtext[])
{
    new famid = AccountData[playerid][pFamily];
    if(famid == -1) return false;

    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan bagian dari keluarga ini!");
    if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No tergabung dengan keluarga manapun!");

    mysql_query(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Family` = %d ORDER BY `Char_FamilyRank` DESC", famid));
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFamMemberID]);
        cache_get_value_name_int(listitem, "Char_FamilyRank", AccountData[playerid][pTempSQLFamRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFamMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No dapat mengatur jabatan diri sendiri!");
        if(AccountData[playerid][pTempSQLFamRank] >= AccountData[playerid][pFamilyRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat mengatur jabatan pangkat diatasmu!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_FAMILIES, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position",
        "Please select a position to assign (enter numbers only):\n\
        1. Relasi\n\
        2. Outsider\n\
        3. Insider\n\
        4. Tangan Kanan\n\
        5. Wakil Ketua\n\
        6. Ketua", "Set", "Cancel");
    }
    return 1;
}

DialogPages:FamiliesKickMember(playerid, response, listitem, inputtext[])
{
    new famid = AccountData[playerid][pFamily];
    if(famid == -1) return false;

    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][pFamily] != famid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan bagian dari keluarga ini!");
    if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No tergabung dengan keluarga manapun!");

    mysql_query(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Family` = %d ORDER BY `Char_FamilyRank` DESC", famid));
    if(cache_num_rows())
    {
        new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

        cache_get_value_name_int(listitem, "pID", pidrow);
        cache_get_value_name(listitem, "Char_Name", fckname);
        cache_get_value_name_int(listitem, "Char_FamilyRank", fckrank);
        cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFamMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
        if(AccountData[playerid][pTempSQLFamRank] >= AccountData[playerid][pFamilyRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick someone with a higher rank than yours!");

        foreach(new i : Player) 
        {
            if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
            {
                AccountData[i][pFamily] = -1;
                AccountData[i][pFamilyRank] = 0;

                ShowTDN(i, NOTIFICATION_WARNING, sprintf("Anda telah dikeluarkan dari Keluarga %s", FamData[famid][famName]));
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Family`=-1, `Char_FamilyRank`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "You have successfully kicked the member:\n\
        Name: %s\n\
        Rank: %s\n\
        Last Online: %s", fckname, FamiliesRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member",
        kckstr, "Close", "");
    }
    return 1;
}*/

forward OnBadsideDeposit(playerid);
public OnBadsideDeposit(playerid)
{
    AccountData[playerid][menuShowed] = false;
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item!");
    FactionBrankas[playerid][factionBrankasID] = 0;
    FactionBrankas[playerid][factionBrankasTemp] = EOS;
    FactionBrankas[playerid][factionBrankasModel] = 0;
    FactionBrankas[playerid][factionBrankasQuant] = 0;
    return 1;
}

