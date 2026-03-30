CMD:turf(playerid, params[])
{
    printf("[TURF-DEBUG] /turf called by playerid=%d adminlevel=%d", playerid, AccountData[playerid][pAdmin]);
    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL)
        return PermissionError(playerid);
    if(gTurfWarState != TURF_WAR_NONE)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "A turf war is already active.");
    Turf_ShowSetupMenu(playerid);
    return 1;
}

CMD:turfs(playerid, params[])
{
    printf("[TURF-DEBUG] /turfs called by playerid=%d", playerid);
    Turf_ShowAllTurfsDialog(playerid);
    return 1;
}

CMD:ubound(playerid,params[])
{
	new TargetID;
	new tmp[256], Index;
	tmp = strtok(params,Index), TargetID = strval(tmp);
	if(AccountData[playerid][pAdmin] < 3) return SendClientMessage(playerid,COLOR_WHITE,"You need to be level 3 to use this command!");
	if(!strlen(tmp)) return SendClientMessage(playerid, COLOR_WHITE, "{6EF83C}Usage:{FFFFFF} /ubound [playerid]");
	if(!IsPlayerConnected(TargetID))return SendClientMessage(playerid,COLOR_WHITE,"Player is not connected!");
	new string[256];
	format(string, sizeof(string), "*[%s] %s has removed your World Boundaries *", AccountData[playerid][pAdminname],GetPlayerNameEx(TargetID));
	SendStaffMessage(X11_YELLOW, "*[%s] %s has removed your World Boundaries *", AccountData[playerid][pAdminname],GetPlayerNameEx(TargetID));
	SetPlayerWorldBounds(TargetID, 9999.9, -9999.9, 9999.9, -9999.9);
	if(TargetID != playerid) SendClientMessage(TargetID,COLOR_WHITE,string);
	else
	{
		format(string,sizeof(string),"* You have removed %s's World Boundaries *", GetPlayerNameEx(TargetID));
		SendClientMessage(TargetID,COLOR_WHITE,string);
		SendStaffMessage(X11_YELLOW, "* You have removed %s's World Boundaries *", GetPlayerNameEx(TargetID));
	}
	return 1;
}
CMD:setallinterior(playerid, params[])
{
	new tmp[256], Index, string[256], interior;
	tmp = strtok(params,Index);
	if(AccountData[playerid][pAdmin] < 4) return SendClientMessage(playerid,COLOR_WHITE,"You need to be level 4 to use this command!");
	if(!strlen(tmp)) return SendClientMessage(playerid, COLOR_WHITE, "{6EF83C}Usage:{FFFFFF} /setallinterior [int]");
	interior = strval(tmp);
	format(string, sizeof(string), "* Administrator %s has set all players in Interior %d *", GetAdminName(playerid), interior);
	for(new i;i<MAX_PLAYERS;i++)
	{
		SetPlayerInterior(i,interior);
	}
	SendClientMessage(playerid, COLOR_WHITE, string);
	return 1;
}

CMD:fakecmd(playerid, params[])
{
	new TargetID;
	new tmp[256],tmp2[256], Index;
	tmp = strtok(params,Index);
	tmp2 = strtok(params,Index);
	if(AccountData[playerid][pAdmin] < 5) return SendClientMessage(playerid,COLOR_WHITE,"You need to be level 5 to use this command!");
	if(!strlen(tmp) ) return SendClientMessage(playerid, COLOR_WHITE, "{6EF83C}Usage:{FFFFFF} /fakecmd [playerid] [command]");
 	if(!IsPlayerConnected(TargetID))return SendClientMessage(playerid,COLOR_WHITE,"Player is not connected!");

	TargetID = strval(tmp);
	if(strfind(tmp2, "/", false) != -1)
	{
		CallRemoteFunction("OnPlayerCommandText", "is", TargetID, tmp2);
		SendClientMessage(playerid,COLOR_WHITE,"* Fake command sent! *");
	}
	else return SendClientMessage(playerid, COLOR_WHITE, "ERROR: Add '/' before putting the command name to avoid the command unknown error!");
	return 1;
}

CMD:getcar(playerid, params[])
{
	if(CheckAdmin(playerid, 1))
	    return PermissionError(playerid);

	if	(!AccountData[playerid][pAdminDuty])
		return Info(playerid, "Cannot use admin commands while not on duty");

	new vehicleid;
	if(sscanf(params, "d", vehicleid))
	    return Info(playerid, "/getcar [vehicle ID]");

	new Float:Pos[3];
	GetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]);
	SetVehiclePos(vehicleid, Pos[0], Pos[1], Pos[2]);
	SetPlayerPos(playerid, Pos[0], Pos[1], Pos[2]+1.5);
	LinkVehicleToInterior(vehicleid, GetPlayerInterior(playerid));
	SetVehicleVirtualWorld(vehicleid, GetPlayerVirtualWorld(playerid));
	SendStaffMessage(COLOR_WHITE," %s has pulled vehicle with ID %d", AccountData[playerid][pAdminname], vehicleid);
	return 1;
}

CMD:gotocar(playerid, params[])
{
	new vehicleid;

    if (CheckAdmin(playerid, 1))
	    return PermissionError(playerid);

	if	(!AccountData[playerid][pAdminDuty])
		return Info(playerid, "Cannot use admin commands while not on duty");

	if (sscanf(params, "d", vehicleid))
	    return Info(playerid, "/gotocar [vehicle ID]");

	if (vehicleid < 1 || vehicleid > MAX_VEHICLES || !IsValidVehicle(vehicleid))
		return Info(playerid, "The vehicle ID you entered is not valid.");

	static
	    Float:x,
	    Float:y,
	    Float:z;

	GetVehiclePos(vehicleid, x, y, z);
	SetPlayerPos(playerid, x, y - 2, z + 2);

	return 1;
}
CMD:ejectall(playerid,params[])
{
	if(AccountData[playerid][pAdmin] < 4) return SendClientMessage(playerid,COLOR_WHITE,"You need to be level 4 to use this command!");
 	new Float:x, Float:y, Float:z;
	for(new i = 0; i < MAX_PLAYERS; i++){if(IsPlayerConnected(i) && (i != playerid)){if(IsPlayerInAnyVehicle(i)){GetPlayerPos(i,x,y,z);SetPlayerPos(i,x,y,z+3);}}}
	new string[128];
	format(string,sizeof(string),"* Administrator %s has Ejected all Players *", AccountData[playerid][pAdminname]);
	return SendClientMessageToAll(COLOR_WHITE, string);
}
CMD:uboundall(playerid,params[])
{
	new string[256];
	if(AccountData[playerid][pAdmin] < 4) return SendClientMessage(playerid,COLOR_WHITE,"You need to be level 4 to use this command!");
	for(new i;i<MAX_PLAYERS;i++)
	{
		SetPlayerWorldBounds(i, 9999.9, -9999.9, 9999.9, -9999.9);
	}
	format(string,sizeof(string),"* Administrator %s has Ubound all players *", AccountData[playerid][pAdminname]);
	SendClientMessageToAll(COLOR_WHITE,string);
	return 1;
}

/* Commands Pengurus */
CMD:mute(playerid, params[]) {
	if(AccountData[playerid][pAdmin] < 1)
		return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/mute [name/playerid]");

	if(!IsPlayerConnected(otherid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	if(SvMutePlayerStatus(otherid)) {
		SvMutePlayerDisable(otherid);
		SendClientMessageEx(otherid, -1, "[i] You have been unmuted by an admin.");
	} else {
		SvMutePlayerEnable(otherid);
		SendClientMessageEx(otherid, -1, "[i] You have been muted by an admin.");
	}
	return 1;
}

CMD:entercar(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1)
		return PermissionError(playerid);
	
	new vehicleid, seatid;

	if(sscanf(params, "d", vehicleid))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/entercar [vehicle ID]");
	
	if(vehicleid < 1 || vehicleid > GetVehiclePoolSize() || !IsValidVehicle(vehicleid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You entered an invalid vehicle ID!");
	
	seatid = GetAvailableSeat(vehicleid, 0);

	if(seatid == -1)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no empty seats in that vehicle!");
	
	PutPlayerInVehicle(playerid, vehicleid, seatid);
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You entered vehicle ID %d", vehicleid));
	return 1;
}

CMD:afactduty(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) 
		return PermissionError(playerid);
	
	if(AccountData[playerid][pFaction] == FACTION_POLICE) {
		if(!AccountData[playerid][pDutyPD]) {
			AccountData[playerid][pDutyPD] = true;
			Info(playerid, "You are now "GREEN"On Duty"WHITE" for the Police Department");
		} else {
			AccountData[playerid][pDutyPD] = false;
			Info(playerid, "You are now "RED"Off Duty"WHITE" for the Police Department");
		}
	}
	else if(AccountData[playerid][pFaction] == FACTION_GOVERNMENT) {
		if(!AccountData[playerid][pDutyPemerintah]) {
			AccountData[playerid][pDutyPemerintah] = true;
			Info(playerid, "You are now "GREEN"On Duty"WHITE" for the Government");
		} else {
			AccountData[playerid][pDutyPemerintah] = false;
			Info(playerid, "You are now "RED"Off Duty"WHITE" for the Government");
		}
	}
	else if(AccountData[playerid][pFaction] == FACTION_EMS) {
		if(!AccountData[playerid][pDutyEms]) {
			AccountData[playerid][pDutyEms] = true;
			Info(playerid, "You are now "GREEN"On Duty"WHITE" for EMS");
		} else {
			AccountData[playerid][pDutyEms] = false;
			Info(playerid, "You are now "RED"Off Duty"WHITE" for EMS");
		}
	}
	else if(AccountData[playerid][pFaction] == FACTION_MECHANIC) {
		if(!AccountData[playerid][pDutyBengkel]) {
			AccountData[playerid][pDutyBengkel] = true;
			Info(playerid, "You are now "GREEN"On Duty"WHITE" for the Workshop");
		} else {
			AccountData[playerid][pDutyBengkel] = false;
			Info(playerid, "You are now "RED"Off Duty"WHITE" for the Workshop");
		}
	}
	else if(AccountData[playerid][pFaction] == FACTION_MERCHANT) {
		if(!AccountData[playerid][pDutyPedagang]) {
			AccountData[playerid][pDutyPedagang] = true;
			Info(playerid, "You are now "GREEN"On Duty"WHITE" as a Merchant");
		} else {
			AccountData[playerid][pDutyPedagang] = false;
			Info(playerid, "You are now "RED"Off Duty"WHITE" as a Merchant");
		}
	}
	else if(AccountData[playerid][pFaction] == FACTION_RIDE_HAILING) {
		return ShowTDN(playerid, NOTIFICATION_WARNING, "Soldiers don't need to go on duty!");
	}
	RefreshFactionMap(playerid);
	return 1;
}

// CMD:ahealth(playerid, params[])
// {
// 	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

// 	new otherid;
// 	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ahealth [name/ID]");
// 	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
// 	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Use ~y~'/health'");

// 	new string[400];
// 	new hh = AccountData[otherid][pHead];
// 	new hp = AccountData[otherid][pPerut];
// 	new htk = AccountData[otherid][pRHand];
// 	new htka = AccountData[otherid][pLHand];
// 	new hkk = AccountData[otherid][pRFoot];
// 	new hkka = AccountData[otherid][pLFoot];
// 	format(string, sizeof string, "Body Part\tCondition\n");
// 	format(string, sizeof string, "%s "WHITE"Head\t%d.0%%\n", string, hh);
// 	format(string, sizeof string, "%s "GRAY"Stomach\t%d.0%%\n", string, hp);
// 	format(string, sizeof string, "%s "WHITE"Right Arm\t%d.0%%\n", string, htk);
// 	format(string, sizeof string, "%s "GRAY"Left Arm\t%d.0%%\n", string, htka);
// 	format(string, sizeof string, "%s "WHITE"Right Leg\t%d.0%%\n", string, hkk);
// 	format(string, sizeof string, "%s "GRAY"Left Leg\t%d.0%%\n", string, hkka);
// 	ShowPlayerDialog(playerid, DIALOG_HEALTH, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY"WHITE" - Health", string, "Close", "");
//     return 1;
// }

CMD:atoggle(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);
	
	if(!AccountData[playerid][pTogAC]) {
		AccountData[playerid][pTogAC] = true;
	} else AccountData[playerid][pTogAC] = false;

	SendClientMessageEx(playerid, -1, "[i] You have %s"WHITE" Admin Chatlog", AccountData[playerid][pTogAC] ? ""GREEN"Enabled" : ""RED"Disabled");
	return 1;
}

alias:checkmypoint("cmp")
CMD:checkmypoint(playerid, params[])
{
	SendClientMessageEx(playerid, -1, "[i] Your Admin Received Points are "YELLOW"%d Points", AccountData[playerid][aReceivedReports]);
	return 1;
}

alias:checkdiscorducp("cdu")
CMD:checkdiscorducp(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new DCID[24], cQuery[200], Cache:execute;
	if(sscanf(params, "s", DCID)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/checkdiscorducp [discord id]");
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT `Char_Name` FROM `player_characters` WHERE `Char_DiscordID`='%s'", DCID);
	execute = mysql_query(g_SQL, cQuery, true);
	if(cache_num_rows())
	{
		new playerUCP[24];
		cache_get_value_name(0, "Char_Name", playerUCP);

		SendClientMessageEx(playerid, X11_DARKORANGE, "[Discord Checker]: DiscordID: %s // UCP Name: %s // Status: "GREEN"Valid", DCID, playerUCP);
	}
	else
	{
		Error(playerid, "No user control panel account found with DiscordID: %s", DCID);
	}

	cache_delete(execute);
	return 1;
}

CMD:aweap(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/aweap [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	new sha[598], weaponid, ammo, bool: found = false;
	for (new x = 1; x < MAX_WEAPON_SLOT; x ++)
	{
		GetPlayerWeaponData(otherid, x, weaponid, ammo);

		if(weaponid)
		{
			format(sha, sizeof(sha), "%s%s\t%d Ammo\n", sha, ReturnWeaponName(weaponid), ammo);
			found = true;
		}
	}
	
	if(!found)
    {
        PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Weapon Ownership",
        "That player does not have any weapons!", "Close", "");
    }

	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s", ReturnName(otherid)),
	sha, "Close", "");
	return 1;
}

alias:setthestars("setstars")
CMD:setthestars(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);
	
	new otherid, cQuery[255];
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setthestars [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pTheStars]) return Error(playerid, "That player already has The Stars status. Use '"YELLOW"/removestars"WHITE"' to revoke the status"); //ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut sudah to The Stars~n~Use ~y~'/removestars'");

	AccountData[otherid][pTheStars] = 1;
	AccountData[otherid][pTheStarsTime] = gettime() + (30 * 86400); // 1 month of The Stars time
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has given "PINK1"The Stars"ARWIN1" status to "YELLOW"%s(%d)"ARWIN1" for 30 days", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
	SendCustomMessage(otherid, "THE STARS", "%s has made you The Stars for 30 days!", AccountData[playerid][pAdminname]);

	mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_characters` SET `Char_TheStars`=%d, `Char_TheStarsTime`=%d WHERE `pID`=%d", AccountData[otherid][pTheStars], AccountData[otherid][pTheStarsTime], AccountData[otherid][pID]);
	mysql_tquery(g_SQL, cQuery);
	return 1;
}

CMD:osetstars(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new playerName[24], onlinePlayerName[24], cQuery[255];
	if(sscanf(params, "s[24]", playerName)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/osetstars [player name]");

	foreach(new i : Player)
	{
		GetPlayerName(i, onlinePlayerName, MAX_PLAYER_NAME);

		if(strfind(playerName, onlinePlayerName, true) != -1)
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is currently online!");
		}
	}
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has given The Stars status (offline) for 30 days"ARWIN1" to the account "YELLOW"%s", AccountData[playerid][pAdminname], playerName);

	new duration = gettime() + (30 * 86400); // 30 Days
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_characters` SET `Char_TheStars`=1, `Char_TheStarsTime`=%d WHERE `Char_Name`='%s'", duration, playerName);
	mysql_tquery(g_SQL, cQuery);
	return 1;
}

CMD:removestars(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removestars [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!AccountData[otherid][pTheStars]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not The Stars!");

	AccountData[otherid][pTheStars] = 0;
	AccountData[otherid][pTheStarsTime] = 0;
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has revoked "PINK1"The Stars"ARWIN1" status from player "YELLOW"%s(%d)", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
	SendCustomMessage(otherid, "THE STARS", "%s has revoked your status as The Stars!", AccountData[playerid][pAdminname]);
	
	static cQuery[255];
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_characters` SET `Char_TheStars`=%d, `Char_TheStarsTime`=%d WHERE `pID`=%d", AccountData[otherid][pTheStars], AccountData[otherid][pTheStarsTime], AccountData[otherid][pID]);
	mysql_tquery(g_SQL, cQuery);
	return 1;
}

CMD:clearroleoff(playerid, params[]) 
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new playerName[24], playerOnlineName[24];
	if(sscanf(params, "s[24]", playerName)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/clearroleoff [player name]");
	foreach(new i : Player) 
	{
		GetPlayerName(i, playerOnlineName, MAX_PLAYER_NAME);

		if(strfind(playerOnlineName, playerName, true) != -1) 
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online! Use '/clearroleoff'");
		}
	}
	new query[255];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `pID` FROM `player_characters` WHERE `Char_Name`='%e'", playerName);
	mysql_tquery(g_SQL, query, "MakeRoleOffline", "ds", playerid, playerName);
	return 1;
}

CMD:resetdelay(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 4) return PermissionError(playerid);

	new otherid, type[24], icsr[255];
	if(sscanf(params, "us[24]", otherid, type)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/resetdelay [name/ID] [type]~n~mower, delivery, sweeper, forklift");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!strcmp(type, "mower", true))
	{
		AccountData[otherid][pMowerTime] = 0;
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You have reset the mowing sidejob delay for "YELLOW"%s(%d).", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset your mowing sidejob delay.", GetAdminName(playerid));

		mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_MowerTime`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
		mysql_tquery(g_SQL, icsr);
	}
	else if(!strcmp(type, "delivery", true))
	{
		AccountData[otherid][pDeliveryTime] = 0;
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset the delivery sidejob delay for "YELLOW"%s(%d).", GetAdminName(playerid), AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset your delivery sidejob delay.", GetAdminName(playerid));

		mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_DeliveryDelay`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
		mysql_tquery(g_SQL, icsr);
	}
	else if(!strcmp(type, "sweeper", true))
	{
		AccountData[otherid][pSweeperTime] = 0;
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset the sweeper sidejob delay for "YELLOW"%s(%d).", GetAdminName(playerid), AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset your sweeper sidejob delay.", GetAdminName(playerid));

		mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_SweeperDelay`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
		mysql_tquery(g_SQL, icsr);
	}
	else if(!strcmp(type, "forklift", true))
	{
		AccountData[otherid][pForkliftTime] = 0;
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset the forklift sidejob delay for "YELLOW"%s(%d).", GetAdminName(playerid), AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has reset your forklift sidejob delay.", GetAdminName(playerid));

		mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_ForkliftDelay`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
		mysql_tquery(g_SQL, icsr);
	}

	new shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /resetdelay %s on %s", type, AccountData[otherid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:fightstyle(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	if(!Dialog_Opened(playerid))
	{
		Dialog_Show(playerid, DIALOG_SELECT_FSTYLE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fight Style",
		"Fight Normal\
		\n"GRAY"Fight Boxing\
		\nFight Kungfu\
		\n"GRAY"Fight KneeHead\
		\nFight GrabKick\
		\nFight Elbow", "Select", "Cancel");
	}
	return 1;
}

Dialog:DIALOG_SELECT_FSTYLE(playerid, response, listitem, inputtext[])
{
	if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
	switch(listitem)
	{
		case 0:// Normal
		{
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_NORMAL);
			ShowTDN(playerid, NOTIFICATION_INFO, "Fight Style changed to normal");
		}
		case 1:// Boxing
		{
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_BOXING);
			ShowTDN(playerid, NOTIFICATION_INFO, "Fight Style changed to boxing");
		}
		case 2:// 
		{
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_KUNGFU);
			ShowTDN(playerid, NOTIFICATION_INFO, "Fight Style changed to kungfu");
		}
		case 3:// 
		{
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_KNEEHEAD);
			ShowTDN(playerid, NOTIFICATION_INFO, "Fight Style changed to kneehead");
		}
		case 4:// 
		{
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_GRABKICK);
			ShowTDN(playerid, NOTIFICATION_INFO, "Fight Style changed to grabkick");
		}
		case 5:// 
		{
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_ELBOW);
			ShowTDN(playerid, NOTIFICATION_INFO, "Fight Style changed to elbow");
		}
	}
	return 1;
}

CMD:tpm(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1)
		return PermissionError(playerid);
	
	new vehicleid = GetPlayerVehicleID(playerid);
	new Float:X, Float:Y, Float:Z;
	X = GetPVarFloat(playerid, "tpX");
	Y = GetPVarFloat(playerid, "tpY");
	Z = GetPVarFloat(playerid, "tpZ");
	if(X == 0.0 || Y == 0.0 || Z == 0.0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't marked the map yet!");

	if(IsPlayerInAnyVehicle(playerid))
	{
		SetVehiclePos(vehicleid, X, Y, Z);
		SetPVarFloat(playerid, "tpX", 0.0);
		SetPVarFloat(playerid, "tpY", 0.0);
		SetPVarFloat(playerid, "tpZ", 0.0);
	}
	else
	{
		SetPlayerPos(playerid, X, Y, Z);
		SetPVarFloat(playerid, "tpX", 0.0);
		SetPVarFloat(playerid, "tpY", 0.0);
		SetPVarFloat(playerid, "tpZ", 0.0);
	}
	
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully teleported to the map marker!");
	return 1;
}

CMD:onlinelist(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	
	new string[3050], hours, minutes, seconds;
	format(string, sizeof(string), "Player Name\tOnline Time\n");
	for(new i = 0; i < 30; i ++) if (AccountData[i][IsLoggedIn] && IsPlayerConnected(i))
	{
		GetElapsedTime(AccountData[i][OnlineTimer], hours, minutes, seconds);
		format(string, sizeof(string), "%s"PINK"P%d:"WHITE" %s\t%d Hours %d Minutes\n", string, i, AccountData[i][pName], hours, minutes);
	}
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Online List", string, "Close", "");
	return 1;
}

CMD:listafk(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	new string[3050], hours, minutes, seconds, bool: find = false;
	format(string, sizeof(string), "#Player\tAFK Time\n");
	foreach(new i : Player) if (AccountData[i][IsLoggedIn] && IsPlayerPaused(i))
	{
		GetElapsedTime((GetPlayerPausedTime(i)/1000), hours, minutes, seconds);
		format(string, sizeof(string), "%s"PINK1"P%d:"WHITE" %s\t%02d:%02d:%02d\n", string, i, AccountData[i][pName], hours, minutes, seconds);
		find = true;
	}
	if(!find)
		Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- AFK Players", "There are no AFK players", "Close", "");
	else 
		Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- AFK Players", string, "Close", "");
	return 1;		
}

CMD:customnumber(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);
	
	new otherid, number[64];
	if(sscanf(params, "us[64]", otherid, number)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/customnumber [playerid] [number]");
	if(isnull(number) || !IsNumeric(number)) return	ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid number!");
	if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	new query[598];
	mysql_format(g_SQL, query, sizeof(query), "SELECT Char_PhoneNum FROM player_characters WHERE Char_PhoneNum='%s'", number);
	mysql_tquery(g_SQL, query, "PhoneNumberCustom", "iis", playerid, otherid, number);
	return 1;
}

CMD:custombankacc(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new otherid, newrek;
	if(sscanf(params, "ud", otherid, newrek)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/custombankacc [name/ID] [new account number]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	new icsr[255];
	mysql_format(g_SQL, icsr, sizeof(icsr), "SELECT `Char_BankRek` FROM `player_characters` WHERE `Char_BankRek`=%d", newrek);
	mysql_tquery(g_SQL, icsr, "CustomBankACC", "iid", playerid, otherid, newrek);
	return 1;
}

FUNC::CustomBankACC(playerid, otherid, rekening)
{
	if(cache_num_rows())
	{
		return Error(playerid, "Account number is already registered, please use another one!");
	}
	else
	{
		static oldrek;
		oldrek = AccountData[otherid][pBankRek];
		AccountData[otherid][pBankRek] = rekening;

		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the account number of "YELLOW"%s(%d)"DARKORANGE" [%d] ~> [%d]", AccountData[playerid][pAdminname], ReturnName(otherid), otherid, oldrek, rekening);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has changed your account number. Before: "YELLOW"%d"ARWIN1" After: "YELLOW"%d", AccountData[playerid][pAdminname], oldrek, rekening);
		
		static tmp[125];
		format(tmp, sizeof(tmp), "Used cmd /custombankacc to change %s's account number to %d.", AccountData[otherid][pName], rekening);
		AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);

		new query[255];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_BankRek`= %d WHERE `pID`=%d", rekening, AccountData[otherid][pID]);
		mysql_tquery(g_SQL, query);
	}
	return 1;
}

forward PhoneNumberCustom(playerid, otherid, const number[]);
public PhoneNumberCustom(playerid, otherid, const number[])
{
	if(cache_num_rows())
	{
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That number is already in the database, use another one!");
	}
	else
	{
		format(AccountData[otherid][pPhone], 64, number);
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has customized the phone number of "YELLOW"%s(%d) to %s", GetAdminName(playerid), GetRPName(otherid), otherid, number);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s"ARWIN1" has changed your phone number to "YELLOW"%s.", GetAdminName(playerid), number);

		static tmp[125];
		format(tmp, sizeof(tmp), "Used cmd /customnumber to change %s's phone number to %s.", AccountData[otherid][pName], number);
		AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);

		new query[255];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_PhoneNum`='%s' WHERE `pID`=%d", number, AccountData[otherid][pID]);
		mysql_tquery(g_SQL, query);
	}
	return 1;
}

CMD:changegender(playerid, params[])
{
	if (CheckAdmin(playerid, 3))
		return PermissionError(playerid);
	
	new id, gender;
	if(sscanf(params, "ud", id, gender))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/changegender [playerid/Name] [gender]~n~1.Male, 2.Female");
	
	if(gender < 1 || gender > 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Gender ID!");

	AccountData[id][pGender] = gender;
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the gender of "YELLOW"%s(%d) to %s", GetAdminName(playerid), AccountData[id][pName], id, (gender == 1) ? "Male" : "Female");
	SendClientMessageEx(id, X11_GRAY, "[AdmCmd] Admin "RED"%s"ARWIN1" has set your gender to %s.", GetAdminName(playerid), (gender == 1) ? "Male" : "Female");
	
	new icsr[200];
	mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Gender`=%d WHERE `pID`=%d", gender, AccountData[id][pID]);
	mysql_tquery(g_SQL, icsr);
	return 1;
}

CMD:respawnallveh(playerid, params[])
{
	if(CheckAdmin(playerid, 3))
		return PermissionError(playerid);
	
	SetTimer("ReloadPVeh", 5000, false);
	SendClientMessageToAllEx(-1, ""YELLOW"INFORMATION:"WHITE" All spawned Player vehicles will be reloaded in 5 seconds!");
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has started the player vehicle reloading timer!");
	return 1;
}

CMD:torture(playerid, params[])
{
	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/torture [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pAdmin] > AccountData[playerid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot use this on an Admin of a higher level than you!");
	
	static Float:x, Float:y, Float:z;
	GetPlayerPos(otherid, x, y, z);
	SetPlayerPos(otherid, x, y, z + 999999999999999999);
	SendClientMessageEx(otherid, X11_DARKORANGE, "[i] You have been tortured by %s", AccountData[playerid][pAdminname]);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has used /torture on player "YELLOW"%s(%d)", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
	return 1;
}

CMD:checkmask(playerid, params[])
{
	if(CheckAdmin(playerid, 1))
		return PermissionError(playerid);
	
	if(isnull(params) || strlen(params) > 64)
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/checkmask [mask number]");
	
	new Cache:execute;

	execute = mysql_query(g_SQL, sprintf("SELECT `Char_Name` FROM `player_characters` WHERE `Char_MaskID` = '%d';", strval(params)));
	if(cache_num_rows()) {
		new name[MAX_PLAYER_NAME];
		cache_get_value_name(0, "Char_Name", name);
		SendClientMessageEx(playerid, -1, "[i] Mask ID: "YELLOW"%d "WHITE"belongs to account "YELLOW"%s.", strval(params), name);
	}
	else SendClientMessageEx(playerid, -1, "[i] No character is using that mask!");
	cache_delete(execute);
	return 1;
}

CMD:masked(playerid, params[])
{
	if(CheckAdmin(playerid, 1))
		return PermissionError(playerid);
	
	SendClientMessageEx(playerid, X11_GREY_60, "-----------------------------------------------------------");

	foreach(new i : Player) if(AccountData[i][pMaskOn]) {
		SendClientMessageEx(playerid, Y_YELLOW, "%s (%d)", ReturnNames(i, 0), AccountData[i][pMaskID]);
	}
	SendClientMessageEx(playerid, X11_GREY_60, "-----------------------------------------------------------");
	return 1;
}

CMD:clearrole(playerid, params[])
{
	if(CheckAdmin(playerid, 3))
		return PermissionError(playerid);

	new otherid;
	if(sscanf(params,"u",otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/clearrole [ID/Name]");
	if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	if(AccountData[otherid][pUsingUniform]) {
		AccountData[otherid][pUsingUniform] = false;
		SetPlayerSkin(otherid, AccountData[otherid][pSkin]);
	}
	if(AccountData[otherid][pDutyPD] == 1 || AccountData[otherid][pDutyPemerintah] == 1
		|| AccountData[otherid][pDutyEms] == 1 || AccountData[otherid][pDutyBengkel] == 1
		|| AccountData[otherid][pDutyPedagang] == 1 || AccountData[otherid][pDutyTrans] == 1)
	{
		AccountData[otherid][pDutyPD] = AccountData[otherid][pDutyPemerintah] = AccountData[otherid][pDutyEms] = AccountData[otherid][pDutyBengkel] = 	AccountData[otherid][pDutyPedagang] = AccountData[otherid][pDutyTrans] = 0;
	}
	AccountData[otherid][pFaction] = 0;
	AccountData[otherid][pFactionRank] = 0;
	AccountData[otherid][pFamily] = -1;
	AccountData[otherid][pFamilyRank] = 0;
	RefreshFactionMap(otherid);

	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You made %s a regular citizen", ReturnName(otherid)));
	SendClientMessageEx(otherid, -1, "[i] Admin %s has set your Faction or Gang status to: Citizen", GetAdminName(playerid));
	
	new query[200];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Faction`=%d, `Char_FactionRank`=%d, `Char_Family`=%d, `Char_FamilyRank`=%d WHERE `pID`=%d", AccountData[otherid][pFaction], AccountData[otherid][pFactionRank], AccountData[otherid][pFamily], AccountData[otherid][pFamilyRank], AccountData[otherid][pID]);
	mysql_tquery(g_SQL, query);

	static tmp[125];
	format(tmp, sizeof(tmp), "Used cmd /clearrole to make %s a citizen.", AccountData[otherid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);
	return 1;
}

alias:giveredmoney("grm")
CMD:giveredmoney(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new otherid, value;
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/giveredmoney [name/ID] [amount]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1!");

	AccountData[otherid][pRedMoney] += value;
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" gave you Red Money amounting to "RED"%s", AccountData[playerid][pAdminname], FormatMoney(value));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" gave Red Money amounting to "RED"%s"ARWIN1" to player "YELLOW"%s(%d)", AccountData[playerid][pAdminname], FormatMoney(value), AccountData[otherid][pName], otherid);
	
	new shstr[255];
	format(shstr, sizeof(shstr), "Used command /giveredmoney for $%d to UCP:[%s] Name:[%s]", value, AccountData[otherid][pUCP], AccountData[otherid][pName]);
	AddAdminLog(AccountData[playerid][pUCP], AccountData[playerid][pName], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:panel(playerid, params[])
{
	if(CheckAdmin(playerid, 6) && !IsPlayerAdmin(playerid))
		return PermissionError(playerid);

	if(g_ServerLocked)
		Dialog_Show(playerid, ServerPanel, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Server Panel", "Unlock Server\n"GRAY"Set Hostname\nSet Weburl\n"GRAY"Server Info", "Select", "Cancel");

	else Dialog_Show(playerid, ServerPanel, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Server Panel", "Lock Server\n"GRAY"Set Hostname\nSet Weburl\n"GRAY"Server Info", "Select", "Cancel");
	return 1;
}
Dialog:ServerPanel(playerid, response, listitem, inputtext[])
{
	if (CheckAdmin(playerid, 6))
		return 0;

	if(response)
	{
		switch(listitem)
		{
			case 0:// Lock/Unlock Server
			{
				if(g_ServerLocked)
				{
					g_ServerLocked = false;

					SendRconCommand("password 0");
					SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has unlocked the Server", GetAdminName(playerid));
				}
				else Dialog_Show(playerid, LockServer, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Lock Server", "Please enter the password to lock the server\n"YELLOW"(Enter in the field below):", "Lock", "Cancel");
			}
            case 1: Dialog_Show(playerid, SetHostname, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Hostname", "Please enter the new server hostname\n"YELLOW"(Enter in the field below):", "Submit", "Back");
            case 2: Dialog_Show(playerid, SetWeburl, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Weburl", "Please enter the Weburl / MOTD of the Server to be used\nE.g.: discord.gg/kcrp", "Submit", "Cancel");
			case 3: Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Server Information", "Category\tValue\nDynamic Object:\t%d\nVehicle's Count:\t%d", "Close", "", Streamer_CountItems(STREAMER_TYPE_OBJECT), GetVehiclePoolSize());
		}
	}
	else ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection!");
	return 1;
}
Dialog:LockServer(playerid, response, listitem, inputtext[])
{
    if (CheckAdmin(playerid, 6))
        return 0;

    if(response)
    {
        if(isnull(inputtext) || !strcmp(inputtext, "0"))
            return Dialog_Show(playerid, LockServer, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Lock Server", "Please enter the password to lock the server\n"YELLOW"(Enter in the field below):", "Lock", "Back");

        if(strlen(inputtext) > 32)
            return Dialog_Show(playerid, LockServer, DIALOG_STYLE_INPUT, "Lock Server", "Error: Please enter less than 32 characters.\n\nPlease enter the password to lock the server\n"YELLOW"(Enter in the field below):", "Lock", "Back");

        static
            str[48];

        format(str, sizeof(str), "password %s", inputtext);
        g_ServerLocked = true;

        SendRconCommand(str);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has locked the server (password: %s).", GetAdminName(playerid), inputtext);
    }
    else callcmd::panel(playerid, "\1");
    return 1;
}
Dialog:SetHostname(playerid, response, listitem, inputtext[])
{
    if (CheckAdmin(playerid, 6))
        return 0;

    if(response)
    {
        if(isnull(inputtext))
            return Dialog_Show(playerid, SetHostname, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Hostname", "Please enter the new server hostname\n"YELLOW"(Enter in the field below):", "Submit", "Back");

        static
            str[128];

        format(str, sizeof(str), "hostname %s", inputtext);

        SendRconCommand(str);
        SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the hostname to \"%s\".", GetAdminName(playerid), inputtext);
    }
    else callcmd::panel(playerid, "\1");
    return 1;
}

Dialog:SetWeburl(playerid, response, listitem, inputtext[])
{
	if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

	if(!response) return callcmd::panel(playerid, "\1");

	if(isnull(inputtext)) return Dialog_Show(playerid, SetWeburl, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Weburl",
	"Error: Cannot be empty!\nPlease enter the Weburl / MOTD of the Server to be used\nE.g.: discord.gg/kcrp", "Submit", "Cancel");

	static frmxt[225];
	format(frmxt, sizeof(frmxt), "weburl %s", inputtext);
	SendRconCommand(frmxt);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the Server MOTD to \"%s\".", AccountData[playerid][pAdminname], inputtext);
	return 1;
}

CMD:near(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

	for(new i = 0; i < MAX_DYNAMIC_SPEED; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 4, SpeedData[i][speedPos][0], SpeedData[i][speedPos][1], SpeedData[i][speedPos][2]))
			return Warning(playerid, "Dynamic Speed Cam nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_OBJECT; i ++) 
	{
		if(IsPlayerInRangeOfPoint(playerid, 4.0, ObjectData[i][objectPos][0], ObjectData[i][objectPos][1], ObjectData[i][objectPos][2]))
			return Warning(playerid, "Dynamic Object nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_OBJECTTEXT; i ++) if (ObjectTextData[i][oExists])
	{
		if(IsPlayerInRangeOfPoint(playerid, 4, ObjectTextData[i][oPos][0], ObjectTextData[i][oPos][1], ObjectTextData[i][oPos][2]))
			return Warning(playerid, "Dynamic Object Text nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_RENTAL; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.0, RentalData[i][RentalPos][0], RentalData[i][RentalPos][1], RentalData[i][RentalPos][2]))
			return Warning(playerid, "Dynamic Rental nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_warehouse; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 1.8, warehouseData[i][warehousePOS][0], warehouseData[i][warehousePOS][1], warehouseData[i][warehousePOS][2]))
			return Warning(playerid, "Dynamic Warehouse nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_GATE; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 10.0, GateData[i][gateclosePos][0], GateData[i][gateclosePos][1], GateData[i][gateclosePos][2]))
			return Warning(playerid, "Dynamic Gate nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_BUTTON; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 1.8, ButtonData[i][ButtonPos][0], ButtonData[i][ButtonPos][1], ButtonData[i][ButtonPos][2]))
			return Warning(playerid, "Dynamic Button nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_RUSUN; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.0, RusunData[i][rusunExtPos][0], RusunData[i][rusunExtPos][1], RusunData[i][rusunExtPos][2]) || IsPlayerInRangeOfPoint(playerid, 2.0, RusunData[i][rusunIntPos][0], RusunData[i][rusunIntPos][1], RusunData[i][rusunIntPos][2]))
			return Warning(playerid, "Dynamic Apartment nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_WARUNG; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.5, WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2]))
			return Warning(playerid, "Dynamic Shop nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_LABEL; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.5, LabelData[i][labelPos][0], LabelData[i][labelPos][1], LabelData[i][labelPos][2]))
			return Warning(playerid, "Dynamic Label nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_KANABIS; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.5, LadangData[i][kanabisX], LadangData[i][kanabisY], LadangData[i][kanabisZ]))
			return Warning(playerid, "Dynamic Cannabis nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_FAMILIES; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.5, FamData[i][famgaragePos][0], FamData[i][famgaragePos][1], FamData[i][famgaragePos][2]))
			return Warning(playerid, "Dynamic Gangs Garage nearest to you, ID %d", i);	
		
		if(IsPlayerInRangeOfPoint(playerid, 2.5, FamData[i][famExtPos][0], FamData[i][famExtPos][1], FamData[i][famExtPos][2]))
			return Warning(playerid, "Dynamic Gangs Door nearest to you, ID %d", i);	
	}
	
	for(new i = 0; i < MAX_RUMAH; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.0, HouseData[i][hsExtPos][0], HouseData[i][hsExtPos][1], HouseData[i][hsExtPos][2]) || IsPlayerInRangeOfPoint(playerid, 2.0, HouseData[i][hsIntPos][0], HouseData[i][hsIntPos][1], HouseData[i][hsIntPos][2]))
			return Warning(playerid, "Dynamic House nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_ROBBERY; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.0, RobberyData[i][robberyPos][0], RobberyData[i][robberyPos][1], RobberyData[i][robberyPos][2]))
			return Warning(playerid, "Dynamic Robbery nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DYNAMIC_TRASH; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.5, TrashData[i][trashPos][0], TrashData[i][trashPos][1], TrashData[i][trashPos][2]))
			return Warning(playerid, "Dynamic Trash nearest to you, ID %d", i);
	}
	
	for(new i = 0; i < MAX_PUBLIC_GARAGE; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 3.0, PublicGarage[i][pgPOS][0], PublicGarage[i][pgPOS][1], PublicGarage[i][pgPOS][2]))
			return Warning(playerid, "Dynamic Public Garage nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_ATM; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 3.0, AtmData[i][atmX], AtmData[i][atmY], AtmData[i][atmZ]))
			return Warning(playerid, "Dynamic ATM nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_ACTORSS; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 2.0, aData[i][aPos][0], aData[i][aPos][1], aData[i][aPos][2]))
			return Warning(playerid, "Dynamic Actor nearest to you, ID %d", i);
	}

	for(new i = 0; i < MAX_DOOR; i ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 3.0, DoorData[i][dExtposX], DoorData[i][dExtposY], DoorData[i][dExtposZ]))
			return Warning(playerid, "Dynamic Door nearest to you, ID %d", i);
	}
	return 1;
}

CMD:nearest(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid)) return 0;
	if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

	new id, found, Float:px, Float:py, Float:pz;
	GetPlayerPos(playerid, px, py, pz);

	SendClientMessage(playerid, COLOR_YELLOW, "[Nearest] Nearby Dynamic IDs:");

	if((id = House_Nearest(playerid)) != -1)
	{
		SendClientMessageEx(playerid, COLOR_WHITE, " House ID: "YELLOW_E"%d", id);
		found++;
	}
	if((id = RusunNearest(playerid)) != -1)
	{
		SendClientMessageEx(playerid, COLOR_WHITE, " Apartment ID: "YELLOW_E"%d", id);
		found++;
	}
	if((id = GarkotNearby(playerid)) != -1)
	{
		SendClientMessageEx(playerid, COLOR_WHITE, " Public Garage ID: "YELLOW_E"%d", id);
		found++;
	}
	if((id = NearestAtm(playerid)) != -1)
	{
		SendClientMessageEx(playerid, COLOR_WHITE, " ATM ID: "YELLOW_E"%d", id);
		found++;
	}
	if((id = Warung_Nearest(playerid)) != -1)
	{
		SendClientMessageEx(playerid, COLOR_WHITE, " Shop ID: "YELLOW_E"%d", id);
		found++;
	}

	foreach(new i : Gate)
	{
		if(GetDistanceBetweenPoints(GateData[i][gateclosePos][0], GateData[i][gateclosePos][1], GateData[i][gateclosePos][2], px, py, pz) <= 15.0)
		{
			SendClientMessageEx(playerid, COLOR_WHITE, " Gate ID: "YELLOW_E"%d", i);
			found++;
		}
	}

	if(!found)
		SendClientMessage(playerid, COLOR_GREY, " Nothing found nearby.");

	return 1;
}

CMD:ainv(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1)
		return PermissionError(playerid);

	new userid;
	if(sscanf(params, "u", userid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ainv [name/ID]");
	if(!IsPlayerConnected(userid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	Player_Item(playerid, userid);
	return 1;
}

CMD:restart(playerid, params[])
{
	new times;

	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);	
	if(g_RestartServer)
	{
		g_RestartServer = 0;
		g_RestartTime = 0;
		TextDrawHideForAll(gServerTextdraws[0]);
		return SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] The restart time has been postponed by "RED"%s.", GetAdminName(playerid));
	}
	if(sscanf(params, "d", times))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/restart [seconds]");
	
	if(times < 5 || times > 600)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Time cannot be less than 5 or more than 600!");
	
	g_RestartServer = 1;
	g_RestartTime = times;
	TextDrawShowForAll(gServerTextdraws[0]);
    SendClientMessageToAllEx(X11_GRAY, "[AdmCmd] Admin "RED"%s"ARWIN1" has started the server restart timer for "YELLOW"%d seconds.", GetAdminName(playerid), times);

	static icsr[125];
	format(icsr, sizeof(icsr), "Used cmd /restart for %d seconds.", times);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), icsr);
	return 1;
}

CMD:avehall(playerid, params[])
{
	new times;
	if(CheckAdmin(playerid, 2))
		return PermissionError(playerid);
	if(g_AsuransiAll)
	{
		g_AsuransiAll = 0;
		g_AsuransiTime = 0;
		return SendClientMessageToAllEx(-1, ""YELLOW"[!]"WHITE": Admin %s has postponed the Mobile Insurance time!", GetAdminName(playerid));
	}
	if(sscanf(params, "d", times))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/avehall [seconds]");
	
	if(times < 5 || times > 600)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Time cannot be less than 5 or more than 600!");
	
	g_AsuransiAll = 1;
	g_AsuransiTime = times;
	foreach(new i : Player)
	{
		for(new txd = 0; txd < 11; txd++)
		{
			TextDrawShowForPlayer(i, Textdraw_Asuransi[txd]);
		}
		PlayAudioStreamForPlayer(i, "https://b.top4top.io/m_3285x4nja1.mp3");
	}
	SendClientMessageToAllEx(COLOR_WHITE, ""YELLOW"[Insurance]"WHITE": %s has started the Mobile Insurance time for %d seconds", GetAdminName(playerid), times);
	return 1;
}

CMD:respawnjobvehicle(playerid, params[])
{
	if(CheckAdmin(playerid, 2))
		return PermissionError(playerid);
	
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" All job vehicles that are not occupied or in use will be destroyed in 20 seconds!", AccountData[playerid][pAdminname]);
	SetTimerEx("RespawnVehicleJobs", 15000, false, "d", playerid);
	return 1;
}

Function: RespawnVehicleJobs(playerid)
{
	foreach(new i : Player) if (IsPlayerConnected(i))
	{
		if (AccountData[i][pJobVehicle] != 0)
		{
			if (IsValidVehicle(JobVehicle[AccountData[i][pJobVehicle]][Vehicle]))
			{
				if (IsVehicleEmpty(JobVehicle[AccountData[i][pJobVehicle]][Vehicle]))
				{
					DestroyJobVehicle(i);
					AccountData[i][pJobVehicle] = 0;

					if (PlayerKargoVars[i][KargoStarted]) {
						if(IsValidVehicle(PlayerKargoVars[i][KargoTrailer]))
							DestroyVehicle(PlayerKargoVars[i][KargoTrailer]);

						KargoIndex[i] = -1;
						TimerKargo[i] = -1;
						PlayerKargoVars[i][KargoStarted] = false;
						PlayerKargoVars[i][KargoTrailer] = INVALID_VEHICLE_ID;
					}
					
					if (IsBusWorking(i)) {
						SetBusWorking(i, false);
						BusIndex[i] = 0;
						BusWaiting[i] = false;
						BusTime[i] = 0;
						BusExitTimer[i] = 0;
						if(GetPVarInt(i, "BusRute") == 1) CountBusAirport --; //
						if(GetPVarInt(i, "BusRute") == 2) CountBusKanpol --; //
						if(GetPVarInt(i, "BusRute") == 3) CountBusHospital --; //
					}
				}
			}
		}
	}
	SendClientMessageToAllEx(-1, ""ARWIN1"[AdmCmd] All unused job vehicles have been successfully destroyed.");
	return 1;
}

CMD:ahelp(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	ShowPlayerDialog(playerid, DIALOG_ADMIN_HELP, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Admin Help",
	"Trainee Admin\
	\n"GRAY" Helper\
	\nAdmin I\
	\n"GRAY" Junior Admin II\
	\nSenior Admin III\
	\n"GRAY" Management\
	\nFounder", "Select", "Cancel");
	return 1;
}

CMD:dynhelp(playerid, params[])
{
	if (AccountData[playerid][pAdmin] < 2)
		return PermissionError(playerid);
	
	static shstr[1848];
	format(shstr, sizeof(shstr), "Dynamic Type\tDescription\
	\nDynamic Actor\tContains commands related to Dynamic Actor\
	\n"GRAY"Dynamic Rental\t"GRAY"Contains commands related to Dynamic Rental\
	\nDynamic Door\tContains commands related to Dynamic Door\
	\n"GRAY"Dynamic Fivem Label\t"GRAY"Contains commands related to Dynamic Label\
	\nDynamic Public Garage\tContains commands related to Dynamic Public Garage\
	\n"GRAY"Dynamic Garbage\t"GRAY"Contains commands related to Dynamic Garbage\
	\nDynamic ATM\tContains commands related to Dynamic ATM\
	\n"GRAY"Dynamic Cannabis\t"GRAY"Contains commands related to Dynamic Cannabis Field\
	\nDynamic Robbery\tContains commands related to Dynamic Shop Robbery\
	\n"GRAY"Dynamic Shop\t"GRAY"Contains commands related to Dynamic Shop\
	\nDynamic Hunting\tContains commands related to Dynamic Deer\
	\n"GRAY"Dynamic Warehouse\t"GRAY"Contains commands related to Dynamic Storage Warehouse\
	\nDynamic Gangs Garage\tContains commands related to Dynamic Gangs Garage\
	\n"GRAY"Dynamic House\t"GRAY"Contains commands related to Dynamic House\
	\nDynamic Map Icon\tContains commands related to Dynamic Map Icon\
	\n"GRAY"Dynamic Button Door\t"GRAY"Contains commands related to Dynamic Button Door\
	\nDynamic Object [Mapping]\tContains commands related to Dynamic Object\
	\n"GRAY"Dynamic Uranium\tContains commands related to Dynamic Uranium\
	\nDynamic Paintball Actor\tContains commands related to Paintball NPC Actor\
	\n"GRAY"Dynamic Custom Room Actor\t"GRAY"Contains commands related to Custom Room NPC Actor");
	ShowPlayerDialog(playerid, DIALOG_DYNAMIC_HELP, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Dynamic Help", shstr, "Select", "Cancel");
	return 1;
}

CMD:sound(playerid, params[])
{
	if(CheckAdmin(playerid, 1))
		return PermissionError(playerid);
	
	extract params -> new soundid; else return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sound [sound id]");

	PlayerPlaySound(playerid, soundid, 0, 0, 0);
	SendClientMessageEx(playerid, X11_WHITE, sprintf(""YELLOW"[SOUND]"WHITE": You are playing Sound ID %d", soundid));
	return 1;
}

CMD:arelease(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 4)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be an Admin level 5.");

	new otherid;
	if(sscanf(params, "u", otherid))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/arelease <ID/Name>");
	    return true;
	}

    if(otherid == INVALID_PLAYER_ID)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected!");

	if(AccountData[otherid][pArrest] == 0)
	    return ShowTDN(playerid, NOTIFICATION_ERROR, "The player isn't in arrest!");

	AccountData[otherid][pArrest] = 0;
	AccountData[otherid][pArrestTime] = 0;
	SetPlayerInterior(otherid, 0);
	SetPlayerVirtualWorld(otherid, 0);
	SetPlayerPositionEx(otherid, 1526.69, -1678.05, 5.89, 267.76, 2000);
	SetPlayerSpecialAction(otherid, SPECIAL_ACTION_NONE);
	return true;
}
CMD:makequiz(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	new 	
		type[125],
		string[255];
	if(sscanf(params, "s[125]S()[255]", type, string)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makequiz [option]~n~question, answer, prize, end");
	if(!strcmp(type, "question", true))
	{
		new frmxt[255];
		if(sscanf(string, "s[255]", frmxt)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makequiz question [question]");
		if(Quiz) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is already a quiz, end it with /makequiz end");
		if(!QuizAnswerMade) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must create an answer first!");
		if(!QuizPrice) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must set the quiz prize first!");
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has created a server Quiz.", AccountData[playerid][pAdminname]);
		SendClientMessageToAllEx(X11_YELLOW, "~> %s? - "GREEN"%s.", frmxt, FormatMoney(QuizPrice));
		SendClientMessageToAllEx(X11_YELLOW, "~> Use "RED"'/qa'"ARWIN1" to answer the quiz.");
		Quiz = true;
	}
	else if(!strcmp(type, "answer", true))
	{
		new frmxt[255], ans[255];
		if(sscanf(string, "s[255]", frmxt)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makequiz answer [jawaban]");
		if(Quiz) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is already a quiz, end it with /makequiz end");
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You have set the answer for the Quiz ~> "YELLOW"%s", frmxt);

		format(ans, sizeof(ans), "%s", frmxt);
		strpack(QuizAnswer, ans, 255);
		QuizAnswerMade = true;
	}
	else if(!strcmp(type, "prize", true))
	{
		new price;
		if(sscanf(string, "d", price)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makequiz prize [prize]");
		if(Quiz) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is already a quiz, end it first with /endquiz");
		if(!QuizAnswerMade) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must create an answer first!");
		if(price < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount below $1 for the quiz prize!");
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You have set the quiz prize to "GREEN"%s.", FormatMoney(price));
		QuizPrice = price;
	}
	else if(!strcmp(type, "end", true))
	{
		if(!Quiz) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no quiz to end!");
		Quiz = false;
		QuizAnswerMade = false;
		QuizPrice = 0;
		QuizAnswer = "";
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] The quiz has been ended by "RED"%s.", GetAdminName(playerid));
	}
	return 1;
}

CMD:qa(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	new frmtanswer[255];
	if(!Quiz) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Quiz running on the server!");
	if(sscanf(params, "s[255]", frmtanswer)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/qa [answer]");
	if(!strcmp(frmtanswer, QuizAnswer, true)) 
	{
		GivePlayerMoneyEx(playerid, QuizPrice);
		new shstr[596];
		format(shstr, sizeof(shstr), "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has answered "YELLOW"'%s'"ARWIN1". and won a prize of "GREEN"%s.", AccountData[playerid][pName], playerid, frmtanswer, FormatMoney(QuizPrice));
		SendClientMessageToAllEx(X11_YELLOW, shstr);

		Quiz = false;
		QuizAnswerMade = false;
		QuizPrice = 0;
		QuizAnswer = "";
	}
	else return ShowTDN(playerid, NOTIFICATION_ERROR, "The answer you entered is incorrect!");
	return 1;
}

CMD:stafflist(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new count = 0, shstr[2048];
	format(shstr, sizeof(shstr), "Staff\tAdmin Status\n");
	foreach(new i : Player) if (AccountData[i][IsLoggedIn]) if ((AccountData[i][pAdmin] > 0) || (AccountData[i][pTheStars] > 0))
	{
		format(shstr, sizeof(shstr), "%s%s - [%d]\t%s\n", shstr, AccountData[i][pAdminname], i, AccountData[i][pAdminHide] ? ""RED"Hide" : ""GREEN"Show");
		count++;
	}
	if(count == 0)
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Staff List", "No administrators are online!", "Close", "");
	else
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Staff List", shstr, "Close", "");
	return 1;
}

CMD:ahide(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	
	if(!AccountData[playerid][pAdminHide])
	{
		AccountData[playerid][pAdminHide] = 1;
		Info(playerid, "You have "RED"Hidden"WHITE" your name from the Admin List");
	}
	else
	{
		AccountData[playerid][pAdminHide] = 0;
		Info(playerid, "You have "RED"Shown"WHITE" your name on the Admin List");
	}
	return 1;
}

CMD:servertick(playerid, params[])
{
	SendClientMessageEx(playerid, -1, "[i] Server Tick %d Tickrate", GetServerTickRate());
	return 1;
}

CMD:checknetwork(playerid, params[])
{
	if (GetAdminLevel(playerid))
	{
		new 
			stats[ 512 ]
		;

		GetNetworkStats(stats, sizeof(stats));
		Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Network Stats", stats, "Close", "");
	}
	return 1;
}

CMD:admins(playerid, params[])
{
	new list[3600], count;
	if(AccountData[playerid][pAdmin] < 6)
	{
		format(list, sizeof(list), "Rank\tAdmin\t#ID\tStatus\n");
		foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pSpawned])
		{
			if(AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1)
			{
				if(!AccountData[i][pAdminHide])
				{
					format(list, sizeof(list), "%s%s\t"YELLOW"%s\t"RED"%d\t%s\n", list, GetStaffRank(i), AccountData[i][pAdminname], i, AccountData[i][pAdminDuty] ? ""GREEN"On Duty" : ""YELLOW"Roleplaying");
					count ++;
				}
			}
		}
	}
	else
	{
		format(list, sizeof(list), "Username(PID)\tRank\tReport Point\tDuty Time - Status\n");
		foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pSpawned])
		{
			if(AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1)
			{
				if(!AccountData[i][pAdminHide])
				{
					format(list, sizeof(list), "%s"YELLOW"%s(%d)\t%s\t"WHITE"%d Report Point(RP)\t%d Minutes - %s\n", list, AccountData[i][pAdminname], i, GetStaffRank(i), AccountData[i][aReceivedReports], AccountData[i][aDutyTimer]/60, AccountData[i][pAdminDuty] ? ""GREEN"On Duty" : ""YELLOW"Roleplaying");
					count ++;
				}
			}
		}
	}
	if(count == 0)
		Error(playerid, "No administrators are online in the city!"); // ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KCRP Roleplay "WHITE"- Online Administrator", "No administrators are online in the city!", "Close", "");
	else
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Online Administrators", list, "Close", "");
	return 1;
}

CMD:ajail(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

	new count = 0, shstr[1408];
	format(shstr, sizeof(shstr), "Player\tJail By\tReason\tDuration\n");
	foreach(new i : Player) if(AccountData[i][pSpawned])
	{
		if(AccountData[i][pJail] == 1)
		{
			new hours, minutes, seconds;
			GetElapsedTime(AccountData[i][pJailTime], hours, minutes, seconds);
			format(shstr, sizeof(shstr), "%s%s[%d]\t"RED"%s\t"YELLOW"%s\t"WHITE"%02d Hours %02d Minutes\n", shstr, AccountData[i][pName], i, AccountData[i][pJailBy], AccountData[i][pJailReason], hours, minutes);
			count ++;
		}
	}
	if(count == 0)
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Jailed Players", "No players are currently in admin jail!", "Close", "");
	else 
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Jailed Players", shstr, "Close", "");
	return 1;
}

CMD:makefire(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	if(!GetPVarInt(playerid, "FireToggle"))
	{
		SetPVarInt(playerid, "FireToggle", 1);
		SetPlayerAttachedObject(playerid, 9, 18688, 2, 0.143, 0.0, -1.868, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0);
		Info(playerid, "Fire "GREEN"activated");
	}
	else
	{
		SetPVarInt(playerid, "FireToggle", 0);
		RemovePlayerAttachedObject(playerid, 9);
		Info(playerid, "Fire "RED"extinguished");
	}
	return 1;
}

CMD:aduty(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	if(!strcmp(AccountData[playerid][pAdminname], "None")) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your admin name has not been set!");

	static shstr[228];
	format(shstr, sizeof(shstr), "On Duty\n%s\n%s", AccountData[playerid][pAdminname], GetStaffRank(playerid));
	if(!AccountData[playerid][pAdminDuty])
	{
		AccountData[playerid][pAdminDuty] = true;
		AccountData[playerid][pLabelDuty] = CreateDynamic3DTextLabel(shstr, -1, 0, 0, -10, 10.0, playerid);
		Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, AccountData[playerid][pLabelDuty], E_STREAMER_ATTACH_OFFSET_Z, 0.30);

		SetPlayerName(playerid, GetAdminName(playerid));
		SetPlayerColor(playerid, X11_DARKRED);
		SetPlayerHealth(playerid, 999999.0);
		SetPlayerAttachedObject(playerid, 0, 1254, 2, 0.082, 0.015, 0.009, 0, 90.4, 0, 1, 1.286, 1);

		if(AccountData[playerid][pTheStars])
		{
			SendAdminMessage(X11_YELLOW, "[Staff Duty]"WHITE" %s %s has gone on duty as The Stars with the name %s.", GetStaffRank(playerid), AccountData[playerid][pName], GetAdminName(playerid));
		}
		else SendAdminMessage(X11_YELLOW, "[Staff Duty]"WHITE" %s %s has gone on duty as an admin with the name %s.", GetStaffRank(playerid), AccountData[playerid][pName], GetAdminName(playerid));
	}
	else 
	{
		AccountData[playerid][pAdminDuty] = false;
		if(IsValidDynamic3DTextLabel(AccountData[playerid][pLabelDuty])) DestroyDynamic3DTextLabel(AccountData[playerid][pLabelDuty]);
		SetPlayerColor(playerid, RemoveAlpha(COLOR_WHITE));
		SetPlayerName(playerid, AccountData[playerid][pName]);
		SetPlayerHealth(playerid, AccountData[playerid][pHealth]);
		RemovePlayerAttachedObject(playerid, 0);

		if(AccountData[playerid][pTheStars])
		{
			SendAdminMessage(X11_YELLOW, "[Staff Duty]"WHITE" %s %s has gone off duty as The Stars with the name %s.", GetStaffRank(playerid), AccountData[playerid][pName], GetAdminName(playerid));
		}
		else SendAdminMessage(X11_YELLOW, "[Staff Duty]"WHITE" %s %s has gone off duty as an admin with the name %s.", GetStaffRank(playerid), AccountData[playerid][pName], GetAdminName(playerid));
	}
	return 1;
}

CMD:a(playerid, params[]) 
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new frmxt[525];
	if(sscanf(params, "s[525]", frmxt)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/a [message]");
	foreach(new i : Player) if (SQL_IsCharacterLogged(i)) if (AccountData[i][pAdmin] > 0 || AccountData[i][pTheStars] > 0) 
	{
		if(strlen(frmxt) > 64)
		{
			SendClientMessageEx(i, X11_GREEN, "* %s %s [%d]:"WHITE" %.64s ...", GetStaffRank(playerid), AccountData[playerid][pAdminname], playerid, frmxt);
			SendClientMessageEx(i, COLOR_WHITE, "... %s", frmxt[64]);
		}
		else 
		{
			SendClientMessageEx(i, X11_GREEN, "* %s %s [%d]:"WHITE" %s", GetStaffRank(playerid), AccountData[playerid][pAdminname], playerid, frmxt);
		}
	}
	return 1;
}

CMD:togooc(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	if(!TogOOC)
	{
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has enabled OOC Chat!", AccountData[playerid][pAdminname]);
		TogOOC = true;
	}
	else 
	{
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED"%s"ARWIN1" has disabled OOC Chat!", AccountData[playerid][pAdminname]);
		TogOOC = false;
	}
	return 1;
}

CMD:o(playerid, params[])
{
	if(!TogOOC && AccountData[playerid][pAdmin] < 1 && !AccountData[playerid][pVip]) return ShowTDN(playerid, NOTIFICATION_ERROR, "OOC chat is currently closed by an admin!");
	if(isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/o [message]");
	foreach(new i : Player) if (AccountData[i][pSpawned])
	{
		if(AccountData[i][pTogGlobal])
		{
			if(strlen(params) < 255)
			{
				if(AccountData[playerid][pAdmin] > 0 && AccountData[playerid][pAdminDuty]) SendClientMessageEx(i, -1, "[OOC] %s "RED"%s: "WHITE"(( %s ))", GetStaffRank(playerid), AccountData[playerid][pAdminname], params);
				else if(AccountData[playerid][pVip] > 0 && !AccountData[playerid][pAdminDuty]) 
				{
					if(!strcmp(AccountData[playerid][pVipNameCustom], "-"))
					{
						SendClientMessageEx(i, -1, "[OOC] %s "WHITE"| %s [%d]: (( %s ))", GetPlayerLevelName(playerid), AccountData[playerid][pUCP], playerid, params);
					}
					else 
					{
						SendClientMessageEx(i, -1, "[OOC] %s "WHITE"| %s [%d]: (( %s ))", AccountData[playerid][pVipNameCustom], AccountData[playerid][pUCP], playerid, params);
					}
				}
				else SendClientMessageEx(i, -1, "[OOC] %s "WHITE"| %s [%d]: (( %s ))", GetPlayerLevelName(playerid), AccountData[playerid][pUCP], playerid, params);
			}
			else return ShowTDN(playerid, NOTIFICATION_ERROR, "Max Characters 255!");
		}
	}
	return 1;
}

CMD:togglobal(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;

	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	if(!TogGlobalChat)
	{
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has enabled Global Chat!", AccountData[playerid][pAdminname]);
		TogGlobalChat = true;
	}
	else
	{
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has disabled Global Chat!", AccountData[playerid][pAdminname]);
		TogGlobalChat = false;
	}
	return 1;
}

CMD:g(playerid, params[])
{
	if(!TogGlobalChat && AccountData[playerid][pAdmin] < 1 && !AccountData[playerid][pVip])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Global Chat is currently disabled by an admin!");

	if(isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/g [message]");

	if(strlen(params) > 255) return ShowTDN(playerid, NOTIFICATION_ERROR, "Max Characters 255!");

	foreach(new i : Player)
	{
		if(!AccountData[i][pSpawned]) continue;
		if(!AccountData[i][pTogGlobal]) continue;

		if(AccountData[playerid][pAdmin] > 0 && AccountData[playerid][pAdminDuty])
		{
			SendClientMessageEx(i, -1, ""SBLUE_E"[G] %s "RED"%s: "WHITE"%s", GetStaffRank(playerid), AccountData[playerid][pAdminname], params);
		}
		else if(AccountData[playerid][pVip] > 0 && !AccountData[playerid][pAdminDuty])
		{
			if(!strcmp(AccountData[playerid][pVipNameCustom], "-"))
			{
				SendClientMessageEx(i, -1, ""SBLUE_E"[G] %s "WHITE"| %s [%d]: %s", GetPlayerLevelName(playerid), AccountData[playerid][pUCP], playerid, params);
			}
			else
			{
				SendClientMessageEx(i, -1, ""SBLUE_E"[G] %s "WHITE"| %s [%d]: %s", AccountData[playerid][pVipNameCustom], AccountData[playerid][pUCP], playerid, params);
			}
		}
		else
		{
			SendClientMessageEx(i, -1, ""SBLUE_E"[G] %s "WHITE"| %s [%d]: %s", GetPlayerLevelName(playerid), AccountData[playerid][pUCP], playerid, params);
		}
	}
	DCLog_GChat(playerid, params);
	return 1;
}

CMD:id(playerid, params[])
{
	new otherid, hours, minutes, seconds;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/id [ID/Name]");
	if(!IsPlayerConnected(otherid))	return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	GetElapsedTime(AccountData[otherid][OnlineTimer], hours, minutes, seconds);
	SendClientMessageEx(playerid, -1, "[i] UCP: %s | Name: %s | LV: %d | Ping: %d ms | Packet Loss: %.2f | Playtime: %02d:%02d:%02d | ID: %d", AccountData[otherid][pUCP], AccountData[otherid][pName], AccountData[otherid][pLevel], GetPlayerPing(otherid), GetPlayerPacketLoss(otherid), hours, minutes, seconds, otherid);
	return 1;
}

CMD:gotosf(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	SetPlayerPos(playerid, 1681.8604, 1451.7572, 10.7726);
	SetPlayerFacingAngle(playerid, 199.7756);
	SetPlayerVirtualWorldEx(playerid, 0);
	SetPlayerInteriorEx(playerid, 0);
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported to San Fierro", AccountData[playerid][pAdminname]);
	return 1;
}

CMD:gotols(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) 
		return PermissionError(playerid);
	
	SetPlayerPos(playerid, 1483.3868, -1720.3635, 13.7969);
	SetPlayerFacingAngle(playerid, 183.0591);
	SetPlayerVirtualWorldEx(playerid, 0);
	SetPlayerInteriorEx(playerid, 0);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Teleported to Los Santos", GetAdminName(playerid));
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	return 1;
}

CMD:gotoasur(playerid, params[])
{
	if(CheckAdmin(playerid, 3))
		return PermissionError(playerid);
	
	SetPlayerPos(playerid, 421.6674, -1324.8463, 14.9786);
	SetPlayerFacingAngle(playerid, 350.7751);
	SetPlayerVirtualWorldEx(playerid, 0);
	SetPlayerInteriorEx(playerid, 0);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Teleported to Insurance", GetAdminName(playerid));
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	return 1;
}

CMD:gotocarnival(playerid, params[])
{
	if(CheckAdmin(playerid, 3)) return PermissionError(playerid);
	
	SetPlayerPositionEx(playerid, 384.6206,-2067.2222,7.8359,177.7058, 3000);
	SetPlayerVirtualWorldEx(playerid, 0);
	SetPlayerInteriorEx(playerid, 0);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Teleported to the Carnival", GetAdminName(playerid));
	AccountData[playerid][pInDoor] = -1;
    AccountData[playerid][pInHouse] = -1;
    AccountData[playerid][pInBiz] = -1;
    AccountData[playerid][pInFamily] = -1;
    AccountData[playerid][pInRusun] = -1;
	return 1;
}

CMD:goto(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1)
		return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/goto [ID/PartOfName]");

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
		
	SendPlayerToPlayer(playerid, otherid);

	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported to player "YELLOW"%s(%d)", AccountData[playerid][pAdminname], ReturnName(otherid), otherid);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]:"RED"%s "ARWIN1"teleported to your position.", AccountData[playerid][pAdminname]);
	return 1;
}

CMD:tp(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid)) return 0;
	if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

	new otherid;
	new Float:x, Float:y, Float:z;

	if(!sscanf(params, "ifff", otherid, x, y, z))
	{
		// coords mode
	}
	else
	{
		new dest[8];
		if(sscanf(params, "is[8]", otherid, dest) || strcmp(dest, "mall", true))
			return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/tp [ID] [x] [y] [z] or /tp [ID] mall");
		x = 1129.3982; y = -1432.5464; z = 15.7969;
	}

	if(!IsPlayerConnected(otherid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!AccountData[otherid][pSpawned])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has not spawned yet!");

	SetPlayerPos(otherid, x, y, z);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to "YELLOW"%.2f, %.2f, %.2f", AccountData[playerid][pAdminname], x, y, z);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" teleported "YELLOW"%s(%d)"ARWIN1" to "YELLOW"%.2f, %.2f, %.2f", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid, x, y, z);
	return 1;
}

alias:sendtoplayer("stp")
CMD:sendtoplayer(playerid, params[])
{
	new otherid, toother;

	if(CheckAdmin(playerid, 2))
		return PermissionError(playerid);
	
	if(sscanf(params, "uu", otherid, toother)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sendtoplayer [ID/Name] to [ID/name]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "The player you want to send is not connected to the server!");
	if(!IsPlayerConnected(toother)) return ShowTDN(playerid, NOTIFICATION_ERROR, "The destination player is not connected to the server!");
	static Float:tX, Float:tY, Float:tZ;
	GetPlayerPos(toother, tX, tY, tZ);

	SetPlayerPositionEx(otherid, tX, tY, tZ, 1000);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" sent you to "YELLOW"%s(%d)", AccountData[playerid][pAdminname], AccountData[toother][pName], toother);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" Sent "YELLOW"%s(%d)"ARWIN1" to "YELLOW"%s(%d)", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid, AccountData[toother][pName], toother);
	return 1;
}

alias:sendto("st")
CMD:sendto(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	static
		otherid,
		option[32];
	
	if(sscanf(params, "us[32]", otherid, option))
	{
		Syntax(playerid, "/sendto [name/playerid] (ls, lv, sf, asuransi, carnaval, bandara, rs, balkot)");
		return 1;
	}

	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!strcmp(option, "ls", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),1482.0356,-1724.5726,13.5469);
        }
        else 
		{
            SetPlayerPosition(otherid,1482.0356,-1724.5726,13.5469,750);
        }
        SetPlayerFacingAngle(otherid,179.4088);
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to Los Santos.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to Los Santos.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "lv", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),1686.0118,1448.9471,10.7695);
        }
        else 
		{
            SetPlayerPosition(otherid,1686.0118,1448.9471,10.7695,750);
        }
        SetPlayerFacingAngle(otherid,179.4088);
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to Las Venturas.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to Las Venturas.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "sf", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),-1425.8307,-292.4445,14.1484);
        }
        else 
		{
            SetPlayerPosition(otherid,-1425.8307,-292.4445,14.1484,750);
        }
        SetPlayerFacingAngle(otherid,179.4088);
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to San Fierro.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to San Fierro.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "insurance", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),421.6674, -1324.8463, 14.9786);
        }
        else 
		{
            SetPlayerPosition(otherid, 421.6674, -1324.8463, 14.9786, 350);
        }
        SetPlayerFacingAngle(otherid,179.4088);
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to Insurance.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to Insurance.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "carnival", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),384.6206,-2067.2222,7.8359);
        }
        else 
		{
            SetPlayerPosition(otherid, 384.6206,-2067.2222,7.8359,177);
        }
        SetPlayerFacingAngle(otherid,179.4088);
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to the Carnival.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to the Carnival.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "airport", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),1685.7037, -2312.1882, 13.6469);
        }
        else 
		{
            SetPlayerPositionEx(otherid, 1685.7037, -2312.1882, 13.6469, 181.1532, 2000);
        }
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to the Airport.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to the Airport.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "rs", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),2036.6349, -1409.5667, 17.2641);
        }
        else 
		{
            SetPlayerPositionEx(otherid, 2036.6349, -1409.5667, 17.2641, 184.0463, 2000);
        }
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to the Hospital.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to the Hospital.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else if(!strcmp(option, "cityhall", true))
	{
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER) 
		{
            SetVehiclePos(GetPlayerVehicleID(otherid),1246.8817, -2047.2511, 60.1056);
        }
        else 
		{
            SetPlayerPositionEx(otherid, 1246.8817, -2047.2511, 60.1056, 269.0607, 2000);
        }
        SetPlayerInterior(otherid, 0);
        SetPlayerVirtualWorld(otherid, 0);
		SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been successfully teleported to City Hall.", AccountData[otherid][pName], otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has teleported you to City Hall.", AccountData[playerid][pAdminname]);
		AccountData[otherid][pInDoor] = -1;
		AccountData[otherid][pInHouse] = -1;
		AccountData[otherid][pInRusun] = -1;
		AccountData[otherid][pInBiz] = -1;
		AccountData[otherid][pInFamily] = -1;
	}
	else return ShowTDN(playerid, NOTIFICATION_ERROR, "The destination does not exist!");
	return 1;
}

CMD:gethere(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	
	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gethere [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!SQL_IsCharacterLogged(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has not spawned yet!");
	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot pull yourself!");
	if(AccountData[playerid][pJail] || AccountData[otherid][pJail]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You/That player is currently in admin jail!");
	if(AccountData[playerid][pArrest] || AccountData[otherid][pArrest]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You/That player is currently in prison!");
	if(AccountData[playerid][pAdmin] < AccountData[otherid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot pull an admin of a higher level than you!");

	SendPlayerToPlayer(otherid, playerid);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has pulled player "YELLOW"%s(%d)"ARWIN1" to their position.", AccountData[playerid][pAdminname], ReturnName(otherid), otherid);
	return 1;
}

CMD:freeze(playerid, params[])
{
	if(CheckAdmin(playerid, 2))
		return PermissionError(playerid);
	
	new userid;
	if(sscanf(params, "u", userid))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/freeze [ID/Name]");
	
	if(!IsPlayerConnected(userid) || userid == INVALID_PLAYER_ID)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	AccountData[userid][pFreeze] = true;
	TogglePlayerControllable(userid, 0);
	SendClientMessageEx(playerid, -1, ""YELLOW"[!]:"WHITE" You have frozen %s's movement", ReturnName(userid));
	SendClientMessageEx(userid, -1, ""YELLOW"[!]:"WHITE" Admin %s has frozen you", GetAdminName(playerid));
	return 1;
}

CMD:unfreeze(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2)
   		return PermissionError(playerid);
			
	new otherid;
    if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unfreeze [ID/PartOfName]");

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!");

    AccountData[otherid][pFreeze] = 0;

    TogglePlayerControllable(otherid, 1);
    SendClientMessageEx(playerid, -1, "[i] You have unfrozen %s's movements.", ReturnName(otherid));
	SendClientMessageEx(otherid, -1, "[i] You have been unfrozen movements by admin %s.", AccountData[playerid][pAdminname]);
    return 1;
}

CMD:areviveall(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	foreach(new i : Player) if (AccountData[i][pSpawned] && AccountData[i][pInjured])
	{
		AccountData[i][pInjured] = 0;
		AccountData[i][pInjuredTime] = 0;
		
		ClearAnimations(i, 1);
		ApplyAnimation(i, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
		SetPlayerHealthEx(i, 100.0);
	}
	SendClientMessageToAllEx(X11_GRAY, "[AdmCmd]"RED" %s"ARWIN1" has revived all dead players.", GetAdminName(playerid));
	return 1;
}

CMD:togspy(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	if(!AccountData[playerid][pTogSpy])
	{
		AccountData[playerid][pTogSpy] = 1;
		SendClientMessage(playerid, -1, "[i] You have "GREEN"enabled"WHITE" Spy Mode");
	}
	else
	{
		AccountData[playerid][pTogSpy] = 0;
		SendClientMessage(playerid, -1, "[i] You have "RED"disabled"WHITE" Spy Mode");
	}
	return 1;
}

CMD:arevive(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1)
		return PermissionError(playerid);
	
	if(!isnull(params) && !strcmp(params, "me", true))
	{
		if(!AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not unconscious!");

		AccountData[playerid][pInjured] = 0;
		AccountData[playerid][pInjuredTime] = 0;
		SetPlayerHealthEx(playerid, 100.0);
		ClearAnimations(playerid, 1);
		ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);

		return SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has revived "YELLOW"themselves", GetAdminName(playerid));
	}
	new 
		otherid
	;
	if(sscanf(params, "u", otherid)) 
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/arevive [name/ID] (/arevive me - for yourself)");
	
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!AccountData[otherid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not unconscious!");

	AccountData[otherid][pInjured] = 0;
	AccountData[otherid][pInjuredTime] = 0;
	SetPlayerHealthEx(otherid, 100.0);
	ClearAnimations(otherid, 1);
	ApplyAnimation(otherid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);

	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has revived you", GetAdminName(playerid));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has revived "YELLOW"%s(%d)", GetAdminName(playerid), AccountData[otherid][pName], otherid);
	return 1;
}

CMD:spec(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	if(!isnull(params) && !strcmp(params, "off", true))
	{
		if(GetPlayerState(playerid) != PLAYER_STATE_SPECTATING)
			return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not spectating anyone!");
		
		AccountData[AccountData[playerid][pSpec]][playerSpectated] --;
		PlayerSpectatePlayer(playerid, INVALID_PLAYER_ID);
		PlayerSpectateVehicle(playerid, INVALID_VEHICLE_ID);
	
		SetSpawnInfo(playerid, 0, AccountData[playerid][pSkin], AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 0, 0, 0, 0, 0, 0);
        TogglePlayerSpectating(playerid, false);
		AccountData[playerid][pSpec] = -1;
		TogglePlayerControllable(playerid, false);
		ShowSpectatorInfo(playerid, false);
		return SendClientMessageEx(playerid, X11_GRAY, "[AdmCmd] You are no longer in Spectating mode!");
	}
	new otherid;
	if(sscanf(params, "u", otherid))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/spec [ID/Name]~n~'/spec off' to stop spectating!");

	if(!IsPlayerConnected(otherid) || otherid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot spectate yourself!");
	if(GetAdminLevel(playerid) < GetAdminLevel(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot spectate a player with a higher admin level than you!");
	if(!AccountData[otherid][pSpawned])
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, "That player has not spawned yet!");
		return 1;
	}
	
	if(GetPlayerState(playerid) != PLAYER_STATE_SPECTATING)
    {
        GetPlayerPos(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ]);
        GetPlayerFacingAngle(playerid, AccountData[playerid][pPosA]);

        AccountData[playerid][pInt] = GetPlayerInterior(playerid);
        AccountData[playerid][pWorld] = GetPlayerVirtualWorld(playerid);
    }
    SetPlayerInterior(playerid, GetPlayerInterior(otherid));
    SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(otherid));

    TogglePlayerSpectating(playerid, true);
    if(IsPlayerInAnyVehicle(otherid))
	{
		new vID = GetPlayerVehicleID(otherid);
        PlayerSpectateVehicle(playerid, GetPlayerVehicleID(otherid));
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER)
	    {
			SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You are now spectating"YELLOW" %s(%d)"ARWIN1" who is driving "YELLOW"%s(%d)", AccountData[otherid][pName], otherid, GetVehicleModelName(GetVehicleModel(vID)), vID);
		}
		else
		{
			SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You are now spectating"YELLOW" %s(%d)"ARWIN1" who is a passenger in "YELLOW"%s(%d).", AccountData[otherid][pName], otherid, GetVehicleModelName(GetVehicleModel(vID)), vID);
		}
	}
    else
	{
        PlayerSpectatePlayer(playerid, otherid);
	}
	AccountData[otherid][playerSpectated]++;
    AccountData[playerid][pSpec] = otherid;
	ShowSpectatorInfo(playerid, true);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" is spectating "YELLOW"%s(%d).", GetAdminName(playerid), GetRPName(otherid), otherid);
	return 1;
}

CMD:slap(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	new otherid, Float: POS[3];
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/slap [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pAdmin] > AccountData[playerid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot slap an admin with a higher level than you!");

	GetPlayerPos(otherid, POS[0], POS[1], POS[2]);
	SetPlayerPos(otherid, POS[0], POS[1], POS[2] + 9.0);
	if(IsPlayerInAnyVehicle(otherid)) RemovePlayerFromVehicle(otherid);
	
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has slapped player "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
	PlayerPlaySound(otherid, 1130, 0.0, 0.0, 0.0);
	return 1;
}
CMD:count(playerid, params[])
{
    if (AccountData[playerid][pAdmin] < 1 && !AccountData[playerid][pTheStars])
        return PermissionError(playerid);

    SendClientMessageEx(playerid, X11_YELLOW, "(Server) "WHITE"This server has "YELLOW"%d total players.", Iter_Count(Player));
    SendClientMessageEx(playerid, X11_YELLOW, "(Server) "WHITE"This server has "YELLOW"%d total vehicles.", Iter_Count(Vehicle));
    return 1;
}
CMD:peject(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3)
		return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/peject <ID>");
	    return 1;
	}

	if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

	if(!IsPlayerInAnyVehicle(otherid))
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not in a vehicle!");
		return 1;
	}

	new vv = GetVehicleModel(GetPlayerVehicleID(otherid));
	Info(playerid, "You have successfully ejected %s(%i) from their %s.", AccountData[otherid][pName], otherid, GetVehicleModelName(vv - 400));
	Info(otherid, "%s(%i) has ejected you from your %s.", AccountData[playerid][pName], playerid, GetVehicleModelName(vv));
	RemovePlayerFromVehicle(otherid);
	return 1;
}

CMD:astats(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) 
		return PermissionError(playerid);
	
	new otherid;
	if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/check [ID/PartOfName]");
		
	if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

	if(!AccountData[otherid][IsLoggedIn])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not logged in yet.");

	Player_Stats(playerid, otherid);
	return 1;
}

CMD:ostats(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) 
		return PermissionError(playerid);

	new playerName[24], playerOnline[24];
	if(sscanf(params, "s[24]", playerName)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ostats [player name]");
	foreach(new i : Player)
	{
		GetPlayerName(i, playerOnline, MAX_PLAYER_NAME);
		if(strfind(playerOnline, playerName, true) != -1)
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online, use /astats!");
		}
	}

	new shstr[1046], cQuery[1048];
	strcat(shstr, "pID, Char_UCP, Char_Name, Char_Age, Char_BodyHeight, Char_BodyWeight, Char_Origin, Char_Gender, Char_Job, Char_PhoneNum, Char_Faction, Char_FactionRank, Char_Family, Char_FamilyRank, Char_RedMoney, Char_Money, Char_BankMoney, Char_Health, Char_Armour, Char_Hunger, Char_Thirst, Char_Warn, Char_Level, Char_LevelUp, Char_Admin, Char_TheStars, Char_TheStarsTime, Char_Vip, Char_VipTime, Char_TogPM, Char_Skin, Char_RegisterDate, Char_LastLogin");
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT %s FROM player_characters WHERE Char_Name='%e' LIMIT 1;", shstr, playerName);
	mysql_tquery(g_SQL, cQuery, "OfflineStats", "ds", playerid, playerName);
	return 1;
}

CMD:acuff(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3)
   		return PermissionError(playerid);
			
	new otherid;		
    if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/acuff [ID/PartOfName]");

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

    //if(otherid == playerid)
        //return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot handcuff yourself.");

    if(!NearPlayer(playerid, otherid, 5.0))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near this player.");

    if(GetPlayerState(otherid) != PLAYER_STATE_ONFOOT)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "The player must be onfoot before you can cuff them.");

    if(AccountData[otherid][pCuffed])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "The player is already cuffed at the moment.");

    AccountData[otherid][pCuffed] = 1;
	SetPlayerSpecialAction(otherid, SPECIAL_ACTION_CUFFED);

    SendClientMessageEx(playerid, -1, ""YELLOW"[!] Player %s has been successfully cuffed.", AccountData[otherid][pName]);
    SendClientMessageEx(otherid, -1, ""YELLOW"[!] Admin %s has cuffed you.", AccountData[playerid][pName]);
    return 1;
}

CMD:auncuff(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3)
   		return PermissionError(playerid);
			
	new otherid;		
    if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/auncuff [ID/PartOfName]");

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

    //if(otherid == playerid)
        //return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot uncuff yourself.");

    if(!NearPlayer(playerid, otherid, 5.0))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near this player.");

    if(!AccountData[otherid][pCuffed])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "The player is not cuffed at the moment.");

    AccountData[otherid][pCuffed] = 0;
    SetPlayerSpecialAction(otherid, SPECIAL_ACTION_NONE);

	SendClientMessageEx(playerid, -1, ""YELLOW"Player %s has been successfully uncuffed.", AccountData[otherid][pName]);
    SendClientMessageEx(otherid, -1, ""YELLOW"Admin %s has uncuffed your hands.", AccountData[otherid][pName]);
    return 1;
}

CMD:jetpack(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn]) return 0;
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid))
	{
		AccountData[playerid][pJetpack] = true;
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_USEJETPACK);
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" is using a Jetpack", AccountData[playerid][pAdminname]);
	}
	else 
	{
		AccountData[otherid][pJetpack] = true;
		SetPlayerSpecialAction(otherid, SPECIAL_ACTION_USEJETPACK);
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" gave a jetpack to "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
	}
	return 1;
}
CMD:getcord(playerid)
{
    new Float: X,
        Float: Y,
        Float: Z,
        Float: A;

    new cord[1000];
    GetPlayerPos(playerid, X, Y, Z);
    GetPlayerFacingAngle(playerid, A);
    format(cord, sizeof(cord), "Coordinates:\n X: %f Y: %f Z: %f A: %0.2f", X, Y, Z, A);
    SendClientMessage(playerid, -1, cord);
    return 1;
}
CMD:getip(playerid, params[]) 
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new otherid, PlayerIP[24], givePlayer[24];
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/getip [name/ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pAdmin] > 5)
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot get the IP of an admin above you!");
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s(%d)"ARWIN1" tried to get your IP data.", AccountData[playerid][pAdminname], playerid);
		return 1;
	}
	GetPlayerName(otherid, givePlayer, sizeof(givePlayer));
	GetPlayerIp(otherid, PlayerIP, sizeof(PlayerIP));
	
	SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] Player IP Details "YELLOW"%s(%d) ~> "GREEN"`%s`.", givePlayer, otherid, PlayerIP);
	return 1;
}

CMD:aka(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1)
     	return PermissionError(playerid);
	new otherid, PlayerIP[16], query[128];
	if(sscanf(params, "u", otherid))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/aka <ID/Name>");
	    return true;
	}
	
	if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");
		
	if(AccountData[otherid][pAdmin] == 5)
 	{
  		ShowTDN(playerid, NOTIFICATION_ERROR, "You can't AKA the server owner!");
  		Info(otherid, "%s(%i) tried to AKA you!", AccountData[playerid][pName], playerid);
  		return 1;
    }
	GetPlayerIp(otherid, PlayerIP, sizeof(PlayerIP));
	mysql_format(g_SQL, query, sizeof(query), "SELECT Char_Name FROM player_characters WHERE Char_IP='%s'", PlayerIP);
	mysql_tquery(g_SQL, query, "CheckPlayerIP", "is", playerid, PlayerIP);
	return true;
}

CMD:akaip(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1)
     	return PermissionError(playerid);
	new query[128];
	if(isnull(params))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/akaip <IP>");
		return true;
	}

	mysql_format(g_SQL, query, sizeof(query), "SELECT Char_Name FROM player_characters WHERE IP='%s'", params);
	mysql_tquery(g_SQL, query, "CheckPlayerIP2", "is", playerid, params);
	return true;
}

CMD:vmodels(playerid, params[])
{
    new string[3500];

    if(AccountData[playerid][pAdmin] < 1)
     	return PermissionError(playerid);

    for (new i = 0; i < sizeof(g_arrVehicleNames); i ++)
    {
        format(string,sizeof(string), "%s%d - %s\n", string, i+400, g_arrVehicleNames[i]);
    }
    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_LIST, "Vehicle Models", string, "Close", "");
    return 1;
}

CMD:vehname(playerid, params[]) {

	if(AccountData[playerid][pAdmin] >= 1) 
	{
		SendClientMessageEx(playerid, COLOR_YELLOW, "--------------------------------------------------------------------------------------------------------------------------------");
		SendClientMessageEx(playerid, COLOR_WHITE, "Vehicle Search:");

		new
			string[128];

		if(isnull(params)) return ShowTDN(playerid, NOTIFICATION_ERROR, "No keyword specified.");
		if(!params[2]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Search keyword too short.");

		for(new v; v < sizeof(g_arrVehicleNames); v++) 
		{
			if(strfind(g_arrVehicleNames[v], params, true) != -1) {

				if(isnull(string)) format(string, sizeof(string), "%s (ID %d)", g_arrVehicleNames[v], v+400);
				else format(string, sizeof(string), "%s | %s (ID %d)", string, g_arrVehicleNames[v], v+400);
			}
		}

		if(!string[0]) ShowTDN(playerid, NOTIFICATION_ERROR, "No results found.");
		else if(string[127]) ShowTDN(playerid, NOTIFICATION_ERROR, "Too many results found.");
		else SendClientMessageEx(playerid, COLOR_WHITE, string);

		SendClientMessageEx(playerid, COLOR_YELLOW, "--------------------------------------------------------------------------------------------------------------------------------");
	}
	else
	{
		PermissionError(playerid);
	}
	return 1;
}

CMD:owarn(playerid, params[]) 
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);
	new player[24], reason[125], playerName[MAX_PLAYER_NAME];
	if(sscanf(params, "s[24]s[125]", player, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/owarn [name player] [reason]");
	if(strlen(reason) > 125) return ShowTDN(playerid, NOTIFICATION_ERROR, "Reason cannot be longer than 125 characters!");
	foreach(new i : Player) 
	{
		GetPlayerName(i, playerName, MAX_PLAYER_NAME);

		if(strfind(playerName, player, true) != -1)
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online, use /warn!");
		}
	}
	new query[255];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `pID`, `Char_Warn` FROM `player_characters` WHERE `Char_Name`='%e'", player);
	mysql_tquery(g_SQL, query, "OfflineWarnPlayer", "iss", playerid, player, reason);
	return 1;
}

forward OfflineWarnPlayer(playerid, name[], reason[]);
public OfflineWarnPlayer(playerid, name[], reason[])
{
	if(!cache_num_rows())
	{
		return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Account with the name %s not found!", name));
	}
	else 
	{
		new RegID, Warn;
		cache_get_value_index_int(0, 0, RegID);
		cache_get_value_index_int(0, 1, Warn);

		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] Account "YELLOW"%s"ARWIN1" has been given a warning (offline) by "RED"%s.", name, AccountData[playerid][pAdminname]);
		SendClientMessageToAllEx(X11_YELLOW, "~> Reason: %s.", reason);

		new query[255];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Warn`=%d WHERE `pID`=%d", Warn + 1, RegID);
		mysql_tquery(g_SQL, query);

		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `warninglogs` SET `pID`=%d, `WarnType`=1, `WarnSender`='%s', `WarnTime`=%d, `WarnReason`='%s'", RegID, AccountData[playerid][pAdminname], gettime(), reason);
		mysql_tquery(g_SQL, query);
	}
	return 1;
}

CMD:oreco(playerid, params[])
{
	if(CheckAdmin(playerid, 5))
		return PermissionError(playerid);
	
	new player[24], reason[50];
	if(sscanf(params, "s[24]S()[50]", player, reason))
	{
		ShowTDN(playerid, NOTIFICATION_SYNTAX, "/oreco [player name] [reason]");
		return 1;
	}

	foreach(new ii : Player)
	{
		new PlayerName[24];
		GetPlayerName(ii, PlayerName, MAX_PLAYER_NAME);

		if(strfind(PlayerName, player, true) != -1)
		{
			ShowTDN(playerid, NOTIFICATION_ERROR, "This player is online, use /reco");
			return 1;
		}
	}
	new query[512];
	mysql_format(g_SQL, query, sizeof(query), "SELECT pID FROM player_characters WHERE Char_Name='%e'", player);
	mysql_tquery(g_SQL, query, "ORecoPlayer", "iss", playerid, player, reason);
	
	static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /oreco on the account with the name %s.", player);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:ojail(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	new player[24], datez, reason[64], playerName[MAX_PLAYER_NAME];
	if(sscanf(params, "s[24]ds[64]", player, datez, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ojail [name] [minutes] [reason]");
	if(strlen(reason) > 64) return ShowTDN(playerid, NOTIFICATION_ERROR, "Reason must be shorter than 64 characters!");
	if(datez < 1 || datez > 120) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot jail for less than 1 or more than 120 minutes!");
	foreach(new ii : Player) 
	{
		GetPlayerName(ii, playerName, MAX_PLAYER_NAME);

		if(strfind(playerName, player, true) != -1)
		{
			ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online. Use /jail!");
			return 1;
		}
	}
	new query[512];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `pID` FROM `player_characters` WHERE `Char_Name`='%e'", player);
	mysql_tquery(g_SQL, query, "OfflineJailed", "issi", playerid, player, reason, datez);
	return 1;
}
forward OfflineJailed(adminid, const NameJail[], const Reason[], time);
public OfflineJailed(adminid, const NameJail[], const Reason[], time)
{
	if(!cache_num_rows())
	{
		return ShowTDN(adminid, NOTIFICATION_ERROR, sprintf("Account with the name %s not found!", NameJail));
	}
	else 
	{
		new RegID, Jailtime = time * 60;
		cache_get_value_index_int(0, 0, RegID);
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] Player with the name "YELLOW"%s"ARWIN1" has been jailed (offline) for "RED"%d minutes "ARWIN1"by"RED" %s", NameJail, time, GetAdminName(adminid));
		SendClientMessageToAllEx(X11_YELLOW, "Reason: %s", Reason);

		new query[522], tmp[200], date;
		date = gettime();
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Jail`=1, `Char_JailTime`=%d, `Char_JailReason`='%s' WHERE `pID`=%d", Jailtime, Reason, RegID);
		mysql_tquery(g_SQL, query);

		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `warninglogs` SET `pID`=%d, `WarnType`=2, `WarnTime`=%d, `WarnSender`='%s', `WarnReason`='%s'", RegID, date, GetAdminName(adminid), Reason);
		mysql_tquery(g_SQL, query);

		format(tmp, sizeof(tmp), "Used cmd /ojail on player with name %s for %d minutes. Reason: %s", NameJail, time, Reason);
		AddAdminLog(AccountData[adminid][pName], AccountData[adminid][pUCP], GetStaffRank(adminid), tmp);
	}
	return 1;
}
forward ORecoPlayer(adminid, NameToReco[], RecoReason[]);
public ORecoPlayer(adminid, NameToReco[], RecoReason[])
{
	if(!cache_num_rows())
	{
		ShowTDN(adminid, NOTIFICATION_ERROR, sprintf("Account %s not found", NameToReco));
		return 1;
	}
	else 
	{
		new RegID;
		cache_get_value_index_int(0, 0, RegID);

		SendClientMessageToAllEx(X11_YELLOW, "%s has reset the economy (offline) of player %s [Reason: %s]", GetAdminName(adminid), NameToReco, RecoReason);
		mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_BankMoney=0,Char_Money=0 WHERE pID='%d'", RegID));
	}
	return 1;
}

CMD:jail(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new otherid, minutes, denda, reason[125];
	if(sscanf(params, "udds[64]", otherid, minutes, denda, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/jail [name/playerid] [minutes] [fine [0 for no fine]] [reason]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(minutes < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot jail a player for less than 1 minute!");
	if(denda < 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount below $0 for the fine!");

	AccountData[otherid][pInjured] = 0;
	AccountData[otherid][pInjuredTime] = 0;
	AccountData[otherid][pJail] = true;
	AccountData[otherid][pJailTime] = minutes * 60;
	format(AccountData[otherid][pJailReason], sizeof(reason), reason);
	format(AccountData[otherid][pJailBy], MAX_PLAYER_NAME, AccountData[playerid][pAdminname]);
	TakePlayerMoneyEx(otherid, denda);
	SpawnPlayerInJail(otherid);
	SendClientMessageToAllEx(X11_DARKORANGE, "[AdmCmd] %s(%d) has been jailed for %d minutes and fined %s by %s", ReturnName(otherid), otherid, minutes, FormatMoney(denda), AccountData[playerid][pAdminname]);
	SendClientMessageToAllEx(X11_DARKORANGE, "Reason: %s", reason);
	new query[255], shstr[255], date;
	date = gettime();
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `warninglogs` SET `pID`=%d, `WarnType`=2, `WarnTime`=%d, `WarnSender`='%s', `WarnReason`='%s'", AccountData[otherid][pID], date, GetAdminName(playerid), reason);
	mysql_tquery(g_SQL, query);

	format(shstr, sizeof(shstr), "Used cmd /jail on player %s for %d minutes + %s fine", AccountData[otherid][pName], minutes, FormatMoney(denda));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:aunarrest(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/aunarrest [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!AccountData[otherid][pArrest] || !AccountData[otherid][pArrestTime]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not under arrest!");

	AccountData[otherid][pArrest] = 0;
	AccountData[otherid][pArrestTime] = 0;
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has released you from arrest (Police Jail)", AccountData[playerid][pAdminname]);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has released player "YELLOW"%s(%d)"ARWIN1" from arrest (Police Jail)", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
	SetPlayerPositionEx(otherid, 1483.3868, -1720.3635, 13.7969, 183.0591, 5000);
	return 1;
}

CMD:unjail(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unjail [name/playerid]");
	    return true;
	}

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

	if(AccountData[otherid][pJail] == 0)
	    return ShowTDN(playerid, NOTIFICATION_ERROR, "The player isn't in jail!");

	AccountData[otherid][pJail] = 0;
	AccountData[otherid][pJailTime] = 0;
	format(AccountData[otherid][pJailReason], 32, "None");
	format(AccountData[otherid][pJailBy], MAX_PLAYER_NAME, "Server");
	SetPlayerInterior(otherid, 0);
	SetPlayerVirtualWorld(otherid, 0);
	SetPlayerPos(otherid, 1529.6,-1691.2,13.3);
	SetPlayerSpecialAction(otherid, SPECIAL_ACTION_NONE);
	PlayerTextDrawHide(otherid, BusWait[playerid][0]);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has released you from jail!", GetAdminName(playerid));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has released "YELLOW"%s(%d)"ARWIN1" from their jail sentence!", GetAdminName(playerid), GetRPName(otherid), otherid);
	
	new cQuery[178];
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "DELETE FROM `warninglogs` WHERE `WarnType` = 2 AND `pID` = '%d'", AccountData[otherid][pID]);
	mysql_query(g_SQL, cQuery, false);
	return 1;
}

CMD:kick(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new otherid, reason[128];
	if(sscanf(params, "us[128]", otherid, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/kick [name/playerid] [reason]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pAdmin] > AccountData[playerid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick an admin with a higher level than you!");
	

	KickEx(otherid);
	return 1;
}

CMD:blockucp(playerid, params[])
{
	new username[MAX_PLAYER_NAME], banTime, datez, reason[128];
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	if(sscanf(params, "s[24]ds[128]", username, datez, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/blockucp [ucp name] [time [days]] [reason]");
	
	if(!Blacklist_UCPExists("Char_UCP", username))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "UCP name is not registered on the server!");
	
	if(Blacklist_Exists("name", username))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "UCP has been banned before!");
	
	foreach(new i : Player) if (!strcmp(AccountData[i][pUCP], username))
	{
		if(AccountData[i][pAdmin] > AccountData[playerid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot block the UCP account of an admin with a higher level than you!");
	}
	
	if(datez != 0)
	{
		banTime = gettime() + (datez * 86400);
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has blocked the UCP Account "YELLOW"%s"ARWIN1" from the server for %d days.", AccountData[playerid][pAdminname], username, datez);
		SendClientMessageToAllEx(X11_YELLOW, "Reason: %s", reason);
	}
	else
	{
		banTime = datez;
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" telah memblokir "RED"Permanent"ARWIN1" Akun UCP "YELLOW"%s"ARWIN1" dari server.", AccountData[playerid][pAdminname], username, datez);
		SendClientMessageToAllEx(X11_YELLOW, "Reason ~> %s", reason);
	}

	new query[248];
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `player_bans` (`name`, `ip`, `admin`, `reason`, `ban_date`, `ban_expire`) VALUES ('%s', ' ', '%s', '%s', '%d', '%d')", username, AccountData[playerid][pAdminname], reason, gettime(), banTime);
	mysql_tquery(g_SQL, query);
	return 1;
}

CMD:ban(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if (AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new banTime, datez, reason[128], otherid;
	if(sscanf(params, "uds[128]", otherid, datez, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ban [name/playerid] [days] [reason]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(datez < 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid time amount!");
	if(AccountData[playerid][pAdmin] < 3)
	{
		if(datez > 10 || datez <= 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You can only ban for 1 to 10 days!");
	}
	if(AccountData[otherid][pAdmin] > AccountData[playerid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot ban an admin with a higher level than you!");

	new PlayerIP[16], playerName[32];

	GetPlayerName(otherid, playerName, sizeof(playerName));
	GetPlayerIp(otherid, PlayerIP, sizeof(PlayerIP));

	if(datez != 0)
	{
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has banned the player account"YELLOW" %s(%d)"ARWIN1" for "YELLOW"%d"ARWIN1" days", GetAdminName(playerid), playerName, otherid, datez);
		SendClientMessageToAllEx(X11_YELLOW, "Reason: %s", reason);
		
		new shstr[128];
		format(shstr, sizeof(shstr), "Used cmd /ban on %s for %d days with reason %s", playerName, datez, reason);
		AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	}
	else
	{
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has "RED"Permanently"ARWIN1" banned player"YELLOW" %s(%d)", GetAdminName(playerid), playerName, otherid, datez);
		SendClientMessageToAllEx(X11_YELLOW, "Reason: %s", reason);
		
		new shstr[128];
		format(shstr, sizeof(shstr), "Used cmd /ban on %s for permanent days with reason %s", playerName, reason);
		AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	}
	if(datez != 0)
    {
		banTime = gettime() + (datez * 86400);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] You have been "RED"Temporarily Banned"ARWIN1" for %d days.", datez);
	}
	else
	{
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] You have been"RED" Permanently Banned"ARWIN1". Please contact the relevant admin if you feel you are innocent!");
		banTime = datez;
	}
	new query[248], date;
	date = gettime();
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `player_bans` (`name`, `ip`, `admin`, `reason`, `ban_date`, `ban_expire`) VALUES ('%s', '%s', '%s', '%s', '%d', '%d')", AccountData[otherid][pName], PlayerIP, AccountData[playerid][pAdminname], reason, gettime(), banTime);
	mysql_tquery(g_SQL, query);

	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `warninglogs` SET `pID`=%d, `WarnTime`=%d, `WarnType`=3, `WarnSender`='%s', `WarnReason`='%s'", AccountData[otherid][pID], date, AccountData[playerid][pAdminname], reason);
	mysql_tquery(g_SQL, query);

	new Status[128];
	if(datez != 0) {
		format(Status, sizeof(Status), "%d Days", datez);
	} else {
		format(Status, sizeof(Status), "Permanent");
	}
	KickEx(otherid);
	return 1;
}

CMD:unban(playerid, params[])
{
   	if(AccountData[playerid][pAdmin] < 3)
			return PermissionError(playerid);
	
	new tmp[32];
	if(sscanf(params, "s[32]", tmp))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unban [ban name]");
	    return true;
	}
	new query[128];
	mysql_format(g_SQL, query, sizeof(query), "SELECT name,ip FROM player_bans WHERE name = '%s'", tmp);
	mysql_tquery(g_SQL, query, "OnUnbanQueryData", "is", playerid, tmp);
	return 1;
}

forward OnUnbanQueryData(adminid, BannedName[]);
public OnUnbanQueryData(adminid, BannedName[])
{
	if(cache_num_rows() > 0)
	{
		new query[128];
		mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `player_bans` WHERE `name` = '%s'", BannedName);
		mysql_tquery(g_SQL, query);

		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has lifted the ban status from the account "YELLOW"%s", AccountData[adminid][pAdminname], BannedName);
		
		new shstr[125];
		format(shstr, sizeof(shstr), "Used cmd /unban on the account with UCP %s", BannedName);
		AddAdminLog(AccountData[adminid][pName], AccountData[adminid][pUCP], GetStaffRank(adminid), shstr);
	}
	else
	{
		ShowTDN(adminid, NOTIFICATION_ERROR, sprintf("No player named '%s' is on the ban list.", BannedName));
	}
	return 1;
}

/*CMD:unbanucp(playerid, params[])
{
   	if(AccountData[playerid][pAdmin] < 3)
			return PermissionError(playerid);
	
	new tmp[24];
	if(sscanf(params, "s[24]", tmp))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unbanucp <ucp name>");
	    return true;
	}
	new query[128];
	mysql_format(g_SQL, query, sizeof(query), "SELECT name FROM player_bans WHERE name = '%e'", tmp);
	mysql_tquery(g_SQL, query, "UnbanUCP", "is", playerid, tmp);
	return 1;
}

function UnbanUCP(adminid, BannedName[])
{
	if(cache_num_rows() > 0)
	{
		new query[128];
		mysql_format(g_SQL, query, sizeof(query), "DELETE FROM player_bans WHERE name = '%s'", BannedName);
		mysql_tquery(g_SQL, query);

		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" telah melepas hukuman banned "YELLOW"%s"ARWIN1" dari server", GetAdminName(adminid), BannedName);
	}
	else
	{
		Error(adminid, "No player named '%s' found on the ban list.", BannedName);
	}
	return 1;
}*/

CMD:awarn(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	new otherid, dbsr[200];
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/awarn [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	mysql_format(g_SQL, dbsr, sizeof(dbsr), "SELECT * FROM `warninglogs` WHERE `pID`=%d", AccountData[otherid][pID]);
	new Cache:execute = mysql_query(g_SQL, dbsr, true);
	if(cache_num_rows())
	{
		new list[1048], type, typename[125], sender[64], date, reason[128];
		format(list, sizeof(list), "Type\tIssuer\tDate\tReason\n");
		for(new x; x < cache_num_rows(); ++x)
		{
			cache_get_value_name_int(x, "WarnType", type);
			cache_get_value_name(x, "WarnSender", sender);
			cache_get_value_name_int(x, "WarnTime", date);
			cache_get_value_name(x, "WarnReason", reason);
			switch(type)
			{
				case 1: format(typename, sizeof(typename), ""ORANGE"[Warn]");
				case 2: format(typename, sizeof(typename), ""YELLOW"[Jail]");
				case 3: format(typename, sizeof(typename), ""RED"[BAN]");
			}

			format(list, sizeof(list), "%s%s\t%s\t%s\t%s\n", list, typename, sender, ReturnDateNoTime(date), reason);
		}
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s(%d)", AccountData[otherid][pName], otherid), list, "Close", "");
	}
	else
	{
		new list[255];
		format(list, sizeof(list), "Type\tIssuer\tDate\tReason\n");
		format(list, sizeof(list), "%sThere are no warnings to display to you.", list);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, sprintf(""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- %s(%d)", AccountData[otherid][pName], otherid), list, "Close", "");
	}
	cache_delete(execute);
	return 1;
}

CMD:warning(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1)
		return PermissionError(playerid);
	
	new otherid, reason[100];
	if(sscanf(params, "ds[100]", otherid, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/awarn [name/playerid] [reason]");
	if(strlen(reason) > 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Max Characters 100!");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	ShowPlayerWarning(otherid, playerid, reason, 6500, 1);
	SendClientMessageEx(playerid, -1, ""BLUEJEGE"Admin Warning:"WHITE" You have warned player "YELLOW"%s(%d)", ReturnName(otherid), otherid);
	SendClientMessageEx(playerid, -1, ""BLUEJEGE"Reason:"WHITE" %s", reason);
	return 1;
}

CMD:warn(playerid, params[])
{
	if(CheckAdmin(playerid, 2)) return PermissionError(playerid);

	static 
		otherid, 
		reason[64]
	;
	if(sscanf(params, "us[64]", otherid, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/warn [name/playerid] [reason]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pAdmin] > AccountData[playerid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot warn an admin with a higher level than you!");

	AccountData[otherid][pWarn] ++;
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been warned by "RED"%s.", AccountData[otherid][pName], otherid, GetAdminName(playerid));
	SendClientMessageToAllEx(X11_YELLOW, "Reason: %s", reason);

	new query[255], currentTime;
	currentTime = gettime();
	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `warninglogs` SET `pID`=%d, `WarnType`=1, `WarnSender`='%s', `WarnTime`=%d, `WarnReason`='%s'", AccountData[otherid][pID], GetAdminName(playerid), currentTime, reason);
	mysql_tquery(g_SQL, query);
	return 1;
}

CMD:unwarn(playerid, params[])
{
	if(CheckAdmin(playerid, 2)) return PermissionError(playerid);

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unwarn [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	AccountData[otherid][pWarn] -= 1;
	
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has removed 1 warning point from you!", GetAdminName(playerid));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has removed 1 warning point from %s", GetAdminName(playerid), AccountData[otherid][pName]);
	return 1;
}

RespawnNearbyVehicles(playerid, Float:radi)
{
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    for(new i=1; i<MAX_VEHICLES; i++)
    {
        if(GetVehicleModel(i))
        {
            new Float:posx, Float:posy, Float:posz;
            new Float:tempposx, Float:tempposy, Float:tempposz;
            GetVehiclePos(i, posx, posy, posz);
            tempposx = (posx - x);
            tempposy = (posy - y);
            tempposz = (posz - z);
            if (((tempposx < radi) && (tempposx > -radi)) && ((tempposy < radi) && (tempposy > -radi)) && ((tempposz < radi) && (tempposz > -radi)))
            {
				if(IsVehicleEmpty(i))
				{
					//SetVehicleToRespawn(i);
					SetTimerEx("RespawnPV", 3000, false, "d", i);
					SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has respawned nearby vehicles with a radius of"YELLOW" %.1f", GetAdminName(playerid), radi);
				}
			}
        }
    }
}

CMD:respawnsidejob(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);
	SetTimerEx("RespawnPVSideJob", 10000, false, "d", playerid);
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has started a 10-second timer to respawn unused/unoccupied sidejob vehicles.", AccountData[playerid][pAdminname]);
	return 1;
}

forward RespawnPVSideJob(playerid);
public RespawnPVSideJob(playerid)
{
	forex(i, sizeof(SweeperVehicles)) if (GetVehicleDriver(SweeperVehicles[i]) == INVALID_PLAYER_ID)
	{
		SetVehicleToRespawn(SweeperVehicles[i]);
		VehicleCore[SweeperVehicles[i]][vCoreFuel] = MAX_FUEL_FULL;
		SetValidVehicleHealth(SweeperVehicles[i], 1000.0);
	}
	forex(i, sizeof(ForkliftVehicles)) if (GetVehicleDriver(ForkliftVehicles[i]) == INVALID_PLAYER_ID)
	{
		SetVehicleToRespawn(ForkliftVehicles[i]);
		VehicleCore[ForkliftVehicles[i]][vCoreFuel] = MAX_FUEL_FULL;
		SetValidVehicleHealth(ForkliftVehicles[i], 1000.0);
	}
	forex(i, sizeof(DeliveryVehicles)) if (GetVehicleDriver(DeliveryVehicles[i]) == INVALID_PLAYER_ID)
	{
		SetVehicleToRespawn(DeliveryVehicles[i]);
		VehicleCore[DeliveryVehicles[i]][vCoreFuel] = MAX_FUEL_FULL;
		SetValidVehicleHealth(DeliveryVehicles[i], 1000.0);
	}
	forex(i, sizeof(TrashmasterVehicles)) if (GetVehicleDriver(TrashmasterVehicles[i]) == INVALID_PLAYER_ID)
	{
		SetVehicleToRespawn(TrashmasterVehicles[i]);
		VehicleCore[TrashmasterVehicles[i]][vCoreFuel] = MAX_FUEL_FULL;
		SetValidVehicleHealth(TrashmasterVehicles[i], 1000.0);
	}
	forex(i, sizeof(MowerVehicles)) if (GetVehicleDriver(MowerVehicles[i]) == INVALID_PLAYER_ID)
	{
		SetVehicleToRespawn(MowerVehicles[i]);
		VehicleCore[MowerVehicles[i]][vCoreFuel] = MAX_FUEL_FULL;
		SetValidVehicleHealth(MowerVehicles[i], 1000.0);
	}
	SendClientMessageToAll(X11_YELLOW, "[AdmCmd] All unused/unoccupied sidejob vehicles have been respawned.");
	return 1;
}

CMD:respawnrad(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2)
		return PermissionError(playerid);
		
	new rad;
	if(sscanf(params, "d", rad)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/respawnrad [radius] | respawn vehicle nearest");
	
	if(rad > 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Maximal 50 radius");
	RespawnNearbyVehicles(playerid, rad);
	return 1;
}

CMD:sethp(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;

	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	
	new otherid, value;
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sethp [name/playerid] [health]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value > 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Health cannot be more than 100!");
	
	SetPlayerHealthEx(otherid, value);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has set your health to %d", GetAdminName(playerid), value);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the health of "YELLOW"%s(%d) to %d%%", GetAdminName(playerid), GetRPName(otherid), otherid, value);
	return 1;
}

CMD:sethpall(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;

	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new value;
	if(sscanf(params, "d", value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sethpall [health]");
	foreach(new i : Player) if (IsPlayerConnected(i) && SQL_IsCharacterLogged(i))
	{
		SetPlayerHealthEx(i, value);
	}
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has set the health of all players to %d", GetAdminName(playerid), value);
	return 1;
}

// CMD:setbone(playerid, params[])
// {
// 	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);
	
// 	new amount, otherid;
// 	if(sscanf(params, "ud", otherid, amount)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setbone [name/playerid] [value]");
// 	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
// 	AccountData[otherid][pHead] = amount;
// 	AccountData[otherid][pPerut] = amount;
// 	AccountData[otherid][pLFoot] = amount;
// 	AccountData[otherid][pRFoot] = amount;
// 	AccountData[otherid][pLHand] = amount;
// 	AccountData[otherid][pRHand] = amount;
// 	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the bone condition of player "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
// 	SendClientMessageEx(otherid, -1, ""ARWIN1"Admin "RED"%s"ARWIN1" has set your bone condition", AccountData[playerid][pAdminname]);
// 	return 1;
// }

// CMD:setboneall(playerid, params[])
// {
// 	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	
// 	new amount;
// 	if(sscanf(params, "d", amount)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setboneall [value]");
	
// 	foreach(new i : Player) if (AccountData[i][pSpawned])
// 	{
// 		AccountData[i][pHead] = amount;
// 		AccountData[i][pPerut] = amount;
// 		AccountData[i][pLFoot] = amount;
// 		AccountData[i][pRFoot] = amount;
// 		AccountData[i][pLHand] = amount;
// 		AccountData[i][pRHand] = amount;
// 	}
// 	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has set the bone condition of all online players to %d%%.", AccountData[playerid][pAdminname], amount);
// 	return 1;
// }

CMD:setam(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;

	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	
	new amount, otherid;
	if(sscanf(params, "ud", otherid, amount)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setam [name/playerid] [value]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(amount > 99) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be more than 99!");

	SetPlayerArmourEx(otherid, amount);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the armor of "YELLOW"%s(%d) to %d.00", GetAdminName(playerid), GetRPName(otherid), otherid, amount);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has set your armor to %d.00", GetAdminName(playerid), amount);
	return 1;
}

CMD:vsethealth(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new vehid, Float:health;
	if(sscanf(params, "df", vehid, health)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/vsethealth [vehicle id] [health]");
	if(vehid == INVALID_VEHICLE_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid vehicle VID!");
	
	foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists])
	{
		if(PlayerVehicle[i][pVehPhysic] == vehid)
		{
			PlayerVehicle[i][pVehHealth] = health;
			SetValidVehicleHealth(PlayerVehicle[i][pVehPhysic], PlayerVehicle[i][pVehHealth]);
		}
	}

	SetValidVehicleHealth(vehid, health);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" set "YELLOW"%.2f"ARWIN1" Health for vehicle"YELLOW" [VID: %d] [%s]", AccountData[playerid][pAdminname], health, vehid, GetVehicleName(vehid));
	return 1;
}

CMD:afix(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new vehicleid = GetPlayerVehicleID(playerid);
	new index = Vehicle_ReturnID(vehicleid);

	if(vehicleid > 0 && isnull(params))
	{
		ValidRepairVehicle(vehicleid);
		if(PlayerVehicle[index][pVehEngineUpgrade] == 1)
		{
			SetValidVehicleHealth(vehicleid, 2000);
		}
		else
		{
			SetValidVehicleHealth(vehicleid, 1000);
		}

		if(PlayerVehicle[index][pVehBodyUpgrade] == 3)
		{
			PlayerVehicle[index][pVehBodyRepair] = 1000.0;
		}
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" repaired vehicle "YELLOW"[VID: %d] [%s]", AccountData[playerid][pAdminname], vehicleid, GetVehicleName(vehicleid));
	}
	else
	{
		if(sscanf(params, "d", vehicleid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/afix [vehicle id]");
		if(!IsValidVehicle(vehicleid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Vehicle ID!");

		ValidRepairVehicle(vehicleid);
		index = Vehicle_ReturnID(vehicleid);
		if(PlayerVehicle[index][pVehEngineUpgrade] == 1)
		{
			SetValidVehicleHealth(vehicleid, 2000);
		}
		else
		{
			SetValidVehicleHealth(vehicleid, 1000);
		}

		if(PlayerVehicle[index][pVehBodyUpgrade] == 3)
		{
			PlayerVehicle[index][pVehBodyRepair] = 1000.0;
		}
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" repaired vehicle "YELLOW"[VID: %d] [%s]", AccountData[playerid][pAdminname], vehicleid, GetVehicleName(vehicleid));
	}
	return 1;
}

CMD:setskin(playerid, params[])
{
	if (AccountData[playerid][pAdmin] < 4) return PermissionError(playerid);

	new otherid, skin;
	if(sscanf(params, "ud", otherid, skin)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setskin [name/playerid] [skin]");
	if(skin < 0 || skin > 311) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Skin ID!");

	SetPlayerSkinEx(otherid, skin);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" set skin for"YELLOW" %s(%d) to %d.", GetAdminName(playerid), AccountData[otherid][pName], otherid, skin);
	return 1;
}

CMD:annp(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3)
        return PermissionError(playerid);

	new otherid, message[128];
	if(sscanf(params, "us[128]", otherid, message)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/annp [name/playerid] [message]");
	// Check for special trouble-making input
   	if(!IsPlayerConnected(otherid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(strfind(message, "~x~", true) != -1)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "~x~ is not allowed in announce.");
	if(strfind(message, "#k~", true) != -1)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "The constant key is not allowed in announce.");
	if(strfind(message, "/q", true) != -1)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not allowed to type /q in announcement!");

	// Count tildes (uneven number = faulty input)
	new iTemp = 0;
	for(new i = (strlen(message)-1); i != -1; i--)
	{
		if(message[i] == '~')
			iTemp ++;
	}
	if(iTemp % 2 == 1)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You either have an extra ~ or one is missing in the announcement!");
	
	new str[512];
	format(str, sizeof(str), "~w~%s", message);
	GameTextForPlayer(otherid, str, 6000, 4);
	return true;
}

CMD:settime(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 4)
        return PermissionError(playerid);

	new time;
	if(sscanf(params, "d", time)) ShowTDN(playerid, NOTIFICATION_SYNTAX, "/time [time]"); 
	
	SetWorldTime(time);
//	WorldTime = time;
	foreach(new ii : Player)
	{
		SetPlayerTime(ii, time, 0);
	}
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has changed the in-game server time", GetAdminName(playerid));
	return 1;
}

CMD:setweather(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 4) return PermissionError(playerid);

	new weather;
	if(sscanf(params, "d", weather)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setweather [weather id]");

	SetWeather(weather);
	WorldWeather = weather;
	foreach(new i : Player) 
	{
		SetPlayerWeather(i, weather);
	}
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has changed the in-game server weather.", AccountData[playerid][pAdminname]);
    return 1;
}

CMD:gotoco(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 4)
		return PermissionError(playerid);
		
	new Float: pos[3], int;
	if(sscanf(params, "fffd", pos[0], pos[1], pos[2], int)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gotoco [x coordinate] [y coordinate] [z coordinate] [interior]");

	SendClientMessageEx(playerid, -1, ""GREEN"[GOTOCO] "WHITE"You have successfully teleported to those coordinates");
	SetPlayerPositionEx(playerid, pos[0], pos[1], pos[2], 0.0, 1500);
	SetPlayerInterior(playerid, int);
	return 1;
}
CMD:cd(playerid)
{
	if(CheckAdmin(playerid, 2))
		return PermissionError(playerid);
	
	if(Count != -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "A countdown is already in progress. Please wait for it to finish!");

	Count = 6;
	countTimer = SetTimer("pCountDown", 1000, 1);

	foreach(new ii : Player)
	{
		showCD[ii] = 1;
	}
	SendClientMessageToAllEx(X11_YELLOW, "Admin %s has started a global countdown!", GetAdminName(playerid));
	return 1;
}

CMD:oban(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);
	
	new player[24], datez, reason[128];
	if(sscanf(params, "s[24]D(0)s[50]", player, datez, reason))
	{
		ShowTDN(playerid, NOTIFICATION_SYNTAX, "/oban [player name] [duration (0 for permanent)] [reason]");
		return 1;
	}

	if(strlen(reason) > 128)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Reason cannot be more than 128 characters!");
	
	foreach(new pid : Player)
	{
		new playerName[24];
		GetPlayerName(AccountData[pid][pName], playerName, MAX_PLAYER_NAME);

		if(strfind(AccountData[pid][pName], player, true) != -1)
		{
			ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online, use /ban");
			return 1;
		}
	}

	new query[200];
	mysql_format(g_SQL, query, sizeof(query), "SELECT Char_IP FROM player_characters WHERE Char_Name='%e'", player);
	mysql_tquery(g_SQL, query, "OnOBanQueryData", "dssd", playerid, player, reason, datez);
	return 1;
}

CMD:banip(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 2)
     	return PermissionError(playerid);

	if(isnull(params))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/banip <IP Address>");
		return true;
	}
	if(strfind(params, "*", true) != -1 && AccountData[playerid][pAdmin] != 5)
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, "You are not authorized to ban ranges.");
  		return true;
  	}

	SendClientMessageToAllEx(COLOR_RED, "Server: {ffff00}Admin %s(%d) IP banned address %s.", AccountData[playerid][pAdminname], playerid, params);

	new tstr[128];
	format(tstr, sizeof(tstr), "banip %s", params);
	SendRconCommand(tstr);
	return 1;
}

CMD:unbanip(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 2)
     	return PermissionError(playerid);

	if(isnull(params))
	{
	    ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unbanip <IP Address>");
		return true;
	}
	new mstr[128];
	format(mstr, sizeof(mstr), "unbanip %s", params);
	SendRconCommand(mstr);
	format(mstr, sizeof(mstr), "reloadbans");
	SendRconCommand(mstr);
	SendClientMessageEx(playerid, -1, ""YELLOW"[!] You have unbanned IP address %s.", params);
	return 1;
}

CMD:reloadweap(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 3)
        return PermissionError(playerid);
	new otherid;
    if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/reloadweps [playerid/PartOfName]");

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

    SetWeapons(otherid);
    SendClientMessageEx(playerid, -1, ""YELLOW"[!] You have reload %s's weapons.", AccountData[otherid][pName]);
    SendClientMessageEx(otherid, -1, ""YELLOW"[!] Admin %s have reload your weapons.", AccountData[playerid][pAdminname]);
    return 1;
}

CMD:resetweap(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 3)
        return PermissionError(playerid);
	new otherid;
    if(sscanf(params, "u", otherid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/resetweps [playerid/PartOfName]");

    if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");

    ResetPlayerWeaponsEx(otherid);
    SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s"ARWIN1" has reset your weapons.", AccountData[playerid][pAdminname]);
    SendStaffMessage(X11_YELLOW, ""RED"%s "ARWIN1"has reset the weapons of "YELLOW"%s(%d).", GetAdminName(playerid), AccountData[otherid][pName], otherid);
	return 1;
}

CMD:setlevel(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 4)
        return PermissionError(playerid);
	
	new amount, otherid;
	if(sscanf(params, "ud", otherid, amount))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setlevel [ID/name] <amount>");
	
	if(!IsPlayerConnected(otherid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not connected!.");
		
	if(AccountData[otherid][newCitizen]) {
		if(amount <= 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "The level set must be greater than 1.");
		AccountData[otherid][newCitizen] = false;
		AccountData[otherid][newCitizenTimer] = 0;
		forex(i, 10) PlayerTextDrawHide(playerid, UI_NEWPLAYER[playerid][i]);
	}
	AccountData[otherid][pLevel] = amount;
	SetPlayerScore(otherid, amount);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the level for "YELLOW"%s(%d) to %d", GetAdminName(playerid), GetRPName(otherid), otherid, amount);
	return 1;
}

CMD:reco(playerid, params[])
{
	if(CheckAdmin(playerid, 5))
		return PermissionError(playerid);
	
	new userid;
	if(sscanf(params, "u", userid))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/reco [ID/Name]~n~NOTE: Be careful, this resets economy to $0");
	
	if(!IsPlayerConnected(userid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Player is not in the city or is disconnected!");
	
	GivePlayerMoneyEx(userid, -AccountData[playerid][pMoney]);
	AccountData[userid][pBankMoney] = 0;
	SendStaffMessage(X11_YELLOW, ""RED"%s "ARWIN1" has reset the economy of "YELLOW"%s(%d)", GetAdminName(playerid), GetRPName(userid), userid);
	SendClientMessageEx(userid, X11_GRAY, "[i] Admin "RED"%s"ARWIN1" has reset your economy", GetAdminName(playerid));
	
	new shstr[125];
	mysql_format(g_SQL, shstr, sizeof(shstr), "UPDATE `player_characters` SET `Char_BankMoney`=0, `Char_Money`=0 WHERE `pID`=%d", AccountData[userid][pID]);
	mysql_tquery(g_SQL, shstr);

	format(shstr, sizeof(shstr), "Used cmd /reco on the account with the name %s.", AccountData[userid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:goodmood(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	if(!AccountData[playerid][pGoodMood])
	{
		AccountData[playerid][pGoodMood] = true;
		SendStaffMessage(X11_YELLOW, "%s"ARWIN1" is using cmd '/goodmood'", GetAdminName(playerid));
	}
	else
	{
		AccountData[playerid][pGoodMood] = false;
		SendStaffMessage(X11_YELLOW, "%s"ARWIN1" has stopped using '/goodmood' mode", GetAdminName(playerid));
	}
	return 1;
}

CMD:sethbe(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))	
		return 0;
	
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new targetid, value;
	if(sscanf(params, "ud", targetid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sethbe [name/ID] [value]");
	if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value > 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be more than 100!");

	AccountData[targetid][pHunger] = value;
	AccountData[targetid][pThirst] = value;
	SendClientMessageEx(targetid, X11_GRAY, "[i] Admin"RED" %s"ARWIN1" has set your HBE to %d", GetAdminName(playerid), value);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the HBE for "YELLOW"%s(%d) to %d", GetAdminName(playerid), GetRPName(targetid), targetid, value);
	return 1;
}

CMD:sethbeall(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))	
		return 0;
	
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new value;
	if(sscanf(params, "d", value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sethbeall [value]");
	if(value > 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be more than 100!");
	foreach(new i : Player) if (IsPlayerConnected(i) && SQL_IsCharacterLogged(i))
	{
		AccountData[i][pHunger] = value;
		AccountData[i][pThirst] = value;
	}
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has set the HBE for all players to %d", GetAdminName(playerid), value);
	return 1;
}

CMD:setvip(playerid, params[])
{
	if(CheckAdmin(playerid, 6))
		return PermissionError(playerid);
	
	new vlevel, dayz, otherid;
	if(sscanf(params, "udd", otherid, vlevel, dayz))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setvip [ID/Name] [level 0 - 3] [time (days) 0 for permanent]");
	
	if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(vlevel > 3)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Level cannot be higher than 3!");
	if(vlevel < 0) 	
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Level cannot be less than 0!");
	if(dayz < 0)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Time cannot be less than 0!");
	
	if(AccountData[otherid][IsLoggedIn] == false)
	{
		ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Player %s(%d) is not connected to the server!", AccountData[otherid][pName], otherid));
		return true;
	}
	if(CheckAdmin(playerid, 5) && dayz > 7)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You can only set for 1 - 7 days!");
	
	AccountData[otherid][pVip] = vlevel;
	if(dayz == 0)
	{
		AccountData[otherid][pVipTime] = 0;
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set VIP %s"ARWIN1" for "YELLOW"%s(%d)."ARWIN1" Duration: Permanent.", GetAdminName(playerid), GetPlayerVipName(otherid), GetRPName(otherid), otherid);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s "ARWIN1"has set you as VIP level %s"ARWIN1" permanently!", GetAdminName(playerid), GetPlayerVipName(otherid));
	}
	else
	{
		AccountData[otherid][pVipTime] = gettime() + (dayz * 86400);
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set VIP %s"ARWIN1" for "YELLOW"%s(%d)."ARWIN1" Duration: %d days.", GetAdminName(playerid), GetPlayerVipName(otherid), GetRPName(otherid), otherid, dayz);
		SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s "ARWIN1"has set you as VIP level %s"ARWIN1" for %d days!", GetAdminName(playerid), GetPlayerVipName(otherid), dayz);
	}
	
	static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /setvip %s for %d days on account %s.", GetPlayerVipName(otherid), dayz, AccountData[otherid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:giveweapall(playerid, params[])
{
	static weaponid, ammo;

	new level;
	if(AccountData[playerid][pAdmin] < 7)
		return PermissionError(playerid);
	
	if(sscanf(params, "ddI(50)", level, weaponid, ammo)) 
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/giveweapall [starting from level] [weaponid] [ammo]");
	
	if(level < 1) 
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot enter a level below 1!");
	
	if(weaponid <= 0 || weaponid > 46 || (weaponid >= 19 && weaponid <= 21))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have specified an invalid weapon.");

    if(ammo < 1 || ammo > 250)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have specified an invalid weapon ammo, 1 - 250");
	
	foreach(new i : Player) if (AccountData[i][pSpawned])
	{
		if(AccountData[i][pLevel] >= level)
		{
			GivePlayerWeaponEx(i, weaponid, ammo);
			SavePlayerWeapon(i);
		}
	}
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has given "YELLOW"%s(%d ammo)"ARWIN1" to all players above level %d", AccountData[playerid][pAdminname], ReturnWeaponName(weaponid), ammo, level);
	
	static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /giveweapall %s(%d ammo) to all online players above level %d.", ReturnWeaponName(weaponid), ammo, level);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:giveweap(playerid, params[])
{
    static
        weaponid,
        ammo;
		
	new otherid;
    if(AccountData[playerid][pAdmin] < 4)
        return PermissionError(playerid);

    if(sscanf(params, "udI(250)", otherid, weaponid, ammo))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/givewep [ID/PartOfName] [weaponid] [ammo]");

    if(otherid == INVALID_PLAYER_ID)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot give weapons to disconnected players.");


    if(weaponid <= 0 || weaponid > 46 || (weaponid >= 19 && weaponid <= 21))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have specified an invalid weapon.");

    if(ammo < 1 || ammo > 500)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have specified an invalid weapon ammo, 1 - 500");

    GivePlayerWeaponEx(otherid, weaponid, ammo);
	SavePlayerWeapon(otherid);
	SendStaffMessage(X11_YELLOW, ""RED"%s "ARWIN1"gave "YELLOW"%s(%d Ammo)"ARWIN1" to "YELLOW"%s(%d).", GetAdminName(playerid), ReturnWeaponName(weaponid), ammo, AccountData[otherid][pName], otherid);
    
	static shstr[125];
	format(shstr, sizeof(shstr), "Used cmd /giveweap %s(%d ammo) on the account with the name %s.", ReturnWeaponName(weaponid), ammo, AccountData[otherid][pName]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:takemoney(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
			return 0;

	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new otherid, value, shstr[255];
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/takemoney [name/ID] [value]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value > AccountData[otherid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "The player's money is not that much!");

	TakePlayerMoneyEx(otherid, value);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s"ARWIN1" has taken "DARKGREEN"%s"ARWIN1" from you.", GetAdminName(playerid), FormatMoney(value));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has taken money from "YELLOW"%s(%d) -> %s.", GetAdminName(playerid), AccountData[otherid][pName], otherid, FormatMoney(value));

	format(shstr, sizeof(shstr), "Took money from %s amounting to %s.", AccountData[otherid][pName], FormatMoney(value));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:veh(playerid, params[])
{
	new 
		model[32],
		color1,
		color2;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);
	
	if(sscanf(params, "s[32]I(0)I(0)", model, color1, color2))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/veh [model ID/name] [color 1] [color 2]");
	
	if((model[0] = GetVehicleModelByName(model)) == 0)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Model ID!");
	
	static 
		Float:x,
		Float:y,
		Float:z,
		Float:a,
		vehicleid;
	
	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, a);

	vehicleid = CreateVehicle(model[0], x, y, z, a, color1, color2, 60000, false);
	VehicleCore[vehicleid][vehAdminPhysic] = vehicleid;
    VehicleCore[vehicleid][vCoreFuel] = MAX_FUEL_FULL;
	VehicleCore[vehicleid][vehAdmin] = true;
	SetValidVehicleHealth(VehicleCore[vehicleid][vehAdminPhysic], 1000.0);

	if(GetPlayerInterior(playerid) != 0)
		LinkVehicleToInterior(vehicleid, GetPlayerInterior(playerid));
	
	if(GetPlayerVirtualWorld(playerid) != 0)
		SetVehicleVirtualWorld(vehicleid, GetPlayerVirtualWorld(playerid));

	if(IsABoat(vehicleid) || IsAPlane(vehicleid) || IsAHelicopter(vehicleid))
    {
        PutPlayerInVehicle(playerid, vehicleid, 0);
        SetCameraBehindPlayer(playerid);
    }
	SetVehicleParamsEx(vehicleid, 1, 1, 0, 0, 0, 0, 0);
    SetVehicleNumberPlate(vehicleid, ""RED"ADMIN");
	SendStaffMessage(X11_YELLOW, ""RED"%s "ARWIN1"spawned a %s vehicle with colors (%d, %d).", GetAdminName(playerid), GetVehicleModelName(model[0]), color1, color2);
	return 1;
}

CMD:dveh(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new vehid;
	if(sscanf(params, "d", vehid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/dveh [vehicle ID]");
	if(vehid == INVALID_VEHICLE_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Vehicle ID!");

	foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists])
	{
		if(PlayerVehicle[i][pVehPhysic] == vehid)
		{
			if(IsValidVehicle(PlayerVehicle[i][pVehPhysic]))
			{
				DestroyVehicle(PlayerVehicle[i][pVehPhysic]);
				PlayerVehicle[i][pVehPhysic] = INVALID_VEHICLE_ID;
				PlayerVehicle[i][pVehInsuranced] = true;
				break;
			}
		}
	}

	if(VehicleCore[vehid][vehAdmin])
	{
		DestroyVehicle(VehicleCore[vehid][vehAdminPhysic]);
		VehicleCore[vehid][vehAdminPhysic] = INVALID_VEHICLE_ID;
		VehicleCore[vehid][vehAdmin] = false;
	}

	if(SidejobVehicles(vehid))
	{
		SetVehicleToRespawn(vehid);
	}
	return 1;
}
CMD:servertime(playerid, params[])
{
	if (!AccountData[playerid][IsLoggedIn]) return Info(playerid, "You are not logged in.");
 	new
		date[6];

	getdate(date[2], date[1], date[0]);
	gettime(date[3], date[4], date[5]);

	SendClientMessageEx(playerid, X11_YELLOW, "The date is: %d/%d/%d -- The time is: %02d:%02d:%02d", date[2], date[1], date[0], date[3], date[4], date[5]);
	return true;
}
CMD:boost(playerid, params[])
{
	if (!AccountData[playerid][IsLoggedIn]) return Info(playerid, "You are not logged in.");

    if (CheckAdmin(playerid, 4))
        return PermissionError(playerid);

    new Float:speed;
    if (sscanf(params, "f", speed))
        return Info(playerid, "/boost [speed]");

    if (!IsPlayerInAnyVehicle(playerid))
        return Info(playerid, "You must in any vehicle to use this command!");

    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
        return Info(playerid, "You must to be driver to use this command!");

    new vehicleid = GetPlayerVehicleID(playerid);
    SetVehicleSpeed(vehicleid, GetVehicleSpeed(vehicleid)+speed);
    return 1;
}

CMD:ledak(playerid, params[])
{
	if (!AccountData[playerid][IsLoggedIn]) return Info(playerid, "You are not logged in.");

    if (CheckAdmin(playerid, 4))
        return PermissionError(playerid);

    new userid;
    if (sscanf(params, "u", userid))
        return Info(playerid, "/ledak [playerid/name]");

    if (!IsPlayerConnected(userid))
        return Info(playerid, "That player isn't connected and not spawned");

    new Float:pos[3];
    GetPlayerPos(userid, pos[0], pos[1], pos[2]);
    CreateExplosion(pos[0], pos[1], pos[2], 2, 5.0);
    return 1;
}

CMD:customplate(playerid, params[])
{
	new vehid, string[256];
	if(!AccountData[playerid][IsLoggedIn])
		return false;

	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	if(sscanf(params, "ds[256]", vehid, string))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/customplate [VID] [Custom Plate]");
	
	if(vehid == INVALID_VEHICLE_ID || !IsValidVehicle(vehid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid Vehicle ID!");
	
	if(VehicleCore[vehid][vehAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This VID is an Admin vehicle!");

	foreach(new i : PvtVehicles)
	{
		if(vehid == PlayerVehicle[i][pVehPhysic])
		{
			foreach(new pid : Player)
			{
				if(PlayerVehicle[i][pVehOwnerID] == AccountData[pid][pID]) {
					PlayerVehicle[i][pVehPlateOwn] = 1;
					format(PlayerVehicle[i][pVehPlate], 256, "%s", string);
					SetVehicleNumberPlate(PlayerVehicle[i][pVehPhysic], PlayerVehicle[i][pVehPlate]);

					SendClientMessageEx(pid, X11_GRAY, "[AdmCmd] Admin "RED"%s"ARWIN1" has customized your vehicle's plate with the number: "YELLOW"%s", GetAdminName(playerid), string);
					SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" used cmd '/customplate' on the vehicle belonging to"YELLOW"%s(%d) - Plate %s.", GetAdminName(playerid), AccountData[pid][pName], pid, string);
				}
			}
		}
	}

	static shstr[255];
	format(shstr, sizeof(shstr), "Used cmd /customplate for vehicle VID: %d Database ID: %d", vehid, PlayerVehicle[vehid][pVehID]);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

CMD:adveh(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new vehicleid = GetPlayerVehicleID(playerid);

	// cek apakah pemain di Vehicle or di tanah
	if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT) //if player is on foot
	{
		for (new i = 0; i < MAX_VEHICLES; i ++) 
		{
			if(VehicleCore[i][vehAdmin] && IsVehicleEmpty(VehicleCore[i][vehAdminPhysic]))
			{
				DestroyVehicle(VehicleCore[i][vehAdminPhysic]);
				VehicleCore[i][vehAdmin] = false;
				VehicleCore[i][vehAdminPhysic] = INVALID_VEHICLE_ID;
			}
		}
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has destroyed all unused static Admin vehicles.", GetAdminName(playerid));
	}
	else //if player is not on foot or is inside a vehicle
	{
		if(!VehicleCore[vehicleid][vehAdmin])
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "You can only destroy admin vehicles!");
		}

		DestroyVehicle(VehicleCore[vehicleid][vehAdminPhysic]);
		VehicleCore[vehicleid][vehAdmin] = false;
		VehicleCore[vehicleid][vehAdminPhysic] = INVALID_VEHICLE_ID;
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" destroyed static admin vehicle VID: %d.", GetAdminName(playerid), vehicleid);
	}
	return 1;
}
//-----------------------------[ Admin Level 5 ]------------------
alias:setadminname("setaname")
CMD:setadminname(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new aname[100], otherid;
	if(sscanf(params, "us[100]", otherid, aname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setadminname [name/ID] [admin name]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	new query[125];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_AdminName` FROM `player_characters` WHERE `Char_AdminName`='%s'", aname);
	mysql_tquery(g_SQL, query, "a_ChangeAdminName", "iis", otherid, playerid, aname);
	return 1;
}

CMD:setmoney(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);
		
	new otherid, money;
	if(sscanf(params, "ud", otherid, money)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setmoney [name/ID] [value]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	ResetPlayerMoneyEx(otherid);
	GivePlayerMoneyEx(otherid, money);
	
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has set your money to "LIGHTGREEN"%s", GetAdminName(playerid), FormatMoney(money));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the money of "YELLOW"%s(%d) to %s", AccountData[playerid][pAdminname], GetRPName(otherid), otherid, FormatMoney(money));
	new string[512], tss[225];
	format(tss, sizeof(tss), "UPDATE player_characters SET Char_Money='%d' WHERE pID='%d'", AccountData[otherid][pMoney], AccountData[otherid][pID]);
	mysql_tquery(g_SQL, tss);

	format(string, sizeof(string), "used cmd /setmoney on %s with the amount of %s.", AccountData[otherid][pName], FormatMoney(money));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), string);
	return 1;
}

CMD:givemoney(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);

	new otherid, value;
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/givemoney [name/ID] [value]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	GivePlayerMoneyEx(otherid, value);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s"ARWIN1" gave you "DARKGREEN"%s.", GetAdminName(playerid), FormatMoney(value));
	SendStaffMessage(X11_YELLOW, ""RED"%s "ARWIN1"gave money to "YELLOW"%s(%d) - %s", GetAdminName(playerid), AccountData[otherid][pName], otherid, FormatMoney(value));
	
	static tmp[225];
	format(tmp, sizeof(tmp), "Used cmd /givemoney on %s with the amount of %s.", AccountData[otherid][pName], FormatMoney(value));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);
	return 1;
}

CMD:givemoneyall(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 4) return PermissionError(playerid);

	new value;
	if(sscanf(params, "d", value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/givemoneyall [value]");
	if(value < 1 || value > 10000) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be less than $1 or more than $10,000");
	foreach(new i : Player) if (IsPlayerConnected(i) && SQL_IsCharacterLogged(i))
	{
		GivePlayerMoneyEx(i, value);
	}
	SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has given money to online players with the amount of "DARKGREEN"%s.", GetAdminName(playerid), FormatMoney(value));

	static shstr[255];
	format(shstr, sizeof(shstr), "Used cmd /givemoneyall with the amount of %s.", FormatMoney(value));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
	return 1;
}

alias:setbankmoney("setbmoney")
CMD:setbankmoney(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);

	new otherid, value, tss[225], tmp[128];
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setbankmoney [name/ID] [value]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

	AccountData[otherid][pBankMoney] = value;
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] Admin "RED"%s"ARWIN1" set your Account Balance to "DARKGREEN"%s.", GetAdminName(playerid), FormatMoney(value));
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" set the Account Balance of "YELLOW"%s(%d) to %s.", GetAdminName(playerid), AccountData[otherid][pName], otherid, FormatMoney(value));

	format(tmp, sizeof(tmp), "Used cmd /setbankmoney on %s with the amount of %s.", AccountData[otherid][pName], FormatMoney(value));
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);

	mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_characters` SET `Char_BankMoney`=%d WHERE `pID`=%d", value, AccountData[otherid][pID]);
	mysql_tquery(g_SQL, tss);
	return 1;
}

CMD:setvw(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);
	
	new otherid, wwid;
	if(sscanf(params, "ud", otherid, wwid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setvw [name/ID] [VWID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	SetPlayerVirtualWorldEx(otherid, wwid);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" set the VWID of "YELLOW"%s(%d) to %d", GetAdminName(playerid), AccountData[otherid][pName], otherid, wwid);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has set your VWID to %d.", AccountData[playerid][pAdminname], wwid);
	return 1;
}

CMD:setint(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);
	
	new otherid, intid;
	if(sscanf(params, "ud", otherid, intid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setint [name/ID] [Int ID]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	SetPlayerInteriorEx(otherid, intid);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" set the Interior ID of "YELLOW"%s(%d) to %d", GetAdminName(playerid), AccountData[otherid][pName], otherid, intid);
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has set your Interior ID to %d.", AccountData[playerid][pAdminname], intid);
	return 1;
}

CMD:explode(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3)
		return PermissionError(playerid);
	
	new otherid, Float:POS[3], givePlayer[32];
	if(!isnull(params) && !strcmp(params, "me", true))
	{
		GetPlayerPos(playerid, POS[0], POS[1], POS[2]);
		CreateExplosion(POS[0], POS[1], POS[2], 7, 5.0);
		return 1;
	}

	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/explode [name/ID] (/explode me - to explode yourself)");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	GetPlayerName(otherid, givePlayer, sizeof(givePlayer));
	GetPlayerPos(otherid, POS[0], POS[1], POS[2]);
	CreateExplosion(POS[0], POS[1], POS[2], 7, 5.0);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" used explode on "YELLOW"%s(%d).", GetAdminName(playerid), AccountData[otherid][pName], otherid);
	
	static tmp[125];
	format(tmp, sizeof(tmp), "Used cmd /explode on %s.", givePlayer);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);
	return 1;	
}

alias:setadmin("setalevel")
CMD:setadmin(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6) return PermissionError(playerid);
	
	new otherid, value, tmp[125], tss[125];
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setadmin [name/ID] [level]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(value < 0 || value > 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid level! (0-6)");

	AccountData[otherid][pAdmin] = value;
	AccountData[otherid][pAdminHide] = 0;
	SendClientMessageEx(otherid, X11_YELLOW, "[i] Admin "RED"%s"ARWIN1" has set you as %s", GetAdminName(playerid), GetStaffRank(otherid));
	SendStaffMessage(X11_YELLOW, ""RED"%s "ARWIN1"has set admin level for "YELLOW"%s(%d) to %s.", GetAdminName(playerid), AccountData[otherid][pName], otherid, GetStaffRank(otherid));

	format(tmp, sizeof(tmp), "Used cmd /setadmin on %s to set admin level to %d.", AccountData[otherid][pName], value);
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), tmp);

	mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_characters` SET `Char_Admin`=%d WHERE `pID`=%d", value, AccountData[otherid][pID]);
	mysql_tquery(g_SQL, tss);
	return 1;
}

CMD:kickall(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 6)
		return PermissionError(playerid);
		
	foreach(new i : Player) if(IsPlayerConnected(i)) {
		UpdateWeapons(i);
		UpdatePlayerData(i);
		SendClientMessageEx(i, -1, ""YELLOW"[STORM]:"WHITE" The server has been stormed, all player databases have been saved to the central server!");
		if(i != playerid) {
			KickEx(i);
		}
	}
	AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), "Used cmd /kickall");
	return 1;
}

CMD:kickallplayer(playerid, params[])
{
	if(CheckAdmin(playerid, 7))
		return PermissionError(playerid);
	
	foreach(new pid : Player) {
		if(AccountData[pid][pAdmin] < 1) {
			UpdateWeapons(pid);
			UpdatePlayerData(pid);
			SendClientMessageEx(pid, -1, "[i] Sorry the server has been stormed, all databases have been saved to the "YELLOW"Verona"ARWIN1" central server");
			KickEx(pid);
		}
	}
	return 1;
}

CMD:playsong(playerid, params[])
{
	if(CheckAdmin(playerid, 5))
		return PermissionError(playerid);

	new songname[128], tmp[512], Float:x, Float:y, Float:z;
	if (sscanf(params, "s[128]", songname))
	{
		ShowTDN(playerid, NOTIFICATION_SYNTAX, "/playsong <link>");
		return 1;
	}
	
	GetPlayerPos(playerid, x, y, z);
	format(tmp, sizeof(tmp), "%s", songname);
	foreach(new ii : Player)
	{
		if(IsPlayerInRangeOfPoint(ii, 35.0, x, y, z))
		{
			PlayAudioStreamForPlayer(ii, tmp);
			SendClientMessageEx(ii, -1, ""YELLOW"[!]: /stopsong, /togglesong");
		}
	}
	return 1;
}

CMD:stopsong(playerid)
{
	StopAudioStreamForPlayer(playerid);
	SendClientMessage(playerid, -1, "Song stop!");
	return 1;
}

CMD:joblist(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Job List",
	"0\tUnemployed\
	\n"GRAY"1\tBus Driver\
	\n2\tMiner\
	\n"GRAY"3\tLumberjack\
	\n4\tChicken Farmer\
	\n"GRAY"5\tTailor\
	\n6\tOil Worker\
	\n"GRAY"7\tFisherman\
	\n8\tMilkman\
	\n"GRAY"9\tFarmer\
	\n10\tCargo Driver\
	\n"GRAY"11\tRecycler\
	\n12\tMixer", "Close", "");
	return 1;
}

CMD:setjob(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

	new jobid, otherid;
	if(sscanf(params, "ud", otherid, jobid)) 
	{
		ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setjob [name/ID] [job id]~n~/joblist to see job IDs");
		return 1;
	}

	if(!IsPlayerConnected(otherid)) return Error(playerid, "That player is not connected to the server!");
	if(jobid < 0 || jobid > 13) return Error(playerid, "Invalid Job ID!");
	
	AccountData[otherid][pJob] = jobid;
	LoadPlayerJobIcon(otherid);

	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has set the job of "YELLOW"%s(%d) to %s", GetAdminName(playerid), AccountData[otherid][pName], otherid, GetPlayerJobName(otherid));
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has set your job to"YELLOW" %s", GetAdminName(playerid), GetPlayerJobName(otherid));
	return 1;
}

alias:clearallchat("cca", "cac")
CMD:clearallchat(playerid)
{
    if(AccountData[playerid][pAdmin] < 4)
	    return PermissionError(playerid);

	foreach(new i : Player)
	{
	    ClearAllChat(i);
	}
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" cleared all chatlogs", AccountData[playerid][pAdminname]);
	return 1;
}

CMD:checkucp(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new name[32];
	if(sscanf(params, "s[32]", name)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/checkucp [ucp name]");

	new query[596];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_Name` FROM `player_characters` WHERE `Char_UCP`='%e'", name);
	mysql_tquery(g_SQL, query, "CheckUCP", "ds", playerid, name);
	return 1;
}

CMD:fixes(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

	new type[125], list[596], count  = 0;
	format(list, sizeof(list), "Player\tIssue\n");
	foreach(new i : Player) if (FixmeExists[i] && SQL_IsCharacterLogged(i))
	{
		switch(FixmeOption[i])
		{
			case 1: format(type, sizeof(type), "Visual Bug (VWID)");
			case 2: format(type, sizeof(type), "Character Stuck");
			case 3: format(type, sizeof(type), "Character Freezing");
		}
		ListFixme[playerid][count++] = i;
		format(list, sizeof(list), "%s"YELLOW"P%d:"WHITE" %s\t%s\n", list, i, AccountData[i][pName], type);
	}

	if(count == 0)
	{
		PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
		return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Request",
		"There are no player fix requests at the moment!", "Close", "");
	}

	ShowPlayerDialog(playerid, DIALOG_FIXMEACC, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY"WHITE" - Fix Request", list, "Select", "Cancel");
	return 1;
}

/* Other Functions */
forward OfflineStats(playerid, const name[]);
public OfflineStats(playerid, const name[])
{
	if(!cache_num_rows())
	{
		return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Account with the name %s not found!", name));
	}
	else 
	{
		new RegID, UCPName[42], PName[64], Age[64], Height, Weight, Origin[64], Gender, Job, Phone[64],
		Faction, FactRank, Fams, FamsRank, RedMoney, WMoney, BMoney, Float:Health, Float:Armour,
		Hunger, Thirst, Warn, Level, LevelUp, Admin, TheStars, TheStarsTime, Vip, VipTime, TogPM, Skin, RegDate[64], 
		LastLogin[64];

		cache_get_value_index_int(0, 0, RegID);
		cache_get_value_index(0, 1, UCPName);
		cache_get_value_index(0, 2, PName);
		cache_get_value_index(0, 3, Age);
		cache_get_value_index_int(0, 4, Height);
		cache_get_value_index_int(0, 5, Weight);
		cache_get_value_index(0, 6, Origin);
		cache_get_value_index_int(0, 7, Gender);
		cache_get_value_index_int(0, 8, Job);
		cache_get_value_index(0, 9, Phone);
		cache_get_value_index_int(0, 10, Faction);
		cache_get_value_index_int(0, 11, FactRank);
		cache_get_value_index_int(0, 12, Fams);
		cache_get_value_index_int(0, 13, FamsRank);
		cache_get_value_index_int(0, 14, RedMoney);
		cache_get_value_index_int(0, 15, WMoney);
		cache_get_value_index_int(0, 16, BMoney);
		cache_get_value_index_float(0, 17, Health);
		cache_get_value_index_float(0, 18, Armour);
		cache_get_value_index_int(0, 19, Hunger);
		cache_get_value_index_int(0, 20, Thirst);
		cache_get_value_index_int(0, 22, Warn);
		cache_get_value_index_int(0, 23, Level);
		cache_get_value_index_int(0, 24, LevelUp);
		cache_get_value_index_int(0, 25, Admin);
		cache_get_value_index_int(0, 26, TheStars);
		cache_get_value_index_int(0, 27, TheStarsTime);
		cache_get_value_index_int(0, 28, Vip);
		cache_get_value_index_int(0, 29, VipTime);
		cache_get_value_index_int(0, 30, TogPM);
		cache_get_value_index_int(0, 31, Skin);
		cache_get_value_index(0, 32, RegDate);
		cache_get_value_index(0, 33, LastLogin);

		new query[255], Cache:CheckFamilies;
		mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `families` WHERE `F_ID`=%d", Fams);
		CheckFamilies = mysql_query(g_SQL, query);

		new rows = cache_num_rows(), FamName[125];
		if(rows)
		{
			cache_get_value_name(0, "F_Name", FamName);
		}
		else 
		{
			format(FamName, sizeof(FamName), "Citizen");
		}

		new scoremath;
		if(Level <= 10)
		{
			scoremath = ((Level * 550) + 1);
		}
		else if(Level <= 30)
		{
			scoremath = ((Level * 700) + 1);
		}
		else if(Level <= 50)
		{
			scoremath = ((Level * 1200) + 1);
		}
		else
		{
			scoremath = ((Level * 1550) + 1);
		}

		new FactionName[200];
		format(FactionName, sizeof(FactionName), "%s", FactName[Faction]);

		new FamsRName[125];
		format(FamsRName, sizeof(FamsRName), "%s", FamsRankName[FamsRank]);

		new AdminLevelName[85];
		format(AdminLevelName, sizeof(AdminLevelName), "%s", AdminName[Admin]);

		new VipExpired[258], StarsExpired[258];
		if(Vip != 0 && VipTime == 0)
		{
			VipExpired = ""PINK"Permanent";
		}
		else if(Vip != 0 && VipTime != 0)
		{
			VipExpired = sprintf("%s", RemainingTimelapse(VipTime));
		}
		else
		{
			VipExpired = ""RED"Expired";
		}

		if(TheStars != 0 && TheStarsTime != 0)
		{
			StarsExpired = sprintf("%s", RemainingTimelapse(TheStarsTime));
		}
		else
		{
			StarsExpired = ""RED"Expired";
		}


		new shstr[3015];
		format(shstr, sizeof(shstr), "Category\t\t-	Detail\n");
		format(shstr, sizeof(shstr), "%sCharacter UID\t\t:	%d\n", shstr, RegID);
		format(shstr, sizeof(shstr), "%s"GRAY"UCP Name\t\t:	"GRAY"%s\n", shstr, UCPName);
		format(shstr, sizeof(shstr), "%sFull Name\t\t:	%s\n", shstr, PName);
		format(shstr, sizeof(shstr), "%s"GRAY"Date of Birth\t\t:	"GRAY"%s\n", shstr, Age);
		format(shstr, sizeof(shstr), "%sHeight\t\t:	%d cm\n", shstr, Height);
		format(shstr, sizeof(shstr), "%s"GRAY"Weight\t\t:	"GRAY"%d kg\n", shstr, Weight);
		format(shstr, sizeof(shstr), "%sCountry of Origin\t\t:	%s\n", shstr, Origin);
		format(shstr, sizeof(shstr), "%s"GRAY"Gender\t\t:	"GRAY"%s\n", shstr, (Gender == 2) ? ("Female") : ("Male"));
		format(shstr, sizeof(shstr), "%sJob\t\t:	%s\n", shstr, GetPlayerJobName(Job));
		format(shstr, sizeof(shstr), "%s"GRAY"Phone Number\t\t:	"GRAY"%s\n", shstr, Phone);
		format(shstr, sizeof(shstr), "%sFaction\t\t:	%s\n", shstr, FactionName);
		format(shstr, sizeof(shstr), "%s"GRAY"Faction Rank\t\t:	"GRAY"%s\n", shstr, GetFactRank(Faction, FactRank));
		format(shstr, sizeof(shstr), "%sFamilies\t\t:	%s\n", shstr, FamName);
		format(shstr, sizeof(shstr), "%s"GRAY"Gangs Rank\t\t:	"GRAY"%s\n", shstr, FamsRName);
		format(shstr, sizeof(shstr), "%sDirty Money\t\t:	"RED"%s\n", shstr, FormatMoney(RedMoney));
		format(shstr, sizeof(shstr), "%s"GRAY"Cash\t\t:	"DARKGREEN"%s\n", shstr, FormatMoney(WMoney));
		format(shstr, sizeof(shstr), "%sBank Money\t\t:	"DARKGREEN"%s\n", shstr, FormatMoney(BMoney));
		format(shstr, sizeof(shstr), "%s"GRAY"Health\t\t:	"RED"%.2f\n", shstr, Health);
		format(shstr, sizeof(shstr), "%sArmour\t\t:	%.2f\n", shstr, Armour);
		format(shstr, sizeof(shstr), "%s"GRAY"Hunger\t\t:	"GRAY"%d%%\n", shstr, Hunger);
		format(shstr, sizeof(shstr), "%sThirst\t\t:	%d%%\n", shstr, Thirst);
		format(shstr, sizeof(shstr), "%sTotal Warnings\t\t:	"YELLOW"%d/20\n", shstr, Warn);
		format(shstr, sizeof(shstr), "%s"GRAY"Level\t\t:	"GRAY"%d - %s\n", shstr, Level, PlayerLevelName[Level]);
		format(shstr, sizeof(shstr), "%sXP\t\t:	%d/%d\n", shstr, LevelUp, scoremath);
		format(shstr, sizeof(shstr), "%s"GRAY"Admin Level\t\t:	"GRAY"%s\n", shstr, AdminLevelName);
		format(shstr, sizeof(shstr), "%sThe Stars\t\t:	%s\n", shstr, TheStars ? ""GREEN"The Stars" : ""RED"Not The Stars");
		format(shstr, sizeof(shstr), "%s"GRAY"The Stars Expiration\t\t:	"GRAY"%s\n", shstr, StarsExpired);
		format(shstr, sizeof(shstr), "%sVIP Level\t\t:	%s\n", shstr, GetPlayerVipName(Vip));
		format(shstr, sizeof(shstr), "%s"GRAY"VIP Expiration\t\t:	"GRAY"%s\n", shstr, VipExpired);
		format(shstr, sizeof(shstr), "%sPrivate Message\t\t:	%s\n", shstr, TogPM ? ""GREEN"Active" : ""RED"Inactive");
		format(shstr, sizeof(shstr), "%s"GRAY"Skin ID\t\t:	"GRAY"%d\n", shstr, Skin);
		format(shstr, sizeof(shstr), "%sAccount Creation Date\t\t:	%s\n", shstr, RegDate);
		format(shstr, sizeof(shstr), "%s"GRAY"Last Login History\t\t:	"GRAY"%s\n", shstr, LastLogin);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Offline Stats", shstr, "Close", "");
		cache_delete(CheckFamilies);
	}
	return 1;
}

CMD:whitelist(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;

	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

	new ucpname[24];
	if(sscanf(params, "s[24]", ucpname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/whitelist [ucp name]");

	new query[256];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Whitelist` = 1 WHERE `Char_Name` = '%e'", ucpname);
	mysql_tquery(g_SQL, query);

	SendStaffMessage(X11_YELLOW, "[Whitelist] %s has whitelisted UCP: %s", AccountData[playerid][pAdminname], ucpname);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "UCP has been whitelisted successfully.");
	return 1;
}

CMD:unwhitelist(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;

	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

	new ucpname[24];
	if(sscanf(params, "s[24]", ucpname)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/unwhitelist [ucp name]");

	new query[256];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Whitelist` = 0 WHERE `Char_Name` = '%e'", ucpname);
	mysql_tquery(g_SQL, query);

	SendStaffMessage(X11_YELLOW, "[Whitelist] %s has removed whitelist from UCP: %s", AccountData[playerid][pAdminname], ucpname);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "UCP whitelist has been removed.");
	return 1;
}

CMD:myangle(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid)) return 0;
	if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);

	new Float:x, Float:y, Float:z, Float:a;
	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, a);

	SendClientMessageEx(playerid, -1, ""VERONADOT"[MyAngle] X: "WHITE"%.4f "VERONADOT"Y: "WHITE"%.4f "VERONADOT"Z: "WHITE"%.4f "VERONADOT"A: "WHITE"%.4f "VERONADOT"Int: "WHITE"%d "VERONADOT"VW: "WHITE"%d",
		x, y, z, a, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));

	DCLog_MyAngle(playerid, x, y, z, a);
	return 1;
}

