#include <YSI\y_hooks>
#define MAX_DYNAMIC_FACTION_GARAGE (50)

enum e_factiongarage
{
    bool: fgExists,
    
    fgName[258],
    fgType,
    fgInterior,
    fgWorld,
    
    Float:fgaragePos[3],
    Float:fgarageSpawn[4],
    STREAMER_TAG_PICKUP:fgPickup,
    STREAMER_TAG_3D_TEXT_LABEL:fgLabel,
};
new FactionGarage[MAX_DYNAMIC_FACTION_GARAGE][e_factiongarage],
    Iterator:DynamicFactGarage<MAX_DYNAMIC_FACTION_GARAGE>;

FactGarageNearest(playerid)
{
    foreach(new i : DynamicFactGarage) if(IsPlayerInRangeOfPoint(playerid, 2.0, FactionGarage[i][fgaragePos][0], FactionGarage[i][fgaragePos][1], FactionGarage[i][fgaragePos][2]) && GetPlayerInterior(playerid) == FactionGarage[i][fgInterior] && GetPlayerVirtualWorld(playerid) == FactionGarage[i][fgWorld])
    {
        return i;
    }
    return -1;
}

FactGarageSave(id)
{
    new query[1218];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `factiongarage` SET `Name`='%s', `Type`=%d, `Interior`=%d, `World`=%d, `PosX`=%f, `PosY`=%f, `PosZ`=%f, `SpawnX`=%f, `SpawnY`=%f, `SpawnZ`=%f, `SpawnA`=%f WHERE `ID`=%d",
    FactionGarage[id][fgName], FactionGarage[id][fgType], FactionGarage[id][fgInterior], FactionGarage[id][fgWorld], FactionGarage[id][fgaragePos][0], FactionGarage[id][fgaragePos][1], FactionGarage[id][fgaragePos][2],
    FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], id);
    mysql_tquery(g_SQL, query);
    return 1;
}

GetFactNameGarage(id)
{
    new frmtname[125];
    if(id != -1)
    {
        if(FactionGarage[id][fgType] == 1) //Police
        {
            format(frmtname, sizeof(frmtname), ""ROYALBLUE1"[KCRP Police Department]");
        }
        else if(FactionGarage[id][fgType] == 2) // Government
        {
            format(frmtname, sizeof(frmtname), ""LIGHTSKYBLUE1"[KCRP Regional Government]");
        }
        else if(FactionGarage[id][fgType] == 3) // EMS
        {
            format(frmtname, sizeof(frmtname), ""VIOLETRED1"[KCRP EMS]");
        }
        else if(FactionGarage[id][fgType] == 4) // Transportation
        {
            format(frmtname, sizeof(frmtname), ""YELLOW"[KCRP Transportation]");
        }
        else if(FactionGarage[id][fgType] == 5) // Workshop
        {
            format(frmtname, sizeof(frmtname), ""LIGHTGREEN"[KCRP Workshop]");
        }
        else if(FactionGarage[id][fgType] == 6) // Merchant
        {
            format(frmtname, sizeof(frmtname), ""TOMATO1"[KCRP Merchant]");
        }
    }
    return frmtname;
}

GetFactGarageType(id)
{
    new frmtname[125];
    if(id != -1)
    {
        if(FactionGarage[id][fgType] == 1) //Police
        {
            format(frmtname, sizeof(frmtname), "Police");
        }
        else if(FactionGarage[id][fgType] == 2) // Government
        {
            format(frmtname, sizeof(frmtname), "Government");
        }
        else if(FactionGarage[id][fgType] == 3) // EMS
        {
            format(frmtname, sizeof(frmtname), "EMS");
        }
        else if(FactionGarage[id][fgType] == 4) // Transportation
        {
            format(frmtname, sizeof(frmtname), "Transportation");
        }
        else if(FactionGarage[id][fgType] == 5) // Workshop
        {
            format(frmtname, sizeof(frmtname), "Workshop");
        }
        else if(FactionGarage[id][fgType] == 6) // Merchant
        {
            format(frmtname, sizeof(frmtname), "Merchant");
        }
    }
    return frmtname;
}

FactGarage_Rebuild(id)
{
    if(id != -1)
    {
        if(DestroyDynamicPickup(FactionGarage[id][fgPickup]))
            FactionGarage[id][fgPickup] = STREAMER_TAG_PICKUP: INVALID_STREAMER_ID;
        
        if(DestroyDynamic3DTextLabel(FactionGarage[id][fgLabel]))
            FactionGarage[id][fgLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
        
        if(FactionGarage[id][fgaragePos][0] != 0.0)
        {
            new shstr[598];
            format(shstr, sizeof(shstr), "%s\n"GREEN"%s"WHITE"\nFaction Garage\nUse "YELLOW"'/fgarage'"WHITE" to access the garage menu", GetFactNameGarage(id), FactionGarage[id][fgName]);
            FactionGarage[id][fgPickup] = CreateDynamicPickup(1239, 23, FactionGarage[id][fgaragePos][0], FactionGarage[id][fgaragePos][1], FactionGarage[id][fgaragePos][2], FactionGarage[id][fgWorld], FactionGarage[id][fgInterior], -1, 20.0);
            FactionGarage[id][fgLabel] = CreateDynamic3DTextLabel(shstr, -1, FactionGarage[id][fgaragePos][0], FactionGarage[id][fgaragePos][1], FactionGarage[id][fgaragePos][2] + 0.65, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, FactionGarage[id][fgWorld], FactionGarage[id][fgInterior], -1);
        }
    }
    return 1;
}

forward LoadFactionGarage();
public LoadFactionGarage()
{
    if(cache_num_rows())
    {
        new fid;
        for(new x; x < cache_num_rows(); x ++)
        {
            cache_get_value_name_int(x, "ID", fid);
            cache_get_value_name(x, "Name", FactionGarage[fid][fgName]);
            cache_get_value_name_int(x, "Type", FactionGarage[fid][fgType]);
            cache_get_value_name_int(x, "Interior", FactionGarage[fid][fgWorld]);
            cache_get_value_name_int(x, "World", FactionGarage[fid][fgInterior]);

            cache_get_value_name_float(x, "PosX", FactionGarage[fid][fgaragePos][0]);
            cache_get_value_name_float(x, "PosY", FactionGarage[fid][fgaragePos][1]);
            cache_get_value_name_float(x, "PosZ", FactionGarage[fid][fgaragePos][2]);
            
            cache_get_value_name_float(x, "SpawnX", FactionGarage[fid][fgarageSpawn][0]);
            cache_get_value_name_float(x, "SpawnY", FactionGarage[fid][fgarageSpawn][1]);
            cache_get_value_name_float(x, "SpawnZ", FactionGarage[fid][fgarageSpawn][2]);
            cache_get_value_name_float(x, "SpawnA", FactionGarage[fid][fgarageSpawn][3]);

            FactionGarage[fid][fgExists] = true;
            FactGarage_Rebuild(fid);
            Iter_Add(DynamicFactGarage, fid);
        }
        printf("[Dynamic Faction Garage]: Total number of faction garages loaded %d", cache_num_rows());
    }
}

FUNC::OnFactionGarageCreated(playerid, id)
{
    FactGarageSave(id);
    Info(playerid, "Successfully created Dynamic Faction Garage ID: %d with Faction ID: %d", id, FactionGarage[id][fgType]);
    return 1;
}

CMD:addfgarage(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

    new id = Iter_Free(DynamicFactGarage);
    if(id == -1) return Error(playerid, "Cannot add any more Dynamic Faction Garages!");
    
    new type, frmxt[258];
    if(sscanf(params, "ds[258]", type, frmxt)) return Syntax(playerid, "/addfgarage [factionId] [name] (1.Police 2.Government 3.EMS 4.Transportation 5.Workshop 6.Merchant)");
    if(type < 1 || type > 6) return Error(playerid, "Invalid faction ID!");

    GetPlayerPos(playerid, FactionGarage[id][fgaragePos][0], FactionGarage[id][fgaragePos][1], FactionGarage[id][fgaragePos][2]);
    FactionGarage[id][fgType] = type;
    strunpack(FactionGarage[id][fgName], frmxt, sizeof(frmxt));
    FactionGarage[id][fgInterior] = GetPlayerInterior(playerid);
    FactionGarage[id][fgWorld] = GetPlayerVirtualWorld(playerid);
    FactionGarage[id][fgarageSpawn][0] = 0.0;
    FactionGarage[id][fgarageSpawn][1] = 0.0;
    FactionGarage[id][fgarageSpawn][2] = 0.0;
    FactionGarage[id][fgarageSpawn][3] = 0.0;
    FactionGarage[id][fgExists] = true;

    FactGarage_Rebuild(id);
    Iter_Add(DynamicFactGarage, id);

    new query[712];
    mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `factiongarage` SET `ID`=%d, `Name`='%s', `Type`=%d, `Interior`=%d, `World`=%d, `PosX`=%f, `PosY`=%f, `PosZ`=%f, `SpawnX`=%f, `SpawnY`=%f, `SpawnZ`=%f, `SpawnA`=%f",
    id, FactionGarage[id][fgName], FactionGarage[id][fgType], FactionGarage[id][fgInterior], FactionGarage[id][fgWorld], FactionGarage[id][fgaragePos][0], FactionGarage[id][fgaragePos][1], FactionGarage[id][fgaragePos][2],
    FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3]);
    mysql_tquery(g_SQL, query, "OnFactionGarageCreated", "dd", playerid, id);
    return 1;
}

CMD:removefgarage(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

    new id;
    if(id < 0 || id >= MAX_DYNAMIC_FACTION_GARAGE) return Error(playerid, "Invalid Faction Garage ID!");
    if(sscanf(params, "d", id)) return Syntax(playerid, "/removefgarage [id]");
    if(!Iter_Contains(DynamicFactGarage, id)) return Error(playerid, "Faction Garage ID not found!");

    FactionGarage[id][fgExists] = false;
    FactionGarage[id][fgType] = FactionGarage[id][fgInterior] = FactionGarage[id][fgWorld] = 0;
    FactionGarage[id][fgarageSpawn][0] = FactionGarage[id][fgarageSpawn][1] = FactionGarage[id][fgarageSpawn][2] = FactionGarage[id][fgarageSpawn][3] = 0.0;
    FactionGarage[id][fgaragePos][0] = FactionGarage[id][fgaragePos][1] = FactionGarage[id][fgaragePos][2] = 0.0;
    format(FactionGarage[id][fgName], 32, "None");
    
    FactGarage_Rebuild(id);
    Iter_Remove(DynamicFactGarage, id);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Deleting Faction Garage ID %d", AccountData[playerid][pAdminname], id);

    new query[125];
    mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `factiongarage` WHERE `ID`=%d", id);
    mysql_tquery(g_SQL, query);
    return 1;
}

CMD:editfgarage(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

    static
        id, 
        option[24],
        nextParams[128];
    
    if(id < 0 || id >= MAX_DYNAMIC_FACTION_GARAGE) return Error(playerid, "Invalid Faction Garage ID!");
    if(sscanf(params, "ds[24]S()[128]", id, option, nextParams))
    {
        Syntax(playerid, "/editfgarage [id] [option] (position, spawnveh, name, faction)");
        return 1;
    }
    if(!Iter_Contains(DynamicFactGarage, id)) return Error(playerid, "Faction Garage ID not found!");
    if(!strcmp(option, "position", true))
    {
        GetPlayerPos(playerid, FactionGarage[id][fgaragePos][0], FactionGarage[id][fgaragePos][1], FactionGarage[id][fgaragePos][2]);
        FactionGarage[id][fgInterior] = GetPlayerInterior(playerid);
        FactionGarage[id][fgWorld] = GetPlayerVirtualWorld(playerid);

        FactGarage_Rebuild(id);
        FactGarageSave(id);
        Info(playerid, "You changed the position of the Faction Garage ID %d", id);
    }
    else if(!strcmp(option, "spawnveh", true))
    {
        GetPlayerPos(playerid, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2]);
        GetPlayerFacingAngle(playerid, FactionGarage[id][fgarageSpawn][3]);
        FactionGarage[id][fgInterior] = GetPlayerInterior(playerid);
        FactionGarage[id][fgWorld] = GetPlayerVirtualWorld(playerid);

        FactGarage_Rebuild(id);
        FactGarageSave(id);
        Info(playerid, "You changed the vehicle spawn position of the Faction Garage ID %d", id);
    }
    else if(!strcmp(option, "name", true))
    {
        new frmxt[258];
        if(sscanf(nextParams, "s[258]", frmxt)) return Syntax(playerid, "/editfgarage [id] name [new name]");
        if(strlen(frmxt) < 1) return Error(playerid, "Name must not be less than 1 character!");

        strunpack(FactionGarage[id][fgName], frmxt, sizeof(frmxt));
        FactGarage_Rebuild(id);
        FactGarageSave(id);
        Info(playerid, "You changed the name of the Faction Garage ID %d to %s", id, frmxt);
    }
    else if(!strcmp(option, "faction", true))
    {
        new type;
        if(sscanf(nextParams, "d", type)) return Syntax(playerid, "/editfgarage [id] faction [new faction] (1.Police 2.Government 3.EMS 4.Transportation 5.Workshop 6.Merchant)");

        FactionGarage[id][fgType] = type;
        FactGarage_Rebuild(id);
        FactGarageSave(id);
        Info(playerid, "You changed the faction of the Dynamic Faction Garage ID %d to %d", id, type);
    }
    return 1;
}

/* Command */
CMD:fgarage(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid)) return 0;
    new fgid = FactGarageNearest(playerid);
    if(fgid != -1)
    {
        if(AccountData[playerid][pFaction] != FactionGarage[fgid][fgType]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This garage is only for members of a specific faction!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE_MENU, DIALOG_STYLE_LIST, sprintf(""KCRP"KCRP Roleplay "WHITE"- Garage %s", GetFactGarageType(fgid)), "Take out vehicle\n"GRAY"Store Vehicle", "Select", "Cancel");
    }
    else ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near the faction garage!");
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_FACTION_GARAGE1:
        {
            new id = FactGarageNearest(playerid);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near a faction garage!");
            if(!response) return 1; // Player cancelled
            if(AccountData[playerid][pFaction] != FactionGarage[id][fgType]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This garage is only for members of a specific faction!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            if(CountPlayerFactVeh(playerid) >= 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already taken out the vehicle!");
            switch(listitem)
            {
                case 0: //sultan
                {
                    VehicleFaction_Create(playerid, 560, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 1: //Sanchez
                {
                    VehicleFaction_Create(playerid, 468, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 2: //
                {
                    VehicleFaction_Create(playerid, 490, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 3: //
                {
                    VehicleFaction_Create(playerid, 427, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 4: //
                {
                    VehicleFaction_Create(playerid, 523, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 5: //
                {
                    VehicleFaction_Create(playerid, 426, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 6: //
                {
                    VehicleFaction_Create(playerid, 601, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
                case 7: //
                {
                    VehicleFaction_Create(playerid, 528, FACTION_POLICE, FactionGarage[id][fgarageSpawn][0], FactionGarage[id][fgarageSpawn][1], FactionGarage[id][fgarageSpawn][2], FactionGarage[id][fgarageSpawn][3], 36, 36);
                }
            }
        }
        case DIALOG_FACTION_GARAGE_MENU:
        {
            new fgid = FactGarageNearest(playerid);
            if(fgid == -1) return 0;
            if(!response) return 1; // Player cancelled
            if(AccountData[playerid][pFaction] != FactionGarage[fgid][fgType]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This garage is only for members of a specific faction!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0: //Take out
                {
                    switch(FactionGarage[fgid][fgType])
                    {
                        case 1: //Police
                        {
                            ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE1, DIALOG_STYLE_LIST, ""KCRP"KCRP Roleplay "WHITE"- Take Out Vehicle",
                            "Sultan Patrol\
                            \n"GRAY"Sanchez Patrol\
                            \nFBI Rancher\
                            \n"GRAY"Prisoner Transport Vehicle\
                            \nHPV 1000\
                            \n"GRAY"Escort Vehicle\
                            \nArmored Vehicle I\
                            \n"GRAY"Armored Vehicle II", "Select", "Cancel");
                        } // The dialog options are in Indonesian, I will leave them as is unless you want them translated too.
                        case 2: //government
                        {
                            ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE2, DIALOG_STYLE_LIST, ""KCRP"KCRP Roleplay "WHITE"- Take Out Vehicle",
                            "Governors Car\
                            \n"GRAY"Stratum\
                            \nRomero", "Select", "Cancel");
                        }
                        case 3: //EMS
                        {
                            ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE3, DIALOG_STYLE_LIST, ""KCRP"KCRP Roleplay "WHITE"- Take Out Vehicle",
                            "Ambulance\
                            \n"GRAY"FBI Rancher\
                            \nSanchez EMS\
                            \n"GRAY"Corpse Transport Vehicle", "Select", "Cancel");
                        }
                        case 4: //Transportation
                        {
                            ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE4, DIALOG_STYLE_LIST, ""KCRP"KCRP Roleplay "WHITE"- Take Out Vehicle",
                            "Taxi\
                            \n"GRAY"Cabbie\
                            \nPremier Transportation", "Select", "Cancel");
                        }
                        case 5: // Workshop
                        {
                            ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE5, DIALOG_STYLE_LIST, ""KCRP"KCRP Roleplay "WHITE"- Take Out Vehicle",
                            "Tow Truck\
                            \n"GRAY"Sanchez", "Select", "Cancel");
                        }
                        case 6: //merchant
                        {
                            ShowPlayerDialog(playerid, DIALOG_FACTION_GARAGE6, DIALOG_STYLE_LIST, ""KCRP"KCRP Roleplay "WHITE"- Take Out Vehicle",
                            "Rancher\
                            \n"GRAY"Sanchez", "Select", "Cancel");
                        }
                    }
                }
                case 1: // Store vehicle
                {
                    if(!CountPlayerFactVeh(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not taken out any vehicle yet!");
                    VehicleFaction_Delete(playerid);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "The vehicle has been successfully returned to the faction garage.");
                }
            }
        }
    }
    return 1;
}