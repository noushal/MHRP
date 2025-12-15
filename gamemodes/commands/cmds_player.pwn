#include <YSI\y_hooks>
CMD:dice(playerid, params[])
{
	if(AccountData[playerid][pInDoor] != 16 && AccountData[playerid][pInDoor] != 17 && AccountData[playerid][pInDoor] != 18 && AccountData[playerid][pInDoor] != 19) return Error(playerid, "You can only use dice in any Casino!");
	
	new value;
	if(sscanf(params, "d", value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/dice [type dice] (1. One Die | 2. Two Dice)");
	if(value < 1 || value > 2) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/dice [type dice] (1. One Die | 2. Two Dice) [Follow Format]");

	switch(value)
	{
		case 1: SendNearbyMessage(playerid, 15.0, COLOR_PURPLE, "** %s throws a die into the air, and the die shows the value "RED"%d", ReturnName(playerid), Random(1, 6));
		case 2: SendNearbyMessage(playerid, 15.0, COLOR_PURPLE, "** %s throws two dice into the air, and the dice show the value "RED"%d", ReturnName(playerid), Random(1, 12));
	}
	return 1;
}

CMD:livestream(playerid, params[])
{
	SendClientMessage(playerid, -1, ""BLUEJEGE"-------- [Player Livestream Channel] --------");

	foreach(new i : Player) if (LivemodeOn[i] && LivemodeTittle[i][0] != EOS) {
		SendClientMessageEx(playerid, -1, ""BLUEJEGE"%s[%d]: "WHITE"%s", AccountData[i][pUCP], i, LivemodeTittle[i]);
	}

	SendClientMessage(playerid, -1, ""BLUEJEGE"---------------------------------------------------------");
	return 1;
}

CMD:livemode(playerid, params[])
{
	new frmtxt[255];
	if(sscanf(params, "s[255]", frmtxt)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/livemode [title]");
	if(LivemodeOn[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already in Livemode, turn it off first with ~y~'/livemodeoff'");

	LivemodeOn[playerid] = true;
	format(LivemodeTittle[playerid], sizeof(frmtxt), "%s", frmtxt);
	SendClientMessage(playerid, -1, ""BLUEJEGE"LIVESTREAM: "WHITE"Enable");
	return 1;
}

CMD:livemodeoff(playerid, params[])
{
	if(!LivemodeOn[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in Livestreaming Mode!");

	LivemodeOn[playerid] = false;
	LivemodeTittle[playerid][0] = EOS;
	SendClientMessage(playerid, -1, ""BLUEJEGE"LIVESTREAM: "WHITE"Disabled");
	return 1;
}
CMD:ctroll(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/ctroll]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:flycar(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/flycar]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:rv(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/rv]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:wh(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/wh]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:wallhack(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/wallhack]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:tornmenu(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/tornmenu]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:tr(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/tr]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}
CMD:untroll(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/untroll]"YELLOW"[Don't Troll Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:tinvis(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/tinvis]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:cometa(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/cometa]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:onetroll(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/onetroll]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:nop(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/nop]"YELLOW"[Don't Cheat Block]");
	KickEx(playerid, 200);
    return 1;
}

CMD:fspawn(playerid, params[])
{
	SendStaffMessage(X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Fake Spawn", ReturnName(playerid), playerid);
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Fake Spawn", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}

CMD:mapstealer(playerid, params[])
{
	SendStaffMessage(X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Mapstealer.luac", ReturnName(playerid), playerid);
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Mapstealer.luac", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}

CMD:rem(playerid, params[])
{
	SendStaffMessage(X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Rem. CS", ReturnName(playerid), playerid);
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Rem. CS", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}

CMD:fakeafk(playerid, params[])
{
	SendStaffMessage(X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Fake AFK!", ReturnName(playerid), playerid);
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Fake AFK!", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}

CMD:invis(playerid, params[])
{
	SendStaffMessage(X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Invisible Hacks", ReturnName(playerid), playerid);
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Invisible Hacks", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}

CMD:kcmds(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/kcmds]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:menu(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/menu]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:chapskie(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/chapskie]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:mcar(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/mcar]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:fcar(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/fcar]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:cshot(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/cshot]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:pgun(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/pgun]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:xgun(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/xgun]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:cs(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/cs]"YELLOW"[Don't Cheat, Idiot]");
	KickEx(playerid, 200);
    return 1;
}

CMD:afk(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/afk]"YELLOW"[Don't Fake AFK, Idiot]");
	KickEx(playerid, 200);
    return 1;
}
CMD:dgun(playerid, params[])
{
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Weapon Hacks", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}
CMD:bruh(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/bruh]"YELLOW"[You asshole]");
	KickEx(playerid, 200);
    return 1;
}
CMD:getw(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/getw]"YELLOW"[You asshole]");
	KickEx(playerid, 200);
    return 1;
}

CMD:mynrg(playerid,params[])
{
	SendClientMessageToAll(COLOR_RED, "[AntiCheat]"GREY" possible use of illegal programs [/mynrg]"YELLOW"[You asshole]");
	KickEx(playerid, 200);
    return 1;
}
CMD:attachedit(playerid, params[])
{
	CallRemoteFunction("AttachEditFS", "d", playerid);
	return 1;
}

CMD:fcrash(playerid, params[])
{
	SendClientMessageEx(playerid, X11_RED, "[AntiCheat]"YELLOW" %s(%d)"LIGHTGREY" has been kicked from the server for suspected use of Crasher.luac", ReturnName(playerid), playerid);
	KickEx(playerid);
	return 1;
}

CMD:netstats(playerid, params[])
{
	new hours, minutes, seconds;
	GetElapsedTime(AccountData[playerid][OnlineTimer], hours, minutes, seconds);
	SendClientMessageEx(playerid, -1, "[i] Ping: %d ms | Packet Loss: %.2f | Playtime: %02d:%02d:%02d", GetPlayerPing(playerid), GetPlayerPacketLoss(playerid), hours, minutes, seconds);
	return 1;
}
 
alias:dokterlokal("medis")
CMD:dokterlokal(playerid, params[])
{
    if (!AccountData[playerid][pInjured])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Can only be used when unconscious!");
    
    if (AccountData[playerid][ActivityTime] != 0)
        return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is finished!");
    
    new waktuSekarang = gettime();
    new waktuTersisa = 1380 - (waktuSekarang - AccountData[playerid][LastDokterLokal]);
	if (waktuTersisa > 0)
	{
		new string[64];
		format(string, sizeof(string), "You must wait %d minutes before using again!", waktuTersisa / 60);
		return ShowTDN(playerid, NOTIFICATION_ERROR, string);
	}

    new count = 0;
    foreach (new i : Player)
    {
        if (AccountData[i][IsLoggedIn] && AccountData[i][pFaction] == FACTION_EMS && AccountData[i][pDutyEms])
        {
            count++;
        }
    }
    
    if (count >= 1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot be used when there is an EMS on Duty!");

    AccountData[playerid][ActivityTime] = 1;
    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "LOCAL DOCTOR");
    ShowProgressBar(playerid);

    AccountData[playerid][LastDokterLokal] = waktuSekarang;

    AccountData[playerid][DokterLokalTimer] = SetTimerEx("UsingDokterLokal", 1000, true, "d", playerid);

    return 1;
}


CMD:fps(playerid, params[])
{
	if(!AccountData[playerid][ToggleFPS])
	{
		AccountData[playerid][ToggleFPS] = true;
		PlayerTextDrawShow(playerid, FPStextdraws[playerid][0]);
		ShowTDN(playerid, NOTIFICATION_INFO, "You have enabled FPS Info");
	}
	else
	{
		AccountData[playerid][ToggleFPS] = false;
		PlayerTextDrawHide(playerid, FPStextdraws[playerid][0]);
		ShowTDN(playerid, NOTIFICATION_INFO, "You have disabled FPS Info");
	}
	return 1;
}

CMD:exittrunk(playerid, params[])
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	if(GetPVarInt(playerid, "PlayerInTrunk") != 1)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in a trunk!");
	
	new Float:x, Float:y, Float:z;
	GetVehicleBoot(AccountData[playerid][pTempVehID], x, y, z);
	PlayerSpectateVehicle(playerid, INVALID_VEHICLE_ID);

	SendRPMeAboveHead(playerid, "Gets out of the trunk", X11_PLUM1);
	SetSpawnInfo(playerid, 0, AccountData[playerid][pSkin], x, y, z, 0.0, 0, 0, 0, 0, 0, 0);
	TogglePlayerSpectating(playerid, false);

	SetPlayerHealth(playerid, AccountData[playerid][pHealth]);
	SetPlayerArmour(playerid, AccountData[playerid][pArmour]);
	SetPVarInt(playerid, "PlayerInTrunk", 0);
	TrunkVehEntered[AccountData[playerid][pTempVehID]] = INVALID_PLAYER_ID;
	AccountData[playerid][pTempVehID] = INVALID_VEHICLE_ID;
	return 1;
}

CMD:settings(playerid, params[])
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	if(Dialog_Opened(playerid))
		return 0;

	static list[522];
	format(list, sizeof(list), "Settings\tStatus\
	\n"WHITE"Character ID:\t"RED"%d\
	\n"GRAY"Username Control Panel (UCP):\t"GRAY"%s\
	\n"WHITE"Character Name:\t"WHITE"%s\n\
	\n"GRAY"Dynamic Object Render\t%s\
	\n"WHITE"Auto Engine\t%s\
	\n"GRAY"Private Message\t%s\
	\n"WHITE"Global Message\t%s\
	\n"GRAY"Notification Style\t%s", AccountData[playerid][pID], AccountData[playerid][pUCP], AccountData[playerid][pName], GetPlayerRenderName(playerid),
	AccountData[playerid][pTogAutoEngine] ? ""GREEN"Active" : ""RED"Inactive", AccountData[playerid][pTogPM] ? ""GREEN"Active" : ""RED"Inactive", AccountData[playerid][pTogGlobal] ? ""GREEN"Active" : ""RED"Inactive",
	AccountData[playerid][pStyleNotif] == 1 ? ""YELLOW"Textdraw" : ""YELLOW"Chat Logs");
	Dialog_Show(playerid, DialogToggle, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Settings", list, "Select", "Cancel");
	return 1;
}

CMD:cl(playerid, params[])
{
	new
		option[24],
		angka1,
		angka2,
		result;
	
	if(sscanf(params, "ds[24]d", angka1, option, angka2))
	{
		ShowTDN(playerid, NOTIFICATION_INFO, "/cl [number1] [operator] [number2] (Ex: /cl 25 * 55)");
		return 1;
	}

	// Untuk mengecek apakah operator valid
	if(!strcmp(option, "*", true)) // perkalian
	{
		result = angka1 * angka2;
	}
	else if(!strcmp(option, "/", true)) // pembagian
	{
		result = angka1 / angka2;
	}
	else if(!strcmp(option, "-", true)) // pengurangan
	{
		result = angka1 - angka2;
	}
	else if(!strcmp(option, "+", true)) // Penambahan
	{
		result = angka1 + angka2;
	}
	else 
	{
		Error(playerid, "Invalid operator!");
	}

	ShowTDN(playerid, NOTIFICATION_INFO, sprintf("Calculator result: "YELLOW"%d", result));
	return 1;
}

CMD:mywarn(playerid, params[])
{
	new query[255];
	mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `warninglogs` WHERE `pID`=%d", AccountData[playerid][pID]);
	mysql_query(g_SQL, query);
	new rowscount = cache_num_rows();
	if(rowscount)
	{
		new list[1218], type, typename[125], sender[64], date, reason[128];
		format(list, sizeof(list), "Type\tIssuer\tDate\tReason\n");
		for(new x; x < rowscount; ++x)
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
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warning History", list, "Close", "");
	}
	else 
	{
		new list[255];
		format(list, sizeof(list), "Type\tIssuer\tDate\tReason\n");
		format(list, sizeof(list), "%sThere are no warnings to display to you.", list);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Warning History", list, "Close", "");
	}
	return 1;
}
/*
CMD:delay(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	new shstr[255];
	format(shstr, sizeof(shstr), "Kegiatan\tWaktu (Menit)\
	\nMower Sidejob\t%d\
	\n"GRAY"Delivery Sidejob\t"GRAY"%d\
	\nSweeper Sidejob\t%d\
	\n"GRAY"Forklift Sidejob\t"GRAY"%d\
	\nTrashmaster Sidejob\t%d", 
	AccountData[playerid][pMowerTime]/60, 
	AccountData[playerid][pDeliveryTime]/60, 
	AccountData[playerid][pSweeperTime]/60,
	AccountData[playerid][pForkliftTime]/60,
	AccountData[playerid][pTrashmasterDelay]/60);
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Waktu Delay", shstr, "Close", "");
	return 1;
}*/

CMD:skydive(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 2.5, -2237.6846, -1743.9290, 480.8447)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Can only be used at the SkyDive point!");
	if(AccountData[playerid][pMoney] < 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to skydive!");

	SetPlayerPos(playerid, -2207.0583, -1802.6747, 748.9734);
	ShowItemBox(playerid, "Removed $50", "MONEY", 1212);
	TakePlayerMoneyEx(playerid, 50);
	SendClientMessage(playerid, -1, ""YELLOW"SKYDIVE:"WHITE" Don't forget to open your parachute!");
	
	SetPVarInt(playerid, "DurringSkyDive", 1);
	GivePlayerWeapon(playerid, 46, 1);
	return 1;
}

CMD:mask(playerid, params[])
{
	new frmtmask[100], Float:HP, Float:AM;
	GetPlayerHealth(playerid, HP);
	GetPlayerArmour(playerid, AM);

	if(AccountData[playerid][pAdminDuty]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are on Administrator Duty!");
	if(AccountData[playerid][pLevel] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be level 5 to use this!");
	if(!PlayerHasItem(playerid, "Masker")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Mask!");
	if(!AccountData[playerid][pMaskOn])
	{
		AccountData[playerid][pMaskOn] = 1;
		format(frmtmask, sizeof(frmtmask), "Mask #%d\nH: ["RED"%.2f"WHITE"] A: [%.2f]", AccountData[playerid][pMaskID], HP, AM);
		foreach(new i : Player) if (IsPlayerConnected(i))
		{
			if(IsValidDynamic3DTextLabel(NameTag[i][playerid]))
				DestroyDynamic3DTextLabel(NameTag[i][playerid]);
			
			NameTag[i][playerid] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
		}
		AccountData[playerid][pMaskLabel] = CreateDynamic3DTextLabel(frmtmask, -1, 0.0, 0.0, 0.25, 20.0, playerid, INVALID_VEHICLE_ID, 1, -1, -1, -1, 20.0, -1, 0);
		SendRPMeAboveHead(playerid, "Takes out a mask and wears it", X11_PLUM1);
	}
	else
	{
		AccountData[playerid][pMaskOn] = 0;
		if(IsValidDynamic3DTextLabel(AccountData[playerid][pMaskLabel])) DestroyDynamic3DTextLabel(AccountData[playerid][pMaskLabel]);
		SendRPMeAboveHead(playerid, "Takes off his mask", X11_PLUM1);
	}
	return 1;
}

CMD:evipname(playerid, params[])
{
	if(!AccountData[playerid][pVip]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");	

	ShowPlayerDialog(playerid, DIALOG_VIP_NAME, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Vip Name Custom",
	"Gunakan format dibawah ini untuk menambahkan warna\
	\n- (b) = Warna Biru\
	\n- (p) = Warna Pink\
	\n- (bl) = Warna Hitam\
	\n- (w) = Warna Putih\
	\n- (r) = Warna Merah\
	\n- (g) = Warna Hijau\
	\n- (y) = Warna Kuning\
	\n\nExample: (r)Red (y)Yellow (g)Green = The color will be Red Yellow Green\
	\n(Enter your custom vip name below):", "Submit", "Cancel");
	return 1;
}

CMD:mprice(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn]) 
		return 0;
	
	static frmtprice[3000];
	format(frmtprice, sizeof(frmtprice), ""YELLOW"========== [MHRP Marketplace] ==========\
	\n\n"WHITE"------ [Mining Products] ------\
	\n"WHITE"~> Copper Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Iron Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Gold Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Diamond Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Material Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n\n"WHITE"------ [Recycler Products] ------\
	\n"WHITE"~> Aluminum Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Rubber Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Glass Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Steel Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n\n"WHITE"------ [Others] -----\
	\n"WHITE"~> Packaged Chicken Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Processed Milk Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Clothing Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Packaged Wood Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs\
	\n"WHITE"~> Gas Price: "RED"%s"ARWIN1"/pcs"WHITE" =>"GREEN" %s"ARWIN1"/pcs",
	FormatMoney(OldTembagaPrice), FormatMoney(TembagaPrice),
	FormatMoney(OldBesiPrice), FormatMoney(BesiPrice),
	FormatMoney(OldEmasPrice), FormatMoney(EmasPrice),
	FormatMoney(OldBerlianPrice), FormatMoney(BerlianPrice),
	FormatMoney(OldMaterialPrice), FormatMoney(MaterialPrice),
	FormatMoney(OldAlumuniumPrice), FormatMoney(AlumuniumPrice),
	FormatMoney(OldKaretPrice), FormatMoney(KaretPrice),
	FormatMoney(OldKacaPrice), FormatMoney(KacaPrice),
	FormatMoney(OldBajaPrice), FormatMoney(BajaPrice),
	FormatMoney(OldAyamKemasPrice), FormatMoney(AyamKemasPrice),
	FormatMoney(OldSusuOlahPrice), FormatMoney(SusuOlahPrice),
	FormatMoney(OldPakaianPrice), FormatMoney(PakaianPrice),
	FormatMoney(OldKayuKemasPrice), FormatMoney(KayuKemasPrice),
	FormatMoney(OldGasPrice), FormatMoney(GasPrice));
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Selling Prices", frmtprice, "Close", "");
	return 1;
}

CMD:cmusik(playerid, params[])
{
	if(AccountData[playerid][pVip] == 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");
	new vehicleid = GetPlayerVehicleID(playerid);
	new vehicle_index = Vehicle_ReturnID(vehicleid);

	if(vehicle_index == -1)
		return 1;
	
	if(!IsPlayerInAnyVehicle(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Can only be used inside a vehicle!");
	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must move to the Driver's seat to use this!");
	Dialog_Show(playerid, VehicleAudioPlayer, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Vehicle Music", "Spotify - Brighten Your Life as Bright as the Morning Sun\n\n"GRAY"We recommend you upload the mp3 file to Discord first.\n"RED_E"Note: This feature does not directly support YouTube links!\nEnter 'off' to turn off the song!\n\n"YELLOW"(If the mp3 file has been uploaded to Discord, please copy the link and paste it below):",
	"Input", "Cancel");
	return 1;
}

Dialog:VehicleAudioPlayer(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		if(strlen(inputtext) < 1 || strlen(inputtext) > 128)
			return 	Dialog_Show(playerid, VehicleAudioPlayer, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Vehicle Music", "ERROR, link length cannot be less than 1, maximum 128 characters!\n\nSpotify - Brighten Your Life as Bright as the Morning Sun\n\n"GRAY"We recommend you upload the mp3 file to Discord first.\n"RED_E"Note: This feature does not directly support YouTube links!\nEnter 'off' to turn off the song!\n\n"YELLOW"(If the mp3 file has been uploaded to Discord, please copy the link and paste it below):", "Input", "Cancel");

		PlayVehicleAudioInCar(playerid, inputtext);
	}
	else ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection!");
	return 1;
}

Dialog:DialogToggle(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(response)
	{
		switch(listitem)
		{
			case 4: // Dynamic Render
			{
				ShowPlayerDialog(playerid, DIALOG_STREAMER_CONFIG, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Setting Render",
				"Priority\tRendered Object\tRadius Multiplayer\
				\nVery Low\t250\t0.2\
				\n"GRAY"Low\t500\t0.5\
				\nMedium\t750\t1.0\
				\n"GRAY"High\t1000\t2.0", "Set", "Cancel");
			}
			case 5:// Auto Engine
			{
				switch(AccountData[playerid][pTogAutoEngine])
				{
					case false:
					{
						AccountData[playerid][pTogAutoEngine] = AccountData[playerid][pTogAutoEngine] ? (false) : (true);
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_TogAutoEngine = '%d' WHERE pID = '%d'", AccountData[playerid][pTogAutoEngine], GetUCPSQLID(playerid)));
						ShowTDN(playerid, NOTIFICATION_INFO, "You have enabled Auto Engine!");
					}
					case true:
					{
						AccountData[playerid][pTogAutoEngine] = AccountData[playerid][pTogAutoEngine] ? (false) : (true);
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_TogAutoEngine = '%d' WHERE pID = '%d'", AccountData[playerid][pTogAutoEngine], GetUCPSQLID(playerid)));
						ShowTDN(playerid, NOTIFICATION_INFO, "You have disabled Auto Engine!");
					}
				}
			}
			case 6:// Toggle Private Message
			{
				switch(AccountData[playerid][pTogPM])
				{
					case false:// Nyalakan
					{
						AccountData[playerid][pTogPM] = AccountData[playerid][pTogPM] ? (false) : (true);
						ShowTDN(playerid, NOTIFICATION_INFO, "You have enabled Private Message");
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_TogPM = '%d' WHERE pID = '%d'", AccountData[playerid][pTogPM], GetUCPSQLID(playerid)));
					}
					case true://
					{
						AccountData[playerid][pTogPM] = AccountData[playerid][pTogPM] ? (false) : (true);
						ShowTDN(playerid, NOTIFICATION_INFO, "You have disabled Private Message");
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_TogPM = '%d' WHERE pID = '%d'", AccountData[playerid][pTogPM], GetUCPSQLID(playerid)));
					}
				}
			}
			case 7:// Toggle Global Message
			{
				switch(AccountData[playerid][pTogGlobal])
				{
					case false:// Nyalakan
					{
						AccountData[playerid][pTogGlobal] = AccountData[playerid][pTogGlobal] ? (false) : (true);
						ShowTDN(playerid, NOTIFICATION_INFO, "You have enabled Global Message");
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_TogPM = '%d' WHERE pID = '%d'", AccountData[playerid][pTogGlobal], GetUCPSQLID(playerid)));
					}
					case true://
					{
						AccountData[playerid][pTogGlobal] = AccountData[playerid][pTogGlobal] ? (false) : (true);
						ShowTDN(playerid, NOTIFICATION_INFO, "You have disabled Global Message");
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_TogPM = '%d' WHERE pID = '%d'", AccountData[playerid][pTogGlobal], GetUCPSQLID(playerid)));
					}
				}
			}
			case 8:// Toggle Notif Style
			{
				switch(AccountData[playerid][pStyleNotif])
				{
					case 1:// Nyalakan
					{
						AccountData[playerid][pStyleNotif] = 2;
						ShowTDN(playerid, NOTIFICATION_INFO, "Notification Style successfully changed to Chat Logs");
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_NotifStyle = '%d' WHERE pID = '%d'", AccountData[playerid][pStyleNotif], GetUCPSQLID(playerid)));
					}
					case 2://
					{
						AccountData[playerid][pStyleNotif] = 1;
						ShowTDN(playerid, NOTIFICATION_INFO, "Notification Style successfully changed to Textdraws");
						mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_NotifStyle = '%d' WHERE pID = '%d'", AccountData[playerid][pStyleNotif], GetUCPSQLID(playerid)));
					}
				}
			}
		}
	}
	return 1;
}

// --------------------- LAPOR KEPADA FACTION-----------------
/*CMD:911(playerid, params[])
{
	static 
		Float:x, Float:y, Float:z;
	
	GetPlayerPos(playerid, x, y, z);

	if(isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/911 [message]");

	if(AccountData[playerid][pHotlineTime] >= gettime()){
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Mohon menunggu %d detik untuk mengirim hotline ke factions kembali", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}
	foreach(new i : Player) {
		if(AccountData[i][pFaction] == 1 && AccountData[i][pDutyPD]) {
			SendClientMessageEx(i, -1, ""GRAY"[911] "WHITE"Laporan Dari %s (%d) // Lokasi: %s // No Telpon: %s", GetRPName(playerid), playerid, GetLocation(x, y, z), AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", params);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""GRAY"[911] "WHITE"Laporan Dari %s (%d) // Lokasi: %s // No Telpon: %s", GetRPName(playerid), playerid, GetLocation(x, y, z), AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", params);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Berhasil mengirim pesan kepada KEPOLISIAN!");
	return 1;
}
CMD:ems(playerid, params[])
{
	if(isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ems [message]");
	
	if(AccountData[playerid][pHotlineTime] >= gettime())
	{
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Mohon menunggu %d detik untuk mengirim hotline factions kembali!", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}

	foreach(new i : Player) {
		if(AccountData[i][pFaction] == 3 && AccountData[i][pDutyEms]) {
			SendClientMessageEx(i, -1, ""C_DOKTER"[EMS CALL CENTER]"WHITE" Laporan Dari %s (%d) // No Telpon: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", params);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""C_DOKTER"[EMS CALL CENTER]"WHITE" Laporan Dari %s (%d) // No Telpon: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", params);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Berhasil mengirim pesan kepada EMS!");
	return 1;
}*/

CMD:rst(playerid, params[])
{
	if(isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/rst [message]");
	
	if(AccountData[playerid][pHotlineTime] >= gettime())
	{
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Please wait %d seconds to send a hotline to factions again!", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}

	foreach(new i : Player) {
		if(AccountData[i][pFaction] == 6 && AccountData[i][pDutyPedagang]) {
			SendClientMessageEx(i, -1, ""C_PEDAGANG"[RESTO CALL CENTER]"WHITE" Message From %s (%d) // Phone No: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", params);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""C_PEDAGANG"[RESTO CALL CENTER]"WHITE" Pesan Dari %s (%d) // No Telpon: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", params);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully sent a message to RESTO!");
	return 1;
}
CMD:mek(playerid, params[])
{
	if(isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/mek [message]");
	
	if(AccountData[playerid][pHotlineTime] >= gettime())
	{
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Please wait %d seconds to send a hotline to factions again!", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}

	foreach(new i : Player) {
		if(AccountData[i][pFaction] == FACTION_MECHANIC && AccountData[i][pDutyBengkel]) {
			SendClientMessageEx(i, -1, ""C_BENGKEL"[MECHANIC CALL CENTER]"WHITE" Message From %s (%d) // Phone No: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", params);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""C_BENGKEL"[MECHANIC CALL CENTER]"WHITE" Message From %s (%d) // Phone No: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", params);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully sent a message to the WORKSHOP!");
	return 1;
}

/*CMD:pemda(playerid, params[])
{
	if(isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/pemda [message]");

	if(AccountData[playerid][pHotlineTime] >= gettime())
	{
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Mohon menunggu %d detik untuk mengirim hotline factions kembali!", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}

	foreach(new i : Player) {
		if(AccountData[i][pFaction] == FACTION_GOVERNMENT && AccountData[i][pDutyPemerintah]) {
			SendClientMessageEx(i, -1, ""SKYBLUE"[PEMERINTAH HOTLINE]"WHITE" Pesan Dari %s (%d) // No Telpon: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", params);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""SKYBLUE"[PEMERINTAH HOTLINE]"WHITE" Pesan Dari %s (%d) // No Telpon: %s", GetRPName(playerid), playerid, AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", params);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Berhasil mengirim pesan kepada Pemerintah!");
	return 1;
}*/

CMD:carry(playerid, params[])
{
	if(IsDragging[playerid] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are carrying someone else!");
	if(AccountData[playerid][pDraggedBy] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are being carried by someone else!");
	if(IsPlayerInAnyVehicle(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be outside a vehicle!");

	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/carry [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(IsPlayerInAnyVehicle(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is in a vehicle!");
	if(!IsPlayerNearPlayer(playerid, otherid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot do this to yourself!");

	foreach(new i : Player) if (IsPlayerConnected(i)) if (i != playerid)
	{
		if(IsDragging[i] == otherid) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is being carried by someone else!");
	}
	SendClientMessageEx(otherid, -1, "[i] %s is requesting to carry you. "YELLOW"'/accept carry'"WHITE" to accept", ReturnName(playerid));
	SendClientMessageEx(playerid, -1, "[i] You requested to carry %s. Please wait for a response", ReturnName(otherid));
	AccountData[otherid][pDragOffer] = playerid;
	return 1;
}

CMD:uncarry(playerid, params[])
{
	new carryID = AccountData[playerid][pDraggedBy];
	if(carryID == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not being carried by anyone/cannot uncarry when being dragged!");
	if(AccountData[playerid][pCuffed]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are handcuffed!");
	if(IsDragging[carryID] == playerid)
	{
		TogglePlayerControllable(playerid, true);
		IsDragging[carryID] = INVALID_PLAYER_ID;
		AccountData[playerid][pDraggedBy] = INVALID_PLAYER_ID;
		
		ShowTDN(playerid, NOTIFICATION_INFO, "You have forced yourself to be uncarried!");
		Warning(carryID, "%s has released themselves from being carried by you", ReturnName(playerid));

		if(GetPVarInt(carryID, "OnCarry")) {
			DeletePVar(carryID, "OnCarry");
		}
	}
	return 1;
}

alias:accept("acc")
CMD:accept(playerid, params[])
{
	static
		option[15],
		nextParams[125];
		
	if(isnull(params))
	{
		Syntax(playerid, "/accept [entinity] (taxi, carry, seat)");
		return 1;
	}
	
	if(sscanf(params, "s[15]S()[125]", option, nextParams))
	{
		Syntax(playerid, "/accept [entinity] (taxi, carry, seat)");
		return 1;
	}
	/*if(!strcmp(option, "buyveh", true))
	{
		if(AccountData[playerid][pCarSeller] == INVALID_PLAYER_ID)
			return ShowTDN(playerid, NOTIFICATION_ERROR, "No ada tawaran Vehicle untukmu!");
		
		new 
			seller = AccountData[playerid][pCarSeller],
			vehicleid = AccountData[playerid][pCarOffered],
			price = AccountData[playerid][pCarValue];
		
		if(!IsPlayerNearPlayer(playerid, seller, 3.0))
			return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda harus berada didekat Seller!");
		
		new count = 0;
		foreach(new carid : PvtVehicles)
		{
			if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
				count ++;
		}
		if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda sudah penuh!");
		if(AccountData[playerid][pMoney] < price) return ShowTDN(playerid, NOTIFICATION_ERROR, "Uang anda No cukup!");
		
		new vehicle_index;
		if((vehicle_index = Vehicle_ReturnID(vehicleid)) != RETURN_INVALID_VEHICLE_ID)
		{
			PlayerVehicle[vehicle_index][pVehOwnerID] = AccountData[playerid][pID];
			TakePlayerMoneyEx(playerid, price);
			GivePlayerMoneyEx(seller, price);
			SendClientMessageToAllEx(X11_CORNFLOWERBLUE, "[i] %s Milik %s terjual kepada %s seharga %s", AccountData[playerid][pTempText], GetRPName(seller), GetRPName(playerid), FormatMoney(price));

			new cQuery[598];
			mysql_format(g_SQL, cQuery, sizeof(cQuery), "UPDATE `player_vehicles` SET `PVeh_OwnerID`=%d WHERE `id`=%d", PlayerVehicle[vehicle_index][pVehOwnerID], PlayerVehicle[vehicle_index][pVehID]);
			mysql_tquery(g_SQL, cQuery);

			static shstr[255];
			format(shstr, sizeof(shstr), "Membeli %s milik %s seharga %s", GetVehicleName(PlayerVehicle[vehicle_index][pVehPhysic]), AccountData[AccountData[playerid][pCarSeller]][pName], FormatMoney(AccountData[playerid][pCarValue]));
			AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, AccountData[playerid][pCarValue]);

			AccountData[playerid][pCarSeller] = INVALID_PLAYER_ID;
			AccountData[playerid][pCarOffered] = -1;
			AccountData[playerid][pCarValue] = 0;
		}
	}*/
	if(!strcmp(option, "carry", true))
	{
		new targetid = AccountData[playerid][pDragOffer];
		if(targetid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no carry request for you.");

		IsDragging[targetid] = playerid;
		AccountData[playerid][pDragOffer] = INVALID_PLAYER_ID;
		AccountData[playerid][pDraggedBy] = targetid;
		SendRPMeAboveHead(targetid, "Holds the person near them and starts dragging", X11_PLUM1);
		SendRPMeAboveHead(playerid, "Is being carried", X11_LIGHTGREEN);
		SendClientMessageEx(targetid, -1, "You are now carrying %s", ReturnName(playerid));
		ShowTDN(playerid, NOTIFICATION_INFO, "Use '"YELLOW"/uncarry"WHITE"' to release yourself from being carried");
	}
	/*else if(!strcmp(option, "boxing", true))
	{
		new otherid;
		if(sscanf(nextParams, "d", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/accept boxing [boxing id]");
		if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No terkoneksi ke server!");
		if(AreaIsFull) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sedang ada yang menggunakan arena, harap tunggu hingga selesai!");
		if(!IsPlayerInRangeOfPoint(playerid, 100.0, 771.8782, -68.1927, 1000.6563)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda harus berada di area boxing!");
		if(BoxingOffer[playerid] == otherid)
		{
			ResetPlayerWeapons(playerid);
			ResetPlayerWeapons(otherid);
			UpdateWeapons(playerid);
			UpdateWeapons(otherid);
			AreaIsFull = 1;
			DurringBoxing[playerid] = true;
			DurringBoxing[otherid] = true;
			BoxingOfferTime[playerid] = 0;
			SetPlayerFightingStyle(playerid, FIGHT_STYLE_BOXING);
			SetPlayerFightingStyle(otherid, FIGHT_STYLE_BOXING);
			SetPlayerPositionEx(playerid, 766.7020, -66.6718, 1001.5692, 179.7884, 3000);
			SetPlayerPositionEx(otherid, 766.6351, -70.8262, 1001.5692, 358.1788, 3000);
			SetPlayerSkin(playerid, 80);
			SetPlayerSkin(otherid, 81);

			SetPlayerHealth(playerid, 100.0);
			SetPlayerArmour(playerid, 0);
			SetPlayerHealth(otherid, 100.0);
			SetPlayerArmour(otherid, 0);
			foreach(new i : Player) if (IsPlayerConnected(i) && IsPlayerInRangeOfPoint(i, 100.0, 771.8782, -68.1927, 1000.6563))
			{
				GameTextForPlayer(i, sprintf("~r~%s~n~~w~vs~n~~b~%s", ReturnName(playerid), ReturnName(otherid)), 3000, 6);
			}
		}
	}*/
	else if(!strcmp(option, "seat", true))
	{
		new otherid = ChangeSeatWithPlayerID[playerid],
			vehicleid = ChangeSeatVehicleID[playerid];

		if(otherid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "No one has requested to switch seats!");
		if(!IsPlayerInVehicle(otherid, vehicleid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player must be in the same vehicle!");
		if(!IsPlayerNearPlayer(playerid, otherid, 5.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");

		IsPlayerChangeSeat[playerid] = true;
		IsPlayerChangeSeat[otherid] = true;
		SetTimerEx("OnPlayerChangeToDriver", 100, false, "d", otherid);
		SetTimerEx("OnPlayerChangeToPass", 100, false, "d", playerid);
	}
	else if(!strcmp(option, "taxi", true))
	{
		if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of MHRP Transportation!");
		if(!AccountData[playerid][pDutyTrans]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not on TRANS duty!");
		if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot accept calls while unconscious!");
		if(!IsPlayerInAnyVehicle(playerid) || GetPlayerState(playerid) == PLAYER_STATE_ONFOOT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be inside a Trans vehicle!");

		new otherid;
		if(sscanf(nextParams, "d", otherid)) return Syntax(playerid, "/accept taxi [client id]"); 
		if(!IsPlayerConnected(otherid)) return Error(playerid, "That player is not connected to the server!");
		if(!AccountData[otherid][pTaxiOrder]) return Error(playerid, "That player did not order a taxi!");
		if(AdminVehicle{GetPlayerVehicleID(playerid)}) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle belongs to a server administrator!");
	
		new vehicleid;
		if((vehicleid = Vehicle_Nearest2(playerid)) != -1)
		{
			if(PlayerVehicle[vehicleid][pVehFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is not a Trans vehicle!");
			if(PlayerVehicle[vehicleid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
			SetPlayerRaceCheckpoint(playerid, 1, GetPVarFloat(otherid, "pX"), GetPVarFloat(otherid, "pY"), GetPVarFloat(otherid, "pZ"), 0.0, 0.0, 0.0, 4.0);
			AccountData[otherid][pTaxiOrder] = false;

			pMapCP[playerid] = true;
			Info(playerid, "You accepted a taxi order from "YELLOW"%s(%d)", ReturnName(otherid), otherid);
			Info(otherid, ""YELLOW"%s(%d)"WHITE" accepted your taxi order and is on the way.", ReturnName(playerid), playerid);
		}
	}
	else return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/accept [entinity] (buyveh, taxi, carry)");
	return 1;
}

CMD:helpbb(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])	
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in to use this");

	if(isnull(params))
	{
		ShowTDN(playerid, NOTIFICATION_SYNTAX, "/bb [name]~n~ play, ambil");
		return 1;
	}
	return 1;
}
CMD:takebb(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])
		return 0;
	
	if(Inventory_Count(playerid, "Boombox") < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a boombox");

	if(!GetPVarInt(playerid, "PlacedBB"))
	{
		SendClientMessageEx(playerid, -1, "{00ff00}[!]{ffffff}: You haven't placed a boombox before to pick it up");
	}
	if(IsPlayerInRangeOfPoint(playerid, 3.0, GetPVarFloat(playerid, "BBX"), GetPVarFloat(playerid, "BBY"), GetPVarFloat(playerid, "BBZ")))
	{
		PickUpBoombox(playerid);
		SendRPMeAboveHead(playerid, "Picks up the boombox from the ground and puts it back in its place", X11_PLUM1);
	}
	return 1;
}

stock StopStream(playerid)
{
	DeletePVar(playerid, "pAudioStream");
    StopAudioStreamForPlayer(playerid);
}

stock PlayStream(playerid, url[], Float:posX = 0.0, Float:posY = 0.0, Float:posZ = 0.0, Float:distance = 50.0, usepos = 0)
{
	if(GetPVarType(playerid, "pAudioStream")) StopAudioStreamForPlayer(playerid);
	else SetPVarInt(playerid, "pAudioStream", 1);
    PlayAudioStreamForPlayer(playerid, url, posX, posY, posZ, distance, usepos);
}

stock PickUpBoombox(playerid)
{
    foreach(new i : Player)
	{
 		if(IsPlayerInDynamicArea(i, GetPVarInt(playerid, "BBArea")))
   		{
     		StopStream(i);
		}
	}
	ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);
	DeletePVar(playerid, "BBArea"); // This seems to be missing from the original logic
	DestroyDynamicObject(GetPVarInt(playerid, "PlacedBB"));
	DestroyDynamic3DTextLabel(Text3D:GetPVarInt(playerid, "BBLabel"));
	DeletePVar(playerid, "PlacedBB"); DeletePVar(playerid, "BBLabel");
 	DeletePVar(playerid, "BBX"); DeletePVar(playerid, "BBY"); DeletePVar(playerid, "BBZ");
	DeletePVar(playerid, "BBInt");
	DeletePVar(playerid, "BBVW");
	DeletePVar(playerid, "BBStation");
	return 1;
}

CMD:elist(playerid, params[])
{
	if(AccountData[playerid][IsLoggedIn] == false) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in to use this");

	ShowPlayerDialog(playerid, DialogElist, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Animation List", "Elist\nEprop Anim\nInteraction Anim", "Select", "Cancel");
	return 1;
}

CMD:flist(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;

    new 
        countpd = 0,
        countpemer = 0,
        countems = 0,
        countbengkel = 0,
        countpdg = 0,
        counttrans = 0;

    foreach(new i : Player) if (IsPlayerConnected(i))
    {
        if(AccountData[i][pDutyPD]) countpd++;
        if(AccountData[i][pDutyPemerintah]) countpemer++;
        if(AccountData[i][pDutyEms]) countems++;
        if(AccountData[i][pDutyBengkel]) countbengkel++;
        if(AccountData[i][pDutyPedagang]) countpdg++;
        if(AccountData[i][pDutyTrans]) counttrans++;
    }
    
    new
		PoliceCount,
		EMSCount
	;

	foreach(new i : Player) if (IsPlayerConnected(i)) {
		if(AccountData[i][pDutyPD]) PoliceCount++;
		if(AccountData[i][pDutyEms]) EMSCount++;
	}
	if(PoliceCount >= 4 && EMSCount >= 2)
	{
		PlayerTextDrawColor(playerid, FlistDuty[playerid][65], 2096890111);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][66], 2096890111);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][67], 2096890111);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][68], 2096890111);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][69], 2096890111);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][70], 2096890111);
	}
	else
	{
		PlayerTextDrawColor(playerid, FlistDuty[playerid][65], -16776961);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][66], -16776961);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][67], -16776961);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][68], -16776961);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][69], -16776961);
		PlayerTextDrawColor(playerid, FlistDuty[playerid][70], -16776961);
	}

	if(PoliceCount >= 15 && EMSCount >= 6)
	{
		PlayerTextDrawColor(playerid, FlistDuty[playerid][71], 2096890111);
	}
	else
	{
		PlayerTextDrawColor(playerid, FlistDuty[playerid][71], -16776961);
	}

    new string[128];
    
    format(string, sizeof(string), "%d", playerid);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][24], string); // ID
    
    format(string, sizeof(string), "%s", GetPlayerNameEx(playerid));
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][26], string); // Name
    
    format(string, sizeof(string), "%d", AccountData[playerid][pPhone]);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][28], string); // Nomor Telpon
    
    format(string, sizeof(string), "%s", GetPlayerJobName(playerid));
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][30], string); // Name

    format(string, sizeof(string), "%d", countpd);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][48], string); // Police

    format(string, sizeof(string), "%d", countems);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][49], string); // EMS

    format(string, sizeof(string), "%d", countbengkel);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][47], string); // Mekanik

    format(string, sizeof(string), "%d", countpemer);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][50], string); // Pemerintah

    format(string, sizeof(string), "%d", countpdg);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][51], string); // Pedagang

    format(string, sizeof(string), "%d", counttrans);
    PlayerTextDrawSetString(playerid, FlistDuty[playerid][52], string); // Transportasi

    // Tampilkan TextDraw ke pemain
    ShowPlayerFactionList(playerid, true);
    
    return 1;
}

CMD:sm(playerid, params[])
{
	new
		list[2046],
		status1[100],
		status2[100],
		status3[100],
		status4[100],
		status5[100],
		PoliceCount,
		EMSCount
	;

	foreach(new i : Player) if (IsPlayerConnected(i)) {
		if(AccountData[i][pDutyPD]) PoliceCount++;
		if(AccountData[i][pDutyEms]) EMSCount++;
	}
	if(PoliceCount >= 4 && EMSCount >= 2) {
		status1 = ""GREEN"Allowed";
		status2 = ""GREEN"Allowed";
		status3 = ""GREEN"Allowed";
		status4 = ""GREEN"Allowed";
	} else {
		status1 = ""ORANGE"Not Allowed";
		status2 = ""ORANGE"Not Allowed";
		status3 = ""ORANGE"Not Allowed";
		status4 = ""ORANGE"Not Allowed";
	}

	if(PoliceCount >= 15 && EMSCount >= 6) {
		status5 = ""GREEN"Allowed";
	} else {
		status5 = ""ORANGE"Not Allowed";
	}

	format(list, sizeof(list), "Roleplay Activity\tRequirements\tStatus\
	\nRobbery/Pickpocketing/Scam\t4 Police & 2 EMS\t%s\
	\n"GRAY"Field (Uranium/Cannabis)/Crafting/Money Laundering\t"GRAY"4 Police & 2 EMS\t%s\
	\nCar Steal\t4 Police & 2 EMS\t%s\
	\n"GRAY"Shop Robbery\t"GRAY"4 Police & 2 EMS\t%s\
	\nWarfare\t15 Police & 6 EMS\t%s", status1, status2, status3, status4, status5);
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Cloudy Status", list, "Close", "");
	return 1;
}

CMD:fixme(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])
		return false;

	Dialog_Show(playerid, DialogFixMe, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Fix Me", "Complaint\tDescription\
	\nVisual Bug\tIf you cannot see any object/player (in the afterlife)\
	\n"GRAY"Character Stuck\t"GRAY"If you are stuck because you are hit by an object/vehicle so you cannot move\
	\nCharacter Freezing\tIf your character really cannot be moved or walk at all", "Select", "Cancel");
	return 1;
}

Dialog:DialogFixMe(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(FixmeExists[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already submitted a fix request, please wait!");
	new count = 0;
	foreach(new i : Player) if (IsPlayerConnected(i)) if(AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1) {
		count++;
	}
	switch(listitem)
	{
		case 0:// Bug WWID
		{
			if(AccountData[playerid][pJail] > 0 || AccountData[playerid][pArrest] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in prison!");
			if(count == 0)
			{
				if(AccountData[playerid][pInRusun] != -1)
				{
					SetPlayerInteriorEx(playerid, 1);
					SetPlayerVirtualWorldEx(playerid, AccountData[playerid][pInRusun]);
					SetPlayerPositionEx(playerid, 244.2521, 304.9150, 999.1484, 268.6741, 2500);
				}

				else if(AccountData[playerid][pInHouse] != -1)
				{
					SetPlayerInteriorEx(playerid, HouseData[AccountData[playerid][pInHouse]][hsInt]);
					SetPlayerVirtualWorldEx(playerid, AccountData[playerid][pInHouse]);
					SetPlayerPositionEx(playerid, HouseData[AccountData[playerid][pInHouse]][hsIntPos][0], HouseData[AccountData[playerid][pInHouse]][hsIntPos][1], HouseData[AccountData[playerid][pInHouse]][hsIntPos][2], HouseData[AccountData[playerid][pInHouse]][hsIntPos][3], 2500);
				}

				else if(AccountData[playerid][pInDoor] != -1)
				{
					SetPlayerInteriorEx(playerid, DoorData[AccountData[playerid][pInDoor]][dIntint]);
					SetPlayerVirtualWorldEx(playerid, DoorData[AccountData[playerid][pInDoor]][dIntvw]);
					SetPlayerPositionEx(playerid, DoorData[AccountData[playerid][pInDoor]][dIntposX], DoorData[AccountData[playerid][pInDoor]][dIntposY], DoorData[AccountData[playerid][pInDoor]][dIntposZ], DoorData[AccountData[playerid][pInDoor]][dIntposA], 2500);
				}

				else if(AccountData[playerid][pInFamily] != -1)
				{
					SetPlayerInteriorEx(playerid, FamData[AccountData[playerid][pInFamily]][famInterior]);
					SetPlayerVirtualWorldEx(playerid, AccountData[playerid][pInFamily]);
					SetPlayerPositionEx(playerid, FamData[AccountData[playerid][pInFamily]][famIntPos][0], FamData[AccountData[playerid][pInFamily]][famIntPos][1], FamData[AccountData[playerid][pInFamily]][famIntPos][2], FamData[AccountData[playerid][pInFamily]][famIntPos][3], 2500);
				}

				else
				{
					SetPlayerVirtualWorldEx(playerid, 0);
					SetPlayerInteriorEx(playerid, 0);
				}
				ShowTDN(playerid, NOTIFICATION_INFO, "Our system has successfully helped you resolve the Visual Bug (WWID) issue");
			}
			else
			{
				FixmeExists[playerid] = true;
				FixmeOption[playerid] = 1;
				FixmeTime[playerid] = gettime() + 60;
				ShowTDN(playerid, NOTIFICATION_INFO, "You have submitted a WWID Bug request");
				foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1)
				{
					SendClientMessageEx(i, X11_YELLOW, "[Fix Request] "YELLOW"P%d: %s"ARWIN1" is experiencing a visual bug issue (WWID)", playerid, AccountData[playerid][pName]);
				}
			}
		}
		case 1:// Slaped
		{
			if(AccountData[playerid][pJail] > 0 || AccountData[playerid][pArrest] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in prison!");
			if(count == 0)
			{
				AccountData[playerid][pFreeze] = 0;
				TogglePlayerControllable(playerid, 1);
				ShowTDN(playerid, NOTIFICATION_INFO, "Sistem kami berhasil membantu anda mengatasi masalah Karakter Stuck");
			}
			else
			{
				FixmeExists[playerid] = true;
				FixmeOption[playerid] = 2;
				FixmeTime[playerid] = gettime() + 60; // This seems to be missing from the original logic
				ShowTDN(playerid, NOTIFICATION_INFO, "You have submitted a Character Stuck request");
				foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1)
				{
					SendClientMessageEx(i, X11_YELLOW, "[Fix Request] "YELLOW"P%d: %s"ARWIN1" is experiencing a character stuck issue (STUCK)", playerid, AccountData[playerid][pName]);
				}
			}
		}
		case 2:// Freezing
		{
			if(AccountData[playerid][pJail] > 0 || AccountData[playerid][pArrest] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in prison!");
			if(count == 0)
			{
				if(AccountData[playerid][pStunned]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are stunned by a taser!");

				AccountData[playerid][pFreeze] = 0;
				TogglePlayerControllable(playerid, 1);
				ShowTDN(playerid, NOTIFICATION_INFO, "Sistem kami berhasil membantu anda mengatasi masalah karakter Freezing");
			}
			else
			{
				FixmeExists[playerid] = true;
				FixmeOption[playerid] = 3;
				FixmeTime[playerid] = gettime() + 60; // This seems to be missing from the original logic
				ShowTDN(playerid, NOTIFICATION_INFO, "You have submitted a Character Freeze request");
				foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1)
				{
					SendClientMessageEx(i, X11_YELLOW, "[Fix Request] "YELLOW"P%d: %s"ARWIN1" is experiencing a Character Freeze issue", playerid, AccountData[playerid][pName]);
				}
			}
		}
	}
	return 1;
}

CMD:help(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged into the server!");

	Dialog_Show(playerid, DialogHelp, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Help", "Help Type\tDescription\
	\nBasic Commands\tContains some basic commands for players\
	\n"GRAY"Vehicle Commands\t"GRAY"Contains some commands about vehicles\
	\nRoleplay Commands\tContains some commands to complement roleplay\
	\n"GRAY"Basic Instructions\tContains some basic instructions for MHRP\
	\nHunger & Thirst Instructions\tContains some instructions about character needs", "Select", "Cancel");	
	return 1;
}

Dialog:DialogHelp(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		switch(listitem)
		{
			case 0:
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Basic Commands",
				"Command Type\tDescription\
				\n"GRAY"/settings\t"GRAY"To configure server toggles\
				\n/drag\tCarry another player\
				\n"GRAY"/gum\t"GRAY"Give illegal money to another player\
				\n/whisper\tWhisper to people nearby\
				\n"GRAY"/saving\t"GRAY"Save all your account database to the center\
				\n/qa\tTo answer quizzes from the city admin\
				\n"GRAY"/medis\t"GRAY"To use a Local Doctor if there is no EMS on Duty in the city\
				\n/fixme\tTo request a fix for a bug that occurred to the administrator\
				\n"GRAY"/setrender\t"GRAY"Set the limit/distance of server objects\
				\n/admins\tView the list of Online Administrators in the city\
				\n"GRAY"/elist\t"GRAY"To see the list of available animations on the server\
				\n/flist\tTo see the list of Factions On Duty\
				\n"GRAY"/sm\t"GRAY"To see the Cloudy status for roleplay activities\
				\n/e\tPerform an animation\
				\n"GRAY"/eprop\t"GRAY"Perform a property animation\
				\n/einter\tPerform an interaction animation with another player\
				\n"GRAY"/ask\t"GRAY"Ask about features/anything on the server\
				\n/report\tTo report something that happened on the server to an admin", "Close", "");
			}
			case 1:
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Vehicle Commands",
				"Command Type\tDescription\
				\n/sellveh\tSell a vehicle to another player\
				\n"GRAY"/en\t"GRAY"Manually turn the vehicle's engine on/off\
				\n/myv\tView the list of your vehicles\
				\n"GRAY"/windows\t"GRAY"Open the vehicle's window\
				\n/sl\tSet the vehicle's speed limit", "Close", "");
			}
			case 2:
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Roleplay Commands",
				"Command Type\tDescription\
				\n/ado\tExplain a situation with a 3D text label\
				\n"GRAY"/me\t"GRAY"Explain an RP activity by displaying a label above the head\
				\n/do\tExplain an RP atmosphere by displaying a label above the head\
				\n"GRAY"/pm\t"GRAY"Private Message as the name suggests\
				\n/w\tTo whisper to another player\
				\n"GRAY"/b\t"GRAY"Local OOC Chat\
				\n/o\tGlobal OOC Chat", "Close", "");
			}
			case 3:
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Basic Instructions",
				"Command Type\tDescription\
				\n/sv\tTo change the voice distance mode\
				\n"GRAY"/e (animation name)\t"GRAY"To play an animation\
				\n/eprop (property animation name)\tTo play a property animation\
				\n"GRAY"/einter (interaction animation name)\t"GRAY"To play an interaction animation\
				\nN Key\tTo open the Radial Menu\
				\n"GRAY"Crouch + ALT Key\t"GRAY"To pick up an item on the ground\
				\nF Key\tEnter/exit an interior", "Close", "");
			}
			case 4:
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Hunger & Thirst Instructions",
				""WHITE"Because "NEXODUS"Mallu Hub Roleplay"WHITE" is a Roleplay mode server, your character can certainly\
				\nfeel hunger and thirst to the point of stress.\
				\nHow to distinguish them and find them on your monitor screen?\
				\n\nIn general, all three are located at the bottom left of your monitor,\
				\nHunger ~> Indicated by a "YELLOW"Yellow"WHITE" bar with a food icon\
				\nThirst ~> Indicated by a "SKYBLUE"Blue"WHITE" bar.\
				\n"WHITE"Stress ~> Indicated by a "RED"Red"WHITE" bar.\
				\n\n"WHITE"You must use food & drink items to fill your hunger & thirst needs,\
				\nif it is completely "ORANGE"empty"WHITE" then your character will automatically faint. The amount on the stress bar\
				\nitself is designed quite uniquely where you actually prevent it from being full, if stress reaches the highest bar\
				\nthen your character will experience "ORANGE"dizziness"WHITE" and your screen will turn purplish.\
				\nTo reduce stress you can go to "ORANGE"Bahamas"WHITE" or "ORANGE"Carnival"WHITE" or consume marijuana if\n\
				\nyou have it or consume Alprazolam.", "Close", "");
			}
		}
	}
	return 1;
}

CMD:stopsmoke(playerid, params[])
{
	if(!IsPlayerSmoking[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not smoking");

	ApplyAnimationEx(playerid, "GRENADE", "WEAPON_throw", 4.1, 0, 0, 0, 0, 0, 1);
	IsPlayerSmoking[playerid] = false;
	CountSmoking[playerid] = 0;
	SendRPMeAboveHead(playerid, "Throws the cigarette butt to the ground", X11_PLUM1);
	return 1;
}
CMD:stopvape(playerid, params[])
{
	if(!AccountData[playerid][pIsSmoking]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not vaping!");

	if(pIsVaping[playerid])
		RemovePlayerAttachedObject(playerid, 8);

	AccountData[playerid][pIsSmoking] = false;
	AccountData[playerid][pIsSmokeBlowing] = false;
	AccountData[playerid][pSmokedTimes] = 0;
	ShowTDN(playerid, NOTIFICATION_INFO, "You have stopped inhaling it.");
	return 1;
}

CMD:saving(playerid, params[])
{
	if(IsPlayerInEvent(playerid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are participating in an event!");

	if(AccountData[playerid][IsLoggedIn] == false)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not logged in!");
		
	UpdatePlayerData(playerid);
	ShowTDN(playerid, NOTIFICATION_INFO, "Successfully updated your account data to the "NEXODUS"MHRP Database");
	return 1;
}

CMD:mypos(playerid, params[])
{
	new int, Float:px,Float:py,Float:pz, Float:a;
	GetPlayerPos(playerid, px, py, pz);
	GetPlayerFacingAngle(playerid, a);
	int = GetPlayerInterior(playerid);
	new MapZone:zone = GetPlayerMapZone(playerid);
	new name[MAX_MAP_ZONE_NAME];
	GetMapZoneName(zone, name);
	SendClientMessageEx(playerid, COLOR_WHITE, "Your Current Location: %s (%0.3f, %0.3f, %0.3f, %0.3f) Int = %d", name, px, py, pz, a, int);
	return 1;
}

CMD:health(playerid, params[])
{
	new string[400];
	new hh = AccountData[playerid][pHead];
	new hp = AccountData[playerid][pPerut];
	new htk = AccountData[playerid][pRHand];
	new htka = AccountData[playerid][pLHand];
	new hkk = AccountData[playerid][pRFoot];
	new hkka = AccountData[playerid][pLFoot];
	format(string, sizeof string, "Body Part\tCondition\n");
	format(string, sizeof string, "%s "WHITE"Head\t%d.0%%\n", string, hh);
	format(string, sizeof string, "%s "GRAY"Stomach\t%d.0%%\n", string, hp);
	format(string, sizeof string, "%s "WHITE"Right Arm\t%d.0%%\n", string, htk);
	format(string, sizeof string, "%s "GRAY"Left Arm\t%d.0%%\n", string, htka);
	format(string, sizeof string, "%s "WHITE"Right Leg\t%d.0%%\n", string, hkk);
	format(string, sizeof string, "%s "GRAY"Left Leg\t%d.0%%\n", string, hkka);
	ShowPlayerDialog(playerid, DIALOG_HEALTH, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Health", string, "Close", "");
    return 1;
}



CMD:hktp(playerid, params[])
{
	for(new i = 0; i < 21; i ++)
	{
		PlayerTextDrawHide(playerid, ktpTextdraws[playerid][i]);
	}
	CancelSelectTextDraw(playerid);
	return 1;
}

alias:hidekta("hkta")
CMD:hidekta(playerid, params[])
{
	for(new i = 0; i < 22; i ++)
	{
		PlayerTextDrawHide(playerid, KTAtextdraws[playerid][i]);
	}
	return 1;
}

CMD:pay(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid)) 
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be connected to the server!");
	
	new 
		money,
		otherid
	;
	if(sscanf(params, "ud", otherid, money)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/pay [name/playerid] [amount]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 2.5)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");
	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot send to yourself!");
	if(AccountData[playerid][pMoney] < money) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
	if(money < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

	GivePlayerMoneyEx(otherid, money);
	TakePlayerMoneyEx(playerid, money);

	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully gave %s to %s", FormatMoney(money), ReturnName(otherid)));
	ShowTDN(otherid, NOTIFICATION_INFO, sprintf("You received %s", FormatMoney(money)));

	foreach(new i : Player) if (IsPlayerConnected(i)) if (AccountData[i][pAdmin] > 0 || AccountData[i][pTheStars] > 0)
	{
		if(money > 5000)
		{
			SendClientMessageEx(i, -1, ""YELLOW"[RTM Alert]: %s (%d) memberikan %s kepada %s (%d)", AccountData[playerid][pName], playerid, FormatMoney(money), AccountData[otherid][pName], otherid);
		}
		else 
		{
			SendClientMessageEx(i, -1, ""YELLOW"[Pay]: %s (%d) memberikan %s kepada %s (%d)", AccountData[playerid][pName], playerid, FormatMoney(money), AccountData[otherid][pName], otherid);
		}
	}
	new frmxt[255];
	format(frmxt, sizeof(frmxt), "Gave money to %s amounting to $%d", AccountData[otherid][pName], money);
	AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], frmxt, money);

	// new dc[712];
	// format(dc, sizeof dc, "**🔥 | Pay Logs**\n\n**Pengirim**: %s\n**UCP Pengirim**: %s\n**Level**: %d\n\n**Penerima**: %s\n**UCP Penerima**: %s\n**Level**: %d\n\n**Jumlah Nominal**: %s\n\n**NOTE**: Jika Pemberian Uang Melebihi $5000 kepada akun baru ditugaskan kalian para admin untuk bertanya kepada yang bersangkutan mungkin saja mereka melakukan RTM!",
	// AccountData[playerid][pName], AccountData[playerid][pUCP], AccountData[playerid][pLevel], AccountData[otherid][pName], AccountData[otherid][pUCP], AccountData[otherid][pLevel], FormatMoney(money));
	// SendEmbedMessage("NEXODUS ROLEPLAY", dc, "Security RTM Money", "https://cdn.discordapp.com/attachments/1011319839366856806/1110744778250919976/20230426_210737-1_2.png", "https://cdn.discordapp.com/attachments/1124221192778285076/1124227665201725450/1.png", "1109630050174779472", 0xeeca0d);
	return 1;
}

CMD:gum(playerid, params[])
{
	if(!SQL_IsCharacterLogged(playerid))
		return 0;
	
	new otherid, value;
	if(sscanf(params, "ud", otherid, value)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/gum [name/playerid] [amount]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!IsPlayerNearPlayer(playerid, otherid, 2.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near that player!");
	if(otherid == playerid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot send to yourself!");
	if(value < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");
	if(value > AccountData[playerid][pRedMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much red money!");
	
	AccountData[otherid][pRedMoney] += value;
	AccountData[playerid][pRedMoney] -= value;

	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully given ~g~%s~w~ red money", FormatMoney(value)));
	ShowTDN(otherid, NOTIFICATION_INFO, sprintf("You received red money amounting to ~g~%s", FormatMoney(value)));

	new tss[255];
	mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_characters` SET `Char_RedMoney` = `Char_RedMoney` + %d WHERE `pID`=%d", value, AccountData[otherid][pID]);
	mysql_tquery(g_SQL, tss);
	
	mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_characters` SET `Char_RedMoney` = `Char_RedMoney` - %d WHERE `pID`=%d", value, AccountData[playerid][pID]);
	mysql_tquery(g_SQL, tss);
	return 1;
}

CMD:stats(playerid, params[])
{
	new fname[125], fid = AccountData[playerid][pFamily];
	if(fid != -1)
	{
		format(fname, sizeof(fname), FamData[fid][famName]);
	}
	else
	{
		format(fname, sizeof(fname), "N/A");
	}

	new scoremath;
	if(AccountData[playerid][pLevel] <= 10)
	{
		scoremath = ((AccountData[playerid][pLevel] * 550) + 1);
	}
	else if(AccountData[playerid][pLevel] <= 30)
	{
		scoremath = ((AccountData[playerid][pLevel] * 700) + 1);
	}
	else if(AccountData[playerid][pLevel] <= 50)
	{
		scoremath = ((AccountData[playerid][pLevel] * 1200) + 1);
	}
	else
	{
		scoremath = ((AccountData[playerid][pLevel] * 1550) + 1);
	}

	new VipExpired[258], StarsExpired[258];
	if(AccountData[playerid][pVip] != 0 && AccountData[playerid][pVipTime] == 0)
	{
		VipExpired = ""PINK"Permanent";
	}
	else if(AccountData[playerid][pVip] != 0 && AccountData[playerid][pVipTime] != 0)
	{
		VipExpired = RemainingTimelapse(AccountData[playerid][pVipTime]);
	}
	else
	{
		VipExpired = ""RED"Expired";
	}

	if(AccountData[playerid][pTheStars] != 0 && AccountData[playerid][pTheStarsTime] != 0)
	{
		StarsExpired = RemainingTimelapse(AccountData[playerid][pTheStarsTime]);
	}
	else
	{
		StarsExpired = ""RED"Expired";
	}

	new title[255], shstr[2125];
	format(title, sizeof(title), ""NEXODUS"Mallu Hub Roleplay "WHITE"- %s(%d) - (%s)", AccountData[playerid][pName], playerid, AccountData[playerid][pUCP]);
	format(shstr, sizeof(shstr), "Kategori\t\t-	Detail\n");
	format(shstr, sizeof(shstr), "%sCharacter UID\t\t:	%d\n", shstr, AccountData[playerid][pID]);
	format(shstr, sizeof(shstr), "%s"GRAY"UCP Name\t\t:	"GRAY"%s\n", shstr, AccountData[playerid][pUCP]);
	format(shstr, sizeof(shstr), "%sFull Name\t\t:	%s\n", shstr, AccountData[playerid][pName]);
	format(shstr, sizeof(shstr), "%s"GRAY"Date of Birth\t\t:	"GRAY"%s\n", shstr, AccountData[playerid][pAge]);
	format(shstr, sizeof(shstr), "%sHeight\t\t:	%d cm\n", shstr, AccountData[playerid][pTinggiBadan]);
	format(shstr, sizeof(shstr), "%s"GRAY"Weight\t\t:	"GRAY"%d kg\n", shstr, AccountData[playerid][pBeratBadan]);
	format(shstr, sizeof(shstr), "%sCountry of Origin\t\t:	%s\n", shstr, AccountData[playerid][pOrigin]);
	format(shstr, sizeof(shstr), "%s"GRAY"Gender\t\t:	"GRAY"%s\n", shstr, (AccountData[playerid][pGender] == 2) ? ("Female") : ("Male"));
	format(shstr, sizeof(shstr), "%sJob\t\t:	%s\n", shstr, GetPlayerJobName(playerid));
	format(shstr, sizeof(shstr), "%s"GRAY"Phone Number\t\t:	"GRAY"%s\n", shstr, AccountData[playerid][pPhone]);
	format(shstr, sizeof(shstr), "%sFaction\t\t:	%s\n", shstr, GetFactName(playerid));
	format(shstr, sizeof(shstr), "%s"GRAY"Faction Rank\t\t:	"GRAY"%s\n", shstr, GetFactionRank(playerid));
	format(shstr, sizeof(shstr), "%sFamilies\t\t:	%s\n", shstr, fname);
	format(shstr, sizeof(shstr), "%s"GRAY"Families Rank\t\t:	"GRAY"%s\n", shstr, GetFamilyRank(playerid));
	format(shstr, sizeof(shstr), "%sDirty Money\t\t:	"RED"%s\n", shstr, FormatMoney(AccountData[playerid][pRedMoney]));
	format(shstr, sizeof(shstr), "%s"GRAY"Cash\t\t:	"DARKGREEN"%s\n", shstr, FormatMoney(AccountData[playerid][pMoney]));
	format(shstr, sizeof(shstr), "%sBank Money\t\t:	"DARKGREEN"%s\n", shstr, FormatMoney(AccountData[playerid][pBankMoney]));
	format(shstr, sizeof(shstr), "%s"GRAY"Health\t\t:	"RED"%d.00\n", shstr, GetHealth(playerid));
	format(shstr, sizeof(shstr), "%sArmor\t\t:	%d.00\n", shstr, GetArmor(playerid));
	format(shstr, sizeof(shstr), "%s"GRAY"Hunger\t\t:	"GRAY"%d%%\n", shstr, AccountData[playerid][pHunger]);
	format(shstr, sizeof(shstr), "%sThirst\t\t:	%d%%\n", shstr, AccountData[playerid][pThirst]);
	format(shstr, sizeof(shstr), "%s"GRAY"Stress\t\t:	"GRAY"%d%%\n", shstr, AccountData[playerid][pStress]);
	format(shstr, sizeof(shstr), "%sTotal Warnings\t\t:	"YELLOW"%d/20\n", shstr, AccountData[playerid][pWarn]);
	format(shstr, sizeof(shstr), "%s"GRAY"Level\t\t:	"GRAY"%d - %s\n", shstr, AccountData[playerid][pLevel], GetPlayerLevelName(playerid));
	format(shstr, sizeof(shstr), "%sXP\t\t:	%d/%d\n", shstr, AccountData[playerid][pLevelUp], scoremath);
	format(shstr, sizeof(shstr), "%s"GRAY"Admin Level\t\t:	"GRAY"%s\n", shstr, GetPlayerNameAdmin(playerid));
	format(shstr, sizeof(shstr), "%sThe Stars\t\t:	%s\n", shstr, (AccountData[playerid][pTheStars]) ? ""GREEN"The Stars" : ""RED"Not The Stars");
	format(shstr, sizeof(shstr), "%s"GRAY"The Stars Expiration\t\t:	"GRAY"%s\n", shstr, StarsExpired);
	format(shstr, sizeof(shstr), "%sVIP Level\t\t:	%s\n", shstr, GetPlayerVipName(playerid));
	format(shstr, sizeof(shstr), "%s"GRAY"VIP Validity Period\t\t:	"GRAY"%s\n", shstr, VipExpired);
	format(shstr, sizeof(shstr), "%sPrivate Message\t\t:	%s\n", shstr, AccountData[playerid][pTogPM] ? ""GREEN"Active" : ""RED"Inactive");
	format(shstr, sizeof(shstr), "%s"GRAY"Global Chat Message\t\t:	"GREEN"Active\n", shstr);
	format(shstr, sizeof(shstr), "%sSkin ID\t\t:	%d\n", shstr, AccountData[playerid][pSkin]);
	format(shstr, sizeof(shstr), "%s"GRAY"World ID\t\t:	"GRAY"%d\n", shstr, GetPlayerVirtualWorld(playerid));
	format(shstr, sizeof(shstr), "%sInterior ID\t\t:	%d\n", shstr, GetPlayerInterior(playerid));
	format(shstr, sizeof(shstr), "%s"GRAY"House ID\t\t:	"GRAY"%d\n", shstr, AccountData[playerid][pInHouse]);
	format(shstr, sizeof(shstr), "%sRusun ID\t\t:	%d\n", shstr, AccountData[playerid][pInRusun]);
	format(shstr, sizeof(shstr), "%s"GRAY"Door ID\t\t:	"GRAY"%d\n", shstr, AccountData[playerid][pInDoor]);
	format(shstr, sizeof(shstr), "%sFamily ID\t\t:	%d\n", shstr, AccountData[playerid][pInFamily]);
	format(shstr, sizeof(shstr), "%s"GRAY"Character Creation Date\t\t:	"GRAY"%s\n", shstr, AccountData[playerid][pRegDate]);
	format(shstr, sizeof(shstr), "%sLast Login History\t\t:	%s\n", shstr, AccountData[playerid][pLastLogin]);
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, title, shstr, "Close", "");
	return 1;
}

CMD:ado(playerid, params[])
{
	new Float:x, Float:y, Float:z;

	if (isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ado [text] 'off' to delete text");
	
	if (strlen(params) > 128)	
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Max text can only maximmum 128 characters!");
	
	if (!strcmp(params, "off", true))
	{
		if (!AccountData[playerid][pAdoActive]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't created an ADO before!");
		
		if (IsValidDynamic3DTextLabel(AccountData[playerid][pAdoTag]))
			DestroyDynamic3DTextLabel(AccountData[playerid][pAdoTag]);
		
		AccountData[playerid][pAdoTag] = Text3D: INVALID_STREAMER_ID;
		AccountData[playerid][pAdoActive] = false;
		ShowTDN(playerid, NOTIFICATION_SUKSES, "Text successfully deleted");
		return 1;
	}

	new name[MAX_PLAYERS + 1];

	if (AccountData[playerid][pMaskOn]) format(name, sizeof(name), "Strangers_#%d", AccountData[playerid][pMaskID]);
	else format(name, sizeof(name), "%s", ReturnName(playerid));

	FixText(params);
	GetPlayerPos(playerid, x, y, z);

	Info(playerid, "ADO: %s", params);
	AccountData[playerid][pAdoActive] = true;

	if (IsValidDynamic3DTextLabel(AccountData[playerid][pAdoTag])) UpdateDynamic3DTextLabelText(AccountData[playerid][pAdoTag], COLOR_CLIENT, sprintf("(( %s ))\n>> %s[%d] <<", params, name, playerid));
	else AccountData[playerid][pAdoTag] = CreateDynamic3DTextLabel(sprintf("(( %s ))\n>> %s[%d] <<", params, name, playerid), COLOR_CLIENT, x, y, z, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid));
	return 1;
}

CMD:apm(playerid, params[])
{
	static 
		userid,
		text[128]
	;
	if(sscanf(params, "us[128]", userid, text))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/apm [playerid/Name] [message]");
	
	if(CheckAdmin(playerid, 2))
		return PermissionError(playerid);
	
	if(userid == INVALID_PLAYER_ID || !IsPlayerConnected(userid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	SendClientMessageEx(userid, X11_YELLOW, "((PM From "RED"Admin"WHITE": %s))", text);
	SendClientMessageEx(playerid,  X11_YELLOW, "((PM To %s (%d): %s))", ReturnName(userid), userid, text);
	return 1;
}

CMD:pm(playerid, params[])
{
	new msg[512], userid;
	if(sscanf(params, "us[512]", userid, msg))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/pm [playerid/Name] [message]");
	
	if(!IsPlayerConnected(playerid) || !AccountData[playerid][IsLoggedIn])
		return ShowTDN(playerid, NOTIFICATION_ERROR , "You must be connected to the server!");
	
	if(!AccountData[playerid][pTogPM])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must enable Private Message first ~y~'/settings'");
	
	if(AccountData[userid][pAdminDuty])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot send a PM to an admin who is on duty!");
	
	if(userid == playerid)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot send a PM to yourself!");
	
	if(userid == INVALID_PLAYER_ID || !IsPlayerConnected(userid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

	PlayerPlaySound(playerid, 1085, 0, 0, 0);

	if(AccountData[userid][pTogPM])
	{
		if(strlen(msg) > 64) {
			SendClientMessageEx(userid, X11_YELLOW, "((PM From %s (%d): %.64s...", GetRPName(playerid), playerid, msg);
			SendClientMessageEx(userid, X11_YELLOW, "... %s)", msg[64]);
			SendClientMessageEx(playerid, X11_YELLOW, "((PM To %s (%d): %.64s...", GetRPName(userid), userid, msg);
			SendClientMessageEx(playerid, X11_YELLOW, "... %s)", msg[64]);
		} else 
		{
			SendClientMessageEx(playerid, X11_YELLOW, "((PM To %s (%d): %s))", GetRPName(userid), userid, msg);
			SendClientMessageEx(userid, X11_YELLOW, "((PM From %s (%d): %s))", GetRPName(playerid), playerid, msg);
		}
	}
	else ShowTDN(playerid, NOTIFICATION_ERROR, "That player has not enabled Private Message!");

	foreach(new i : Player) if (IsPlayerConnected(i) && SQL_IsCharacterLogged(i))
	{
		if(AccountData[i][pAdmin] >= 1 && AccountData[i][pTogSpy])
		{
			if(strlen(msg) > 64)
			{
				SendClientMessageEx(i, X11_YELLOW, "((PM From %s(%d) To %s(%d)): %.64s...", GetRPName(playerid), playerid, GetRPName(userid), userid, msg);
				SendClientMessageEx(i, X11_YELLOW, "... %s)", msg[64]);
			}
			else
			{
				SendClientMessageEx(i, X11_YELLOW, "((PM From %s(%d) To %s(%d)): %s)", GetRPName(playerid), playerid, GetRPName(userid), userid, msg);
			}
		}
	}
	return 1;
}

CMD:w(playerid, params[])
{
	new strings[128], otherid;
	if(sscanf(params, "us[128]", otherid, strings))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/w(hisper) [playerid/Name] [message]");
	
	if(!IsPlayerConnected(otherid))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	if(otherid == playerid)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot send to yourself!");

	if(otherid == INVALID_PLAYER_ID)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	
	if(!NearPlayer(playerid, otherid, 3.0))
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
	
	if(strlen(strings) > 64)
	{
		SendClientMessageEx(otherid, -1, "{7AA6B6}((Whisper From %s (%d): %.64s...", GetRPName(playerid), playerid, strings);
		SendClientMessageEx(otherid, -1, "{7AA6B6}...%s))", strings[64]);

		SendClientMessageEx(playerid, -1, "{7AA6B6}((Whisper To %s (%d): %.64s...", GetRPName(otherid), otherid, strings);
		SendClientMessageEx(playerid, -1, "{7AA6B6}...%s))", strings[64]);
		SendRPMeAboveHead(playerid, "Whispers to the person near them", X11_PLUM1);
	}
	else 
	{
		SendClientMessageEx(playerid, -1, "{7AA6B6}((Whisper To %s (%d): %s))", GetRPName(otherid), otherid, strings);
		SendClientMessageEx(otherid, -1, "{7AA6B6}((Whisper From %s (%d): %s))", GetRPName(playerid), playerid, strings);
		SendRPMeAboveHead(playerid, "Whispers to the person near them", X11_PLUM1);
	}

	foreach(new i : Player) if (IsPlayerConnected(i) && SQL_IsCharacterLogged(i))
	{
		if(AccountData[i][pAdmin] >= 1 && AccountData[i][pTogSpy])
		{
			if(strlen(strings) > 64)
			{
				SendClientMessageEx(i, -1, "{7AA6B6}((Whisper From %s(%d) To %s(%d)): %.64s...", GetRPName(playerid), playerid, GetRPName(otherid), otherid, strings);
				SendClientMessageEx(i, -1, "{7AA6B6}... %s)", strings[64]);
			}
			else
			{
				SendClientMessageEx(i, -1, "{7AA6B6}((Whisper From %s(%d) To %s(%d)): %s)", GetRPName(playerid), playerid, GetRPName(otherid), otherid, strings);
			}
		}
	}
	return 1;
}

CMD:b(playerid, params[])
{
	if(!AccountData[playerid][IsLoggedIn])
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged into the server!");
	
	if(isnull(params))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/b [local OOC chat]");
	
	if(AccountData[playerid][pAdminDuty])
	{
		if(strlen(params) > 64)
		{
			SendNearbyMessage(playerid, 20.0, -1, ""WHITE"[L] "YELLOW"%s "WHITE"| %s [%d]: (( %.64s ..", GetStaffRank(playerid), GetAdminName(playerid), playerid, params);
			SendNearbyMessage(playerid, 20.0, -1, ""WHITE".. %s ))", params[64]);
		}
		else
		{
			SendNearbyMessage(playerid, 20.0, -1, ""WHITE"[L] "YELLOW"%s "WHITE"| %s [%d]: (( %s ))", GetStaffRank(playerid), GetUCPName(playerid), playerid, params);
		}
	}
	else 
	{
		if(strlen(params) > 64)
		{
			SendNearbyMessage(playerid, 20.0, -1, ""WHITE"[L] %s"WHITE" | %s [%d]: (( %.64s..", GetPlayerLevelName(playerid), GetUCPName(playerid), playerid, params);
			SendNearbyMessage(playerid, 20.0, -1, ""WHITE".. %s ))", params[64]);
		}
		else 
		{
			SendNearbyMessage(playerid, 20.0, -1, ""WHITE"[L] %s"WHITE" | %s [%d]: (( %s ))", GetPlayerLevelName(playerid), GetUCPName(playerid), playerid, params);
		}
	}
	return 1;
}

alias:clearchat("cc")
CMD:clearchat(playerid, params[])
{
    ClearAllChat(playerid);
    return 1;
}