// Kill notification sounds
#define SOUND_KILL_NORMAL       1057    // Normal kill sound
#define SOUND_KILL_HEADSHOT     1085    // Headshot kill sound (more impactful)

// Headshot tracking
new LastHitWasHeadshot[MAX_PLAYERS];

forward HideKillTD(playerid);
public HideKillTD(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    for(new i = 0; i < 4; i++)
    {
        PlayerTextDrawHide(playerid, KillTD[playerid][i]);
    }
    KillTDTimer[playerid] = -1;
    return 1;
}

stock ShowKillTD(playerid, bool:isHeadshot = false)
{
    if(!IsPlayerConnected(playerid)) return 0;

    // Kill any existing timer
    if(KillTDTimer[playerid] != -1)
    {
        KillTimer(KillTDTimer[playerid]);
        KillTDTimer[playerid] = -1;
    }

    // Show the KillTD
    for(new i = 0; i < 4; i++)
    {
        PlayerTextDrawShow(playerid, KillTD[playerid][i]);
    }

    // Play appropriate sound
    if(isHeadshot)
    {
        PlayerPlaySound(playerid, SOUND_KILL_HEADSHOT, 0.0, 0.0, 0.0);
    }
    else
    {
        PlayerPlaySound(playerid, SOUND_KILL_NORMAL, 0.0, 0.0, 0.0);
    }

    // Set timer to hide after 2 seconds
    KillTDTimer[playerid] = SetTimerEx("HideKillTD", 2000, false, "i", playerid);
    return 1;
}

// Hook OnPlayerGiveDamage to track headshots
hook OnPlayerGiveDamage(playerid, damagedid, Float:amount, weaponid, bodypart)
{
    // Bodypart 9 = Head
    if(bodypart == 9)
    {
        LastHitWasHeadshot[playerid] = 1;
    }
    else
    {
        LastHitWasHeadshot[playerid] = 0;
    }
    return 1;
}

forward TambahJamFivEm();
public TambahJamFivEm()
{
	JamFivEm ++;

	if(JamFivEm == 24)
	{
		JamFivEm = 0;
	}
}
forward StartVape(playerid);
public StartVape(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(!AccountData[playerid][pIsSmoking]) return 0;
	if(!AccountData[playerid][pIsSmokeBlowing]) return 0;

    if(pIsVaping[playerid])
    {
        SetPlayerAttachedObject(playerid, 9, 18716, 2, 0.074000, -1.191000, 0.026997, -97.299995, 7.100001, 73.799980, 1.000000, 1.000000, 1.000000);
        SetTimerEx("EndVape", 4255, false, "i", playerid);
    }
    else
    {
	    SetPlayerAttachedObject(playerid, 8, 18677, 2, 0.000000, 0.165999, -1.623000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000);
	    SetTimerEx("EndVape", 3600, false, "i", playerid);
    }
	return 1;
}
forward EndVape(playerid);
public EndVape(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(!AccountData[playerid][pIsSmoking]) return 0;
	if(!AccountData[playerid][pIsSmokeBlowing]) return 0;
    
	if(AccountData[playerid][pSmokedTimes] >= 6)
	{
        if(pIsVaping[playerid])
            RemovePlayerAttachedObject(playerid, 8);

		AccountData[playerid][pSmokedTimes] = 0;
		AccountData[playerid][pIsSmoking] = false;
        //AccountData[playerid][pUsingJoint] = false;
		//ShowTDN(playerid, NOTIFICATION_WARNING, "Your vape has run out.");
	}
	AccountData[playerid][pIsSmokeBlowing] = false;

    if(pIsVaping[playerid])
    {
        RemovePlayerAttachedObject(playerid, 9);
    }
    else
    {
        RemovePlayerAttachedObject(playerid, 8);
    }
    ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.1, false, false, false, false, 0, true);
	ClearAnimations(playerid, true);
	return 1;
}


GivePlayerXP(playerid, amount) {
    if(AccountData[playerid][pSpawned]) {
        PlayerPlaySound(playerid, 17803, 0.0, 0.0, 0.0);

        AccountData[playerid][pLevelUp] += amount;
		forex(i, 25) {
			PlayerTextDrawShow(playerid, XpLevel[playerid][i]);
		}
        new str[58];

        format(str, sizeof str, "%d", AccountData[playerid][pLevel]);
        PlayerTextDrawSetString(playerid, XpLevel[playerid][22], str);
		PlayerTextDrawShow(playerid, XpLevel[playerid][22]);

        format(str, sizeof str, "%d", AccountData[playerid][pLevel]+1);
        PlayerTextDrawSetString(playerid, XpLevel[playerid][23], str);
		PlayerTextDrawShow(playerid, XpLevel[playerid][23]);

        format(str, sizeof str, "%d/1000", AccountData[playerid][pLevelUp]);
        PlayerTextDrawSetString(playerid, XpLevel[playerid][24], str);
		PlayerTextDrawShow(playerid, XpLevel[playerid][24]);

		new Float:xplev;
		xplev = AccountData[playerid][pLevelUp] * 197.0/1000;
		PlayerTextDrawTextSize(playerid, XpLevel[playerid][1], xplev, 7.0);
		PlayerTextDrawShow(playerid, XpLevel[playerid][1]);

        SetTimerEx("HideExpTextDraw", 5000, false, "i", playerid);
        if(AccountData[playerid][pLevelUp] >= 1000) {
            AccountData[playerid][pLevelUp] = 0;
            AccountData[playerid][pLevel]++;
        }
        SetPlayerScore(playerid, AccountData[playerid][pLevel]);
    }
    return 1;
}

function HideExpTextDraw(playerid) {
	forex(i, 25) {
		PlayerTextDrawHide(playerid, XpLevel[playerid][i]);
	}
    return 1;
}

forward CheckCharacters(playerid);
public CheckCharacters(playerid)
{
	new query[256];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_Name`, `Char_Skin`, `Char_Age`, `Char_Money` FROM `player_characters` WHERE `Char_UCP`= '%s' LIMIT %d;", AccountData[playerid][pUCP], AccountData[playerid][pCharSlots]);
	mysql_tquery(g_SQL, query, "LoadCharacter", "d", playerid);
	return 1;
}

forward LoadCharacter(playerid);
public LoadCharacter(playerid)
{
	for(new x = 0; x < MAX_CHARS; x ++)
	{
		PlayerChar[playerid][x][0] = EOS;
		CharSkin[playerid][x] = EOS;
		Chartgllahirstats[playerid][x][0] = EOS;
		Cashcharstats[playerid][x] = EOS;
	}
	for(new x = 0; x < cache_num_rows(); x ++)
	{
		cache_get_value_name(x, "Char_Name", PlayerChar[playerid][x]);
		cache_get_value_name_int(x, "Char_Skin", CharSkin[playerid][x]);
		cache_get_value_name(x, "Char_Age", Chartgllahirstats[playerid][x]);
		cache_get_value_name_int(x, "Char_Money", Cashcharstats[playerid][x]);
	}
	ShowCharacterList(playerid);
	return 1;
}
stock ShowCharacterList(playerid)
{
 	SetSpawnInfo(playerid, 0, 1, 2408.1855,1591.7855,30.4131,87.8793, 0, 0, 0, 0, 0, 0);
	SpawnPlayer(playerid);

	new str[32];
	new totalChar = 0;
	new slotText[120];
	new charSlots = AccountData[playerid][pCharSlots];

	// Slot 1 (Left) - always available
	if(PlayerChar[playerid][0][0] != EOS)
	{
		format(str, sizeof(str), "%s", PlayerChar[playerid][0]);
		PlayerTextDrawSetString(playerid, Character_Select[playerid][30], str);
		PlayerTextDrawSetString(playerid, Character_Select[playerid][12], "Spawn");
		totalChar++;
	}
	else
	{
		PlayerTextDrawSetString(playerid, Character_Select[playerid][30], "Create Character");
		PlayerTextDrawSetString(playerid, Character_Select[playerid][12], "Create");
	}

	// Slot 2 (Right) - only if charSlots >= 2
	if(charSlots >= 2)
	{
		if(PlayerChar[playerid][1][0] != EOS)
		{
			format(str, sizeof(str), "%s", PlayerChar[playerid][1]);
			PlayerTextDrawSetString(playerid, Character_Select[playerid][29], str);
			PlayerTextDrawSetString(playerid, Character_Select[playerid][13], "Spawn");
			totalChar++;
		}
		else
		{
			PlayerTextDrawSetString(playerid, Character_Select[playerid][29], "Create Character");
			PlayerTextDrawSetString(playerid, Character_Select[playerid][13], "Create");
		}
	}

	// Slot 3 (Middle) - only if charSlots >= 3
	if(charSlots >= 3)
	{
		if(PlayerChar[playerid][2][0] != EOS)
		{
			format(str, sizeof(str), "%s", PlayerChar[playerid][2]);
			PlayerTextDrawSetString(playerid, Character_Select[playerid][37], str);
			PlayerTextDrawSetString(playerid, Character_Select[playerid][36], "Spawn");
			totalChar++;
		}
		else
		{
			PlayerTextDrawSetString(playerid, Character_Select[playerid][37], "Create Character");
			PlayerTextDrawSetString(playerid, Character_Select[playerid][36], "Create");
		}
	}

    format(slotText, sizeof(slotText), "%d/%d CHARACTERS", totalChar, charSlots);
    PlayerTextDrawSetString(playerid, Character_Select[playerid][11], slotText);

    // Show common textdraws (always visible)
    new commonTDs[] = {0, 1, 2, 10, 11, 31, 32, 33};
    for(new i = 0; i < sizeof(commonTDs); i++)
    {
    	PlayerTextDrawShow(playerid, Character_Select[playerid][commonTDs[i]]);
    }

    // Slot 1 textdraws (Left) - always shown
    new slot1TDs[] = {3, 4, 7, 8, 9, 12, 14, 15, 16, 17, 18, 19, 30};
    for(new i = 0; i < sizeof(slot1TDs); i++)
    {
    	PlayerTextDrawShow(playerid, Character_Select[playerid][slot1TDs[i]]);
    }

    // Slot 2 textdraws (Right) - shown if charSlots >= 2
    if(charSlots >= 2)
    {
    	new slot2TDs[] = {5, 6, 13, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29};
    	for(new i = 0; i < sizeof(slot2TDs); i++)
    	{
    		PlayerTextDrawShow(playerid, Character_Select[playerid][slot2TDs[i]]);
    	}
    }

    // Slot 3 textdraws (Middle) - shown if charSlots >= 3
    if(charSlots >= 3)
    {
    	new slot3TDs[] = {34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45};
    	for(new i = 0; i < sizeof(slot3TDs); i++)
    	{
    		PlayerTextDrawShow(playerid, Character_Select[playerid][slot3TDs[i]]);
    	}
    }

	SelectTextDraw(playerid, COLOR_SYNTAX);
	return 1;
}

stock SpawnChar(playerid, char_id)
{
	if(AccountData[playerid][IsLoggedIn] == true)
		return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already logged in!");

	forex(i, 46)
	{
		PlayerTextDrawHide(playerid, Character_Select[playerid][i]);
	}
	CancelSelectTextDraw(playerid);
	PlayerSpawn[playerid] = 1;
	if(PlayerChar[playerid][char_id][0] == EOS) return Register(playerid);

	SetPlayerName(playerid, PlayerChar[playerid][char_id]);
	StopStream(playerid);

	if(!Blacklist_Check(playerid, "name", PlayerChar[playerid][char_id]))
	{
		mysql_tquery(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Name` = '%s' LIMIT 1;", PlayerChar[playerid][char_id]), "LoadPlayerData", "d", playerid);
	}
	return 1;
}
stock Register(playerid)
{
    forex (i, 55)
	{
		PlayerTextDrawShow(playerid, RegisterPixel[playerid][i]);
	}
	SelectTextDraw(playerid, 461004191);
	return 1;
}
/*
ShowCharacterList(playerid)
{
	new frmtname[256], count, strgbg[128];
	for (new i = 0; i < MAX_CHARS; i++) if (PlayerChar[playerid][i][0] != EOS)
	{
		format(strgbg, sizeof(strgbg), ""WHITE"%s\n", PlayerChar[playerid][i]);
		strcat(frmtname, strgbg);
		count++;
	}
	if (count < MAX_CHARS)	
		strcat(frmtname, ""GREEN"+ Karakter Baru");
	ShowPlayerDialog(playerid, DIALOG_CHARLIST, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Character List", frmtname, "Select", "Exit");
	return 1;
}*/

/*HideCharacterList(playerid)
{
	forex(i, 12)
	{
		PlayerTextDrawHide(playerid, List_Character[playerid][i]);
	}

	for (new i = 0; i < MAX_CHARS; i++)
	{
		PlayerTextDrawHide(playerid, Box_Char[playerid][i]);
		PlayerTextDrawHide(playerid, Model_Char[playerid][i]);
		PlayerTextDrawHide(playerid, Name_Char[playerid][i]);
		PlayerTextDrawHide(playerid, background_nama[playerid][i]);
		PlayerTextDrawHide(playerid, Nama_CharStats[playerid]);
		PlayerTextDrawHide(playerid, TTL_CharStats[playerid]);
		PlayerTextDrawHide(playerid, Cash_CharStats[playerid]);
		PlayerTextDrawHide(playerid, Box_Spawn[playerid]);
		PlayerTextDrawHide(playerid, Slot_char[playerid]);
	}
	return 1;
}


ShowCharacterList(playerid)//Arch Point
{
    // First show the main list container
    forex(i, 12)
    {
        PlayerTextDrawShow(playerid, List_Character[playerid][i]);
    }

    new totalChar = 0;
    new slotText[120], cashText[120];
    new firstCharIndex = -1;

    // Iterate through all character slots
    for (new i = 0; i < MAX_CHARS; i++)
    {
        // First ensure all textdraws for this slot are created/initialized before showing
        Texdraw_ListChar(playerid, i);

        if (PlayerChar[playerid][i][0] != EOS)
        {
            // This is an existing character
            totalChar++;

            if (firstCharIndex == -1)
                firstCharIndex = i;

            // Set character-specific details
            PlayerTextDrawSetString(playerid, Name_Char[playerid][i], PlayerChar[playerid][i]);
            PlayerTextDrawSetPreviewModel(playerid, Model_Char[playerid][i], CharSkin[playerid][i]);
        }
        else
        {
            // This is an empty slot - set for character creation
            PlayerTextDrawSetString(playerid, Name_Char[playerid][i], "Create Character");
            PlayerTextDrawSetPreviewModel(playerid, Model_Char[playerid][i], 0);
        }

        // Always show all components of the slot regardless of whether filled or empty
        PlayerTextDrawShow(playerid, background_nama[playerid][i]);
        PlayerTextDrawShow(playerid, Box_Char[playerid][i]);
        PlayerTextDrawShow(playerid, Model_Char[playerid][i]);
        PlayerTextDrawShow(playerid, Name_Char[playerid][i]);
    }

    // Update the character count display
    format(slotText, sizeof(slotText), "%d/%d", totalChar, MAX_CHARS);
    PlayerTextDrawSetString(playerid, Slot_char[playerid], slotText);
    PlayerTextDrawShow(playerid, Slot_char[playerid]);

    // Show stats for the first character if any exist
    if (firstCharIndex != -1)
    {
        PlayerTextDrawSetString(playerid, Nama_CharStats[playerid], PlayerChar[playerid][firstCharIndex]);
        PlayerTextDrawSetString(playerid, TTL_CharStats[playerid], Chartgllahirstats[playerid][firstCharIndex]);
        
        format(cashText, sizeof(cashText), "%d$", Cashcharstats[playerid][firstCharIndex]);
        PlayerTextDrawSetString(playerid, Cash_CharStats[playerid], cashText);
    }
    else
    {
        PlayerTextDrawSetString(playerid, Nama_CharStats[playerid], "~r~No ada karakter");
        PlayerTextDrawSetString(playerid, TTL_CharStats[playerid], "-");
        PlayerTextDrawSetString(playerid, Cash_CharStats[playerid], "-");
    }

    // Always show the stats textdraws
    PlayerTextDrawShow(playerid, Nama_CharStats[playerid]);
    PlayerTextDrawShow(playerid, TTL_CharStats[playerid]);
    PlayerTextDrawShow(playerid, Cash_CharStats[playerid]);

    // Enable textdraw selection and show spawn box
    SelectTextDraw(playerid, -1);
    PlayerTextDrawShow(playerid, Box_Spawn[playerid]);
    return 1;
}
*/


forward DoubleUCPChecker(playerid);
public DoubleUCPChecker(playerid)
{
    for (new p = 0, maxp = GetPlayerPoolSize(); p < maxp; p ++) 
	{
		if (p != playerid && AccountData[p][IsLoggedIn] == true) 
		{
			if(!strcmp(AccountData[p][pUCP], AccountData[playerid][pUCP], true))
			{ // The user is expected to input a name, which is not translatable.
				SendClientMessageEx(playerid, -1, "[Anti-Double Login] UCP %s is already on the server on another platform!", AccountData[playerid][pUCP]);
				KickEx(playerid);
				return 0;
			}
		}
	}
	return 1;
}

/*functions*/
forward CheckPlayerUCP(playerid, rcc);
public CheckPlayerUCP(playerid, rcc)
{
	if(rcc != g_RaceCheck[playerid]) return KickEx(playerid);
	DoubleUCPChecker(playerid);

	for(new x = 0; x < 3; x ++)
	{
		PlayerTextDrawShow(playerid, MHRPTD[playerid][x]);
	}
	
	new frmxtdialog[255];
	if(cache_num_rows())
	{
		cache_get_field_content(0, "password", AccountData[playerid][pPassword], 65);
		cache_get_field_content(0, "salt", AccountData[playerid][pSalt], 65);
		AccountData[playerid][pVerifyCode] = cache_get_field_int(0, "verifycode");
		AccountData[playerid][pCharSlots] = cache_get_field_int(0, "char_slots");
		if(AccountData[playerid][pCharSlots] < 1) AccountData[playerid][pCharSlots] = 1;
		if(AccountData[playerid][pCharSlots] > 3) AccountData[playerid][pCharSlots] = 3;

		if(!Blacklist_Check(playerid, "name", AccountData[playerid][pUCP]))
		{
			if(strlen(AccountData[playerid][pPassword]) < 1)
			{
				format(frmxtdialog, sizeof(frmxtdialog), ""WHITE"Welcome to "MHRP"Mallu Hub Roleplay\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
				\n"WHITE"Version: "MHRP"MHRP 2026\n"YELLOW"(Please create a password to register):", AccountData[playerid][pUCP]);
				ShowPlayerDialog(playerid, DIALOG_REGISTER, DIALOG_STYLE_PASSWORD, "Register - "MHRP"Mallu Hub Roleplay", frmxtdialog, "Register", "Decline");
			}
			else
			{
			    PlayerTextDrawSetString(playerid, LoginTD[playerid][21], sprintf("%s", AccountData[playerid][pUCP]));
			    PlayerTextDrawSetString(playerid, LoginTD[playerid][27], sprintf("%s",AccountData[playerid][pLastLogin]));
			    for(new x = 0; x < 30; x ++)
				{ // The user is expected to input a name, which is not translatable.
					PlayerTextDrawShow(playerid, LoginTD[playerid][x]);
				}
				SelectTextDraw(playerid, COLOR_LOGS);
				//format(frmxtdialog, sizeof(frmxtdialog), ""WHITE"Welcome to "MHRP"Mallu Hub Roleplay\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
			//	\n"WHITE"Version: "MHRP"MHRP 2026\n"YELLOW"(Please enter your password correctly to log in):", AccountData[playerid][pUCP]);
			//	ShowPlayerDialog(playerid, DIALOG_LOGIN, DIALOG_STYLE_PASSWORD, "UCP - Login", frmxtdialog, "Input", "Exit");
			}
		}
	}
	else
	{
		new shstr[596], insertQuery[256];
		mysql_format(g_SQL, insertQuery, sizeof(insertQuery), "INSERT IGNORE INTO `playerucp` (`ucp`) VALUES ('%e')", AccountData[playerid][pUCP]);
		mysql_tquery(g_SQL, insertQuery);
		format(shstr, sizeof(shstr), ""WHITE"Welcome to "MHRP"Mallu Hub Roleplay\n"WHITE"New UCP! Create your account.\nUCP Name: "LIGHTGREEN"%s\
		\n"WHITE"Version: "MHRP"MHRP 2026\n"YELLOW"(Please create a password to register):", AccountData[playerid][pUCP]);
		ShowPlayerDialog(playerid, DIALOG_REGISTER, DIALOG_STYLE_PASSWORD, "Register - "MHRP"Mallu Hub Roleplay", shstr, "Register", "Decline");
	}
	return 1;
}

forward LoginTimerDelay(playerid);
public LoginTimerDelay(playerid)
{
	KillTimer(LoginTimer[playerid]);
	SendClientMessage(playerid, 0xFFFF00AA, "[i] You have been kicked from the server for taking too long to enter your password!");
	KickEx(playerid);
	return 1;
}

forward CheckBanUCP(playerid);
public CheckBanUCP(playerid)
{
	if(cache_num_rows())
	{
		new Reason[40], PlayerName[24], BannedName[24];
	    new banTime_Int, banDate, banIP[16];
		cache_get_value_name(0, "name", BannedName);
		cache_get_value_name(0, "admin", PlayerName);
		cache_get_value_name(0, "reason", Reason);
		cache_get_value_name(0, "ip", banIP);
		cache_get_value_name_int(0, "ban_expire", banTime_Int);
		cache_get_value_name_int(0, "ban_date", banDate);

		new currentTime = gettime();
        if(banTime_Int != 0 && banTime_Int <= currentTime) // Unban the player.
		{
			new query[248];
			mysql_format(g_SQL, query, sizeof(query), "DELETE FROM player_bans WHERE name = '%s'", AccountData[playerid][pUCP]);
			mysql_tquery(g_SQL, query);
				
			SendClientMessageEx(playerid, X11_PINK1, "[i]"WHITE" Welcome back to the City, it's been %s since you were banned.", ReturnTimelapse(banTime_Int, gettime()));
		}
		else
		{
			new query[248], PlayerIP[16], strgbg[712];
  			mysql_format(g_SQL, query, sizeof query, "UPDATE `player_bans` SET `last_activity_timestamp` = '%d' WHERE `name` = '%s'", gettime(), AccountData[playerid][pUCP]);
			mysql_tquery(g_SQL, query);
				
			AccountData[playerid][IsLoggedIn] = false;
			printf("[BANNED INFO]: Ban Getting Called on %s", AccountData[playerid][pUCP]);
			GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
			
			if(banTime_Int == 0)
			{
				format(strgbg, sizeof(strgbg), ""WHITE"Your UCP is blocked from Mallu Hub Roleplay!\n\nBased on information:\n"YELLOW"UCP Name:"WHITE" %s\n"YELLOW"IP Address:"WHITE" %s\n"YELLOW"Admin On Duty:"WHITE" %s\n"YELLOW"Block Date: "WHITE"%s\n"YELLOW"Reason:"WHITE" %s\n"YELLOW"Block Duration: "WHITE"Permanent\
				\n\n"VERONA_G"REMEMBER:"WHITE" If you want to play again and not repeat this, go to Discord: "YELLOW"discord.gg/mhrp"WHITE" then select the #req-unbanned channel", BannedName, PlayerIP, PlayerName, ReturnDate(banDate), Reason);
				ShowPlayerDialog(playerid, DIALOG_DISPLAYBANNED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- UCP Blocked", strgbg, "Exit", "");
			}
			else
			{
				format(strgbg, sizeof(strgbg), ""WHITE"Your UCP is blocked from Mallu Hub Roleplay!\n\nBased on information:\n"YELLOW"UCP Name:"WHITE" %s\n"YELLOW"IP Address:"WHITE" %s\n"YELLOW"Admin On Duty:"WHITE" %s\n"YELLOW"Block Date: "WHITE"%s\n"YELLOW"Reason:"WHITE" %s\n"YELLOW"Block Duration: "WHITE"%s\
				\n\n"VERONA_G"REMEMBER:"WHITE" If you want to play again and not repeat this, go to Discord: "YELLOW"discord.gg/mhrp"WHITE" then select the #req-unbanned channel", BannedName, PlayerIP, PlayerName, ReturnDate(banDate), Reason, RemainingTimelapse(banTime_Int));
				ShowPlayerDialog(playerid, DIALOG_DISPLAYBANNED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- UCP Blocked", strgbg, "Exit", "");
			}
  		}
	}
	return 1;
}

Function: LoadPlayerData(playerid)
{	
	cache_get_value_name_int(0, "pID", AccountData[playerid][pID]);
	cache_get_value_name(0, "Char_UCP", AccountData[playerid][pUCP], 64);
	cache_get_value_name(0, "Char_Name", AccountData[playerid][pName]);
	cache_get_value_name(0, "Char_AdminName", AccountData[playerid][pAdminname]);
	cache_get_value_name(0, "Char_Origin", AccountData[playerid][pOrigin]);
	cache_get_value_name(0, "Char_IP", AccountData[playerid][pIP]);
	cache_get_value_name_int(0, "Char_Admin", AccountData[playerid][pAdmin]);

	//the star
	cache_get_value_name_int(0, "Char_TheStars", AccountData[playerid][pTheStars]);
	cache_get_value_name_int(0, "Char_TheStarsTime", AccountData[playerid][pTheStarsTime]);

	cache_get_value_name_int(0, "Char_AdminToggle", AccountData[playerid][pTogAC]);
	cache_get_value_name_int(0, "Char_AdminPoint", AccountData[playerid][aReceivedReports]);
	cache_get_value_name_int(0, "Char_Spy", AccountData[playerid][pTogSpy]);
	cache_get_value_name_int(0, "Char_Level", AccountData[playerid][pLevel]);
	cache_get_value_name_int(0, "Char_LevelUp", AccountData[playerid][pLevelUp]);
	cache_get_value_name_int(0, "Char_Vip", AccountData[playerid][pVip]);
	cache_get_value_name_int(0, "Char_VipTime", AccountData[playerid][pVipTime]);
	cache_get_value_name(0, "Char_RegisterDate", AccountData[playerid][pRegDate]);
	cache_get_value_name(0, "Char_LastLogin", AccountData[playerid][pLastLogin]);
	cache_get_value_name_int(0, "Char_Money", AccountData[playerid][pMoney]);
	cache_get_value_name_int(0, "Char_RedMoney", AccountData[playerid][pRedMoney]);
	cache_get_value_name_int(0, "Char_BankMoney", AccountData[playerid][pBankMoney]);
	cache_get_value_name_int(0, "Char_Gopay", AccountData[playerid][pSaldoGopay]);
	cache_get_value_name_int(0, "Char_BankRek", AccountData[playerid][pBankRek]);

	cache_get_value_name(0, "Char_PhoneNum", AccountData[playerid][pPhone]);
	cache_get_value_name_int(0, "Char_Hours", AccountData[playerid][pHours]);
	cache_get_value_name_int(0, "Char_Minutes", AccountData[playerid][pMinutes]);
	cache_get_value_name_int(0, "Char_Seconds", AccountData[playerid][pSeconds]);
	cache_get_value_name_int(0, "Char_Payday", AccountData[playerid][pPaycheck]);
	cache_get_value_name_int(0, "Char_Skin", AccountData[playerid][pSkin]);
	cache_get_value_name_int(0, "Char_Gender", AccountData[playerid][pGender]);
	cache_get_value_name(0, "Char_Age", AccountData[playerid][pAge]);
	cache_get_value_name_int(0, "Char_BodyHeight", AccountData[playerid][pTinggiBadan]);	
	cache_get_value_name_int(0, "Char_BodyWeight", AccountData[playerid][pBeratBadan]);	
	cache_get_value_name_int(0, "Char_InDoor", AccountData[playerid][pInDoor]);
	cache_get_value_name_int(0, "Char_InHouse", AccountData[playerid][pInHouse]);
	cache_get_value_name_int(0, "Char_InRusun", AccountData[playerid][pInRusun]);
	cache_get_value_name_int(0, "Char_InBiz", AccountData[playerid][pInBiz]);
	cache_get_value_name_int(0, "Char_InFamily", AccountData[playerid][pInFamily]);
	cache_get_value_name_float(0, "Char_Render", AccountData[playerid][pMapSettings]);
	cache_get_value_name_int(0, "Char_RenderValue", AccountData[playerid][pMapRender]);
	cache_get_value_name_float(0, "Char_PosX", AccountData[playerid][pPosX]);
	cache_get_value_name_float(0, "Char_PosY", AccountData[playerid][pPosY]);
	cache_get_value_name_float(0, "Char_PosZ", AccountData[playerid][pPosZ]);
	cache_get_value_name_float(0, "Char_PosA", AccountData[playerid][pPosA]);
	cache_get_value_name_int(0, "Char_IntID", AccountData[playerid][pInt]);
	cache_get_value_name_int(0, "Char_WID", AccountData[playerid][pWorld]);
	cache_get_value_name_float(0, "Char_Health", AccountData[playerid][pHealth]);
	if(AccountData[playerid][pHealth] < 0.0 || AccountData[playerid][pHealth] > 100.0) AccountData[playerid][pHealth] = 100.0;

	cache_get_value_name_float(0, "Char_Armour", AccountData[playerid][pArmour]);
	cache_get_value_name_int(0, "Char_Hunger", AccountData[playerid][pHunger]);
	cache_get_value_name_int(0, "Char_Thirst", AccountData[playerid][pThirst]);
	cache_get_value_name_int(0, "Char_KnockDown", AccountData[playerid][pInjured]);
	cache_get_value_name_int(0, "Char_OnDuty", AccountData[playerid][pOnDuty]);
	cache_get_value_name_int(0, "Char_Faction", AccountData[playerid][pFaction]);
	cache_get_value_name_int(0, "Char_FactionRank", AccountData[playerid][pFactionRank]);
	cache_get_value_name_int(0, "Char_Family", AccountData[playerid][pFamily]);
	cache_get_value_name_int(0, "Char_FamilyRank", AccountData[playerid][pFamilyRank]);
	cache_get_value_name_int(0, "Char_Jail", AccountData[playerid][pJail]);
	cache_get_value_name_int(0, "Char_JailTime", AccountData[playerid][pJailTime]);
	cache_get_value_name(0, "Char_JailReason", AccountData[playerid][pJailReason]);
	cache_get_value_name(0, "Char_JailBy", AccountData[playerid][pJailBy]);
	cache_get_value_name_int(0, "Char_Arrest", AccountData[playerid][pArrest]);
	cache_get_value_name_int(0, "Char_ArrestTime", AccountData[playerid][pArrestTime]);
	cache_get_value_name_int(0, "Char_AskTime", AccountData[playerid][pAskTime]);
	cache_get_value_name_int(0, "Char_Warn", AccountData[playerid][pWarn]);
	cache_get_value_name_int(0, "Char_Job", AccountData[playerid][pJob]);
	cache_get_value_name_int(0, "Char_MowerTime", AccountData[playerid][pMowerTime]);
	cache_get_value_name_int(0, "Char_Helmet", AccountData[playerid][pHelmet]);
	cache_get_value_name_int(0, "Char_TogPM", AccountData[playerid][pTogPM]);
	cache_get_value_name_int(0, "Char_TogGlobal", AccountData[playerid][pTogGlobal]);
	
	forex(i, 13)
	{
		new zquery[256];
		format(zquery, sizeof(zquery), "Gun%d", i + 1);
		cache_get_value_name_int(0, zquery, AccountData[playerid][pGuns][i]);

		format(zquery, sizeof(zquery), "Ammo%d", i + 1);
		cache_get_value_name_int(0, zquery, AccountData[playerid][pAmmo][i]);
	}
	// cache_get_value_name_int(0, "Char_Head", AccountData[playerid][pHead]);
	// cache_get_value_name_int(0, "Char_Stomach", AccountData[playerid][pPerut]);
	// cache_get_value_name_int(0, "Char_LeftArm", AccountData[playerid][pLHand]);
	// cache_get_value_name_int(0, "Char_RightArm", AccountData[playerid][pRHand]);
	// cache_get_value_name_int(0, "Char_LeftFoot", AccountData[playerid][pLFoot]);
	// cache_get_value_name_int(0, "Char_RightFoot", AccountData[playerid][pRFoot]);
	cache_get_value_name_float(0, "Char_BackpackWeight", AccountData[playerid][pBeratItem]);
	cache_get_value_name_float(0, "Char_RusunStorage", AccountData[playerid][pRusunCapacity]);
	cache_get_value_name_float(0, "Char_warehouseStorage", AccountData[playerid][pwarehouseCapacity]);
	cache_get_value_name_int(0, "Char_DCTime", AccountData[playerid][LastSpawn]);
	cache_get_value_name_int(0, "Char_HasRusunID", AccountData[playerid][pOwnedRusun]);
	cache_get_value_name_int(0, "Char_SimA", AccountData[playerid][pSimA]);
	cache_get_value_name_int(0, "Char_SimB", AccountData[playerid][pSimB]);
	cache_get_value_name_int(0, "Char_SimC", AccountData[playerid][pSimC]);
	cache_get_value_name_int(0, "Char_SimATime", AccountData[playerid][pSimATime]);
	cache_get_value_name_int(0, "Char_SimBTime", AccountData[playerid][pSimBTime]);
	cache_get_value_name_int(0, "Char_SimCTime", AccountData[playerid][pSimCTime]);
	cache_get_value_name_int(0, "Char_WeaponLic", AccountData[playerid][pGunLic]);
	cache_get_value_name_int(0, "Char_WeaponLicTime", AccountData[playerid][pGunLicTime]);
	cache_get_value_name_int(0, "Char_HuntingLic", AccountData[playerid][pHuntingLic]);
	cache_get_value_name_int(0, "Char_HuntingLicTime", AccountData[playerid][pHuntingLicTime]);
	cache_get_value_name_int(0, "Char_Earphone", AccountData[playerid][pEarphone]);
	cache_get_value_name_int(0, "Char_Radio", AccountData[playerid][pRadio]);
	cache_get_value_name_int(0, "Char_KnockTime", AccountData[playerid][pInjuredTime]);
	cache_get_value_name_int(0, "Char_Ktp", AccountData[playerid][Ktp]);
	cache_get_value_name_int(0, "Char_HaswarehouseID", AccountData[playerid][pHaswarehouseID]);
	cache_get_value_name_int(0, "Char_warehouseRentTime", AccountData[playerid][pwarehouseRentTime]);
	cache_get_value_name_int(0, "Char_DownloadWhatsapp", AccountData[playerid][DownloadWhatsapp]);
	cache_get_value_name_int(0, "Char_DownloadGojek", AccountData[playerid][DownloadGojek]);
	cache_get_value_name_int(0, "Char_DownloadSpotify", AccountData[playerid][DownloadSpotify]);
	cache_get_value_name_int(0, "Char_DownloadTwitter", AccountData[playerid][DownloadTwitter]);

	cache_get_value_name_int(0, "Char_MaskID", AccountData[playerid][pMaskID]);
	cache_get_value_name_int(0, "Char_Uniform", AccountData[playerid][pUniform]);
	cache_get_value_name_int(0, "Char_UsingUniform", AccountData[playerid][pUsingUniform]);
	cache_get_value_name_int(0, "Char_DutyPD", AccountData[playerid][pDutyPD]);
	cache_get_value_name_int(0, "Char_DutyPemerintah", AccountData[playerid][pDutyPemerintah]);
	cache_get_value_name_int(0, "Char_DutyEms", AccountData[playerid][pDutyEms]);
	cache_get_value_name_int(0, "Char_DutyBengkel", AccountData[playerid][pDutyBengkel]);
	cache_get_value_name_int(0, "Char_DutyPedagang", AccountData[playerid][pDutyPedagang]);
	cache_get_value_name_int(0, "Char_DutyTrans", AccountData[playerid][pDutyTrans]);
	cache_get_value_name_int(0, "Char_Kompensasi", AccountData[playerid][pKompensasi]);
	cache_get_value_name_int(0, "Char_AdminHide", AccountData[playerid][pAdminHide]);
	cache_get_value_name_int(0, "Char_OwnedHouse", AccountData[playerid][pOwnedHouse]);
	cache_get_value_name_int(0, "Char_TogAutoEngine", AccountData[playerid][pTogAutoEngine]);
	cache_get_value_name_int(0, "Char_DelayTrashmaster", AccountData[playerid][pTrashmasterDelay]);
	cache_get_value_name_int(0, "Char_ClaimSP", AccountData[playerid][pClaimStarterpack]);
	cache_get_value_name_int(0, "Char_OnlineTimer", AccountData[playerid][OnlineTimer]);
	
	cache_get_value_name_int(0, "Char_SKS", AccountData[playerid][pSKS]);
	cache_get_value_name_int(0, "Char_SKSTime", AccountData[playerid][pSKSTime]);
	cache_get_value_name(0, "Char_SKSNameDoc", AccountData[playerid][pSKSNameDoc]);
	cache_get_value_name(0, "Char_SKSRankDoc", AccountData[playerid][pSKSRankDoc]);
	cache_get_value_name(0, "Char_SKSReason", AccountData[playerid][pSKSReason]);
	cache_get_value_name_int(0, "Char_SKCK", AccountData[playerid][pSKCK]);
	cache_get_value_name_int(0, "Char_SKCKTime", AccountData[playerid][pSKCKTime]);
	cache_get_value_name(0, "Char_SKCKNamePol", AccountData[playerid][pSKCKNamePol]);
	cache_get_value_name(0, "Char_SKCKRankPol", AccountData[playerid][pSKCKRankPol]);
	cache_get_value_name(0, "Char_SKCKReason", AccountData[playerid][pSKCKReason]);

	cache_get_value_name_int(0, "Char_BPJS", AccountData[playerid][pBPJS]);
	cache_get_value_name_int(0, "Char_BPJSTime", AccountData[playerid][pBPJSTime]);
	cache_get_value_name(0, "Char_BPJSLevel", AccountData[playerid][pBPJSLevel]);

	cache_get_value_name(0, "Char_VipName", AccountData[playerid][pVipNameCustom]);
	cache_get_value_name(0, "Char_CallRingtone", AccountData[playerid][phoneCallRingtone]);

	cache_get_value_name(0, "Char_TwitterPassword", AccountData[playerid][TwitterPassword]);
	cache_get_value_name(0, "Char_TwitterName", AccountData[playerid][TwitterName]);
	cache_get_value_name_int(0, "Char_Twitter", AccountData[playerid][Twitter]);
	cache_get_value_name_int(0, "Char_FriendHouse", AccountData[playerid][pFriendHouseID]);
	cache_get_value_name_int(0, "Char_SweeperDelay", AccountData[playerid][pSweeperTime]);
	cache_get_value_name_int(0, "Char_DeliveryDelay", AccountData[playerid][pDeliveryTime]);
	cache_get_value_name_int(0, "Char_ForkliftDelay", AccountData[playerid][pForkliftTime]);
	cache_get_value_name_int(0, "Char_XmasGift", AccountData[playerid][pXmasTime]);
	cache_get_value_name_int(0, "Char_SKWB", AccountData[playerid][pSKWB]);
	cache_get_value_name_int(0, "Char_SKWBTime", AccountData[playerid][pSKWBTime]);
	cache_get_value_name_int(0, "Char_NotifStyle", AccountData[playerid][pStyleNotif]);
	cache_get_value_name_int(0, "Char_AirplaneMode", AccountData[playerid][phoneAirplaneMode]);
	cache_get_value_name_int(0, "Char_HUDMode", AccountData[playerid][pHUDMode]);
	cache_get_value_name_int(0, "Char_SP", AccountData[playerid][pStarterpack]);
	cache_get_value_name_int(0, "Char_Citizen", AccountData[playerid][newCitizen]);
	cache_get_value_name_int(0, "Char_CitizenTimer", AccountData[playerid][newCitizenTimer]);
	
	for (new i; i < 17; i++)
	{
		WeaponSettings[playerid][i][Position][0] = -0.116;
		WeaponSettings[playerid][i][Position][1] = 0.189;
		WeaponSettings[playerid][i][Position][2] = 0.088;
		WeaponSettings[playerid][i][Position][3] = 0.0;
		WeaponSettings[playerid][i][Position][4] = 44.5;
		WeaponSettings[playerid][i][Position][5] = 0.0;
		WeaponSettings[playerid][i][Bone] = 1;
		WeaponSettings[playerid][i][Hidden] = false;
	}

	if(!AccountData[playerid][pMaskID])
		AccountData[playerid][pMaskID] = random(90000) + 10000;
	
	AccountData[playerid][IsLoggedIn] = true;
	AccountData[playerid][pACTime] = gettime() + 5;
	// EnablePlayerCameraTarget(playerid, true);

	new cQuery[1048];
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
	mysql_tquery(g_SQL, cQuery, "LoadPlayerInventory", "d", playerid);
	
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `weaponsettings` WHERE `Owner`=%d", AccountData[playerid][pID]);
	mysql_tquery(g_SQL, cQuery, "OnWeaponsLoaded", "d", playerid);

	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `contacts` WHERE `ID`=%d AND `contactOwner`=%d", AccountData[playerid][pID], AccountData[playerid][pID]);
	mysql_tquery(g_SQL, cQuery, "LoadPlayerContact", "d", playerid);

	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `blacklist_players` WHERE `PID` = %d", AccountData[playerid][pID]);
	mysql_tquery(g_SQL, cQuery, "LoadBlacklistInfo", "d", playerid);

	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `toys` WHERE `Owner` = '%s' LIMIT 1", AccountData[playerid][pName]);
	mysql_tquery(g_SQL, cQuery, "LoadPlayerToys", "d", playerid);

	if(gettime() > AccountData[playerid][LastSpawn])
	{
		if(AccountData[playerid][pInjured])
		{
			ResetVariableSpawn(playerid); // The user is expected to input a name, which is not translatable.

			Warning(playerid, ""RED"INFO:"WHITE" Previously you were unconscious for 15 minutes. You are in a coma");
			Warning(playerid, "All items in your bag have been lost because you were in a coma.");

			GameTextForPlayer(playerid, "~w~YOU~r~ COMA!", 8000, 4);
			
			SetPlayerHealthEx(playerid, 100.0);
			AccountData[playerid][pInjured] = 0;
			AccountData[playerid][pInjuredTime] = 0;
			Inventory_Clear(playerid);
			
			forex(i, 42) PlayerTextDrawShow(playerid, MHRPSpawn[playerid][i]);
			SelectTextDraw(playerid, -1);
			/* ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWNEXPIRED, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Select Spawn Location",
			"Titik Spawn\tDetail\tLokasi\
			\nBandara International\tAnda akan spawn di bandara\tLos Santos\
			\nPelabuhan Merak\tAnda akan spawn di pelabuhan\tOcean Docs\
			\nBandara Las Venturas\tAnda akan spawn di bandara\tLas Venturas\
			\nCarnaval\tAnda akan spawn di wahana carnaval\tSanta Maria Beach\
			\nHouse\tAnda akan spawn didepan rumah milik anda\t-\
			\nRusun\tAnda akan spawn didepan motel sewaan anda\t-", "Select", ""); */
			// ShowSpawnTextdraws(playerid);

			new rand = random(sizeof(SpawnPelabuhan));
			AccountData[playerid][pPosX] = SpawnPelabuhan[rand][0];
			AccountData[playerid][pPosY] = SpawnPelabuhan[rand][1];
			AccountData[playerid][pPosZ] = SpawnPelabuhan[rand][2];
			AccountData[playerid][pPosA] = SpawnPelabuhan[rand][3];
			SetPlayerInteriorEx(playerid, 0);
			SetPlayerVirtualWorldEx(playerid, 0);
			AccountData[playerid][playerClickSpawn] = 0;
		}
		else if(AccountData[playerid][pArrest] > 0)
		{
			SetPlayerArrest(playerid, AccountData[playerid][pArrest]);
			AccountData[playerid][playerClickSpawn] = 1;
		}
		else if(AccountData[playerid][pJail] > 0)
		{
			SpawnPlayerInJail(playerid);
			AccountData[playerid][playerClickSpawn] = 1;
		}
		else
		{
			Info(playerid, "Your last Exit time has expired by 1 hour. Please choose a spawn location again.");

			ResetVariableSpawn(playerid);
			forex(i, 42) PlayerTextDrawShow(playerid, MHRPSpawn[playerid][i]);
			SelectTextDraw(playerid, -1);
			/* ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWNEXPIRED, DIALOG_STYLE_TABLIST_HEADERS, ""MHRP"Mallu Hub Roleplay "WHITE"- Select Spawn Location",
			"Titik Spawn\tDetail\tLokasi\
			\nBandara International\tAnda akan spawn di bandara\tLos Santos\
			\nPelabuhan Merak\tAnda akan spawn di pelabuhan\tOcean Docs\
			\nBandara Las Venturas\tAnda akan spawn di bandara\tLas Venturas\
			\nCarnaval\tAnda akan spawn di wahana carnaval\tSanta Maria Beach\
			\nHouse\tAnda akan spawn didepan rumah milik anda\t-\
			\nRusun\tAnda akan spawn didepan motel sewaan anda\t-", "Select", ""); */
			// ShowSpawnTextdraws(playerid);
		}
	}
	else if(AccountData[playerid][pArrest] > 0)
	{
		SetPlayerArrest(playerid, AccountData[playerid][pArrest]);
		AccountData[playerid][playerClickSpawn] = 1;
	}
	else if(AccountData[playerid][pJail] > 0)
	{
		SpawnPlayerInJail(playerid);
		AccountData[playerid][playerClickSpawn] = 1;
	}
	else
	{
		// HideSpawnTextdraws(playerid);
		forex(i, 42) PlayerTextDrawHide(playerid, MHRPSpawn[playerid][i]);
		CancelSelectTextDraw(playerid);
		// SetPVarInt(playerid, "SpawnExpired", 1);
	}
	SetSpawnInfo(playerid, NO_TEAM, AccountData[playerid][pSkin], AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 0, 0, 0, 0, 0, 0);
	SpawnPlayer(playerid);
	Streamer_UpdateEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ]);
	
	// LoadPlayerVehicle(playerid);
	LoadPlayerJob(playerid);
	RefreshFactionMap(playerid);
	ShowHbeTextdraws(playerid);
	SetPlayerColor(playerid, COLOR_WHITE);

	Player_ToggleDisableAntiCheat(playerid, false);
	Player_ToggleAntiHealthHack(playerid, true);
	Player_ToggleTelportAntiCheat(playerid, true);
	Streamer_SetVisibleItems(STREAMER_TYPE_OBJECT, AccountData[playerid][pMapRender], playerid);
	Streamer_SetRadiusMultiplier(STREAMER_TYPE_OBJECT, AccountData[playerid][pMapSettings], playerid);
	return 1;
}
 
ResetVariableSpawn(playerid)
{
	// Variable Duty
	if(AccountData[playerid][pDutyPD] || AccountData[playerid][pDutyPemerintah] || AccountData[playerid][pDutyTrans] 
		|| AccountData[playerid][pDutyEms] || AccountData[playerid][pDutyPedagang] || AccountData[playerid][pDutyBengkel])
	{
		//AccountData[playerid][pDutyPD] = 0;
		AccountData[playerid][pDutyPemerintah] = 0;
		AccountData[playerid][pDutyEms] = 0;
		AccountData[playerid][pDutyTrans] = 0;
		AccountData[playerid][pDutyPedagang] = 0;
		AccountData[playerid][pDutyBengkel] = 0;
	}

	if(AccountData[playerid][pUsingUniform])
	{
		AccountData[playerid][pUniform] = 0;
		AccountData[playerid][pUsingUniform] = false;
		SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
	}	

	// Interior And world
	AccountData[playerid][pWorld] = 0;
	AccountData[playerid][pInt] = 0;
	AccountData[playerid][pInHouse] = -1;
	AccountData[playerid][pInDoor] = -1;
	AccountData[playerid][pInRusun] = -1;
	AccountData[playerid][pInFamily] = -1;
	AccountData[playerid][pInBiz] = -1;
	AccountData[playerid][OnlineTimer] = 0;
	return 1;
}

forward MakeRoleOffline(playerid, name[]);
public MakeRoleOffline(playerid, name[]) 
{
	if(!cache_num_rows()) 
	{
		return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Account with name %s not found!", name));
	}
	else
	{
		new RegID;
		cache_get_value_index_int(0, 0, RegID);

		new query[155];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Family`=-1, `Char_FamilyRank`=0, `Char_Faction`=0, `Char_FactionRank`=0 WHERE `pID`=%d", RegID); // The user is expected to input a name, which is not translatable.
		mysql_tquery(g_SQL, query);
		ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully removed faction status for %s", name));
	}
	return 1;
}

forward InsertPlayerName(playerid, const name[]);
public InsertPlayerName(playerid, const name[])
{
	new rows = cache_num_rows();
	if(rows > 0)
	{
		ShowPlayerDialog(playerid, DIALOG_MAKE_CHAR, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Character Creation",
		""RED"Error:"WHITE" That name is already in use by someone else!\n"WHITE"Welcome to "MHRP"Mallu Hub Roleplay\n"WHITE"Before playing, you must create your character first\nEnter a character name using only this format!\nExample: Agent_Ken, See_Ikka, etc", "Input", "Cancel");
	}
	else
	{
		SetPVarInt(playerid, "CreateName", 1);
		AccountData[playerid][pBetulNama] = 1;
		format(AccountData[playerid][pTempName], MAX_PLAYER_NAME, name);
		new AtmInfo[256];
        format(AtmInfo,1000,"%s", name);
        PlayerTextDrawSetString(playerid, RegisterPixel[playerid][28], AtmInfo);
        PlayerTextDrawShow(playerid, RegisterPixel[playerid][28]);
		format(AccountData[playerid][pUCP], 22, GetName(playerid));
		//ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, ""MHRP"Mallu Hub Roleplay "WHITE"- Date Lahir", "Mohon masukkan Date lahir sesuai format hh/bb/tttt cth: (25/09/2001)", "Input", "");
	}
	return 1;
}

forward OnPlayerRegister(playerid);
public OnPlayerRegister(playerid)
{
	if(AccountData[playerid][IsLoggedIn] == true) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your account is already logged in!");

	AccountData[playerid][pID] = cache_insert_id();
	AccountData[playerid][IsLoggedIn] = true;
	format(AccountData[playerid][pName], MAX_PLAYER_NAME, AccountData[playerid][pTempName]);
	format(AccountData[playerid][pAdminname], MAX_PLAYER_NAME, AccountData[playerid][pUCP]);
	format(AccountData[playerid][pIP], 16, ReturnIP(playerid));
	format(AccountData[playerid][pSKSNameDoc], 40, "N/A");
	format(AccountData[playerid][pSKSRankDoc], 40, "N/A");
	format(AccountData[playerid][pSKSReason], 40, "N/A");
	format(AccountData[playerid][pSKCKNamePol], 40, "N/A");
	format(AccountData[playerid][pSKCKRankPol], 40, "N/A");
	format(AccountData[playerid][pSKCKRankPol], 40, "N/A");
	format(AccountData[playerid][pBPJSLevel], 40, "N/A");

	AccountData[playerid][phoneCallRingtone][0] = EOS;
	AccountData[playerid][pHUDMode] = 1;
	AccountData[playerid][phoneAirplaneMode] = false;
	AccountData[playerid][AirdropPermission] = false;
	AccountData[playerid][pStyleNotif] = 1;
	AccountData[playerid][DownloadWhatsapp] = 0;
	AccountData[playerid][DownloadGojek] = 0;
	AccountData[playerid][DownloadSpotify] = 0;
	AccountData[playerid][DownloadTwitter] = 0;
	AccountData[playerid][pAdmin] = 0;
	AccountData[playerid][pTheStars] = 0;
	AccountData[playerid][pTheStarsTime] = 0;
	AccountData[playerid][pMapSettings] = 2.0;
	AccountData[playerid][pMapRender] = 1000;
	AccountData[playerid][pTogPM] = 1;
	AccountData[playerid][pTogGlobal] = 1;
	AccountData[playerid][pTogAC] = 1;
	AccountData[playerid][pHealth] = 100.0;
	AccountData[playerid][pArmour] = 0;
	AccountData[playerid][pLevel] = 1;
	AccountData[playerid][pLevelUp] = 1;
	AccountData[playerid][pHunger] = 100;
	AccountData[playerid][pThirst] = 100;
	AccountData[playerid][pMoney] = 6000;
	AccountData[playerid][pBankMoney] = 2000;
	AccountData[playerid][Ktp] = 0;
	AccountData[playerid][pSweeperTime] = 0;
	AccountData[playerid][pDeliveryTime] = 0;
	AccountData[playerid][pForkliftTime] = 0;
	AccountData[playerid][pMowerTime] = 0;
	AccountData[playerid][pTogAutoEngine] = 1;
	AccountData[playerid][pHuntingLic] = 0;
	AccountData[playerid][pHuntingLicTime] = 0;
	AccountData[playerid][pGunLic] = 0;
	AccountData[playerid][pGunLicTime] = 0;
	AccountData[playerid][pSimA] = 0;
	AccountData[playerid][pSimB] = 0;
	AccountData[playerid][pSimC] = 0;
	AccountData[playerid][pSimATime] = 0;
	AccountData[playerid][pSimBTime] = 0;
	AccountData[playerid][pSimCTime] = 0;
	AccountData[playerid][pEarphone] = 0;
	AccountData[playerid][pRadio] = 0;
	AccountData[playerid][pTogAutoEngine] = 1;
	AccountData[playerid][pFriendHouseID] = -1;
	AccountData[playerid][pOwnedHouse] = -1;
	AccountData[playerid][pOwnedRusun] = -1;
	AccountData[playerid][pHaswarehouseID] = -1;
	AccountData[playerid][pClaimStarterpack] = 0;
	AccountData[playerid][LastSpawn] = 0;
	AccountData[playerid][pwarehouseCapacity] = 0.0;
	AccountData[playerid][pRusunCapacity] = 0.0;
	AccountData[playerid][pMaskID] = random(90000) + 10000;
	AccountData[playerid][pSKWB] = 1;
	AccountData[playerid][pSKWBTime] = gettime() + (7 * 86400); // Seminggu
	Inventory_Clear(playerid);

	AccountData[playerid][Twitter] = 0;
	format(AccountData[playerid][TwitterName], 64, "");
	format(AccountData[playerid][TwitterPassword], 64, "");

	// AccountData[playerid][pHead] = 100;
	// AccountData[playerid][pPerut] = 100;
	// AccountData[playerid][pLHand] = 100;
	// AccountData[playerid][pRHand] = 100;
	// AccountData[playerid][pLFoot] = 100;
	// AccountData[playerid][pRFoot] = 100;

	SendClientMessage(playerid, -1, "");
	SendClientMessage(playerid, -1, "");
	SendClientMessage(playerid, -1, "");
	SendClientMessage(playerid, -1, "");
	SendClientMessage(playerid, -1, "");

	SetPVarInt(playerid, "CreateName", 0);
	SetPVarInt(playerid, "CreateAge", 0);
	SetPVarInt(playerid, "CreateWeight", 0);
	SetPVarInt(playerid, "CreateHeight", 0);
	SetPVarInt(playerid, "CreateOrigin", 0);

	// Save character creation data (Age, Gender, Height, Weight, Origin, Skin) to database
	new charDataQuery[512];
	mysql_format(g_SQL, charDataQuery, sizeof(charDataQuery), "UPDATE `player_characters` SET `Char_Age` = '%e', `Char_Gender` = %d, `Char_BodyHeight` = %d, `Char_BodyWeight` = %d, `Char_Origin` = '%e', `Char_Skin` = %d WHERE `pID` = %d",
		AccountData[playerid][pAge],
		AccountData[playerid][pGender],
		AccountData[playerid][pTinggiBadan],
		AccountData[playerid][pBeratBadan],
		AccountData[playerid][pOrigin],
		AccountData[playerid][pSkin],
		AccountData[playerid][pID]);
	mysql_tquery(g_SQL, charDataQuery);

	new query[255], rand = RandomEx(111111, 999999);
	new rekening = rand+AccountData[playerid][pID];
	mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_BankRek` FROM `player_characters` WHERE `Char_BankRek`=%d", rekening);
	mysql_tquery(g_SQL, query, "BankRekening", "id", playerid, rekening);

	new nope[128];
	format(nope, sizeof(nope), "0812%d%d%d%d%d%d%d%d", random(10), random(10), random(10), random(10), random(10), random(10), random(10), random(10));
	mysql_format(g_SQL, query, sizeof(query), "SELECT Char_PhoneNum FROM player_characters WHERE Char_PhoneNum='%s'", nope);
	mysql_tquery(g_SQL, query, "PhoneNumber", "is", playerid, nope);

	mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `blacklist_players` SET `PID` = %d", AccountData[playerid][pID]);
	mysql_tquery(g_SQL, query);	

	SetSpawnInfo(playerid, NO_TEAM, AccountData[playerid][pSkin], 1644.8318,-2286.6123,-1.1715, 0.0, 0, 0, 0, 0, 0, 0);
	SpawnPlayer(playerid);
	ShowHbeTextdraws(playerid);
	SetPlayerColor(playerid, COLOR_WHITE);
	Player_ToggleAntiHealthHack(playerid, true);
	return 1;
}

forward BankRekening(playerid, rekening);
public BankRekening(playerid, rekening)
{
	if(cache_num_rows())
	{
		// Sudah ada rekening tersebut di database
		new query[125], rand = RandomEx(111111, 999999);
		new rek = rand+AccountData[playerid][pID];
		mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_BankRek` FROM `player_characters` WHERE `Char_BankRek`=%d", rekening);
		mysql_tquery(g_SQL, query, "BankRekening", "id", playerid, rek);
		SendClientMessageEx(playerid, -1, "[i] There is an account with the same number as yours. We are searching for a new one for you...");
	}
	else 
	{
		new query[125];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_BankRek`=%d WHERE `pID`=%d", rekening, AccountData[playerid][pID]);
		mysql_tquery(g_SQL, query);
		AccountData[playerid][pBankRek] = rekening;
	}
	return 1;
}

forward PhoneNumber(playerid, phone[]);
public PhoneNumber(playerid, phone[])
{
	if(cache_num_rows() > 0)
	{
		new phones[128], query[218];
		format(phones, sizeof(phones), "0812%d%d%d%d%d%d%d%d", random(10), random(10), random(10), random(10), random(10), random(10), random(10), random(10));
		mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_PhoneNum` FROM `player_characters` WHERE `Char_PhoneNum`='%s'", phones);
		mysql_tquery(g_SQL, query, "PhoneNumber", "is", playerid, phones);
		SendClientMessageEx(playerid, -1, "[i] Someone is already using this phone number. We will find a new one for you");
	}
	else 
	{
		new query[128];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_PhoneNum`='%s' WHERE `pID`='%d'", phone, AccountData[playerid][pID]);
		mysql_tquery(g_SQL, query);
		format(AccountData[playerid][pPhone], 64, phone);
	}
	return true;
}

FUNC::_KickPlayerDelayed(playerid)
{
	Kick(playerid);
	return 1;
}

FUNC::SafeLogin(playerid)
{
	// Main Menu Features.
	SetPlayerVirtualWorld(playerid, 0);
	return 1;
}

forward a_ChangeAdminName(otherplayer, playerid, nname[]);
public a_ChangeAdminName(otherplayer, playerid, nname[])
{
	new rowcount = cache_num_rows();
	if(rowcount)
	{
		// Name Exists
		return Error(playerid, "An account with the admin name "RED"%s"WHITE" is already registered. Please use another name!.", nname);
	}
	else
	{
		new oldname[100];
		format(oldname, sizeof(oldname), AccountData[otherplayer][pAdminname]);
		format(AccountData[otherplayer][pAdminname], MAX_PLAYER_NAME, nname);

		
		new query[512];
	    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_AdminName`='%s' WHERE `pID`=%d", nname, AccountData[otherplayer][pID]);
		mysql_tquery(g_SQL, query);
		
		SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has changed the admin name of "RED"%s"ARWIN1" to "RED"%s.", AccountData[playerid][pAdminname], oldname, nname);
	}
    return 1;
}

FUNC::CheckPlayerIP(playerid, zplayerIP[])
{
	new count = cache_num_rows(), datez, line[248], tstr[64], lstr[128];
	if(count)
	{
		datez = 0;
 		line = "";
 		format(line, sizeof(line), "Names matching IP: %s:\n\n", zplayerIP);
 		for(new i = 0; i != count; i++)
		{
			// Get the name  ache and append it to the dialog content
			cache_get_value_index(i, 0, lstr);
			strcat(line, lstr);
			datez ++;

			if(datez == 5)
				strcat(line, "\n"), datez = 0;
			else
				strcat(line, "\t\t");
		}

		tstr = "{ACB5BA}Aliases for {70CAFA}", strcat(tstr, zplayerIP);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, tstr, line, "Close", "");
	}
	else
 	{
		Error(playerid, "No other accounts from this IP!");
	}
	return 1;
}

FUNC::CheckPlayerIP2(playerid, zplayerIP[])
{
	new rows = cache_num_rows(), datez, line[248], tstr[64], lstr[128];
	if(!rows)
	{
		Error(playerid, "No other accounts from this IP!");
	}
	else
 	{
 		datez = 0;
 		line = "";
 		format(line, sizeof(line), "Names matching IP: %s:\n\n", zplayerIP);
 		for(new i = 0; i != rows; i++)
		{
			// Get the name from the cache and append it to the dialog content
			cache_get_value_index(i, 0, lstr);
			strcat(line, lstr);
			datez ++;

			if(datez == 5)
				strcat(line, "\n"), datez = 0;
			else
				strcat(line, "\t\t");
		}

		tstr = "{ACB5BA}Aliases for {70CAFA}", strcat(tstr, zplayerIP);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, tstr, line, "Close", "");
	}
	return 1;
}

forward OnOBanQueryData(adminid, UCPToBan[], banReason[], banTime);
public OnOBanQueryData(adminid, UCPToBan[], banReason[], banTime)
{
	if(!cache_num_rows())
	{
		ShowTDN(adminid, NOTIFICATION_ERROR, sprintf("Account %s not found", UCPToBan));
	}
	else 
	{
		new datez, PlayerIP[16];
		cache_get_value_index(0, 0, PlayerIP);
		if(banTime != 0)
		{
			datez = gettime() + (banTime * 86400);
			SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has banned (offline) the account: %s for %d days", AccountData[adminid][pAdminname], UCPToBan, banTime);
			SendClientMessageToAllEx(-1, "~> %s", banReason);
		}
		else 
		{
			SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has permanently banned (offline) the account: %s.", AccountData[adminid][pAdminname], UCPToBan);
			SendClientMessageToAllEx(-1, "~> %s", banReason);
		}
		new twsmk[512];
		mysql_format(g_SQL, twsmk, sizeof(twsmk), "INSERT INTO player_bans (name, ip, admin, reason, ban_date, ban_expire) VALUES ('%s', '%s', '%s', '%s', UNIX_TIMESTAMP(), %d)", UCPToBan, PlayerIP, AccountData[adminid][pAdminname], banReason, datez);
		mysql_tquery(g_SQL, twsmk);
	}
	return 1;
}

FUNC::SeretUpdate(playerid, target)
{
	if(AccountData[target][pDragged])
	{
		static
        Float:fX,
        Float:fY,
        Float:fZ,
        Float:fAngle;

        GetPlayerPos(playerid, fX, fY, fZ);
        GetPlayerFacingAngle(playerid, fAngle);

        fX -= 3.0 * floatsin(-fAngle, degrees);
        fY -= 3.0 * floatcos(-fAngle, degrees);

        SetPlayerPos(target, fX, fY, fZ);
        SetPlayerInterior(target, GetPlayerInterior(playerid));
        SetPlayerVirtualWorld(target, GetPlayerVirtualWorld(playerid));
		ApplyAnimation(target,"PED","WALK_civi",4.1,1,1,1,1,1);
	}
	return 1;
}

//Server Timer
FUNC::pCountDown()
{
	Count--;
	if(0 >= Count)
	{
		Count = -1;
		KillTimer(countTimer);
		foreach(new ii : Player)
		{
 			if(showCD[ii] == 1)
   			{
   				GameTextForPlayer(ii, "~w~GO~r~!~g~!~b~!", 2500, 6);
   				PlayerPlaySound(ii, 1057, 0, 0, 0);
   				showCD[ii] = 0;
   				if(IsPlayerInEvent(ii) == 1)
   				{
   					// TogglePlayerControllable(ii, 1);
   				}
			}
		}
	}
	else
	{
		foreach(new ii : Player)
		{
 			if(showCD[ii] == 1)
   			{
				GameTextForPlayer(ii, CountText[Count-1], 2500, 6);
				PlayerPlaySound(ii, 1056, 0, 0, 0);
   			}
		}
	}
	return 1;
}

/* Other Functions */

/*FUNC::SetVehicleToUnfreeze(playerid, vehicleid, Float:x, Float:y, Float:z, Float:a)
{
    if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z))
        return 0;

    AccountData[playerid][pFreeze] = 0;
    SetVehiclePos(vehicleid, x, y, z);
	SetVehicleZAngle(vehicleid, a);
    TogglePlayerControllable(playerid, 1);
    return 1;
}*/

stock IsPlayerNearPlayer(playerid, targetid, Float:radius)
{
    static
        Float:fX,
        Float:fY,
        Float:fZ;

    GetPlayerPos(targetid, fX, fY, fZ);

    return (GetPlayerInterior(playerid) == GetPlayerInterior(targetid) && GetPlayerVirtualWorld(playerid) == GetPlayerVirtualWorld(targetid)) && IsPlayerInRangeOfPoint(playerid, radius, fX, fY, fZ);
}
stock GetCapacity(playerid)
{
	return floatround(AccountData[playerid][pBeratItem]);
}

stock GetHealth(playerid)
{
	new Float:health;
	GetPlayerHealth(playerid, health);
	return floatround(health);
}

stock GetArmor(playerid)
{
	new Float:armor;
 	GetPlayerArmour(playerid, armor);
	return floatround(armor);
}

stock GetName(playerid)
{
	new name[MAX_PLAYER_NAME + 1];
 	GetPlayerName(playerid,name,sizeof(name));
	return name;
}

forward CheckUCP(playerid, nameucp[]);
public CheckUCP(playerid, nameucp[])
{
	new count = cache_num_rows(), datez, line[248], tstr[64], lstr[128];
	if(count)
	{
		datez = 0;
 		line = "";
 		format(line, sizeof(line), "List of owned characters:\n\n", nameucp);
 		for(new i = 0; i != count; i++)
		{
			// Get the name  ache and append it to the dialog content
			cache_get_value_index(i, 0, lstr);
			strcat(line, lstr);
			datez ++;

			if(datez == 5)
				strcat(line, "\n"), datez = 0;
			else
				strcat(line, "\n");
		}

		tstr = ""MHRP"Mallu Hub Roleplay"WHITE"- UCP: {FFFF00}", strcat(tstr, nameucp);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, tstr, line, "Close", "");
	}
	else
 	{
		Error(playerid, "UCP %s not found", nameucp);
	}
	return 1;
}

forward FactDutyHour(playerid);
public FactDutyHour(playerid)
{
	if(!AccountData[playerid][pDutyPD] && !AccountData[playerid][pDutyEms] && !AccountData[playerid][pDutyPemerintah]
		&& !AccountData[playerid][pDutyTrans] && !AccountData[playerid][pDutyBengkel] && !AccountData[playerid][pDutyPedagang])
	{
		return KillTimer(AccountData[playerid][pDutyTimer]);
	}

	AccountData[playerid][pFactDutyTimer] += 1;
	if(AccountData[playerid][pFactDutyTimer] == 3600)
	{
		AccountData[playerid][pBankMoney] += 1000;
		AccountData[playerid][pFactDutyTimer] = 0;
		Info(playerid, "You received your 1-hour duty pay from the government, which was directly deposited into your bank account: "GREEN"$1000");
		GameTextForPlayer(playerid, "+ 5,000 XP", 2000, 1);
		GivePlayerXP(playerid, 5000);
	}
	return 1;
}

forward FireUp(playerid);
public FireUp(playerid)
{
	PlayerPlayNearbySound(playerid, 17705);
	MoveDynamicObject(FireworkObject[playerid], GetPVarFloat(playerid, "FireX"), GetPVarFloat(playerid, "FireY"), GetPVarFloat(playerid, "FireZ") + 50.0, 20.0, 90.0, 0.0, 0.0);
	SetTimerEx("FireDuar", 2500, false, "d", playerid);
	return 1;
}

FUNC::FireDuar(playerid)
{
	KillTimer(FireworkTimer[playerid]);
	FireworkTimer[playerid] = -1;
	CreateExplosion(GetPVarFloat(playerid, "FireX"), GetPVarFloat(playerid, "FireY"), GetPVarFloat(playerid, "FireZ") + 50.0, 0, 15.0);
	PlayerPlayNearbySound(playerid, 17003);
	if(DestroyDynamicObject(FireworkObject[playerid])) 
		FireworkObject[playerid] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
	return 1;
}
forward UsingDokterLokal(playerid); 
public UsingDokterLokal(playerid)
{
	if(!IsPlayerConnected(playerid))
	{
		KillTimer(AccountData[playerid][DokterLokalTimer]);
		AccountData[playerid][DokterLokalTimer] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		return 0;
	}

	if(!AccountData[playerid][pInjured])
	{
		KillTimer(AccountData[playerid][DokterLokalTimer]);
		AccountData[playerid][DokterLokalTimer] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);
		ShowTDN(playerid, NOTIFICATION_ERROR, "You are not unconscious!");
		return 0;
	}

	if(AccountData[playerid][ActivityTime] >= 15)
	{
		KillTimer(AccountData[playerid][DokterLokalTimer]);
		AccountData[playerid][DokterLokalTimer] = -1;
		AccountData[playerid][ActivityTime] = 0;
		HideProgressBar(playerid);

		ClearAnimations(playerid, 1);
		StopLoopingAnim(playerid);
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);

		AccountData[playerid][pInjured] = 0;
		AccountData[playerid][pInjuredTime] = 0;
		SetPlayerHealthEx(playerid, 100.0);
		
		TakePlayerMoneyEx(playerid, 2000);
		ShowItemBox(playerid, "Removed $2000", "Money", 1212);
	}
	else
	{
		AccountData[playerid][ActivityTime] ++;
		for(new i; i < 21; i++) PlayerTextDrawHide(playerid, DeathTD[playerid][i]);
		static Float:progressvalue;
		progressvalue = AccountData[playerid][ActivityTime]*103/15;
		PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
		PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
		return 0;
	}
	return 1;
}

stock LoadServerPickup()
{
	static strings[598];
	format(strings, sizeof(strings), "Welcome to "MHRP"Mallu Hub Roleplay\n"YELLOW"'/help'"WHITE" -> Instructions & help.\n"YELLOW"'/ask'"WHITE" -> Only for asking about the server & features.\n"YELLOW"'/report"WHITE" -> Report bugs or players who break the rules.");
	CreateDynamicPickup(1239, 23, 2756.3777, -2447.4297, 13.7050, -1, -1, -1, 10.0);
	CreateDynamicPickup(1239, 23, 1692.4619, -2325.5718, 13.5469, -1, -1, -1, 10.0);
	CreateDynamicPickup(1239, 23, 1682.6135, 1444.3638, 10.7720, -1, -1, -1, 10.0);
	CreateDynamic3DTextLabel(strings, -1, 2756.3777, -2447.4297, 13.7050 + 1.2, 8.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
	CreateDynamic3DTextLabel(strings, -1, 1692.4619, -2325.5718, 13.5469 + 1.2, 8.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
	CreateDynamic3DTextLabel(strings, -1, 1682.6135, 1444.3638, 10.7720 + 1.2, 8.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);

	format(strings, sizeof(strings), ""MHRP"[Mount Chilliad Skydiving Point]\n\n"YELLOW"`/skydive`"WHITE"-> Start skydiving.\n"WHITE"[Price]:"GREEN"$50");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, -2237.6846, -1743.9290, 480.8447 + 0.25, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
	CreateDynamicPickup(1310, 23, -2237.6846, -1743.9290, 480.8447, -1, -1, -1, 15.0); // Skydive
	
	CreateDynamic3DTextLabel(""GRAY"[Federal Gate Point]\n"WHITE"Press "YELLOW"Horn"WHITE" here to open the Gate.", -1, 135.5095, 1938.0144, 18.9363 + 0.1, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);// federal
    CreateDynamic3DTextLabel(""GRAY"[Federal Gate Point]\n"WHITE"Press "YELLOW"Horn"WHITE" here to open the Gate.", -1, 135.0618, 1945.4528, 19.0004 + 0.1, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);// federal
	printf("[Counting Server Objects]: Total number of server objects loaded: %d.", CountDynamicObjects());
}

task MarketPriceUpdate[3600000]()
{
	ChangeMPrice();
	return 1;
}

task GlobalTimeRusun[1000]()
{
	UpdateRusunTime();
	return 1;
}

forward ChangeMPrice();
public ChangeMPrice()
{
	OldTembagaPrice = TembagaPrice;
	OldBesiPrice = BesiPrice;
	OldEmasPrice = EmasPrice;
	OldBerlianPrice = BerlianPrice;
	OldMaterialPrice = MaterialPrice;
	OldAlumuniumPrice = AlumuniumPrice;
	OldRubberPrice = RubberPrice;
	OldKacaPrice = KacaPrice;
	OldBajaPrice = BajaPrice;
	OldAyamKemasPrice = AyamKemasPrice;
	OldSusuOlahPrice = SusuOlahPrice;
	OldPakaianPrice = PakaianPrice;
	OldKayuKemasPrice = KayuKemasPrice;
	OldGasPrice = GasPrice;

	TembagaPrice = RandomEx(3, 13);
	BesiPrice = RandomEx(5, 15);
	EmasPrice = RandomEx(10, 21);
	BerlianPrice = RandomEx(100, 205);
	MaterialPrice = RandomEx(5, 17);
	AlumuniumPrice = RandomEx(13, 25);
	RubberPrice = RandomEx(5, 15);
	KacaPrice = RandomEx(6, 18);
	BajaPrice = RandomEx(10, 23);
	AyamKemasPrice = RandomEx(13, 23);
	SusuOlahPrice = RandomEx(13, 23);
	PakaianPrice = RandomEx(11, 33);
	KayuKemasPrice = RandomEx(19, 33);
	GasPrice = RandomEx(10, 25);
	SendClientMessageToAll(-1, "[i] Market prices have changed, use '/mprice' to see the latest selling prices");
	return 1; 
}

Function: UpdateRusunTime()
{
	new currentTime = gettime();

	if(currentTime >= g_RusunTime)
	{
		foreach(new rsid : Rusun)
		{
			new playerName[24];
			foreach(new player : Player) if (IsPlayerConnected(player))
			{
				GetPlayerName(player, playerName, MAX_PLAYER_NAME);

				if(strfind(AccountData[player][pName], playerName, true) != -1)
				{
					AccountData[player][pOwnedRusun] = -1;
				}
			}
			mysql_tquery(g_SQL, sprintf("UPDATE `player_characters` SET `Char_HasRusunID`=-1 WHERE `pID`=%d", RusunData[rsid][rusunOwnerID]));

			format(RusunData[rsid][rusunOwner], 32, "N/A");
			RusunData[rsid][rusunOwnerID] = 0;
			Rusun_Refresh(rsid);
			Rusun_Save(rsid);

			g_RusunTime = currentTime + (30 * 86400);

			new query[258];
			mysql_format(g_SQL, query, sizeof(query), "UPDATE `stuffs` SET `globaltime_rusun`=%d WHERE `ID`=0", g_RusunTime);
			mysql_tquery(g_SQL, query);
		}
	}
	return 1;
}

ptask GiveGovermentAllowance[900000](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;
		
	if(GetPlayerVIPLevel(playerid) == 1)
	{
		AccountData[playerid][pBankMoney] += 100; // The user is expected to input a number, which is not translatable.
		ShowTDN(playerid, NOTIFICATION_INFO, "You received a government allowance of ~g~$100");
		Info(playerid, "You are a Yellow Ranger VIP user, you get an additional 25 XP.");
		GivePlayerXP(playerid, 25);
		PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
	}
	else if(GetPlayerVIPLevel(playerid) == 2)
	{
		AccountData[playerid][pBankMoney] += 150;
		ShowTDN(playerid, NOTIFICATION_INFO, "You received a government allowance of ~g~$150");
		Info(playerid, "You are a Green Ranger VIP user, you get an additional 55 XP.");
		GivePlayerXP(playerid, 55);
		PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
	}
	else if(GetPlayerVIPLevel(playerid) == 3)
	{
		AccountData[playerid][pBankMoney] += 350;
		ShowTDN(playerid, NOTIFICATION_INFO, "You received a government allowance of ~g~$350");
		Info(playerid, "You are a Red Ranger VIP user, you get an additional 100 XP.");
		GivePlayerXP(playerid, 100);
		PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
	}
	else 
	{
		AccountData[playerid][pBankMoney] += 50; // The user is expected to input a number, which is not translatable.
		ShowTDN(playerid, NOTIFICATION_INFO, "You received a government allowance of ~g~$50");
		PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
		GivePlayerXP(playerid, 2);
	}
	return 1;
}

Function: DestroyLabelOut(playerid)
{
	KillTimer(labelDisconnectTimer[playerid]);
	labelDisconnectTimer[playerid] = -1;

	if(DestroyDynamic3DTextLabel(labelDisconnect[playerid]))
		labelDisconnect[playerid] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

	return 1;
}

forward HidePlayerFooter(playerid);
public HidePlayerFooter(playerid)
{
	if(!AccountData[playerid][pShowFooter])
		return 0;
	
	AccountData[playerid][pShowFooter] = false;
	KillTimer(AccountData[playerid][pFooterTimer]);
	AccountData[playerid][pFooterTimer] = 0;
	return PlayerTextDrawHide(playerid, TDFooter[playerid]);
}

forward HidePlayerWarning(playerid);
public HidePlayerWarning(playerid)
{
	if(!ShowWarning[playerid])
		return 0;
	
	ShowWarning[playerid] = false;
	KillTimer(WarningTimer[playerid]);
	WarningTimer[playerid] = 0;
	for(new i = 0; i < 10; i++) {
		TextDrawHideForPlayer(playerid, NXRP_Warning[i]);
	}
	return 1;
}

Blacklist_Check(playerid, const type[], target[])
{
	new Cache:execute;

	execute = mysql_query(g_SQL, sprintf("SELECT * FROM `player_bans` WHERE `%s` = '%s' LIMIT 1;", type, target));

	new date, time, strgbg[1056];
	new reason[128], ip[16], username[MAX_PLAYER_NAME], banby[MAX_PLAYER_NAME];

	if(cache_num_rows())
	{
		time = cache_get_field_int(0, "ban_expire");
		date = cache_get_field_int(0, "ban_date");

		cache_get_field_content(0, "ip", ip);
		cache_get_field_content(0, "name", username);
		cache_get_field_content(0, "admin", banby);
		cache_get_field_content(0, "reason", reason);

		new currentTime = gettime();
		if(time != 0 && time <= currentTime) // melepas status banned akun
		{
			new pbanname[MAX_PLAYER_NAME];
			GetPlayerName(playerid, pbanname, MAX_PLAYER_NAME);
			AccountData[playerid][IsLoggedIn] = false;
			Blacklist_RemoveBan(pbanname);
			Info(playerid, "The server has automatically unbanned this account. Do not repeat the same offense.");

			mysql_tquery(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Name` = '%s' LIMIT 1;", pbanname), "LoadPlayerData", "d", playerid);
		}
		else
		{
			new PlayerIP[16];
			GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
			mysql_tquery(g_SQL, sprintf("UPDATE `player_bans` SET `last_activity_timestamp` = '%d' WHERE `name` = '%s'", gettime(), AccountData[playerid][pUCP]));
				
			AccountData[playerid][IsLoggedIn] = false;
			printf("[BANNED INFO]: Ban Getting Called on %s", AccountData[playerid][pUCP]);
			GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP)); // The user is expected to input a name, which is not translatable.
			SendClientMessage(playerid, X11_DARKRED, "[i] Your UCP is blocked from the server.");

			if(!time)
			{
				format(strgbg, sizeof(strgbg), ""WHITE"Your UCP is blocked from Mallu Hub Roleplay!\n\nBased on information:\n"YELLOW"UCP Name:"WHITE" %s\n"YELLOW"IP Address:"WHITE" %s\n"YELLOW"Admin On Duty:"WHITE" %s\n"YELLOW"Block Date: "WHITE"%s\n"YELLOW"Reason:"WHITE" %s\n"YELLOW"Block Duration: "WHITE"Permanent\
				\n\n"VERONA_G"REMEMBER:"WHITE" If you want to play again and not repeat this, go to Discord: "YELLOW"discord.gg/mhrp"WHITE" then select the #req-unbanned channel", username, PlayerIP, banby, ReturnDate(date), reason);
				ShowPlayerDialog(playerid, DIALOG_DISPLAYBANNED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- UCP Blocked", strgbg, "Exit", "");
			}
			else
			{
				format(strgbg, sizeof(strgbg), ""WHITE"Your UCP is blocked from Mallu Hub Roleplay!\n\nBased on information:\n"YELLOW"UCP Name:"WHITE" %s\n"YELLOW"IP Address:"WHITE" %s\n"YELLOW"Admin On Duty:"WHITE" %s\n"YELLOW"Block Date: "WHITE"%s\n"YELLOW"Reason:"WHITE" %s\n"YELLOW"Block Duration: "WHITE"%s\
				\n\n"VERONA_G"REMEMBER:"WHITE" If you want to play again and not repeat this, go to Discord: "YELLOW"discord.gg/mhrp"WHITE" then select the #req-unbanned channel", username, PlayerIP, banby, ReturnDate(date), reason, RemainingTimelapse(time));
				ShowPlayerDialog(playerid, DIALOG_DISPLAYBANNED, DIALOG_STYLE_MSGBOX, ""MHRP"Mallu Hub Roleplay "WHITE"- UCP Blocked", strgbg, "Exit", "");
			}
		}
		// KickEx(playerid);
		return 1;
	}

	cache_delete(execute);
	return 0;
}

SQL_ReturnEscaped(const string[])
{
    new entry[256];
    mysql_escape_string(string, entry, sizeof(entry));
    return entry;
}

Blacklist_RemoveBan(const username[])
{
	mysql_tquery(g_SQL, sprintf("DELETE FROM `player_bans` WHERE `name` = '%s';", SQL_ReturnEscaped(username)));
	return 1;
}

Blacklist_UCPExists(const type[], const target[])
{
	new Cache:execute;

	execute = mysql_query(g_SQL, sprintf("SELECT `%s` FROM `player_characters` WHERE `%s` = '%s' LIMIT 1;", type, type, target));

	if(cache_num_rows()) {
		cache_delete(execute);
		return 1;
	}
	cache_delete(execute);
	return 0;
}

Blacklist_Exists(const type[], const target[])
{
	new Cache:execute;

	execute = mysql_query(g_SQL, sprintf("SELECT `%s` FROM `player_bans` WHERE `%s` = '%s' LIMIT 1;", type, type, target));

	if(cache_num_rows()) {
		cache_delete(execute);
		return 1;
	}
	cache_delete(execute);
	return 0;
}

FUNC::WeatherRotator()
{
	new index = Random(sizeof(g_aWeatherRotations));

	SetWeather(g_aWeatherRotations[index]);
	WorldWeather = g_aWeatherRotations[index];
}
