
#define MAX_KORAN 50

enum    E_koran
{
	// loaded from db
	Float: koranX,
	Float: koranY,
	Float: koranZ,
	Float: koranRX,
	Float: koranRY,
	Float: koranRZ,
	koranInt,
	koranWorld,
	// temp
	koranObjID,
	koranArea,
	koranExists,
	Text3D: koranLabel
}

new Newkoran[MAX_KORAN][E_koran],
	Iterator:KoranZ<MAX_KORAN>;

function Loadkoran()
{
	new rows;
	cache_get_row_count(rows);
	if(rows)
  	{
 		new id, i = 0, str[512];
		while(i < rows)
		{
		    cache_get_value_name_int(i, "id", id);
			cache_get_value_name_float(i, "posx", Newkoran[id][koranX]);
			cache_get_value_name_float(i, "posy", Newkoran[id][koranY]);
			cache_get_value_name_float(i, "posz", Newkoran[id][koranZ]);
			cache_get_value_name_float(i, "posrx", Newkoran[id][koranRX]);
			cache_get_value_name_float(i, "posry", Newkoran[id][koranRY]);
			cache_get_value_name_float(i, "posrz", Newkoran[id][koranRZ]);
			cache_get_value_name_int(i, "interior", Newkoran[id][koranInt]);
			cache_get_value_name_int(i, "world", Newkoran[id][koranWorld]);
			Newkoran[id][koranObjID] = CreateDynamicObject(1288, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ], Newkoran[id][koranRX], Newkoran[id][koranRY], Newkoran[id][koranRZ], Newkoran[id][koranWorld], Newkoran[id][koranInt], -1, 50.0, 50.0);
			format(str, sizeof(str), "{88f29c}[City Newspaper]\n{FFFFFF}Use {88f29c}'/readnewspaper'{FFFFFF} to read the newspaper!\n{FFFFFF}Price: {878787}$100");
			Newkoran[id][koranLabel] = CreateDynamic3DTextLabel(str, COLOR_WHITE, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ]+0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, Newkoran[id][koranWorld], Newkoran[id][koranInt], -1, 15.0);
			Newkoran[id][koranArea] = CreateDynamicSphere(Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ] - 0.4, 1.3);
            Newkoran[id][koranExists] = true;
			Iter_Add(KoranZ, id);
	    	i++;
		}
		printf("[Newspaper]: %d Loaded.", i);
	}
}

koran_Save(id)
{
	new cQuery[512];
	format(cQuery, sizeof(cQuery), "UPDATE newspaper SET posx='%f', posy='%f', posz='%f', posrx='%f', posry='%f', posrz='%f', interior='%d', world='%d' WHERE id='%d'",
	Newkoran[id][koranX],
	Newkoran[id][koranY],
	Newkoran[id][koranZ],
	Newkoran[id][koranRX],
	Newkoran[id][koranRY],
	Newkoran[id][koranRZ],
	Newkoran[id][koranInt],
	Newkoran[id][koranWorld],
	id
	);
	return mysql_tquery(g_SQL, cQuery);
}

koran_BeingEdited(id)
{
	if(!Iter_Contains(KoranZ, id)) return 0;
	foreach(new i : Player) if(AccountData[i][EditingkoranID] == id) return 1;
	return 0;
}


CMD:addnewspaper(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6)

		return PermissionError(playerid);

	new id = Iter_Free(KoranZ), query[512];
	if(id == -1) return Error(playerid, "Can't add any more newspapers.");
 	new Float: x, Float: y, Float: z;
 	GetPlayerPos(playerid, x, y, z);

	Newkoran[id][koranX] = x;
	Newkoran[id][koranY] = y;
	Newkoran[id][koranZ] = z;
	Newkoran[id][koranRX] = Newkoran[id][koranRY] = Newkoran[id][koranRZ] = 0.0;
	Newkoran[id][koranInt] = GetPlayerInterior(playerid);
	Newkoran[id][koranWorld] = GetPlayerVirtualWorld(playerid);

	new str[512];
	Newkoran[id][koranObjID] = CreateDynamicObject(1288, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ], Newkoran[id][koranRX], Newkoran[id][koranRY], Newkoran[id][koranRZ], Newkoran[id][koranWorld], Newkoran[id][koranInt], -1, 50.0, 50.0);
	format(str, sizeof(str), "{88f29c}[City Newspaper]\n{FFFFFF}Use {88f29c}'/readnewspaper'{FFFFFF} to read the newspaper!\n{FFFFFF}Price: {878787}$100");
	Newkoran[id][koranLabel] = CreateDynamic3DTextLabel(str, COLOR_WHITE, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ] + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, Newkoran[id][koranWorld], Newkoran[id][koranInt], -1, 15.0);
	Newkoran[id][koranArea] = CreateDynamicSphere(Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ] - 0.4, 1.3);
    Newkoran[id][koranExists] = true;
	Iter_Add(KoranZ, id);

	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO newspaper SET id='%d', posx='%f', posy='%f', posz='%f', posrx='%f', posry='%f', posrz='%f', interior='%d', world='%d'", id, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ], Newkoran[id][koranRX], Newkoran[id][koranRY], Newkoran[id][koranRZ], GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
	mysql_tquery(g_SQL, query, "OnkoranCreated", "ii", playerid, id);
	return 1;
}

function OnkoranCreated(playerid, id)
{
	koran_Save(id);
	new str[150];
	format(str,sizeof(str),"[Newspaper]: %s created newspaper id %d!", GetRPName(playerid), id);
	return 1;
}

CMD:editnewspaper(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6)
		return PermissionError(playerid);

	if(AccountData[playerid][EditingkoranID] != -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You're already editing.");

	new id;
	if(sscanf(params, "i", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/editnewspaper [id]");
	if(!Iter_Contains(KoranZ, id)) return Error(playerid, "Invalid ID.");
	if(!IsPlayerInRangeOfPoint(playerid, 30.0, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ])) return Error(playerid, "You're not near the newspaper you want to edit.");
	AccountData[playerid][EditingkoranID] = id;
	EditDynamicObject(playerid, Newkoran[id][koranObjID]);
	return 1;
}

CMD:removenewspaper(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 5)
		return PermissionError(playerid);

	new id, query[512];
	if(sscanf(params, "i", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removenewspaper [id]");
	if(!Iter_Contains(KoranZ, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid ID.");

	if(koran_BeingEdited(id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Can't remove specified newspaper because its being edited.");
	DestroyDynamicObject(Newkoran[id][koranObjID]);
	DestroyDynamic3DTextLabel(Newkoran[id][koranLabel]);

	Newkoran[id][koranX] = Newkoran[id][koranY] = Newkoran[id][koranZ] = Newkoran[id][koranRX] = Newkoran[id][koranRY] = Newkoran[id][koranRZ] = 0.0;
	Newkoran[id][koranInt] = Newkoran[id][koranWorld] = 0;
	Newkoran[id][koranObjID] = -1;
	Newkoran[id][koranLabel] = Text3D: -1;
	Iter_Remove(KoranZ, id);

	mysql_format(g_SQL, query, sizeof(query), "DELETE FROM newspaper WHERE id=%d", id);
	mysql_tquery(g_SQL, query);
	Info(playerid, "Deleted newspaper ID %d.", id);
	new str[150];
	format(str,sizeof(str),"[Newspaper]: %s deleted newspaper id %d!", GetRPName(playerid), id);
	return 1;
}

CMD:gotonewspaper(playerid, params[])
{
	new id;
	if(AccountData[playerid][pAdmin] < 3)
        return PermissionError(playerid);

	if(sscanf(params, "d", id))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotonewspaper [id]");
	if(!Iter_Contains(KoranZ, id)) return Error(playerid, "Newspaper ID does not exist.");

	SetPlayerPosition(playerid, Newkoran[id][koranX], Newkoran[id][koranY], Newkoran[id][koranZ], 2.0);
    SetPlayerInterior(playerid, Newkoran[id][koranInt]);
    SetPlayerVirtualWorld(playerid, Newkoran[id][koranWorld]);
	Info(playerid, "Teleported to newspaper ID %d", id);
	return 1;
}

CMD:readnewspaper(playerid, params[])
{
	if(AccountData[playerid][IsLoggedIn] == false) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in!");
	if(AccountData[playerid][pInjured] >= 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You can't do this!");

	forex(i, MAX_KORAN) if(Newkoran[i][koranExists])
	{
		if(IsPlayerInDynamicArea(playerid, Newkoran[i][koranArea]))
		{
			CreateDataMprice(playerid);
			SelectTextDraw(playerid, COLOR_CLIENT);
			GivePlayerMoneyEx(playerid, -100);
		}
	}
	return 1;
}
