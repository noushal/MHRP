/* Commands Factions Stuffs */
CMD:fhelp(playerid, params[])
{
	if(AccountData[playerid][pFaction] == FACTION_NONE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any faction!");
	switch(AccountData[playerid][pFaction])
	{
		case 1: // Polisi
		{
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Commands",
			"Command\tDescription\n\
			/taser\tUse a Taser Gun to create a shock effect\n\
			"GRAY"/takektp\t"GRAY"To forcibly confiscate someone's ID card\n\
			/trace\tTrack someone's whereabouts via Plate, Twitter Account, or Phone Number\n\
			"GRAY"/makeskck\t"GRAY"To create a Police Clearance Certificate\n\
			/takeradio\tForcibly take someone's radio\n\
			"GRAY"/togsiren\t"GRAY"Turn on the police vehicle's siren\n\
			/110\tDispatch Chat\n\
			"GRAY"/fa\t"GRAY"Faction Announcement to announce something in the sky message\n\
			/melt\tBurn police smelter items\n\
			"GRAY"/pdm\t"GRAY"Open the police menu\n\
			/takegunlic\tForcibly take someone's Gun License\n\
			"GRAY"/takesim\t"GRAY"Forcibly take someone's Driver's License\n\
			/makegunlic\tCreate a Gun License\n\
			"GRAY"/givesim\t"GRAY"Create a Driver's License for someone\n\
			/giveplate\tInstall a vehicle license plate\n\
			"GRAY"/blacklist\t"GRAY"Blacklist a player from agency services", "Close", "");
		}
		case 2: // Government
		{
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Government Commands",
			"Command\tDescription\n\
			/changenameid\tChange someone's ID card name\n\
			"GRAY"/makehuntlic\t"GRAY"Create a hunting license for someone\n\
			/makeidcard\tCreate an ID card for someone\n\
			"GRAY"/takektp\t"GRAY"Forcibly take someone's ID card\n\
			/blacklist\tBlacklist a player from agency services", "Close", "");
		}
		case 3: //ems
		{
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- EMS Commands",
			"Command\tDescription\n\
			/makesks\tCreate a Credit Hours for someone\n\
			"GRAY"/makebpjs\t"GRAY"Create a BPJS (Health Insurance) for someone\n\
			/togsiren\tTo turn on the siren on an EMS vehicle\n\
			"GRAY"/blacklist\t"GRAY"Blacklist a player from agency services", "Close", "");
		}
		case 4: // Transportation
		{
			ShowTDN(playerid, NOTIFICATION_INFO, "No commands available yet.");
		}
		case 5: // Workshop
		{
			ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Workshop Commands",
			"Command\tDescription\n\
			/modif\tModify a vehicle at a modification point\n\
			"GRAY"/togsiren\t"GRAY"Turn on the siren on a workshop vehicle\n\
			/tow\tTow a vehicle\n\
			"GRAY"/untow\t"GRAY"Release a towed vehicle\n\
			/blacklist\tBlacklist a player from agency services", "Close", "");
		}
		case 6: // Merchant
		{
			ShowTDN(playerid, NOTIFICATION_INFO, "No commands available yet.");
		}
	}
	return 1;
}

CMD:ro(playerid, params[])
{
	new text[128];

	if (AccountData[playerid][pInjured])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
	
	if (AccountData[playerid][pFaction] != FACTION_POLICE)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police!");

	if (!AccountData[playerid][pDutyPD])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Can only be done while On Duty!");

	if (sscanf(params, "s[128]", text))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ro [message]");
	
	if (strlen(text) > 128)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "The maximum message length is 128 characters!");
	
	SendFactionMessage(FACTION_POLICE, 0x8D8DFFFF, "(( %s %s: %s ))", GetFactionRank(playerid), ReturnName(playerid), text);
	DCLog_WarChat(playerid, "Police Radio (/ro)", text);
	return 1;
}

CMD:fb(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in!");
	if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of any family!");
	if(isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/fb [message]");
	if(strlen(params) > 200) return ShowTDN(playerid, NOTIFICATION_ERROR, "Max characters: 200!");

	new fmsg[300];
	format(fmsg, sizeof(fmsg), "{ff69b4}[Family] %s: "WHITE"%s", AccountData[playerid][pName], params);
	foreach(new i : Player)
	{
		if(AccountData[i][pFamily] == AccountData[playerid][pFamily] && AccountData[i][pSpawned])
			SendClientMessageEx(i, -1, fmsg);
	}
	DCLog_FBChat(playerid, params);
	return 1;
}

CMD:flare(playerid, params[])
{
	if (!AccountData[playerid][IsLoggedIn] || !AccountData[playerid][pSpawned])
		return 0;
	
	if (AccountData[playerid][pFaction] != FACTION_POLICE)	
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the police!");
	
	if (!AccountData[playerid][pDutyPD])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on police duty!");
	
	if (AccountData[playerid][pFlareActive])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already placed a Flare! Use '/destroyflare' first");
		
	new Float:x, Float:y, Float:z, Float:ang;
	GetPlayerPos(playerid, x, y, z);
	GetPlayerFacingAngle(playerid, ang);

	if (IsValidDynamicObject(AccountData[playerid][pFlare]))
		DestroyDynamicObject(AccountData[playerid][pFlare]);
	
	for (new i; i < MAX_PLAYERS; i ++) {
		if (IsValidDynamicMapIcon(AccountData[playerid][pFlareIcon][i])) 
			DestroyDynamicMapIcon(AccountData[playerid][pFlareIcon][i]);
	}

	AccountData[playerid][pFlare] = CreateDynamicObject(18728, x, y, z-2.0, 0, 0, ang-90);
	AccountData[playerid][pFlareActive] = true;
	SendFactionMessage(FACTION_POLICE, -1, ""LIGHTBLUE"</>"WHITE"Player "YELLOW"%s %s(%d)"WHITE" has placed a flare at "BLUEJEGE"%s", GetFactionRank(playerid), AccountData[playerid][pName], playerid, GetLocation(x, y, z));

	foreach(new i : Player) if (IsPlayerConnected(i))
	{
		AccountData[playerid][pFlareIcon][i] = CreateDynamicMapIcon(x, y, z, 0, X11_YELLOW1, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), i, 5000.0, MAPICON_GLOBAL, -1, 0);
	}
	return 1;
}

alias:destroyflare("unflare")
CMD:destroyflare(playerid, params[])
{
	if (AccountData[playerid][pFaction] != FACTION_POLICE)	
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police!");
	
	if (!AccountData[playerid][pDutyPD])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on police duty!");
	
	if (!AccountData[playerid][pFlareActive])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not placed a Flare before!");

	AccountData[playerid][pFlareActive] = false;
	if (IsValidDynamicObject(AccountData[playerid][pFlare])) DestroyDynamicObject(AccountData[playerid][pFlare]), AccountData[playerid][pFlare] = INVALID_STREAMER_ID;
	foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pFaction] == FACTION_POLICE && AccountData[i][pDutyPD]) 
	{
		if (IsValidDynamicMapIcon(AccountData[playerid][pFlareIcon][i])) DestroyDynamicMapIcon(AccountData[playerid][pFlareIcon][i]);
		AccountData[playerid][pFlareIcon][i] = INVALID_STREAMER_ID;	
	}
	SendFactionMessage(FACTION_POLICE, -1, ""LIGHTBLUE"</>"WHITE"Player "YELLOW"%s %s(%d)"WHITE" has destroyed their flare", GetFactionRank(playerid), AccountData[playerid][pName], playerid);
	return 1;
}

CMD:taser(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police!");
	if(!AccountData[playerid][pDutyPD]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not On Duty!");
	if(!PlayerTaserOn[playerid])
	{
		UpdateWeapons(playerid);
		GivePlayerWeapon(playerid, WEAPON_SILENCED, 10);
		GameTextForPlayer(playerid, "~w~TASER~n~~g~ON", 2500, 6);

		PlayerTaserOn[playerid] = true;
	}
	else 
	{
		SetWeapons(playerid);
		GameTextForPlayer(playerid, "~w~TASER~n~~r~OFF", 2500, 6);
		PlayerTaserOn[playerid] = false;
	}
	return 1;
}

CMD:makekta(playerid, params[])
{
	if(AccountData[playerid][pFaction] == FACTION_POLICE)
	{
		if(AccountData[playerid][pFactionRank] < 11) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank KOMBES to access this!");
	}
	else if(AccountData[playerid][pFaction] == FACTION_GOVERNMENT)
	{
		if(AccountData[playerid][pFactionRank] < 7) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank of Deputy Governor to access this!");
	}
	else if(AccountData[playerid][pFaction] == FACTION_EMS)
	{
		if(AccountData[playerid][pFactionRank] < 7) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum rank Secretary General to access this!");
	}
	else return ShowTDN(playerid, NOTIFICATION_ERROR, "Only for Police, EMS, and Government!");

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makekta [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
	if(Inventory_Items(otherid) >= 20) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no inventory slots left!");

	Inventory_Add(otherid, "KTA", 1581);
	ShowItemBox(otherid, "Received 1x", "KTA", 1581);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully created a Membership ID Card for someone");
	SendRPMeAboveHead(playerid, "Gives a Membership ID Card to someone", X11_PLUM1);
	return 1;
}

CMD:takektp(playerid, params[])
{
	if(!IsPlayerConnected(playerid)) return false;
	if(GetPlayerFaction(playerid) != FACTION_POLICE && GetPlayerFaction(playerid) != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not police or government!");
	new 
		otherid
	;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/takektp [playerid/Name]");
	if(otherid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player");
	if(!AccountData[otherid][Ktp]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have an ID card!");
	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot take your own ID card!");

	AccountData[otherid][Ktp] = 0;
	SendRPMeAboveHead(playerid, "Forcibly takes the ID card of the person in front", X11_PLUM);
	ShowTDN(otherid, NOTIFICATION_WARNING, "Your ID card has been taken!");
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully confiscated the ID card!");
	return 1;
}

CMD:trace(playerid, params[])
{
	if(!AccountData[playerid][pSpawned])
		return 0;
	
	if(AccountData[playerid][pFaction] != FACTION_POLICE)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Police!");
	
	if(AccountData[playerid][pTraceTime] > gettime())
		return ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("You have already tracked, wait %d seconds to track again", AccountData[playerid][pTraceTime] - gettime()));
	
	new type, strings[128];
	if(sscanf(params, "ds[128]", type, strings)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/trace [1. NO HP | 2. Vehicle Plate] [Nomor HP/Vehicle Plate]");
	if(type < 1 || type > 2) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/trace [1. NO HP | 2. Vehicle Plate] [Nomor HP/Vehicle Plate]");
	switch(type)
	{
		case 1: // HP
		{
			static Float:x, Float:y, Float:z, bool: find;
			foreach(new i : Player)
			{
				if(IsPlayerConnected(i) && PlayerHasItem(i, "Smartphone"))
				{
					if(!strcmp(AccountData[i][pPhone], strings, false))
					{
						GetPlayerPos(i, x, y, z);

						SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Name: "YELLOW"%s", ReturnName(i));
						SendClientMessageEx(playerid, -1, ""WHITE"- Phone Number: "YELLOW"%s", strings);
						SendClientMessageEx(playerid, -1, ""WHITE"- Gender: "YELLOW"%s", (AccountData[i][pGender]) ? ("Male") : ("Female"));
						SendClientMessageEx(playerid, -1, ""WHITE"- Date of Birth: "YELLOW"%s", AccountData[i][pAge]);
						SendClientMessageEx(playerid, -1, ""WHITE"- Current Phone Location: "YELLOW"%s", GetLocation(x, y, z));

						ShowTDN(playerid, NOTIFICATION_INFO, "Location marked on the map!");
						
						SetPlayerRaceCheckpoint(playerid, 1, x, y, z, x, y, z, 5.0);
						pMapCP[playerid] = true;
						AccountData[playerid][pTraceTime] = gettime() + 180;
						find = true;
					}
				}
			}
			if(!find) return ShowTDN(playerid, NOTIFICATION_ERROR, "Phone number is inactive/incorrect!");
		}
		case 2: // Vehicle Plate
		{
			static Float:x, Float:y, Float:z, bool: find;
			foreach(new iterid : PvtVehicles)
			{
				if(IsValidVehicle(PlayerVehicle[iterid][pVehPhysic]))
				{
					if(!strcmp(strings, PlayerVehicle[iterid][pVehPlate]))
					{
						GetVehiclePos(PlayerVehicle[iterid][pVehPhysic], x, y, z);
						SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Vehicle Type: "YELLOW"%s", GetVehicleModelName(PlayerVehicle[iterid][pVehModelID]));
						foreach(new pid : Player) if(PlayerVehicle[iterid][pVehOwnerID] == AccountData[pid][pID]){
							SendClientMessageEx(playerid, -1, ""WHITE"- Owner: "YELLOW"%s", ReturnName(pid));
						}
						SendClientMessageEx(playerid, -1, ""WHITE"- Vehicle Plate: "YELLOW"%s"WHITE" - ("RED_E"Permanent"WHITE")", PlayerVehicle[iterid][pVehPlate]);
						SendClientMessageEx(playerid, -1, ""WHITE"- Current Vehicle Location: "YELLOW"%s", GetLocation(x, y, z));
						ShowTDN(playerid, NOTIFICATION_INFO, "Follow the mark on the map!");
						SetPlayerRaceCheckpoint(playerid, 1, x, y, z, x, y, z, 5.0);
						pMapCP[playerid] = true;
						AccountData[playerid][pTraceTime] = gettime() + 180;
						find = true;
					}
				}
			}
			if(!find) return ShowTDN(playerid, NOTIFICATION_ERROR, "That plate is not in the city data!");
		}
	}
	return 1;
}

// CMD:trace(playerid, params[])
// {
// 	if(!IsPlayerConnected(playerid)) return 1;

// 	if(AccountData[playerid][pTraceTime] > gettime())
// 		return ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Anda sudah melakukan pelacakan, tunggu %d detik None melacak Back", AccountData[playerid][pTraceTime] - gettime()));

// 	if(GetPlayerFaction(playerid) != FACTION_POLICE)
// 		return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan bagian dari Police!");
	
// 	Dialog_Show(playerid, DialogTrace, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Tracking", ""WHITE"Lacak Nomor Telepon\n"GRAY"Lacak Plate Vehicle\n"WHITE"Lacak Akun Twitter", "Select", "Cancel");
// 	return 1;
// }

Dialog:DialogTrace(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	switch(listitem)
	{
		case 0:// nomor hp
		{
			Dialog_Show(playerid, TrackNoPhone, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Track Phone", "Please enter a valid phone number\nExample: 55261, 02521\n"YELLOW"(Please enter in the field below):", "Track", "Cancel");
		}
		case 1:// Plate Nomor
		{
			Dialog_Show(playerid, TrackPlateNomor, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Track Plate", "Please enter a valid vehicle plate number\nExample: VR 5233 BOS, VR 2122 DAN\n"YELLOW"(Please enter in the field below):", "Track", "Cancel");
		}
		case 2:// Akun Twitter
		{
			Dialog_Show(playerid, TrackAkunTwitter, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Track Social Media", "Please enter the username of the Twitter account you want to track\n"YELLOW"(Enter a valid username below):", "Track", "Cancel");
		}
	}
	return 1;
}
Dialog:TrackAkunTwitter(playerid, response, listitem, inputtext[])
{
	if(!response) return false;
	if(isnull(inputtext))
		return Dialog_Show(playerid, TrackAkunTwitter, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Track Social Media", "ERROR: Cannot be empty!\nPlease enter the username of the Twitter account you want to track\n"YELLOW"(Enter a valid username below):", "Track", "Cancel");

	static 
		Float:fX,
		Float:fY,
		Float:fZ;
	
	new bool: find;
	foreach(new pid : Player) {
		if(IsPlayerConnected(pid)) {
			if(PlayerHasItem(pid, "Smartphone")){
				if(!strcmp(inputtext, AccountData[pid][TwitterName])){
					GetPlayerPos(pid, fX, fY, fZ);

					SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Twitter Account: "YELLOW"%s", AccountData[pid][TwitterName]);
					SendClientMessageEx(playerid, -1, ""WHITE"- Phone Number: "YELLOW"%s", AccountData[pid][pPhone]);
					SendClientMessageEx(playerid, -1, ""WHITE"- Gender: "YELLOW"%s", (AccountData[pid][pGender]) ? ("Male") : ("Female"));
					SendClientMessageEx(playerid, -1, ""WHITE"- Date of Birth: "YELLOW"%s", AccountData[pid][pAge]);
					SendClientMessageEx(playerid, -1, ""WHITE"- Current Phone Location: "YELLOW"%s", GetLocation(fX, fY, fZ));

					ShowTDN(playerid, NOTIFICATION_INFO, "Location marked on map!");
					SetPlayerRaceCheckpoint(playerid, 1, fX, fY, fZ, fX, fY, fZ, 5.0);
					pMapCP[playerid] = true;
					AccountData[playerid][pTraceTime] = gettime() + 180;
					find = true;
				}
			}
		}
	}
	if(!find) return ShowTDN(playerid, NOTIFICATION_ERROR, "Twitter account not found!");
	return 1;
}

Dialog:TrackNoPhone(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(isnull(inputtext))
		return Dialog_Show(playerid, TrackNoPhone, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Track Phone", "Please enter a valid phone number\nExample: 55261, 02521\n"YELLOW"(Please enter in the field below):", "Track", "Cancel");
	
	static 
		Float:fX,
		Float:fY,
		Float:fZ;
	
	new bool: find;
	foreach(new pid : Player) {
		if(IsPlayerConnected(pid)) {
			if(PlayerHasItem(pid, "Smartphone")){
				if(!strcmp(AccountData[pid][pPhone], inputtext, false)){
					GetPlayerPos(pid, fX, fY, fZ);

					SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Name: "YELLOW"%s", ReturnName(pid));
					SendClientMessageEx(playerid, -1, ""WHITE"- Phone Number: "YELLOW"%s", inputtext);
					SendClientMessageEx(playerid, -1, ""WHITE"- Gender: "YELLOW"%s", (AccountData[pid][pGender]) ? ("Male") : ("Female"));
					SendClientMessageEx(playerid, -1, ""WHITE"- Date of Birth: "YELLOW"%s", AccountData[pid][pAge]);
					SendClientMessageEx(playerid, -1, ""WHITE"- Current Phone Location: "YELLOW"%s", GetLocation(fX, fY, fZ));

					ShowTDN(playerid, NOTIFICATION_INFO, "Location marked on map!");
					SetPlayerRaceCheckpoint(playerid, 1, fX, fY, fZ, fX, fY, fZ, 5.0);
					pMapCP[playerid] = true;
					AccountData[playerid][pTraceTime] = gettime() + 180;
					find = true;
				}
			}
		}
	}
	if(!find) return ShowTDN(playerid, NOTIFICATION_ERROR, "Phone number is inactive/incorrect!");
	return 1;
}

Dialog:TrackPlateNomor(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(isnull(inputtext) || IsNumeric(inputtext))
		return Dialog_Show(playerid, TrackPlateNomor, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Track Plate", "Please enter a valid vehicle plate number\nExample: VR 5233 BOS, VR 2122 DAN\n"YELLOW"(Please enter in the field below):", "Track", "Cancel");
	
	static 
		Float:fX,
		Float:fY,
		Float:fZ;
	
	new bool: find;
	foreach(new iterid : PvtVehicles)
	{
		if(IsValidVehicle(PlayerVehicle[iterid][pVehPhysic]))
		{
			if(!strcmp(inputtext, PlayerVehicle[iterid][pVehPlate]))
			{
				GetVehiclePos(PlayerVehicle[iterid][pVehPhysic], fX, fY, fZ);

				SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Vehicle Type: "YELLOW"%s", GetVehicleModelName(PlayerVehicle[iterid][pVehModelID]));
				foreach(new pid : Player) if(PlayerVehicle[iterid][pVehOwnerID] == AccountData[pid][pID]){
					SendClientMessageEx(playerid, -1, ""WHITE"- Owner: "YELLOW"%s", ReturnName(pid));
				}
				SendClientMessageEx(playerid, -1, ""WHITE"- Vehicle Plate: "YELLOW"%s"WHITE" - ("RED_E"Permanent"WHITE")", PlayerVehicle[iterid][pVehPlate]);
				SendClientMessageEx(playerid, -1, ""WHITE"- Current Vehicle Location: "YELLOW"%s", GetLocation(fX, fY, fZ));
				ShowTDN(playerid, NOTIFICATION_INFO, "Follow the mark on the map!");
				SetPlayerRaceCheckpoint(playerid, 1, fX, fY, fZ, fX, fY, fZ, 5.0);
				pMapCP[playerid] = true;
				AccountData[playerid][pTraceTime] = gettime() + 180;
				find = true;
			}
		}
	}
	if(!find) return ShowTDN(playerid, NOTIFICATION_ERROR, "That plate is not in the city data!");
	return 1;
}
CMD:makesks(playerid, params[])
{
	if(AccountData[playerid][pFaction] != FACTION_EMS)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP EMS Partner!");
	
	new otherid, reason[128];
	if(sscanf(params, "us[128]", otherid, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makesks [playerid/Name] [Keterangan]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
	
	format(AccountData[otherid][pSKSNameDoc], 32, GetRPName(playerid));
	format(AccountData[otherid][pSKSReason], 128, reason);
	format(AccountData[otherid][pSKSRankDoc], 128, GetFactionRank(playerid));
	AccountData[otherid][pSKS] = 1;
	AccountData[otherid][pSKSTime] = gettime() + (3600 * 24 * 7); // 1 Minggu

	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully created a Credit Hours for %s", GetRPName(otherid)));
	ShowTDN(otherid, NOTIFICATION_INFO, sprintf("%s created a Credit Hours for you", GetRPName(playerid)));
	return 1;
}

CMD:makebpjs(playerid, params[])
{
	if(AccountData[playerid][pFaction] != FACTION_EMS)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP EMS Partner!");

	new otherid, level[128];
	if(sscanf(params, "us[128]", otherid, level)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makesks [name/playerid] [faskes]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");

	format(AccountData[otherid][pBPJSLevel], 128, level);
	AccountData[otherid][pBPJS] = 1;
	AccountData[otherid][pBPJSTime] = gettime() + (14 * 86400); // 2 Minggu

	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully created a BPJS Card for %s", GetRPName(otherid)));
	ShowTDN(otherid, NOTIFICATION_INFO, sprintf("%s created a BPJS Card for you", GetRPName(otherid)));
	return 1;
}

CMD:makeskck(playerid, params[])
{
	if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP Police!");

	new otherid, reason[128];
	if(sscanf(params, "us[128]", otherid, reason)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makeskck [playerid/Name] [Keterangan]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");

	format(AccountData[otherid][pSKCKNamePol], 32, GetRPName(playerid));
	format(AccountData[otherid][pSKCKReason], 128, reason);
	format(AccountData[otherid][pSKCKRankPol], 128, GetFactionRank(playerid));
	AccountData[otherid][pSKCK] = 1;
	AccountData[otherid][pSKCKTime] = gettime() + (3600 * 24 * 5); // 5 Day

	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully created a Police Clearance Certificate for %s", GetRPName(otherid)));
	ShowTDN(otherid, NOTIFICATION_INFO, sprintf("%s created a Police Clearance Certificate for you", GetRPName(otherid)));
	return 1;
}

/*CMD:takeradio(playerid, params[])
{
	if(!IsPlayerConnected(playerid) || !AccountData[playerid][IsLoggedIn]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda harus terkoneksi kedalam server!");
	if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP City Police!");
	if(IsPlayerInjured(playerid) == 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

	new otherid;
	if(sscanf(params, "u", otherid))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/takeradio [playerid/Name]");
	
	if(AccountData[otherid][pRadio] != 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No memiliki Radio!");
	if(otherid == INVALID_PLAYER_ID || !IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 5.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No dekat dengan anda!");

	AccountData[otherid][pRadio] = 0;
	ShowTDN(playerid, NOTIFICATION_INFO, sprintf("Berhasil mengambil radio milik %s", ReturnName(otherid)));
	ShowTDN(otherid, NOTIFICATION_WARNING, sprintf("Officer %s SEIZE radio anda", ReturnName(playerid)));
	
	new query[255];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Radio`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
	mysql_tquery(g_SQL, query);
	return 1;
}*/

CMD:togsiren(playerid, params[]) 
{
	new 
		vehicle_index,
		vehicleid = GetPlayerVehicleID(playerid),
		action,
		nextParams[128];
	
	if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_MECHANIC)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Only Police, Workshop, and EMS Partners can use the Siren!");
	
	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Must be in the driver's seat to use the siren!");
	
	if((vehicle_index = Vehicle_ReturnID(vehicleid)) != RETURN_INVALID_VEHICLE_ID)
	{
		if(PlayerVehicle[vehicle_index][pVehFaction] != FACTION_POLICE && PlayerVehicle[vehicle_index][pVehFaction] != FACTION_EMS && PlayerVehicle[vehicle_index][pVehFaction] != FACTION_MECHANIC)
			return ShowTDN(playerid, NOTIFICATION_ERROR, "This is not a vehicle that can use a siren!");
		
		if(PlayerVehicle[vehicle_index][pVehOwnerID] != AccountData[playerid][pID]) 
			return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
	}

	if(sscanf(params, "k<VehicleSiren>S()[128]", action, nextParams))
	{
		ShowTDN(playerid, NOTIFICATION_SYNTAX, "/togsiren [entity]~n~roof, dashboard, mid, off");
		return 1;
	}
	switch(action)
	{
		case 1: //roof
		{
			if(!PlayerVehicle[vehicle_index][vehSirenOn])
			{
				static
					Float:fSize[3],
					Float:fSeat[3];

				GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_SIZE, fSize[0], fSize[1], fSize[2]);
				GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_FRONTSEAT, fSeat[0], fSeat[1], fSeat[2]);

				PlayerVehicle[vehicle_index][vehSirenObject] = CreateDynamicObject(18646, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
				AttachDynamicObjectToVehicle(PlayerVehicle[vehicle_index][vehSirenObject], vehicleid, -fSeat[0], fSeat[1], fSize[2] / 2.0, 0.0, 0.0, 0.0);
				PlayerVehicle[vehicle_index][vehSirenOn] = true;
				SendClientMessageEx(playerid, X11_GREEN, "[SIREN]"WHITE" Portable Siren "GREEN"Enabled");
			}
			else ShowTDN(playerid, NOTIFICATION_ERROR, "Turn off the siren first!");
		}
		case 2: //dashboard
		{
			if(!PlayerVehicle[vehicle_index][vehSirenOn])
			{
				static
					Float:fSize[3],
					Float:fSeat[3];

				GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_SIZE, fSize[0], fSize[1], fSize[2]);
				GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_FRONTSEAT, fSeat[0], fSeat[1], fSeat[2]);

				PlayerVehicle[vehicle_index][vehSirenObject] = CreateDynamicObject(18646, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
				AttachDynamicObjectToVehicle(PlayerVehicle[vehicle_index][vehSirenObject], vehicleid, -fSeat[0] / 10.0, fSeat[1] + 0.7, fSize[2] / 4.0, 0.0, 0.0, 0.0);
				PlayerVehicle[vehicle_index][vehSirenOn] = true;
				SendClientMessageEx(playerid, X11_GREEN, "[SIREN]"WHITE" Portable Siren "GREEN"Enabled");
			}
			else ShowTDN(playerid, NOTIFICATION_ERROR, "Turn off the siren first!");
		}
		case 3: //mid
		{
			if(!PlayerVehicle[vehicle_index][vehSirenOn])
			{
				static
					Float:fSize[3],
					Float:fSeat[3];

				GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_SIZE, fSize[0], fSize[1], fSize[2]);
				GetVehicleModelInfo(GetVehicleModel(vehicleid), VEHICLE_MODEL_INFO_FRONTSEAT, fSeat[0], fSeat[1], fSeat[2]);

				PlayerVehicle[vehicle_index][vehSirenObject] = CreateDynamicObject(18646, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
				AttachDynamicObjectToVehicle(PlayerVehicle[vehicle_index][vehSirenObject], vehicleid, -fSeat[0] / 10.0, fSeat[1] / 7.0, fSize[2] / 2.0, 0.0, 0.0, 0.0);
				PlayerVehicle[vehicle_index][vehSirenOn] = true;
				SendClientMessageEx(playerid, X11_GREEN, "[Siren]"WHITE" Portable Siren "GREEN"Enabled");
			}
			else ShowTDN(playerid, NOTIFICATION_ERROR, "Turn off the siren first!");
		}
		case 4:
		{
			if(IsValidDynamicObject(PlayerVehicle[vehicle_index][vehSirenObject]))
				DestroyDynamicObject(PlayerVehicle[vehicle_index][vehSirenObject]);
			
			PlayerVehicle[vehicle_index][vehSirenObject] = INVALID_STREAMER_ID;
			PlayerVehicle[vehicle_index][vehSirenOn] = 0;
			SendClientMessageEx(playerid, X11_GREEN, "[SIREN]:"WHITE" Portable Siren "RED"Disabled");
		}
	}
	return 1;
}

CMD:111(playerid, params[])
{
	new minsty[512];
	if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP City EMS!");
	new string[128];
	if(sscanf(params, "s[128]", string)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/111 [message]");
	
	format(minsty, sizeof(minsty), "{AED9DA}EMS | %s %s"WHITE": %s", GetFactionRank(playerid), ReturnName(playerid), params);
	SendFactionMessage(FACTION_EMS, -1, minsty);
	return 1;
}

CMD:110(playerid, params[])
{
	new minsty[512];
	if(!AccountData[playerid][IsLoggedIn]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be connected to the server!");
	if(AccountData[playerid][pFaction] != FACTION_POLICE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the KCRP City Police!");
	if(!AccountData[playerid][pDutyPD]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not on police duty!");
	new string[128];
	if(sscanf(params, "s[128]", string)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/110 [message]");
	
	format(minsty, sizeof(minsty), "{201ee5}%s %s"WHITE": %s", GetFactionRank(playerid), ReturnName(playerid), params);
	SendFactionMessage(FACTION_POLICE, -1, minsty);
	DCLog_WarChat(playerid, "Police Dispatch (/110)", params);
	return 1;
}

CMD:fa(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be connected to the server!");

	if(AccountData[playerid][pFaction] == FACTION_NONE)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in a Faction!");
	
	if(isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/fa [message]");

	if(AccountData[playerid][pFaction] == FACTION_POLICE)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), "{201ee5}Regional Police | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(-1, lstr);
	}
	if(AccountData[playerid][pFaction] == FACTION_GOVERNMENT)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), "{1cecca}Government | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(-1, lstr);
	}
	if(AccountData[playerid][pFaction] == FACTION_EMS)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), "{ff0000}EMS | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(-1, lstr);
	}
	if(AccountData[playerid][pFaction] == FACTION_TRANSPORT)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), ""YELLOW"Transportation | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(-1, lstr);
	}
	if(AccountData[playerid][pFaction] == FACTION_MECHANIC)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), "{f20f7e}Workshop | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(-1, lstr);
	}
	if(AccountData[playerid][pFaction] == FACTION_MERCHANT)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), "{f38b03}RESTO | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(-1, lstr);
	}
	if(AccountData[playerid][pFaction] == FACTION_RIDE_HAILING)
	{
		static lstr[1024];
		format(lstr, sizeof(lstr), "TENTARA | %s: "WHITE"%s", ReturnName(playerid), params);
		SendClientMessageToAllEx(X11_DARKGREEN, lstr);
	}
	DCLog_WarChat(playerid, "Faction Announcement (/fa)", params);
	return 1;
}

CMD:war(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in!");
	if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in a gang!");
	if(isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/war [message]");
	if(strlen(params) > 200) return ShowTDN(playerid, NOTIFICATION_ERROR, "Max characters: 200!");

	new famid = AccountData[playerid][pFamily];
	new warmsg[400];
	format(warmsg, sizeof(warmsg), "{%s}[War] %s | %s: "WHITE"%s",
		FamData[famid][famColor],
		FamData[famid][famName],
		AccountData[playerid][pName],
		params);

	foreach(new i : Player)
	{
		if(AccountData[i][pFamily] == famid && AccountData[i][pSpawned])
			SendClientMessageEx(i, -1, warmsg);
	}
	DCLog_WarChat(playerid, "War Chat (/war)", params, FamData[famid][famName]);
	return 1;
}
