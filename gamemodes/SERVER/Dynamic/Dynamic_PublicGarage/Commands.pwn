CMD:addgarage(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);
    
    new id = Iter_Free(PublicGarage), name[64], Float:x, Float:y, Float:z;
    if(id == -1) return Error(playerid, "Cannot add more public garages on the server!");
    if(sscanf(params, "s[64]", name)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addgarage [garage name]");
    if(strlen(name) < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum 5 characters!");

    GetPlayerPos(playerid, x, y, z);
    PublicGarage[id][pgPOS][0] = x;
    PublicGarage[id][pgPOS][1] = y;
    PublicGarage[id][pgPOS][2] = z;
    PublicGarage[id][pgInterior] = GetPlayerInterior(playerid);
    PublicGarage[id][pgWorld] = GetPlayerVirtualWorld(playerid);
    format(PublicGarage[id][pgName], 64, name);

    RefreshPublicGarage(id);
    Iter_Add(PublicGarage, id);

    new cQuery[255];
    mysql_format(g_SQL, cQuery, sizeof(cQuery), "INSERT INTO `public_garage` SET `pgID`=%d, `pgName`='%s', `pgPosX`=%f, `pgPosY`=%f, `pgPosZ`=%f, `pgSpawnX`=%f, `pgSpawnY`=%f, `pgSpawnZ`=%f, `pgInterior`=%d, `pgWorld`=%d",
    id, PublicGarage[id][pgName], PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2], PublicGarage[id][pgSpawnPOS][0], PublicGarage[id][pgSpawnPOS][1], PublicGarage[id][pgSpawnPOS][2], PublicGarage[id][pgSpawnPOS][3], PublicGarage[id][pgInterior], PublicGarage[id][pgWorld]);
    mysql_tquery(g_SQL, cQuery, "OnPublicGarageAdded", "dd", playerid, id);
    return 1;
}

CMD:editgarage(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

    static 
        did,
        type[24],
        string[125];
    
    if(sscanf(params, "ds[24]S()[128]", did, type, string))
    {
        ShowTDN(playerid, NOTIFICATION_SYNTAX, "/editgarage [id] [enitity]~n~location, spawnpos, name, delete");
        return 1;
    }
    if((did < 0 || did >= MAX_PUBLIC_GARAGE)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Public Garage ID!");
    if(!Iter_Contains(PublicGarage, did)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Public Garage ID not found!");

    if(!strcmp(type, "location", true))
    {
        static Float:X, Float:Y, Float:Z;
        GetPlayerPos(playerid, X, Y, Z);

        PublicGarage[did][pgPOS][0] = X;
        PublicGarage[did][pgPOS][1] = Y;
        PublicGarage[did][pgPOS][2] = Z;
        PublicGarage[did][pgInterior] = GetPlayerInterior(playerid);
        PublicGarage[did][pgWorld] = GetPlayerVirtualWorld(playerid);

        RefreshPublicGarage(did);
        PublicGarage_Save(did);
    }
    else if(!strcmp(type, "spawnpos", true))
    {
        if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
        {
            GetVehiclePos(GetPlayerVehicleID(playerid), PublicGarage[did][pgSpawnPOS][0], PublicGarage[did][pgSpawnPOS][1], PublicGarage[did][pgSpawnPOS][2]);
            GetVehicleZAngle(GetPlayerVehicleID(playerid), PublicGarage[did][pgSpawnPOS][3]);
        }
        else
        {
            GetPlayerPos(playerid, PublicGarage[did][pgSpawnPOS][0], PublicGarage[did][pgSpawnPOS][1], PublicGarage[did][pgSpawnPOS][2]);
            GetPlayerFacingAngle(playerid, PublicGarage[did][pgSpawnPOS][3]);

        }
        RefreshPublicGarage(did);
        PublicGarage_Save(did);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the spawn position for Public Garage %s ID %d", AccountData[playerid][pAdminname], PublicGarage[did][pgName], did);
    }
    else if(!strcmp(type, "name", true))
    {
        new frmtname[65];
        if(sscanf(string, "s[65]", frmtname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/editgarage [id] [name] [garage name]");

        format(PublicGarage[did][pgName], sizeof(frmtname), frmtname);
        RefreshPublicGarage(did);
        PublicGarage_Save(did);
    }
    else if(!strcmp(type, "delete", true))
    {
        if(IsValidDynamicObject(PublicGarage[did][pgObject])) 
        {
            DestroyDynamicObject(PublicGarage[did][pgObject]);
            PublicGarage[did][pgObject] = INVALID_STREAMER_ID;
        }

        if(IsValidDynamicArea(PublicGarage[did][pgArea]))
        {
            DestroyDynamicArea(PublicGarage[did][pgArea]);
            PublicGarage[did][pgArea] = INVALID_STREAMER_ID;
        }

        if(IsValidDynamicMapIcon(PublicGarage[did][pgIcon]))
        {
            DestroyDynamicMapIcon(PublicGarage[did][pgIcon]);
            PublicGarage[did][pgIcon] = INVALID_STREAMER_ID;
        }

        format(PublicGarage[did][pgName], 32, "N/A");
        PublicGarage[did][pgInterior] = PublicGarage[did][pgWorld] = 0;
        PublicGarage[did][pgPOS][0] = PublicGarage[did][pgPOS][1] = PublicGarage[did][pgPOS][2] = 0.0;
        PublicGarage[did][pgSpawnPOS][0] = PublicGarage[did][pgSpawnPOS][1] = PublicGarage[did][pgSpawnPOS][2] = 0.0;

        Iter_Remove(PublicGarage, did);
        RefreshPublicGarage(did);
        Info(playerid, "You deleted Dynamic Public Garage ID %d", did);

        new query[125];
        mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `public_garage` WHERE `pgID`=%d", did);
        mysql_tquery(g_SQL, query); 
    }
    return 1;
}

CMD:gotogarage(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;

    new id;
    if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

    if(sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotogarage [id]");
    if(!Iter_Contains(PublicGarage, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Public Garage ID not found");
    
    SetPlayerPos(playerid, PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2]);
    SetPlayerInterior(playerid, PublicGarage[id][pgInterior]);
    SetPlayerVirtualWorld(playerid, PublicGarage[id][pgWorld]);
    AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported to Public Garage ID: "YELLOW"%d - %s.", GetAdminName(playerid), id, PublicGarage[id][pgName]);
	return 1;
}