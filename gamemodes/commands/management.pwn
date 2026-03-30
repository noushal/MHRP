#include <YSI\y_hooks>

CMD:jailall(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7)
		return PermissionError(playerid);
	
	new minutes, denda, reason[125];
	if(sscanf(params, "dds[125]", minutes, denda, reason))
		return Syntax(playerid, "/jailall [minutes] [fine] [reason]");
	
	if(minutes < 1)
		return Error(playerid, "You cannot jail for less than 1 minute!");
	
	if(denda < 0)
		return Error(playerid, "You cannot enter a fine below $0");
	
	foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pSpawned])
	{
		if(AccountData[i][pInjured]) {
			AccountData[i][pInjured] = 0;
			AccountData[i][pInjuredTime] = 0;
		}
		AccountData[i][pJail] = true;
		AccountData[i][pJailTime] = minutes * 60;
		format(AccountData[i][pJailReason], sizeof(reason), reason);
		format(AccountData[i][pJailBy], MAX_PLAYER_NAME, AccountData[playerid][pAdminname]);
		
		TakePlayerMoneyEx(i, denda);
		SpawnPlayerInJail(i);

		SendClientMessageToAllEx(X11_DARKORANGE, "[AdmCmd] All online players have been jailed for %d minutes and fined %s by %s", minutes, FormatMoney(denda), AccountData[playerid][pAdminname]);
		SendClientMessageToAllEx(X11_DARKORANGE, "Reason ~> %s", reason);
	}

	static shstr[128];
	format(shstr, sizeof(shstr), "Used cmd /jailall on all online players for %d minutes + %s fine", minutes, FormatMoney(denda));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:rall(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7)
		return PermissionError(playerid);

	foreach(new i : Player) if (IsPlayerConnected(i)) if (AccountData[i][pAdmin] > 0 || AccountData[i][pTheStars] > 0)
	{
		AccountData[i][aReceivedReports] = 0;
	}
	mysql_tquery(g_SQL, "UPDATE `player_characters` SET `Char_AdminPoint`=0");
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has reset all admin points", AccountData[playerid][pAdminname]);
	
	static shstr[128];
	format(shstr, sizeof(shstr), "Used cmd /rall on all administrators");
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:oresetharta(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7)	
		return PermissionError(playerid);

	new playerName[24], onlinePlayerName[24];
	if(sscanf(params, "s[24]", playerName)) 
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/oresetharta [player name]");
	
	foreach(new i : Player) if (IsPlayerConnected(i))
	{
		GetPlayerName(i, onlinePlayerName, MAX_PLAYER_NAME);

		if(strfind(onlinePlayerName, playerName, true) != -1)
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online! use '/resetharta'");
		}
	}

	new cQuery[200];
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT `pID` FROM `player_characters` WHERE `Char_Name`='%s'", playerName);
	mysql_tquery(g_SQL, cQuery, "ResetHartaOffline", "ds", playerid, playerName);
	return 1;
}

forward ResetHartaOffline(playerid, name[]);
public ResetHartaOffline(playerid, name[])
{
	if(!cache_num_rows())
	{
		return Error(playerid, "No account found with the name "YELLOW"%s", name);
	}
	else
	{
		new dbid;
		cache_get_value_index_int(0, 0, dbid);

		mysql_tquery(g_SQL, sprintf("DELETE FROM `inventory` WHERE `ID`=%d", dbid));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_inventory` WHERE `ID`=%d", dbid));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_housestorage` WHERE `ID`=%d", dbid));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_flatstorage` WHERE `ID`=%d", dbid));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d", dbid));
		mysql_tquery(g_SQL, sprintf("UPDATE `player_characters` SET `Char_Money`=0, `Char_BankMoney`=0, `Char_RedMoney`=0 WHERE `pID`=%d", dbid));

		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has reset all assets (offline) of the account "YELLOW"%s.", AccountData[playerid][pAdminname], name);
	}
	return 1;
}

CMD:resetharta(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7) 
		return PermissionError(playerid);
	
	new otherid;
	if(sscanf(params, "u", otherid)) 
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/resetharta [name/playerid]");
	
	if(!IsPlayerConnected(otherid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	SetPVarInt(playerid, "ResetPlayerID", otherid);
	Dialog_Show(playerid, ResetHarta_Conf, DIALOG_STYLE_MSGBOX, sprintf("%s | %s (%d)", AccountData[otherid][pUCP], ReturnName(otherid), otherid),
	""WHITE"Are you sure you want to reset the assets of player"YELLOW" %s(%d)?\n\n"RED"NOTE:"WHITE"This action will delete all player items such as:\
	\n- Inventory\
	\n- Warehouse Safe\
	\n- House Safe\
	\n- Apartment Safe", "Reset", "Cancel", ReturnName(otherid), otherid);
	return 1;
}

Dialog:ResetHarta_Conf(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		new otherid = GetPVarInt(playerid, "ResetPlayerID");
		if(!IsPlayerConnected(otherid))
			return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
		
		Inventory_Clear(otherid);
		TakePlayerMoneyEx(otherid, AccountData[otherid][pMoney]);
		AccountData[otherid][pBankMoney] -= AccountData[otherid][pBankMoney];
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_inventory` WHERE `ID`=%d", AccountData[otherid][pID]));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_housestorage` WHERE `ID`=%d", AccountData[otherid][pID]));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_flatstorage` WHERE `ID`=%d", AccountData[otherid][pID]));
		mysql_tquery(g_SQL, sprintf("DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d", AccountData[otherid][pID]));

		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has reset all player assets belonging to "YELLOW"%s(%d).", AccountData[playerid][pAdminname], ReturnName(otherid), otherid);
		DeletePVar(playerid, "ResetPlayerID");
	}
	else
	{
		Info(playerid, "You have canceled resetting the player's assets");
		DeletePVar(playerid, "ResetPlayerID");
	}
	return 1;
}

alias:schedulemt("smt")
CMD:schedulemt(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 4) return PermissionError(playerid);

	new 
		option[24],
		nextParams[128];
	
	if(g_Schedule) {
		g_Schedule = 0;
		g_ScheduleTime = 0;
		return SendClientMessageToAllEx(X11_RED, "[AdmCmd] %s"ARWIN1" has canceled the maintenance schedule.", AccountData[playerid][pAdminname]);
	}

	if(sscanf(params, "s[24]S()[128]", option, nextParams)) return Syntax(playerid, "/schedulemt [option] (Hour, Minutes)");
	if(!strcmp(option, "Hour", true))
	{
		new time;
		if(sscanf(nextParams, "d", time)) return Syntax(playerid, "/schedulemt [hour] [how many hours until mt [hour]]");
		if(time < 1) return Error(playerid, "Cannot be less than 1 hour!");
		
		g_Schedule = 1;
		g_ScheduleTime = gettime() + time*3600; // Waktu Input Dikalikan 1 Hour dalam Detik
		SendClientMessageToAllEx(X11_RED, "[AdmCmd] "ARWIN1"The server has been scheduled for maintenance on %s", ReturnDate(g_ScheduleTime));
	}
	else if(!strcmp(option, "Minutes", true))
	{
		new time;
		if(sscanf(nextParams, "d", time)) return Syntax(playerid, "/schedulemt [minute] [how many minutes until mt [minute]]");
		if(time < 1) return Error(playerid, "Cannot be less than 1 minute!");
		
		g_Schedule = 1;
		g_ScheduleTime = gettime() + time*60; // Waktu Input Dikalikan 1 Minutes dalam Detik
		SendClientMessageToAllEx(X11_RED, "[AdmCmd] "ARWIN1"The server has been scheduled for maintenance on %s", ReturnDate(g_ScheduleTime));
	}
	else Syntax(playerid, "/schedulemt [option] (Hour, Minutes)");
	return 1;
}

CMD:aresetpoint(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/aresetpoint [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!AccountData[otherid][pAdmin] || !AccountData[otherid][pTheStars]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not an admin or The Stars!");

	AccountData[otherid][aReceivedReports] = 0;
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has reset the administrator points of "RED"%s", AccountData[playerid][pAdminname], AccountData[otherid][pAdminname]);
	return 1;
}

CMD:aresign(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7) return PermissionError(playerid);

	new ucpname[24], cQuery[200];
	if(sscanf(params, "s[24]", ucpname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/aresign [ucp name]");
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `player_characters` WHERE `Char_UCP`='%s'", ucpname);
	mysql_tquery(g_SQL, cQuery, "ResignedStaff", "ds", playerid, ucpname);
	return 1;
}

forward ResignedStaff(playerid, ucp[]);
public ResignedStaff(playerid, ucp[])
{
	if(!cache_num_rows())
	{
		return Error(playerid, "No account found with UCP %s", ucp);
	}
	else
	{
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the Resign status for the UCP account "YELLOW"%s", AccountData[playerid][pAdminname], ucp);

		new cQuery[200];
		mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_characters` SET `Char_Admin`=0, `Char_AdminName`='%s' WHERE `Char_UCP`='%s'", ucp, ucp);
		mysql_tquery(g_SQL, cQuery);
	}
	return 1;
}

CMD:forceahide(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/forceahide [name/playerid]");
	if(otherid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	if(!AccountData[otherid][pAdminHide])
	{
		AccountData[otherid][pAdminHide] = 1;
		ShowTDN(playerid, NOTIFICATION_INFO, sprintf("You have hidden the admin status of %s", AccountData[otherid][pAdminname]));
	}
	else
	{
		AccountData[otherid][pAdminHide] = 0;
		ShowTDN(playerid, NOTIFICATION_INFO, sprintf("You have shown the admin status of %s", AccountData[otherid][pAdminname]));
	}
	return 1;
}

task InfoScheduleMT[60000]()
{
	if(g_Schedule)
	{
		SendClientMessageToAllEx(X11_RED, "[AdmCmd]"ARWIN1" The server has been scheduled for maintenance on %s", ReturnDate(g_ScheduleTime));
	}
	return 1;
}

task ScheduleMTExecute[1000]()
{
    if(g_Schedule)
	{
		if(g_ScheduleTime != 0 && g_ScheduleTime <= gettime())
		{
			/*for(new i = 0, j = GetPlayerPoolSize(); i <= j; i ++) if (IsPlayerConnected(i) && AccountData[i][pSpawned])
			{
				UpdatePlayerData(i);
                SavePlayerVehicle(i);
			}*/
			SaveAll();
			SendClientMessageToAllEx(X11_RED, "[AdmCmd]"ARWIN1" The server has backed up all player and vehicle data to the "PINK1"KCRP Database");
			SendRconCommand("Exit");
		}
	}
    return 1;
}

CMD:addapoint(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7)
		return PermissionError(playerid);
	
	new otherid, value;
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addapoint [name/playerid] [amount (1 - 5)]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value < 1 || value > 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be less than 1 or more than 5!");

	AccountData[otherid][aReceivedReports] += value;
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has added %d points to Admin "RED"%s", AccountData[playerid][pAdminname], value, AccountData[otherid][pAdminname]);
	return 1;
}

CMD:deletechar(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 7)
		return PermissionError(playerid);
	
	new ucpname[24];
	if(sscanf(params, "s[24]", ucpname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/deletechar [ucp name]");
	
	new query[200];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_Name` FROM `player_characters` WHERE `Char_UCP`='%s'", ucpname);
	mysql_tquery(g_SQL, query, "DeleteCharQuery", "ds", playerid, ucpname);
	SetPVarString(playerid, "DCharUCP", ucpname);
	return 1;
}

forward DeleteCharQuery(playerid, UCP[]);
public DeleteCharQuery(playerid, UCP[])
{
	if(!cache_num_rows())
	{
		Error(playerid, "No account found with UCP "RED"%s", UCP);
		return 1;
	}
	else
	{
		new sha[258], charname[MAX_PLAYER_NAME];
		for(new i; i < cache_num_rows(); i ++)
		{
			cache_get_value_name(i, "Char_Name", charname);
			
			format(sha, sizeof(sha), "%s%s\n", sha, charname);
		}
		Dialog_Show(playerid, DeleteCharList, DIALOG_STYLE_LIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Char %s", UCP), sha, "Delete", "Cancel");
	}
	return 1;
}

Dialog:DeleteCharList(playerid, response, listitem, inputtext[])
{
	if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
	if(AccountData[playerid][pAdmin] < 7) return PermissionError(playerid); // This check seems redundant as it's in the command

	new frmtdel[159], ucpname[24], Cache:execute;
	GetPVarString(playerid, "DCharUCP", ucpname, sizeof(ucpname));
	mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_characters` WHERE `Char_UCP`='%s'", ucpname);
	execute = mysql_query(g_SQL, frmtdel, true);
	if(cache_num_rows())
	{
		new charname[MAX_PLAYER_NAME], kckstr[178], playerID;

		if(listitem >= 0 && listitem < cache_num_rows())
		{
			cache_get_value_name_int(listitem, "pID", playerID);
			cache_get_value_name(listitem, "Char_Name", charname);

			format(kckstr, sizeof(kckstr), "You have successfully deleted the character:\
			\nChar Name: %s\
			\nUCP Name: %s\
			\nDatabase ID: %d", charname, ucpname, playerID);
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Char", kckstr, "Close", "");

			mysql_tquery(g_SQL, sprintf("DELETE FROM `player_characters` WHERE `pID`=%d", playerID));
			mysql_tquery(g_SQL, sprintf("DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d", playerID));
			mysql_tquery(g_SQL, sprintf("DELETE FROM `inventory` WHERE `ID`=%d", playerID));
			mysql_tquery(g_SQL, sprintf("DELETE FROM `contacts` WHERE `ID`=%d", playerID));
			mysql_tquery(g_SQL, sprintf("DELETE FROM `player_inventory` WHERE `ID`=%d", playerID));
			mysql_tquery(g_SQL, sprintf("DELETE FROM `player_housestorage` WHERE `ID`=%d", playerID));
			mysql_tquery(g_SQL, sprintf("DELETE FROM `player_flatstorage` WHERE `ID`=%d", playerID));

			DeletePVar(playerid, "DCharUCP");
		}
	}
	cache_delete(execute);
	return 1;
}
