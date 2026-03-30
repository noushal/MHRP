#include <YSI\y_hooks>
#define MAX_DYNAMIC_RUSUN   600

new pTimerRusun[MAX_PLAYERS] = {-1, ...};
new ListedRusunInvite[MAX_PLAYERS][MAX_PLAYERS];

enum e_rusundata
{
    rusunOwner[MAX_PLAYER_NAME],
    rusunOwnerID,
    rusunName[128],
    rusunPrice,
    rusunInteriorInt,
    rusunInterior,
    rusunWorld,

    Float:rusunExtPos[4],
    Float:rusunIntPos[4],

    STREAMER_TAG_PICKUP:rusunPickup,
    STREAMER_TAG_3D_TEXT_LABEL:rusunExtLabel,
    STREAMER_TAG_3D_TEXT_LABEL:rusunIntLabel
};
new RusunData[MAX_DYNAMIC_RUSUN][e_rusundata],
    Iterator:Rusun<MAX_DYNAMIC_RUSUN>;

RusunNearest(playerid)
{
    foreach(new i : Rusun) if(IsPlayerInRangeOfPoint(playerid, 1.5, RusunData[i][rusunExtPos][0], RusunData[i][rusunExtPos][1], RusunData[i][rusunExtPos][2]) && GetPlayerVirtualWorld(playerid) == RusunData[i][rusunWorld] && GetPlayerInterior(playerid) == RusunData[i][rusunInterior])
    {
        return i;
    }
    return -1;
}

Rusun_Inside(playerid)
{
    if(AccountData[playerid][pInRusun] != -1)
    {
        foreach(new i : Rusun) if(i == AccountData[playerid][pInRusun] && GetPlayerInterior(playerid) == RusunData[i][rusunInteriorInt] && GetPlayerVirtualWorld(playerid) > -1)
        {
            return i;
        }
    }
    return -1;
}

/*Rusun_IsOwner(playerid, id)
{
    if(RusunData[id][rusunOwnerID] != -1 && RusunData[id][rusunOwnerID] == AccountData[playerid][pID])
        return 1;
    
    return 0;
}*/

RemainingTime(playerid)
{
    new currentTime = g_RusunTime - gettime();
    new days = currentTime / 86400;
    new hours = (currentTime % 86400) / 3600;
    new minutes = (currentTime % 3600) / 60;
    new seconds = currentTime % 60;

    new shstr[258];
    format(shstr, sizeof(shstr), "You have a rental duration for this flat for\
    \n"WHITE"%d days %d hours %d minutes %d seconds", days, hours, minutes, seconds);
    
    new rsid = RusunNearest(playerid);
    if(rsid != -1)
    {
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", RusunData[rsid][rusunName]),
        shstr, "Close", "");
    }
    return 1;
}

Rusun_Reset(id)
{
    if(id != -1)
    {
        format(RusunData[id][rusunOwner], MAX_PLAYER_NAME, "N/A");
        RusunData[id][rusunOwnerID] = 0;
        Rusun_Refresh(id);
        Rusun_Save(id);
    }
    return 1;
}

Rusun_Save(id)
{
    new query[1218];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `Dynamic_Apartment` SET `RusunOwner`='%s', `RusunOwnerID`=%d, `RusunPrice`=%d, `RusunName`='%s', `RusunInterior`=%d, `RusunExtInterior`=%d, `RusunWorld`=%d,\
    `ExtPosX`=%f, `ExtPosY`=%f, `ExtPosZ`=%f, `ExtPosA`=%f, `IntPosX`=%f, `IntPosY`=%f, `IntPosZ`=%f, `IntPosA`=%f WHERE `rID`=%d", RusunData[id][rusunOwner], RusunData[id][rusunOwnerID], RusunData[id][rusunPrice],
    RusunData[id][rusunName], RusunData[id][rusunInteriorInt], RusunData[id][rusunInterior], RusunData[id][rusunWorld], RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2], RusunData[id][rusunExtPos][3],
    RusunData[id][rusunIntPos][0], RusunData[id][rusunIntPos][1], RusunData[id][rusunIntPos][2], RusunData[id][rusunIntPos][3], id);
    mysql_tquery(g_SQL, query);
    return 1;
}

Rusun_Refresh(id)
{
    if(id != -1)
    {
        if(DestroyDynamic3DTextLabel(RusunData[id][rusunExtLabel])) RusunData[id][rusunExtLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
        if(DestroyDynamic3DTextLabel(RusunData[id][rusunIntLabel])) RusunData[id][rusunIntLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
        if(DestroyDynamicPickup(RusunData[id][rusunPickup])) RusunData[id][rusunPickup] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;

        if(RusunData[id][rusunExtPos][0] != 0.0)
        {
            RusunData[id][rusunPickup] = CreateDynamicPickup(19524, 23, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2], RusunData[id][rusunWorld], RusunData[id][rusunInterior], -1, 2.0);
            RusunData[id][rusunExtLabel] = CreateDynamic3DTextLabel("[Press "GREEN"Y"WHITE" to open menu]", -1, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2] + 0.35, 2.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, RusunData[id][rusunWorld], RusunData[id][rusunInterior], -1, 2.0, -1, 0);
        }

        if(RusunData[id][rusunIntPos][0] != 0.0)
        {
            RusunData[id][rusunIntLabel] = CreateDynamic3DTextLabel(""RED"[Y]"WHITE" Exit", -1, RusunData[id][rusunIntPos][0], RusunData[id][rusunIntPos][1], RusunData[id][rusunIntPos][2] + 0.35, 2.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
        }
    }
    return 1;
}

Function: Rusun_Load()
{
    new rows = cache_num_rows(), id = -1;
    
    if (rows)
    {
        for (new i; i < rows; i ++) 
        {
            cache_get_value_name_int(i, "rID", id);
            cache_get_value_name(i, "RusunOwner", RusunData[id][rusunOwner]);
            cache_get_value_name(i, "RusunName", RusunData[id][rusunName]);
            cache_get_value_name_int(i, "RusunOwnerID", RusunData[id][rusunOwnerID]);
            cache_get_value_name_int(i, "RusunPrice", RusunData[id][rusunPrice]);
            cache_get_value_name_int(i, "RusunInterior", RusunData[id][rusunInteriorInt]);
            cache_get_value_name_int(i, "RusunExtInterior", RusunData[id][rusunInterior]);
            cache_get_value_name_int(i, "RusunWorld", RusunData[id][rusunWorld]);
            
            cache_get_value_name_float(i, "ExtPosX", RusunData[id][rusunExtPos][0]);
            cache_get_value_name_float(i, "ExtPosY", RusunData[id][rusunExtPos][1]);
            cache_get_value_name_float(i, "ExtPosZ", RusunData[id][rusunExtPos][2]);
            cache_get_value_name_float(i, "ExtPosA", RusunData[id][rusunExtPos][3]);
            
            cache_get_value_name_float(i, "IntPosX", RusunData[id][rusunIntPos][0]);
            cache_get_value_name_float(i, "IntPosY", RusunData[id][rusunIntPos][1]);
            cache_get_value_name_float(i, "IntPosZ", RusunData[id][rusunIntPos][2]);
            cache_get_value_name_float(i, "IntPosA", RusunData[id][rusunIntPos][3]);

            Rusun_Refresh(id);
            Iter_Add(Rusun, id);
        }
        printf("[Dynamic Rusun]: Total number of Rusun loaded: %d", rows);
    }
    return 1;
}

CMD:addapartment(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

    new id = Iter_Free(Rusun);
    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You can't add any more flats!");
    
    new
        price,
        name[125],
        Float:x,
        Float:y,
        Float:z,
        Float:a;
    
    if(sscanf(params, "ds[125]", price, name)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addapartment [price for 30 days] [flat name]");
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, a);

    format(RusunData[id][rusunName], sizeof(name), name);
    format(RusunData[id][rusunOwner], 16, "N/A");
    RusunData[id][rusunOwnerID] = 0;
    RusunData[id][rusunPrice] = price;
    RusunData[id][rusunExtPos][0] = x;
    RusunData[id][rusunExtPos][1] = y;
    RusunData[id][rusunExtPos][2] = z;
    RusunData[id][rusunExtPos][3] = a;
    RusunData[id][rusunIntPos][0] = 2233.7258;
    RusunData[id][rusunIntPos][1] = -1115.1895;
    RusunData[id][rusunIntPos][2] = 1050.8828;
    RusunData[id][rusunIntPos][3] = 0.1506;
    RusunData[id][rusunInteriorInt] = 5;
    RusunData[id][rusunInterior] = GetPlayerInterior(playerid);
    RusunData[id][rusunWorld] = GetPlayerVirtualWorld(playerid);
    
    Rusun_Refresh(id);
    Iter_Add(Rusun, id);

    new query[596];
    mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `Dynamic_Apartment` SET `rID`=%d, `RusunOwner`='%s', `RusunOwnerID`=%d, `RusunPrice`=%d, `RusunName`='%s', `ExtPosX`=%f, `ExtPosY`=%f, `ExtPosZ`=%f, `ExtPosA`=%f,\
    `IntPosX`=%f, `IntPosY`=%f, `IntPosZ`=%f, `IntPosA`=%f, `RusunInterior`=%d", id, RusunData[id][rusunOwner], RusunData[id][rusunOwnerID], RusunData[id][rusunPrice], RusunData[id][rusunName], RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2], RusunData[id][rusunExtPos][3],
    RusunData[id][rusunIntPos][0], RusunData[id][rusunIntPos][1], RusunData[id][rusunIntPos][2], RusunData[id][rusunIntPos][3], RusunData[id][rusunInteriorInt]);
    mysql_tquery(g_SQL, query, "OnRusunCreated", "dd", playerid, id);
    return 1;
}

forward OnRusunCreated(playerid, id);
public OnRusunCreated(playerid, id)
{
    Rusun_Save(id);
    Info(playerid, "You created Dynamic Rusun ID: %d with Name: %s", id, RusunData[id][rusunName]);
    return 1;
}

CMD:gotoapartment(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

    new id;
    if(id < 0 || id >= MAX_DYNAMIC_RUSUN) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Apartment ID!");
    if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotoapartment [id]");
    if(!Iter_Contains(Rusun, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Apartment ID does not exist!");

    Info(playerid, "You have teleported to Dynamic Apartment ID: %d", id);
    SetPlayerPosition(playerid, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2], RusunData[id][rusunExtPos][3]);
    SetPlayerInterior(playerid, RusunData[id][rusunInterior]);
    SetPlayerVirtualWorld(playerid, RusunData[id][rusunWorld]);
    AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
    return 1;
}

CMD:editapartment(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

    static
        id,
        option[24],
        nextParams[125];
    
    if(sscanf(params, "ds[24]S()[125]", id, option, nextParams)) 
    {
        Syntax(playerid, "/editapartment [id] [option] (location, price, reset, delete)");
        return 1;
    }
    if(id < 0 || id >= MAX_DYNAMIC_RUSUN) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Apartment ID!");
    if(!Iter_Contains(Rusun, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Apartment ID does not exist!");

    if(!strcmp(option, "location", true))
    {
        GetPlayerPos(playerid, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2]);
        GetPlayerFacingAngle(playerid, RusunData[id][rusunExtPos][3]);

        Rusun_Refresh(id);
        Rusun_Save(id);
        Info(playerid, "You have changed the exterior position of Dynamic Apartment ID: %d", id);
    }
    else if(!strcmp(option, "price", true))
    {
        new value;
        if(sscanf(nextParams, "d", value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/editapartment [id] [price] [price for 30 days]");

        RusunData[id][rusunPrice] = value;
        Rusun_Refresh(id);
        Rusun_Save(id);
        Info(playerid, "You have changed the price of Dynamic Apartment ID %d to "GREEN"%s", id, FormatMoney(value));
    }
    else if(!strcmp(option, "reset", true))
    {
        new playerName[24];
        foreach(new i : Player) if (IsPlayerConnected(i))
        {
            GetPlayerName(i, playerName, MAX_PLAYER_NAME);

            if(strfind(AccountData[i][pName], playerName, true) != -1)
            {
                AccountData[i][pOwnedRusun] = -1;
            }
        }
        mysql_tquery(g_SQL, sprintf("UPDATE `player_characters` SET `Char_HasRusunID`=-1 WHERE `pID`=%d", RusunData[id][rusunOwnerID]));
        Rusun_Reset(id);
        Rusun_Refresh(id);
        Rusun_Save(id);
        Info(playerid, "You have reset Dynamic Apartment ID %d", id);
    }
    else if(!strcmp(option, "delete", true))
    {
        new playerName[32];
        foreach(new i : Player) if (IsPlayerConnected(i))
        {
            GetPlayerName(i, playerName, MAX_PLAYER_NAME);
            
            if(strfind(AccountData[i][pName], playerName, true) != -1)
            {
                AccountData[i][pOwnedRusun] = -1;
            }
        }
        mysql_tquery(g_SQL, sprintf("UPDATE `player_characters` SET `Char_HasRusunID`=-1 WHERE `pID`=%d", RusunData[id][rusunOwnerID]));

        if(DestroyDynamicPickup(RusunData[id][rusunPickup])) RusunData[id][rusunPickup] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
        if(DestroyDynamic3DTextLabel(RusunData[id][rusunExtLabel])) RusunData[id][rusunExtLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
        if(DestroyDynamic3DTextLabel(RusunData[id][rusunIntLabel])) RusunData[id][rusunIntLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
        
        RusunData[id][rusunExtPos][0] = RusunData[id][rusunExtPos][1] = RusunData[id][rusunExtPos][2] = RusunData[id][rusunExtPos][3] = 0;
        RusunData[id][rusunIntPos][0] = RusunData[id][rusunIntPos][1] = RusunData[id][rusunIntPos][2] = RusunData[id][rusunIntPos][3] = 0;
        RusunData[id][rusunPrice] = RusunData[id][rusunInterior] = RusunData[id][rusunInteriorInt] = RusunData[id][rusunWorld] = 0;
        
        Iter_Remove(Rusun, id);
        Rusun_Reset(id);
        Rusun_Refresh(id);
        Rusun_Save(id);

        new query[178];
        mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `Dynamic_Apartment` WHERE `rID`=%d", id);
        mysql_tquery(g_SQL, query);
    }
    return 1;
}

/* Hook System */
hook OnPlayerConnect(playerid)
{
    pTimerRusun[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerRusun[playerid]);
    pTimerRusun[playerid] = -1;
    return 1;
}

hook OnGameModeInit()
{
    CreateDynamicPickup(1275, 23, 2234.7104, -1106.1246, 1050.8828, -1, 5, -1, 10.0);
    CreateDynamic3DTextLabel("[Press "GREEN"Y"WHITE" to open the safe]", -1, 2234.7104, -1106.1246, 1050.8828, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pInRusun] != -1 && IsPlayerInRangeOfPoint(playerid, 1.5, RusunData[AccountData[playerid][pInRusun]][rusunIntPos][0], RusunData[AccountData[playerid][pInRusun]][rusunIntPos][1], RusunData[AccountData[playerid][pInRusun]][rusunIntPos][2]))
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
            AccountData[playerid][ActivityTime] = 1;
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "EXITING");
            ShowProgressBar(playerid);
            
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            pTimerRusun[playerid] = SetTimerEx("OutOfRusun", 1000, true, "dd", playerid, AccountData[playerid][pInRusun]);
        }

        if(IsPlayerInRangeOfPoint(playerid, 1.5, 2234.7104, -1106.1246, 1050.8828) && GetPlayerVirtualWorld(playerid) == AccountData[playerid][pInRusun])
        {
            ShowPlayerDialog(playerid, DIALOG_RUSUN_BRANKAS, DIALOG_STYLE_LIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", RusunData[AccountData[playerid][pInRusun]][rusunName]),
            "Invite\
            \n"GRAY"Clothing\
            \nDiscard Clothes\
            \n"GRAY"Safe", "Select", "Cancel");
        }

        new rsid = RusunNearest(playerid), srss[258];
        if(rsid != -1)
        {
            if(RusunData[rsid][rusunOwnerID] != 0)
            {
                if(RusunData[rsid][rusunOwnerID] != AccountData[playerid][pID])
                {
                    PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", RusunData[rsid][rusunName]),
                    "Already owned by another citizen!", "Close", "");
                }
                else
                {
                    AccountData[playerid][pInRusun] = rsid;
                    ShowPlayerDialog(playerid, DIALOG_RUSUN_OWNED, DIALOG_STYLE_LIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", RusunData[rsid][rusunName]),
                    "Enter\
                    \n"GRAY"Check rental status", "Select", "Cancel");
                }
            }
            else
            {
                AccountData[playerid][pInRusun] = rsid;
                format(srss, sizeof(srss), "Rent\t"GREEN"%s / month", FormatMoney(RusunData[rsid][rusunPrice]));
                ShowPlayerDialog(playerid, DIALOG_RUSUN, DIALOG_STYLE_TABLIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", RusunData[rsid][rusunName]),
                srss, "Select", "Cancel");
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_RUSUN)
    {
        if(!response) 
        {
            AccountData[playerid][pInRusun] = -1;
            return 1;    
        }
        new id = AccountData[playerid][pInRusun];

        if(AccountData[playerid][pOwnedRusun] == 1)
        {
            AccountData[playerid][pInRusun] = -1;
            ShowTDN(playerid, NOTIFICATION_ERROR, "You have already rented a flat!");
            return 1;
        }
        
        if(AccountData[playerid][pMoney] < RusunData[id][rusunPrice])
        {
            AccountData[playerid][pInRusun] = -1;
            ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
            return 1;
        }

        TakePlayerMoneyEx(playerid, RusunData[id][rusunPrice]);
        GetPlayerName(playerid, RusunData[id][rusunOwner], MAX_PLAYER_NAME);
        RusunData[id][rusunOwnerID] = AccountData[playerid][pID];
        AccountData[playerid][pOwnedRusun] = true;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully rented the flat");

        Rusun_Refresh(id);
        Rusun_Save(id);
    }
    else if(dialogid == DIALOG_RUSUN_OWNED)
    {
        if(!response)
        {
            AccountData[playerid][pInRusun] = -1;
            ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            return 1;
        }
        new rsid = AccountData[playerid][pInRusun];

        if(AccountData[playerid][pInjured]) 
        {
            AccountData[playerid][pInRusun] = -1;
            ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            return 1;
        }

        switch(listitem)
        {
            case 0: //entering
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
                AccountData[playerid][ActivityTime] = 1;
                PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "ENTERING");
                ShowProgressBar(playerid);

                ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                pTimerRusun[playerid] = SetTimerEx("EnteringRusun", 1000, true, "dd", playerid, rsid);
            }
            case 1: //cek status sewa
            {
                RemainingTime(playerid);
            }
        }
    }
    else if(dialogid == DIALOG_RUSUN_BRANKAS)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        switch(listitem)
        {
            case 0:
            {
                new id = Rusun_Inside(playerid), frmxt[125], count = 0;
                foreach(new i : Player) if (i != playerid) if(IsPlayerInRangeOfPoint(i, 2.0, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2]))
                {
                    format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
                    ListedRusunInvite[playerid][count++] = i;
                }

                if(count == 0)
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Friend",
                    "There are no players near your flat door!", "Close", "");
                }

                ShowPlayerDialog(playerid, DIALOG_RUSUN_INVITE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Friend", frmxt, "Select", "Cancel");
            }
            case 1:
            {
                ShowPlayerClothes(playerid);
            }
            case 2:
            {
                DropClothesPlayer(playerid);
            }
            case 3:
            {
                ShowPlayerDialog(playerid, DIALOG_RUSUN_BROPTION, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
                "Store Item\n"GRAY"Retrieve Item", "Select", "Cancel");
            }
        }
    }
    else if(dialogid == DIALOG_RUSUN_BROPTION)
    {
        if(!response) 
        {
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }
        new id = Rusun_Inside(playerid);

        if(id == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside a flat!");
        }

        switch(listitem)
        {
            case 0: //deposit
            {
                RusunBrankas[playerid][rusunbrankasID] = 0;
                RusunBrankas[playerid][rusunbrankasTemp] = EOS;
                RusunBrankas[playerid][rusunbrankasModel] = 0;
                RusunBrankas[playerid][rusunbrankasQuant] = 0;

                new str[1218], amounts, itemname[32], tss[128];
                format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/80kg)\n", AccountData[playerid][pRusunCapacity]);
                mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
                mysql_query(g_SQL, tss);
                if(cache_num_rows() > 0)
                {
                    for(new x; x < cache_num_rows(); ++x)
                    {
                        cache_get_value_name(x, "invItem", itemname);
                        cache_get_value_name_int(x, "invQuantity", amounts);

                        format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                    }
                    ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe", str, "Select", "Cancel");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
                    "You don't have any items to store!", "Close", "");
                }
            }
            case 1: //withdraw
            {
                new str[2108], amounts, itemname[64], icsr[225];
                format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/80kg)\n", AccountData[playerid][pRusunCapacity]);
                mysql_format(g_SQL, icsr, sizeof(icsr), "SELECT * FROM `player_flatstorage` WHERE `ID`=%d", AccountData[playerid][pID]);
                mysql_query(g_SQL, icsr);
                if(cache_num_rows() > 0)
                {
                    for(new x; x < cache_num_rows(); ++x)
                    {
                        cache_get_value_name(x, "rsItemName", itemname);
                        cache_get_value_name_int(x, "rsItemQuantity", amounts);

                        format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                    }
                    ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe", str, "Select", "Cancel");
                }
                else 
                {
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
                    "There are no items in the safe!", "Close", "");
                }
            }
        }
    }
    else if(dialogid == DIALOG_RUSUN_INVITE)
    {
        if(!response) return 1;

        new targetid = ListedRusunInvite[playerid][listitem], rsid = Rusun_Inside(playerid);
        if(rsid > -1)
        {
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            SetPVarInt(targetid, "RusunInviteID", rsid);
            ShowPlayerDialog(targetid, DIALOG_RUSUN_INVITECONF, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Friend",
            "Someone has invited you to enter their flat", "Accept", "Decline");
        }
    }
    else if(dialogid == DIALOG_RUSUN_INVITECONF)
    {
        if(!response) return 1;
        new rsid = GetPVarInt(playerid, "RusunInviteID");
        if(rsid == -1) return 0;

        if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
        AccountData[playerid][ActivityTime] = 1;
        pTimerRusun[playerid] = SetTimerEx("EnteringRusun", 1000, true, "dd", playerid, rsid);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "ENTERING");
        ShowProgressBar(playerid);
        ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
    }
    else if(dialogid == DIALOG_RUSUNVAULT_DEPOSIT)
    {
        new id = Rusun_Inside(playerid);
        if(id == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside a flat!");
        }

        if(!response)
        {
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        if(listitem == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item!");
        }

        new tss[712];
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            if(listitem >= 0 && listitem < cache_num_rows())
            {
                cache_get_value_name(listitem, "invItem", RusunBrankas[playerid][rusunbrankasTemp]);
                cache_get_value_name_int(listitem, "invModel", RusunBrankas[playerid][rusunbrankasModel]);
                cache_get_value_name_int(listitem, "invQuantity", RusunBrankas[playerid][rusunbrankasQuant]);

                new shstr[529];
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
                shstr, "Input", "Cancel");
            }
        }
    }
    else if(dialogid == DIALOG_RUSUNVAULT_IN)
    {
        new id = Rusun_Inside(playerid);
        if(id == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside a flat!");
        }

        if(!response)
        {
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        new shstr[512];
        if(isnull(inputtext))
        {
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nCannot be empty!\nPlease enter the amount you want to store:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to store:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > RusunBrankas[playerid][rusunbrankasQuant])
        {
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to store:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext);

        if(AccountData[playerid][pRusunCapacity] >= 80)
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your flat's safe is full!");
        
        Inventory_Remove(playerid, RusunBrankas[playerid][rusunbrankasTemp], quantity);
        ShowItemBox(playerid, sprintf("Removed %dx", quantity), RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel]);
        AddCapacityRusun(playerid, RusunBrankas[playerid][rusunbrankasTemp], quantity);

        new invstr[1218];
        mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `player_flatstorage` WHERE `ID`=%d AND `rsItemName`='%s'", AccountData[playerid][pID], RusunBrankas[playerid][rusunbrankasTemp]);
        mysql_query(g_SQL, shstr);
        if(cache_num_rows() > 0)
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `player_flatstorage` SET `rsItemQuantity` = `rsItemQuantity` + %d WHERE `ID`=%d AND `rsItemName`='%s'", quantity, AccountData[playerid][pID], RusunBrankas[playerid][rusunbrankasTemp]);
            mysql_tquery(g_SQL, invstr, "OnRusunDeposit", "d", playerid);
        }
        else
        {
            mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `player_flatstorage` SET `ID`=%d, `rsItemName`='%s', `rsItemModel`=%d, `rsItemQuantity`=%d", AccountData[playerid][pID], RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel], quantity);
            mysql_tquery(g_SQL, invstr, "OnRusunDeposit", "d", playerid);
        }
    }
    else if(dialogid == DIALOG_RUSUNVAULT_WITHDRAW)
    {
        new id = Rusun_Inside(playerid);
        if(id == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside a flat!");
        }

        if(!response)
        {
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        if(listitem == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item!");
        }

        new tss[1218];
        mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `player_flatstorage` WHERE `ID`=%d", AccountData[playerid][pID]);
        mysql_query(g_SQL, tss);
        if(cache_num_rows() > 0)
        {
            if(listitem >= 0 && listitem < cache_num_rows())
            {
                cache_get_value_name_int(listitem, "rsItemID", RusunBrankas[playerid][rusunbrankasID]);
                cache_get_value_name(listitem, "rsItemName", RusunBrankas[playerid][rusunbrankasTemp]);
                cache_get_value_name_int(listitem, "rsItemModel", RusunBrankas[playerid][rusunbrankasModel]);
                cache_get_value_name_int(listitem, "rsItemQuantity", RusunBrankas[playerid][rusunbrankasQuant]);

                new shstr[528];
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nPlease enter the amount you want to retrieve from the safe:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
                shstr, "Input", "Cancel");
            }
        }
    }
    else if(dialogid == DIALOG_RUSUNVAULT_OUT)
    {
        new id = Rusun_Inside(playerid);
        if(id == -1)
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside a flat!");
        }

        if(!response)
        {
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        }

        new shstr[512];
        if(isnull(inputtext))
        {
            format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nCannot be empty!\nPlease enter the amount you want to retrieve from the safe:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(!IsNumeric(inputtext))
        {
            format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nOnly numbers are allowed!\nPlease enter the amount you want to retrieve from the safe:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
            shstr, "Input", "Cancel");
            return 1;
        }

        if(strval(inputtext) < 1 || strval(inputtext) > RusunBrankas[playerid][rusunbrankasQuant])
        {
            format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount in safe: %d\nInvalid amount!\nPlease enter the amount you want to retrieve from the safe:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            ShowPlayerDialog(playerid, DIALOG_RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe",
            shstr, "Input", "Cancel");
            return 1;
        }

        new quantity = strval(inputtext), tss[155];
        if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

        RusunBrankas[playerid][rusunbrankasQuant] -= quantity;
        if(RusunBrankas[playerid][rusunbrankasQuant] > 0)
        {
            mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_flatstorage` SET `rsItemQuantity`=%d WHERE `rsItemID`=%d", RusunBrankas[playerid][rusunbrankasQuant], RusunBrankas[playerid][rusunbrankasID]);
            mysql_tquery(g_SQL, tss);
        } 
        else 
        {
            mysql_format(g_SQL, tss, sizeof(tss), "DELETE FROM `player_flatstorage` WHERE `rsItemID`=%d", RusunBrankas[playerid][rusunbrankasID]);
            mysql_tquery(g_SQL, tss);
        }
        Inventory_Add(playerid, RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel], quantity);
        ShowItemBox(playerid, sprintf("Received %dx", quantity), RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel]);
        ReduceCapacityRusun(playerid, RusunBrankas[playerid][rusunbrankasTemp], quantity);

        RusunBrankas[playerid][rusunbrankasID] = 0;
        RusunBrankas[playerid][rusunbrankasTemp] = EOS;
        RusunBrankas[playerid][rusunbrankasModel] = 0;
        RusunBrankas[playerid][rusunbrankasQuant] = 0;
    }
    return 1;
}

/* Other Functions */
forward EnteringRusun(playerid, id);
public EnteringRusun(playerid, id)
{
    if(id == -1)
        return 0;
    
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInRangeOfPoint(playerid, 1.5, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2]))
    {
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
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
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 5)
    {
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        Player_ToggleTelportAntiCheat(playerid, false);
        SetPlayerPositionEx(playerid, RusunData[id][rusunIntPos][0], RusunData[id][rusunIntPos][1], RusunData[id][rusunIntPos][2], RusunData[id][rusunIntPos][3], 6000);
        SetPlayerInterior(playerid, RusunData[id][rusunInteriorInt]);
        SetPlayerVirtualWorld(playerid, id);
        AccountData[playerid][pInRusun] = id;
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue; 
        progressvalue = AccountData[playerid][ActivityTime]*103/5;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward OutOfRusun(playerid, id);
public OutOfRusun(playerid, id)
{
    if(id == -1)
        return 0;
    
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInRangeOfPoint(playerid, 1.5, RusunData[id][rusunIntPos][0], RusunData[id][rusunIntPos][1], RusunData[id][rusunIntPos][2]))
    {
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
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
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 5)
    {
        KillTimer(pTimerRusun[playerid]);
        pTimerRusun[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        Player_ToggleTelportAntiCheat(playerid, false);
        if(AccountData[playerid][pInRusun] != -1)
        {
            SetPlayerPositionEx(playerid, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2], RusunData[id][rusunExtPos][3], 6000);
            SetPlayerInteriorEx(playerid, RusunData[id][rusunInterior]);
            SetPlayerVirtualWorldEx(playerid, 0);
            AccountData[playerid][pInRusun] = -1;
        }
        else
        {
            SetPlayerPositionEx(playerid, RusunData[id][rusunExtPos][0], RusunData[id][rusunExtPos][1], RusunData[id][rusunExtPos][2], RusunData[id][rusunExtPos][3], 6000);
            SetPlayerInteriorEx(playerid, 0);
            SetPlayerVirtualWorldEx(playerid, 0);
            AccountData[playerid][pInRusun] = -1;
        }

        SetCameraBehindPlayer(playerid);
        SetPlayerWeather(playerid, WorldWeather);
        Player_ToggleTelportAntiCheat(playerid, true);
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/5;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

/* Storage system */
forward OnRusunDeposit(playerid);
public OnRusunDeposit(playerid)
{
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    RusunBrankas[playerid][rusunbrankasID] = 0;
    RusunBrankas[playerid][rusunbrankasTemp] = EOS;
    RusunBrankas[playerid][rusunbrankasModel] = 0;
    RusunBrankas[playerid][rusunbrankasQuant] = 0;
    return 1;
}

AddCapacityRusun(playerid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.06;
    }
    else if(!strcmp(item, "Wood Piece"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Packaged Wood"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Live Chicken"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.15;
    }
    else if(!strcmp(item, "Cut Chicken"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Meat"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.02;
    }
    else if(!strcmp(item, "Horn"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.03;
    }
    else if(!strcmp(item, "Leather"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Aluminium"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.015;
    }
    else if(!strcmp(item, "Spray Can"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pRusunCapacity] += quantity*0.006;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_characters` SET `Char_RusunStorage`=%f WHERE `pID`=%d", AccountData[playerid][pRusunCapacity], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}

ReduceCapacityRusun(playerid, const item[], quantity)
{
    if(!strcmp(item, "Fried Rice"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Coffee"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Dirty Stone"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Coconut Rice"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cannabis"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Clean Stone"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.030;
    }
    else if(!strcmp(item, "Mineral Water"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iron"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Copper"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Diamond"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Gold"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Smartphone"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Radio"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Wood"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.06;
    }
    else if(!strcmp(item, "Wood Piece"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Packaged Wood"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Marijuana"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Thread"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Cloth"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Clothing"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Bandage"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Medkit"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Alprazolam"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Live Chicken"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.15;
    }
    else if(!strcmp(item, "Cut Chicken"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.10;
    }
    else if(!strcmp(item, "Packaged Chicken"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Food Waste"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Vest"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Bottle"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Petrol"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Pure Oil"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "GAS"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.60;
    }
    else if(!strcmp(item, "Fish"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Cigarette"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fishing Rod"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.08;
    }
    else if(!strcmp(item, "Bait"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Shark"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.90;
    }
    else if(!strcmp(item, "Turtle"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.80;
    }
    else if(!strcmp(item, "Freshwater Fish"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Jerry Can"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.25;
    }
    else if(!strcmp(item, "Tools Kit"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.30;
    }
    else if(!strcmp(item, "Repair Kit"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.35;
    }
    else if(!strcmp(item, "Crowbar"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "T-Wrench"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Pecel Rice"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Spicy Porridge"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Iced Tea"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Apple Juice"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boombox"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.20;
    }
    else if(!strcmp(item, "Kebab"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Meatball"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Choco Drink"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Orange Tea"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Raw Milk"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Processed Milk"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Fresh Milk"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Chili"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "SaltCrystal"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Sugarcane"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Rice"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Chili Sauce"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Sugar"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Salt"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Meat"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.02;
    }
    else if(!strcmp(item, "Horn"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.03;
    }
    else if(!strcmp(item, "Leather"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Feather"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.01;
    }
    else if(!strcmp(item, "Boxmats"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.04;
    }
    else if(!strcmp(item, "Steel"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.05;
    }
    else if(!strcmp(item, "Material"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Glass"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Rubber"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.006;
    }
    else if(!strcmp(item, "Plastic"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Aluminium"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Backpack"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.50;
    }
    else if(!strcmp(item, "Mask"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Metal Plate"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.025;
    }
    else if(!strcmp(item, "Lighter"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Rice Seeds"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "SugarcaneSeeds"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Chili Seeds"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.015;
    }
    else if(!strcmp(item, "Spray Can"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.005;
    }
    else if(!strcmp(item, "Uranium ACD"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.020;
    }
    else if(!strcmp(item, "Uranium"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.010;
    }
    else if(!strcmp(item, "Flashlight"))
    {
        AccountData[playerid][pRusunCapacity] -= quantity*0.006;
    }
    if(AccountData[playerid][pRusunCapacity] < 0) {
        AccountData[playerid][pRusunCapacity] = 0;
    }
    new sctr[596];
    mysql_format(g_SQL, sctr, sizeof(sctr), "UPDATE `player_characters` SET `Char_RusunStorage`=%f WHERE `pID`=%d", AccountData[playerid][pRusunCapacity], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, sctr);
    return 1;
}
