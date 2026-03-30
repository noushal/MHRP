#include <YSI\y_hooks>

enum _:EFarmerData
{
    STREAMER_TAG_MAP_ICON:FarmerIcon[3],
    STREAMER_TAG_3D_TEXT_LABEL:FarmerOlahLabel,
    STREAMER_TAG_3D_TEXT_LABEL:FarmerStoreLabel,
    STREAMER_TAG_AREA:FarmerOlahArea,
};
new PlayerFarmerVars[MAX_PLAYERS][_:EFarmerData];

enum _:EWeedData
{
    weedID,
    weedType,
    bool: weedExists,
    bool: weedHarvest,
    Float: weedPos[3],
    weedTime,
    STREAMER_TAG_OBJECT: weedObject,
    STREAMER_TAG_AREA: weedArea,
};
new WeedData[MAX_WEED][_:EWeedData];

new pTimerHarvest[MAX_PLAYERS] = {-1, ...};
new pTimerOlah[MAX_PLAYERS] = {-1, ...};
new PlayerText: WeedInfoTD[MAX_PLAYERS][1];

LoadVarsFarmer(playerid)
{
    UnloadVarsFarmer(playerid);

    PlayerFarmerVars[playerid][FarmerOlahArea] = CreateDynamicSphere(3.9224, 66.8390, 3.1172, 2.0, -1, -1, playerid);
    PlayerFarmerVars[playerid][FarmerIcon][0] = CreateDynamicMapIcon(-550.636, -184.643, 78.4062, 62, -1, -1, -1, playerid, 8000.0, MAPICON_GLOBAL);
    PlayerFarmerVars[playerid][FarmerIcon][1] = CreateDynamicMapIcon(3.9224, 66.8390, 3.1172, 62, -1, -1, -1, playerid, 8000.0, MAPICON_GLOBAL);
    PlayerFarmerVars[playerid][FarmerIcon][2] = CreateDynamicMapIcon(-376.1269, -1439.9231, 25.7266, 62, -1, -1, -1, playerid, 8000.0, MAPICON_GLOBAL);
    PlayerFarmerVars[playerid][FarmerOlahLabel] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Process Plant", -1, 3.9224, 66.8390, 3.1172 + 0.25, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, playerid);
    PlayerFarmerVars[playerid][FarmerStoreLabel] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Buy Seeds", -1, -547.7806, -185.1288, 78.4063, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, -1, -1, playerid);
}

UnloadVarsFarmer(playerid)
{   
    if(DestroyDynamic3DTextLabel(PlayerFarmerVars[playerid][FarmerOlahLabel]))
        PlayerFarmerVars[playerid][FarmerOlahLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
        
    if(DestroyDynamic3DTextLabel(PlayerFarmerVars[playerid][FarmerStoreLabel]))
        PlayerFarmerVars[playerid][FarmerStoreLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    
    forex(x, 3)
    {
        if(DestroyDynamicMapIcon(PlayerFarmerVars[playerid][FarmerIcon][x]))
            PlayerFarmerVars[playerid][FarmerIcon][x] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
    }
    return 1;
}

stock IsALadangField(playerid)
{
    if(IsPlayerInDynamicArea(playerid, AreaData[areaLadang]))
        return 1;
    
    return 0;
}

stock IsPlayerStandInPlant(playerid, range)
{
    if(!IsPlayerConnected(playerid))
        return 0;
    
    for(new i = 0; i < MAX_WEED; i ++) if (WeedData[i][weedExists])
    {
        if(IsPlayerInRangeOfPoint(playerid, range, WeedData[i][weedPos][0], WeedData[i][weedPos][1], WeedData[i][weedPos][2]))
        {
            return i;
        }
    }
    return -1;
}

stock Weed_Delete(id)
{
    if(!WeedData[id][weedExists])
        return 0;
    
    mysql_tquery(g_SQL, sprintf("DELETE FROM `weeds` WHERE `ID` = '%d'", WeedData[id][weedID]));

    if(DestroyDynamicObject(WeedData[id][weedObject]))
        WeedData[id][weedObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
    
    if(DestroyDynamicArea(WeedData[id][weedArea]))
        WeedData[id][weedArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    
    WeedData[id][weedExists] = false;
    WeedData[id][weedType] = 0;
    WeedData[id][weedID] = 0;
    return 1;
}

forward HarvestWeed(playerid, wid);
public HarvestWeed(playerid, wid)
{
    if(!WeedData[wid][weedExists])
        return 0;
    
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerHarvest[playerid]);
        pTimerHarvest[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, WeedData[wid][weedArea]))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near the plant!");
        KillTimer(pTimerHarvest[playerid]);
        pTimerHarvest[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        WeedData[wid][weedHarvest] = false;
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTimerHarvest[playerid]);
        pTimerHarvest[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        WeedData[wid][weedHarvest] = false;
        return 0;
    }

    if(GetPlayerWeapon(playerid) != WEAPON_KNIFE)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are not holding a knife!");
        KillTimer(pTimerHarvest[playerid]);
        pTimerHarvest[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        WeedData[wid][weedHarvest] = false;
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerHarvest[playerid]);
        pTimerHarvest[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        new rands = RandomEx(10, 15);
        if(WeedData[wid][weedType] == 1) //Rice
        {
            Inventory_Add(playerid, "Rice", 804, rands);
            ShowItemBox(playerid, sprintf("Received %dx", rands), "Rice", 804);
        }
        else if(WeedData[wid][weedType] == 2) // Sugarcane
        {
            Inventory_Add(playerid, "Sugarcane", 806, rands);
            ShowItemBox(playerid, sprintf("Received %dx", rands), "Sugarcane", 806);
        }
        else if(WeedData[wid][weedType] == 3) // Cabai
        {
            Inventory_Add(playerid, "Chili", 2253, rands);
            ShowItemBox(playerid, sprintf("Received %dx", rands), "Chili", 2253);
        }
        Weed_Delete(wid);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        static Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

stock Weed_Nearest(playerid)
{
    forex(i, MAX_WEED) if (WeedData[i][weedExists])
    {
        if(IsPlayerInDynamicArea(playerid, WeedData[i][weedArea]))
        {
            return i;
        }
    }
    return -1;
}

stock Weed_Count()
{
    new count = 0;
    forex(i, MAX_WEED) if(WeedData[i][weedExists])
    {
        count++;
    }
    return count;
}

FUNC::PlantWeed(playerid, type)
{
    if(Weed_Count() >= MAX_WEED)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "The field has reached the maximum plant limit! (M: 1000)");
    
    ClearAnimations(playerid, 1);
    Weed_Create(playerid, type);

    static Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    Streamer_UpdateEx(playerid, x, y, z);
    return 1;
}

stock Weed_Create(playerid, type)
{
    new Float:x, Float:y, Float:z;
    if(GetPlayerPos(playerid, x, y, z))
    {
        forex(i, MAX_WEED) if(!WeedData[i][weedExists])
        {
            WeedData[i][weedExists] = true;
            WeedData[i][weedPos][0] = x;
            WeedData[i][weedPos][1] = y;
            WeedData[i][weedPos][2] = z;
            WeedData[i][weedTime] = 300;
            WeedData[i][weedType] = type;
            WeedData[i][weedHarvest] = false;

            Weed_Refresh(i);

            new query[178];
            mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `weeds` (`Time`) VALUES ('%d')", WeedData[i][weedTime]);
            mysql_tquery(g_SQL, query, "OnWeedCreated", "d", i);    
            return i;
        }
    }
    return -1;
}

FUNC::OnWeedCreated(id)
{
    WeedData[id][weedID] = cache_insert_id();
    Weed_Save(id);
}

stock Weed_Refresh(plantid)
{
    if(plantid != -1 && WeedData[plantid][weedExists])
    {
        if(DestroyDynamicObject(WeedData[plantid][weedObject]))
            WeedData[plantid][weedObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
        
        if(DestroyDynamicArea(WeedData[plantid][weedArea]))
            WeedData[plantid][weedArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
        
        
        if(WeedData[plantid][weedType] == 1) //Rice
        {
            WeedData[plantid][weedObject] = CreateDynamicObject(804, WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2] + 0.10, 0.0, 0.0, 0.0, -1, -1);
            WeedData[plantid][weedArea] = CreateDynamicSphere( WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2], 1.5);
        }
        else if(WeedData[plantid][weedType] == 2) //Sugarcane
        {
            WeedData[plantid][weedObject] = CreateDynamicObject(806, WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2] + 0.25, 0.0, 0.0, 0.0, -1, -1);
            WeedData[plantid][weedArea] = CreateDynamicSphere( WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2], 1.5);
        }
        else if(WeedData[plantid][weedType] == 3) //cabai
        {
            WeedData[plantid][weedObject] = CreateDynamicObject(2253, WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2] - 0.85, 0.0, 0.0, 0.0, -1, -1);
            WeedData[plantid][weedArea] = CreateDynamicSphere( WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2], 1.5);
        }
        else if(WeedData[plantid][weedType] == 4) //Salt
        {
            WeedData[plantid][weedObject] = CreateDynamicObject(1611, WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2] - 0.95, 0.0, 0.0, 0.0, -1, -1);
            WeedData[plantid][weedArea] = CreateDynamicSphere( WeedData[plantid][weedPos][0], WeedData[plantid][weedPos][1], WeedData[plantid][weedPos][2], 1.5);
        }
    }
    return 1;
}

forward Weed_Load();
public Weed_Load()
{
    new rows = cache_num_rows();
    if(rows)
    {
        forex(i, rows)
        {
            WeedData[i][weedExists] = true;

            WeedData[i][weedID] = cache_get_field_int(i, "ID");
            WeedData[i][weedType] = cache_get_field_int(i, "Type");
            WeedData[i][weedTime] = cache_get_field_int(i, "Time");
            WeedData[i][weedPos][0] = cache_get_field_float(i, "PosX");
            WeedData[i][weedPos][1] = cache_get_field_float(i, "PosY");
            WeedData[i][weedPos][2] = cache_get_field_float(i, "PosZ");
        
            Weed_Refresh(i);
        }
        printf("[Farmer's Field]: Number of farmer's field plants loaded: %d", rows);
    }
}

stock Weed_Save(id)
{
    new query[596];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `weeds` SET ");
    mysql_format(g_SQL, query, sizeof(query), "%s`PosX`='%f', ", query, WeedData[id][weedPos][0]);
    mysql_format(g_SQL, query, sizeof(query), "%s`PosY`='%f', ", query, WeedData[id][weedPos][1]);
    mysql_format(g_SQL, query, sizeof(query), "%s`PosZ`='%f', ", query, WeedData[id][weedPos][2]);
    mysql_format(g_SQL, query, sizeof(query), "%s`Time`='%d', ", query, WeedData[id][weedTime]);
    mysql_format(g_SQL, query, sizeof(query), "%s`Type`='%d' ", query, WeedData[id][weedType]);
    mysql_format(g_SQL, query, sizeof(query), "%sWHERE `ID` = '%d'", query, WeedData[id][weedID]);
    mysql_query(g_SQL, query, true);
    return 1;
}

stock GetNameWeed(wid)
{
    new shstr[125];
    if(wid != -1)
    {
        if(WeedData[wid][weedType] == 1)
        {
            shstr = "Rice Plant";
        }
        else if(WeedData[wid][weedType] == 2)
        {
            shstr = "Sugarcane Plant";
        }
        else if(WeedData[wid][weedType] == 3)
        {
            shstr = "Chili Plant";
        }
    }
    return shstr;
}

LoadWeedTD(playerid)
{
    WeedInfoTD[playerid][0] = CreatePlayerTextDraw(playerid, 320.000, 351.000, "~w~Waiting_Time:_10~n~~r~NOTE~w~: Wait to continue to the next route");
    PlayerTextDrawLetterSize(playerid, WeedInfoTD[playerid][0], 0.300, 1.500);
    PlayerTextDrawAlignment(playerid, WeedInfoTD[playerid][0], 2);
    PlayerTextDrawColor(playerid, WeedInfoTD[playerid][0], -1);
    PlayerTextDrawSetShadow(playerid, WeedInfoTD[playerid][0], 1);
    PlayerTextDrawSetOutline(playerid, WeedInfoTD[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, WeedInfoTD[playerid][0], 150);
    PlayerTextDrawFont(playerid, WeedInfoTD[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, WeedInfoTD[playerid][0], 1);
    return 1;
}

hook OnPlayerConnect(playerid)
{
    LoadWeedTD(playerid);
    pTimerHarvest[playerid] = -1;
    pTimerOlah[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerHarvest[playerid]);
    KillTimer(pTimerOlah[playerid]);
    pTimerHarvest[playerid] = -1;
    pTimerOlah[playerid] = -1;
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInRangeOfPoint(playerid, 2.0, -547.7806, -185.1288, 78.4063))
        {
            ShowPlayerDialog(playerid, DIALOG_BUY_SEEDS, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY"WHITE" - Buy Seeds",
            "Seed Type\tPrice\
            \nChili\t"DARKGREEN"$7\
            \nSugarcane\t"DARKGREEN"$10\
            \nPaddy\t"DARKGREEN"$8", "Select", "Cancel");
        }

        if(IsPlayerInDynamicArea(playerid, PlayerFarmerVars[playerid][FarmerOlahArea]))
        {
            if(GetPlayerJob(playerid) == JOB_FARMER)
            {
                ShowPlayerDialog(playerid, DIALOG_FARMER_OLAH, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Olah Tanaman",
                "Item\tReqruitment\
                \nChili Sauce\tChili: 4 | Bottle: 1\
                \n"GRAY"Rice\t"GRAY"Rice: 4 | Cloth: 1\
                \nSugar\tSugarcane: 4 | Cloth: 1\
                \n"GRAY"Salt\t"GRAY"SaltCrystal: 4 | Bottle: 1", "Select", "Cancel");
            }
        }
    }
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT && GetPlayerJob(playerid) == JOB_FARMER)
    {
        new wid = Weed_Nearest(playerid);
        if(wid != -1 && IsPlayerInDynamicArea(playerid, WeedData[wid][weedArea]))
        {
            if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on foot!");
            if(WeedData[wid][weedTime] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "This plant is not ready to be harvested!");
            if(WeedData[wid][weedHarvest]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This plant is currently being harvested!");
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait until the progress is complete!");
            if(GetPlayerWeapon(playerid) != WEAPON_KNIFE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be holding a knife!");
            
            SetPlayerFace(playerid, WeedData[wid][weedPos][0], WeedData[wid][weedPos][1]);
            ApplyAnimation(playerid, "COP_AMBIENT", "Copbrowse_loop", 4.1, 1, 0, 0, 1, 0, 1);
            WeedData[wid][weedHarvest] = true;
            AccountData[playerid][ActivityTime] = 1;
            pTimerHarvest[playerid] = SetTimerEx("HarvestWeed", 1000, true, "dd", playerid, wid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "HARVESTING");
            ShowProgressBar(playerid);
            SendRPMeAboveHead(playerid, sprintf("harvests %s with hands and a knife", GetNameWeed(wid)), X11_PLUM1);
        }   
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_BUY_SEEDS:
        {
            if(!response) return 1;
            if(!IsPlayerInRangeOfPoint(playerid, 2.0, -547.7806, -185.1288, 78.4063)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the seed purchase location!");
            switch(listitem)
            {
                case 0:// Chili
                {
                    ShowPlayerDialog(playerid, DIALOG_BIBIT_CABE, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Chili Seeds",
                    ""WHITE"You are about to buy "YELLOW"chili seeds"WHITE" for "DARKGREEN"$7/seed\
                    \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
                }
                case 1:// Sugarcane
                {
                    ShowPlayerDialog(playerid, DIALOG_BIBIT_TEBU, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- SugarcaneSeeds",
                    ""WHITE"You are about to buy "YELLOW"SugarcaneSeeds"WHITE" for "DARKGREEN"$10/seed\
                    \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
                }
                case 2:// Rice
                {
                    ShowPlayerDialog(playerid, DIALOG_BIBIT_PADI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Rice Seeds",
                    ""WHITE"You are about to buy "YELLOW"Rice seeds"WHITE" for "DARKGREEN"$8/seed\
                    \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
                }
            }
        }
        case DIALOG_BIBIT_CABE:
        {
            if(!response) return 1;
            
            if(isnull(inputtext))
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_CABE, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Chili Seeds",
                ""WHITE"ERROR: Cannot be empty!\nYou are about to buy "YELLOW"chili seeds"WHITE" for "DARKGREEN"$7/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }

            if(!IsNumeric(inputtext))
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_CABE, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Chili Seeds",
                ""WHITE"ERROR: Only numbers are allowed!\nYou are about to buy "YELLOW"chili seeds"WHITE" for "DARKGREEN"$7/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }

            if(strval(inputtext) < 1 || strval(inputtext) > strval(inputtext) * 7)
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_CABE, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Chili Seeds",
                ""WHITE"ERROR: Invalid amount or not enough money!\nYou are about to buy "YELLOW"chili seeds"WHITE" for "DARKGREEN"$7/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }
            new quantity = strval(inputtext);
            new value = quantity * 7;
            
            if(AccountData[playerid][pMoney] < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
            if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            TakePlayerMoneyEx(playerid, value);

            Inventory_Add(playerid, "Chili Seeds", 2663, quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), "Chili Seeds", 2663);
        }
        case DIALOG_BIBIT_TEBU:
        {
            if(!response) return 1;
            
            if(isnull(inputtext))
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_TEBU, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- SugarcaneSeeds",
                ""WHITE"ERROR: Cannot be empty!\nYou are about to buy "YELLOW"SugarcaneSeeds"WHITE" for "DARKGREEN"$10/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }

            if(!IsNumeric(inputtext))
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_TEBU, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- SugarcaneSeeds",
                ""WHITE"ERROR: Only numbers are allowed!\nYou are about to buy "YELLOW"SugarcaneSeeds"WHITE" for "DARKGREEN"$10/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }

            if(strval(inputtext) < 1 || strval(inputtext) > strval(inputtext) * 10)
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_TEBU, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- SugarcaneSeeds",
                ""WHITE"ERROR: Invalid amount or not enough money!\nYou are about to buy "YELLOW"SugarcaneSeeds"WHITE" for "DARKGREEN"$10/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }
            new quantity = strval(inputtext);
            new value = quantity * 10;
            
            if(AccountData[playerid][pMoney] < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
            if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            TakePlayerMoneyEx(playerid, value);

            Inventory_Add(playerid, "SugarcaneSeeds", 2663, quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), "SugarcaneSeeds", 2663);
        }
        case DIALOG_BIBIT_PADI:
        {
            if(!response) return 1;
            
            if(isnull(inputtext))
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_PADI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Rice Seeds",
                ""WHITE"ERROR: Cannot be empty!\nYou are about to buy "YELLOW"Rice seeds"WHITE" for "DARKGREEN"$8/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }

            if(!IsNumeric(inputtext))
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_PADI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Rice Seeds",
                ""WHITE"ERROR: Only numbers are allowed!\nYou are about to buy "YELLOW"Rice seeds"WHITE" for "DARKGREEN"$8/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }

            if(strval(inputtext) < 1 || strval(inputtext) > strval(inputtext) * 8)
            {
                return ShowPlayerDialog(playerid, DIALOG_BIBIT_PADI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Rice Seeds",
                ""WHITE"ERROR: Invalid amount!\nYou are about to buy "YELLOW"Rice seeds"WHITE" for "DARKGREEN"$8/seed\
                \n"YELLOW"(Enter how many seeds you want to buy):", "Input", "Cancel");
            }
            new quantity = strval(inputtext);
            new value = quantity * 8;
            
            if(AccountData[playerid][pMoney] < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
            if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
            TakePlayerMoneyEx(playerid, value);

            Inventory_Add(playerid, "Rice Seeds", 2663, quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), "Rice Seeds", 2663);
        }
        case DIALOG_FARMER_OLAH:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(GetPlayerJob(playerid) != JOB_FARMER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a farmer!");
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
            switch(listitem)
            {
                case 0: //ChiliSauce
                {
                    if(Inventory_Count(playerid, "Chili") < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough chili!");
                    if(Inventory_Count(playerid, "Bottle") < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough bottles!");

                    AccountData[playerid][ActivityTime] = 1;
                    pTimerOlah[playerid] = SetTimerEx("PlantProcessed", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PROCESSING PLANT");
                    ShowProgressBar(playerid);
                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 1: // Rice
                {
                    if(Inventory_Count(playerid, "Rice") < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Rice!");
                    if(Inventory_Count(playerid, "Cloth") < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough cloth!");

                    AccountData[playerid][ActivityTime] = 1;
                    pTimerOlah[playerid] = SetTimerEx("PlantProcessed", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PROCESSING PLANT");
                    ShowProgressBar(playerid);
                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 2: //Sugar
                {
                    if(Inventory_Count(playerid, "Sugarcane") < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough sugarcane!");
                    if(Inventory_Count(playerid, "Cloth") < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough cloth!");

                    AccountData[playerid][ActivityTime] = 1;
                    pTimerOlah[playerid] = SetTimerEx("PlantProcessed", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PROCESSING PLANT");
                    ShowProgressBar(playerid);
                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 3: // Salt
                {
                    if(Inventory_Count(playerid, "SaltCrystal") < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough SaltCrystal!");
                    if(Inventory_Count(playerid, "Bottle") < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough bottles!");

                    AccountData[playerid][ActivityTime] = 1;
                    pTimerOlah[playerid] = SetTimerEx("PlantProcessed", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PROCESSING PLANT");
                    ShowProgressBar(playerid);
                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
            }
            AccountData[playerid][pTempOlah] = listitem;
        }
    }
    return 1;
}

ptask WeedUpdate[1000](playerid)
{
    forex(i, MAX_WEED) if (WeedData[i][weedExists])
    {
        new times[3];
        if(WeedData[i][weedTime] > 0)
        {
            WeedData[i][weedTime] --;
            GetElapsedTime(WeedData[i][weedTime], times[0], times[1], times[2]);
            if(!WeedData[i][weedTime])
            {
                WeedData[i][weedTime] = 0;
            }
            Weed_Save(i);
        }
    }
    return 1;
}

ptask PlantTimerCheck[1000](playerid)
{
    if(!AccountData[playerid][pSpawned])
        return 0;

    if(IsPlayerStandInPlant(playerid, 2) != -1)
    {
        static 
            hours, minutes, seconds,
            plantid, display[125];
        
        plantid = IsPlayerStandInPlant(playerid, 2);
        GetElapsedTime(WeedData[plantid][weedTime], hours, minutes, seconds);

        if(WeedData[plantid][weedTime] > 0) format(display, sizeof(display), "~y~%s~n~~p~Growth: ~b~%02d:%02d", GetNameWeed(plantid), minutes, seconds);
        else format(display, sizeof(display), "~y~%s~n~~g~Ready to Harvest!", GetNameWeed(plantid));

        PlayerTextDrawSetString(playerid, WeedInfoTD[playerid][0], display);
        PlayerTextDrawShow(playerid, WeedInfoTD[playerid][0]);
    }
    else 
    {
        PlayerTextDrawHide(playerid, WeedInfoTD[playerid][0]);
    }
    return 1;
}

forward PlantProcessed(playerid);
public PlantProcessed(playerid)
{
    if(!IsPlayerConnected(playerid))    
    {
        KillTimer(pTimerOlah[playerid]);
        pTimerOlah[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, PlayerFarmerVars[playerid][FarmerOlahArea]))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the processing area!");
        KillTimer(pTimerOlah[playerid]);
        pTimerOlah[playerid] = -1;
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
        KillTimer(pTimerOlah[playerid]);
        pTimerOlah[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 145)
    {
        KillTimer(pTimerOlah[playerid]);
        pTimerOlah[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        if(GetTotalWeightFloat(playerid) >= 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        switch(AccountData[playerid][pTempOlah])
        {
            case 0: //Chili Sauce
            {
                Inventory_Remove(playerid, "Chili", 4);
                Inventory_Remove(playerid, "Bottle");
                Inventory_Add(playerid, "Chili Sauce", 11722);
                ShowItemBox(playerid, "Removed 4x", "Chili", 2253);
                ShowItemBox(playerid, "Removed 1x", "Bottle", 19570);
                ShowItemBox(playerid, "Received 1x", "Chili Sauce", 11722);
            }
            case 1: // Rice
            {
                Inventory_Remove(playerid, "Rice", 4);
                Inventory_Remove(playerid, "Cloth");
                Inventory_Add(playerid, "Rice", 2060);
                ShowItemBox(playerid, "Removed 4x", "Rice", 804);
                ShowItemBox(playerid, "Removed 1x", "Cloth", 11747);
                ShowItemBox(playerid, "Received 1x", "Rice", 2060);
            }
            case 2: //Sugarcane
            {
                Inventory_Remove(playerid, "Sugarcane", 4);
                Inventory_Remove(playerid, "Cloth");
                Inventory_Add(playerid, "Sugar", 1575);
                ShowItemBox(playerid, "Removed 4x", "Sugarcane", 806);
                ShowItemBox(playerid, "Removed 1x", "Cloth", 11747);
                ShowItemBox(playerid, "Received 1x", "Sugar", 1575);
            }
            case 3: // Salt
            {
                Inventory_Remove(playerid, "SaltCrystal", 4);
                Inventory_Remove(playerid, "Bottle");
                Inventory_Add(playerid, "Salt", 1279);
                ShowItemBox(playerid, "Removed 4x", "SaltCrystal", 1611);
                ShowItemBox(playerid, "Removed 1x", "Bottle", 19570);
                ShowItemBox(playerid, "Received 1x", "Salt", 1279);
            }
        }
        AccountData[playerid][pTempOlah] = -1;
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 14.5;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/145;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
