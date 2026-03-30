#include <YSI\y_hooks>

// Variable
new GetDamageID[MAX_PLAYERS] = { INVALID_PLAYER_ID, ... };

#define MAX_DMG_ENTRIES 5

enum e_DmgEntry
{
    bool:dmgActive,
    dmgOpponentID,
    dmgOpponentName[MAX_PLAYER_NAME],
    Float:dmgAccum,
    dmgIsShooter,
    dmgExpiry
};
new DmgEntry[MAX_PLAYERS][MAX_DMG_ENTRIES][e_DmgEntry];
new PlayerText:DamageTD[MAX_PLAYERS] = { PlayerText:INVALID_TEXT_DRAW, ... };
new DmgRefreshTimer[MAX_PLAYERS] = { -1, ... };

RefreshDamageTD(playerid)
{
    if(DamageTD[playerid] == PlayerText:INVALID_TEXT_DRAW) return 0;

    new str[256];
    new bool:anyActive = false;
    new curtime = gettime();
    new bool:first = true;

    for(new i = 0; i < MAX_DMG_ENTRIES; i++)
    {
        if(!DmgEntry[playerid][i][dmgActive]) continue;
        if(curtime >= DmgEntry[playerid][i][dmgExpiry])
        {
            DmgEntry[playerid][i][dmgActive] = false;
            continue;
        }
        anyActive = true;
        if(!first) strcat(str, "~n~", sizeof(str));
        first = false;

        new line[96];
        if(DmgEntry[playerid][i][dmgIsShooter])
            format(line, sizeof(line), "~g~~h~%s got %.0f by %s", DmgEntry[playerid][i][dmgOpponentName], DmgEntry[playerid][i][dmgAccum], ReturnName(playerid));
        else
            format(line, sizeof(line), "~r~~h~%s got %.0f by %s", ReturnName(playerid), DmgEntry[playerid][i][dmgAccum], DmgEntry[playerid][i][dmgOpponentName]);
        strcat(str, line, sizeof(str));
    }

    if(!anyActive)
    {
        PlayerTextDrawHide(playerid, DamageTD[playerid]);
        KillTimer(DmgRefreshTimer[playerid]);
        DmgRefreshTimer[playerid] = -1;
        return 1;
    }

    PlayerTextDrawSetString(playerid, DamageTD[playerid], str);
    PlayerTextDrawShow(playerid, DamageTD[playerid]);
    return 1;
}

forward DmgRefreshTick(playerid);
public DmgRefreshTick(playerid)
{
    RefreshDamageTD(playerid);
    return 1;
}

AddDamageEntry(playerid, Float:amount, isShooter, opponentid)
{
    if(DamageTD[playerid] == PlayerText:INVALID_TEXT_DRAW) return 0;

    for(new i = 0; i < MAX_DMG_ENTRIES; i++)
    {
        if(DmgEntry[playerid][i][dmgActive]
        && DmgEntry[playerid][i][dmgOpponentID] == opponentid
        && DmgEntry[playerid][i][dmgIsShooter] == isShooter)
        {
            DmgEntry[playerid][i][dmgAccum] += amount;
            DmgEntry[playerid][i][dmgExpiry] = gettime() + 2;
            if(DmgRefreshTimer[playerid] == -1)
                DmgRefreshTimer[playerid] = SetTimerEx("DmgRefreshTick", 500, true, "d", playerid);
            return 1;
        }
    }

    for(new i = 0; i < MAX_DMG_ENTRIES; i++)
    {
        if(!DmgEntry[playerid][i][dmgActive])
        {
            DmgEntry[playerid][i][dmgActive] = true;
            DmgEntry[playerid][i][dmgOpponentID] = opponentid;
            DmgEntry[playerid][i][dmgAccum] = amount;
            DmgEntry[playerid][i][dmgIsShooter] = isShooter;
            DmgEntry[playerid][i][dmgExpiry] = gettime() + 2;
            if(IsPlayerConnected(opponentid))
                format(DmgEntry[playerid][i][dmgOpponentName], MAX_PLAYER_NAME, "%s", ReturnName(opponentid));
            if(DmgRefreshTimer[playerid] == -1)
                DmgRefreshTimer[playerid] = SetTimerEx("DmgRefreshTick", 500, true, "d", playerid);
            return 1;
        }
    }
    return 0;
}

ResetDamageTD(playerid)
{
    if(DmgRefreshTimer[playerid] != -1)
    {
        KillTimer(DmgRefreshTimer[playerid]);
        DmgRefreshTimer[playerid] = -1;
    }
    for(new i = 0; i < MAX_DMG_ENTRIES; i++)
        DmgEntry[playerid][i][dmgActive] = false;
    if(DamageTD[playerid] != PlayerText:INVALID_TEXT_DRAW)
        PlayerTextDrawHide(playerid, DamageTD[playerid]);
}

hook OnPlayerConnect(playerid)
{
    GetDamageID[playerid] = INVALID_PLAYER_ID;
    DmgRefreshTimer[playerid] = -1;
    for(new i = 0; i < MAX_DMG_ENTRIES; i++)
        DmgEntry[playerid][i][dmgActive] = false;

    DamageTD[playerid] = CreatePlayerTextDraw(playerid, 630.0, 310.0, "~w~0");
    PlayerTextDrawAlignment(playerid, DamageTD[playerid], 3);
    PlayerTextDrawFont(playerid, DamageTD[playerid], 1);
    PlayerTextDrawLetterSize(playerid, DamageTD[playerid], 0.20, 0.90);
    PlayerTextDrawSetOutline(playerid, DamageTD[playerid], 1);
    PlayerTextDrawSetProportional(playerid, DamageTD[playerid], 1);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    GetDamageID[playerid] = INVALID_PLAYER_ID;
    ResetDamageTD(playerid);
    if(DamageTD[playerid] != PlayerText:INVALID_TEXT_DRAW)
    {
        PlayerTextDrawDestroy(playerid, DamageTD[playerid]);
        DamageTD[playerid] = PlayerText:INVALID_TEXT_DRAW;
    }
    return 1;
}

/*hook OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
    switch(weaponid)
    {
        // Invalid Weapon
        case 0..18, 39..54: return 1;
    }
    if(weaponid <= weaponid <= 46)
    {
        if(hittype == 1 && GetDamageID[hitid] == INVALID_PLAYER_ID)
		{
			GetDamageID[hitid] = playerid;
		}
    }
    return 1;
}

hook OnPlayerTakeDamage(playerid, issuerid, Float:amount, weaponid, bodypart)
{
	new issuer[64];
	if(GetDamageID[playerid] != INVALID_PLAYER_ID)
	{
		format(issuer, MAX_PLAYER_NAME, ReturnName(GetDamageID[playerid]));
	}
	else
	{
		format(issuer, MAX_PLAYER_NAME, "-");
	}
	new query[255];
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `damagelogs` (`IDs`, `dWeapon`, `dBodyPart`, `dAmount`, `dIssuer`, `dTime`) VALUES ('%d', '%d', '%d', '%.1f', '%s', CURRENT_TIMESTAMP())", AccountData[playerid][pID], weaponid, bodypart, Float:amount, issuer);
	mysql_tquery(g_SQL, query);
	return 1;
}*/

hook OnPlayerGiveDamage(playerid, damagedid, Float:amount, weaponid, bodypart)
{
	if(damagedid != INVALID_PLAYER_ID)
	{
		GetDamageID[damagedid] = playerid;
		AddDamageEntry(playerid, amount, 1, damagedid);
	}
	return 1;
}

hook OnPlayerTakeDamage(playerid, issuerid, Float:amount, weaponid, bodypart)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	if(IsPlayerInEvent(playerid))
		return 0;

	static issuer[64];
	if(GetDamageID[playerid] != INVALID_PLAYER_ID)
	{
		format(issuer, MAX_PLAYER_NAME, ReturnName(issuerid));
	}
	else
	{
		format(issuer, MAX_PLAYER_NAME, "Self");
	}
	new query[300];
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `damagelogs` SET `IDs`=%d, `dWeapon`=%d, `dBodyPart`=%d, `dAmount`='%.1f', `dIssuer`='%s', `dTime`=CURRENT_TIMESTAMP()", AccountData[playerid][pID], weaponid, bodypart, Float:amount, issuer);
	mysql_tquery(g_SQL, query);

	if(issuerid != INVALID_PLAYER_ID)
		AddDamageEntry(playerid, amount, 0, issuerid);
	return 1;
}

Damage_Show(playerid)
{
	new dbstr[255], Cache:execute;
	mysql_format(g_SQL, dbstr, sizeof(dbstr), "SELECT * FROM `damagelogs` WHERE `IDs`=%d ORDER BY `dTime` ASC", AccountData[playerid][pID]);
	execute = mysql_query(g_SQL, dbstr, true);
	new rows = cache_num_rows();
	if(rows)
	{
		if(rows >= 50)
		{
			mysql_tquery(g_SQL, sprintf("DELETE FROM `damagelogs` WHERE `IDs`=%d", AccountData[playerid][pID]));
		}

		new list[4096], date[64], weaponid, Float:damage, bodypart;
		
		format(list, sizeof(list), "Date\tWeapon\tDamage\n");
		for(new x; x < rows; ++x)
		{
			cache_get_value_name(x, "dTime", date);
			cache_get_value_name_int(x, "dWeapon", weaponid);
			cache_get_value_name_float(x, "dAmount", damage);
			cache_get_value_name_int(x, "dBodyPart", bodypart);

			format(list, sizeof(list), "%s%s\t%s\t%.1f-%s\n", list, date, ReturnWeaponName(weaponid), damage, GetBodyPartName(bodypart));
		}
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Damage Log", list, "Close", "");
	}
	else 
	{
		new list[108];
		format(list, sizeof(list), "Date\tWeapon\tDamage\n");
		format(list, sizeof(list), "%sThere are no Damage Logs to display to you!", list);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Damage Log", list, "Close", "");
	}

	cache_delete(execute);
	return 1;
}

aDamage_Show(playerid, player)
{
	new dbstr[255], Cache:execute;
	mysql_format(g_SQL, dbstr, sizeof(dbstr), "SELECT * FROM `damagelogs` WHERE `IDs`=%d ORDER BY `dTime` ASC", AccountData[player][pID]);
	execute = mysql_query(g_SQL, dbstr, true);
	new rows = cache_num_rows();
	if(rows)
	{
		if(rows >= 50)
		{
			mysql_tquery(g_SQL, sprintf("DELETE FROM `damagelogs` WHERE `IDs`=%d", AccountData[player][pID]));
		}

		new list[4096], date[64], issuer[64], weaponid, Float:damage, bodypart;
		
		format(list, sizeof(list), "Date\tIssuer\tWeapon\tDamage\n");
		for(new x; x < rows; ++x)
		{
			cache_get_value_name(x, "dTime", date);
			cache_get_value_name(x, "dIssuer", issuer);
			cache_get_value_name_int(x, "dWeapon", weaponid);
			cache_get_value_name_float(x, "dAmount", damage);
			cache_get_value_name_int(x, "dBodyPart", bodypart);

			format(list, sizeof(list), "%s%s\t%s\t%s\t%.1f-%s\n", list, date, issuer, ReturnWeaponName(weaponid), damage, GetBodyPartName(bodypart));
		}
		new title[108];
		format(title, sizeof(title), "Damage Logs - "YELLOW"%s", ReturnName(player));
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Close", ""); 
	}
	else 
	{
		new list[108], title[108];
		format(list, sizeof(list), "Date\tWeapon\tDamage\n");
		format(list, sizeof(list), "%sThere are no Damage Logs for this player to display to you!", list);
		format(title, sizeof(title), "Damage Logs - "YELLOW"%s", ReturnName(player));
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Close", ""); 
	}

	cache_delete(execute);
	return 1;
}

forward DamageShowOffline(playerid, const NamePlayer[]);
public DamageShowOffline(playerid, const NamePlayer[])
{
	if(!cache_num_rows())
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Name %s not found in the database!", NamePlayer));
		return 1;
	}
	else 
	{
		new playerdbID;
		cache_get_value_index_int(0, 0, playerdbID);
		
		mysql_query(g_SQL, sprintf("SELECT * FROM `damagelogs` WHERE `IDs`=%d", playerdbID));
		new rows = cache_num_rows();
		if(rows)
		{
			new list[1000], date[64], issuer[24], weaponid, bodypart, Float:damage;
			
			format(list, sizeof(list), "Date\tIssuer\tWeapon\tDamage\n");
			for(new x; x < rows; ++x)
			{
				cache_get_value_name(x, "dTime", date);
				cache_get_value_name(x, "dIssuer", issuer);
				cache_get_value_name_int(x, "dWeapon", weaponid);
				cache_get_value_name_int(x, "dBodyPart", bodypart);
				cache_get_value_name_float(x, "dAmount", damage);

				format(list, sizeof(list), "%s%s\t%s\t%s\t%.1f-%s\n", list, date, issuer, ReturnWeaponName(weaponid), damage, GetBodyPartName(bodypart));
			}
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, sprintf("Damage Log -"YELLOW"%s", NamePlayer), list, "Close", "");
		}
		else 
		{
			new list[108];
			format(list, sizeof(list), "Date\tIssuer\tWeapon\tDamage\n");
			format(list, sizeof(list), "%sThere are no Damage Logs for this player to display to you", list);
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, sprintf("Damage Log -"YELLOW"%s", NamePlayer), list, "Close", "");
		}
	}
	return 1;
}

CMD:dlogoff(playerid, params[])
{
	new playerName[100], PlayersName[MAX_PLAYER_NAME];
	if(!AccountData[playerid][IsLoggedIn]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be connected to the server!");
	if(CheckAdmin(playerid, 1)) return PermissionError(playerid);
	if(sscanf(params, "s[100]", playerName)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/dlogoff [player name]");
	
	
	foreach(new i : Player)
	{
		GetPlayerName(i, PlayersName, MAX_PLAYER_NAME);

		if(strfind(PlayersName, playerName, true) != -1)
		{
			ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online, use /adlog!");
			return 1;
		}
	}

	new query[512];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `pID` FROM `player_characters` WHERE `Char_Name`='%s'", playerName);
	mysql_tquery(g_SQL, query, "DamageShowOffline", "ds", playerid, playerName);
	return 1;
}

CMD:adlog(playerid, params[])
{
	new otherid;
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/adlog [playerid/Name]");
	if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	aDamage_Show(playerid, otherid);
	return 1;
}

CMD:dlog(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be connected to the server!");
	
	Damage_Show(playerid);
	return 1;
}
