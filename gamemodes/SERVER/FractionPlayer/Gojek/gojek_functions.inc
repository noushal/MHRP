#include <YSI\y_hooks>
static const GojekRank[7][] = {
	"N/A",
	"Intern",
	"Junior",
	"Senior",
	"Treasurer",
	"Assistant Boss",
	"Gojek Boss"
};
enum e_stuffgojek
{
	STREAMER_TAG_AREA:GojekDuty,
	STREAMER_TAG_AREA:GojekLocker,
	STREAMER_TAG_AREA:GojekGarage,
	STREAMER_TAG_AREA:GojekDesk,
	STREAMER_TAG_AREA:GojekBrankas,

	Float:GojekGaragePOS[3],
	Float:GojekSpawnPOS[4]
};
new Gojek_Stuff[e_stuffgojek];
new Gojek_Object[MAX_PLAYERS][5];

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
	if(AccountData[playerid][pFaction] == FACTION_RIDE_HAILING)
	{
		if(areaid == Gojek_Stuff[GojekDuty])
		{
			if(!AccountData[playerid][pDutyGojek])
			{
				ShowKey(playerid, " ~g~On Duty", "Y");
			}
			else 
			{
				ShowKey(playerid, " ~r~Off Duty", "Y");
			}
		}

		if(areaid == Gojek_Stuff[GojekLocker] && AccountData[playerid][pDutyGojek])
		{
			ShowKey(playerid, "Gojek Locker", "Y");
		}

		if(areaid == Gojek_Stuff[GojekGarage] && AccountData[playerid][pDutyGojek])
		{
			ShowKey(playerid, "Gojek Garage", "Y");
		}

		if(areaid == Gojek_Stuff[GojekDesk] && AccountData[playerid][pDutyGojek])
		{
			ShowKey(playerid, "Gojek Desk", "Y");
		}

		if(areaid == Gojek_Stuff[GojekBrankas] && AccountData[playerid][pDutyGojek])
		{
			ShowKey(playerid, "Gojek Safe", "Y");
		}
	}
	return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
	if(areaid == Gojek_Stuff[GojekDuty])
	{
		HideShortKey(playerid);
	}

	if(areaid == Gojek_Stuff[GojekLocker])
	{
		HideShortKey(playerid);
	}

	if(areaid == Gojek_Stuff[GojekGarage])
	{
		HideShortKey(playerid);
	}

	if(areaid == Gojek_Stuff[GojekDesk])
	{
		HideShortKey(playerid);
	}

	if(areaid == Gojek_Stuff[GojekBrankas])
	{
		HideShortKey(playerid);
	}
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
	{
		if(AccountData[playerid][pFaction] == FACTION_RIDE_HAILING)
		{
			if(IsPlayerInDynamicArea(playerid, Gojek_Stuff[GojekDuty]))
			{
				if(!AccountData[playerid][pDutyGojek])
				{
					AccountData[playerid][pDutyGojek] = true;
					ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~g~On Duty");
				}
				else 
				{
					AccountData[playerid][pDutyGojek] = false;
					ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~r~Off Duty");
				}
                AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "i", playerid);
				RefreshFactionMap(playerid);
			}

			if(IsPlayerInDynamicArea(playerid, Gojek_Stuff[GojekBrankas]) && AccountData[playerid][pDutyGojek])
			{
				ShowPlayerDialog(playerid, DIALOG_GOJVAULT, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
				"Store Item\n"GRAY"Retrieve Item", "Select", "Cancel");
			}

			if(IsPlayerInDynamicArea(playerid, Gojek_Stuff[GojekLocker]) && AccountData[playerid][pDutyGojek])
			{
				ShowPlayerDialog(playerid, DIALOG_GOJEK_LOCKER, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Locker", 
				"Civilian Clothes\n"GRAY"Work Clothes", "Select", "Cancel");
			}

			if(IsPlayerInDynamicArea(playerid, Gojek_Stuff[GojekDesk]) && AccountData[playerid][pDutyGojek])
			{
				if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Treasurer rank required to access the desk!");

				ShowPlayerDialog(playerid, DIALOG_BOSDESK_GOJEK, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Bos Desk",
				"Invite\ 
				\n"GRAY"Manage Position\ 
				\nKick\ 
				\n"GRAY"View Members\ 
				\nFinancial Balance\ 
				\n"GRAY"Deposit\ 
				\nWithdraw", "Select", "Cancel");
			}

			if(IsPlayerInRangeOfPoint(playerid, 2.0, Gojek_Stuff[GojekGaragePOS][0], Gojek_Stuff[GojekGaragePOS][1], Gojek_Stuff[GojekGaragePOS][2]) && AccountData[playerid][pDutyGojek])
			{
				ShowPlayerDialog(playerid, DIALOG_GOJEK_GARAGE, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Garage",
				"Take Out Vehicle\ 
				\n"GRAY"Store Vehicle\ 
				\nBuy Vehicle\ 
				\n"GRAY"Delete Vehicle", "Select", "Cancel");
			}
		}
	}
	return 1;
}

VarsDoorGojek()
{
	Gojek_Stuff[GojekDuty] = CreateDynamicSphere(1526.4541,-2162.7046,13.5798, 2.0, -1, -1, -1);
	Gojek_Stuff[GojekLocker] = CreateDynamicSphere(1492.7103,-2178.9375,13.5788, 2.0, -1, -1, -1);
	Gojek_Stuff[GojekGarage] = CreateDynamicSphere(1501.3788,-2182.6367,13.5669, 2.0, -1, -1, -1);
	Gojek_Stuff[GojekDesk] = CreateDynamicSphere(1494.7322,-2180.8149,19.3028, 2.0, -1, -1, -1);
	Gojek_Stuff[GojekBrankas] = CreateDynamicSphere(1491.5472,-2176.1311,13.5788, 2.0, -1, -1, -1);

	Gojek_Stuff[GojekGaragePOS][0] = 1501.3788;
	Gojek_Stuff[GojekGaragePOS][1] = -2182.6367;
	Gojek_Stuff[GojekGaragePOS][2] = 13.5669;
	
	Gojek_Stuff[GojekSpawnPOS][0] = 1503.1768;
	Gojek_Stuff[GojekSpawnPOS][1] = -2173.6721;
	Gojek_Stuff[GojekSpawnPOS][2] = 13.3105;
	Gojek_Stuff[GojekSpawnPOS][3] = 269.7935;
}

hook OnGameModeInit()
{
	VarsDoorGojek();
	return 1;
}

DialogPages:GojekSetRank(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Assistant Boss rank required to access the Boss Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 7 ORDER BY `Char_FactionRank` DESC");
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
        cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set a position for a rank higher than yours!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_GOJEK, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position",
		"Please select the position to be set (enter numbers only):\ 
		\n1. Intern\ 
		\n2. Junior\ 
		\n3. Senior\ 
		\n4. Treasurer\ 
		\n5. Assistant Boss\ 
		\n6. Gojek Boss", "Set", "Cancel");
    }
    return 1;
}

DialogPages:GojekKickMember(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Assistant Boss rank required to access the Boss Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 7 ORDER BY `Char_FactionRank` DESC");
    if(cache_num_rows())
    {
        new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

        cache_get_value_name_int(listitem, "pID", pidrow);
        cache_get_value_name(listitem, "Char_Name", fckname);
        cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
        cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot kick a rank higher than yours!");

        /* Vehicle pribadi yg milik faction di cek*/
        new strgbg[158];
        mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 7", pidrow);
        mysql_tquery(g_SQL, strgbg);

        foreach(new i : Player)
        {
            if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
            {
                AccountData[i][pFaction] = 0;
                AccountData[i][pFactionRank] = 0;

                //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik dihapus
                foreach(new pvid : PvtVehicles)
                {
                    if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                    {
                        if(PlayerVehicle[pvid][pVehFaction] == FACTION_RIDE_HAILING)
                        {
                            PlayerVehicle[pvid][pVehExists] = false;

                            if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                            {
                                DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                                SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                                DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                                PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                            }

                            Iter_SafeRemove(PvtVehicles, pvid, pvid);
                        }
                    }
                }
                if(AccountData[i][pDutyGojek])
                    AccountData[i][pDutyGojek] = false;
				if(AccountData[i][pUsingUniform])
					AccountData[i][pUsingUniform] = false;
				SetPlayerSkin(i, AccountData[i][pSkin]);
				RefreshFactionMap(i);
                ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the Gojek faction!");
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "You have successfully kicked a member:\n \
        Name: %s\n\
        Rank: %s\n\
        Last Online: %s", fckname, GojekRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Member",
        kckstr, "Close", "");

		AccountData[playerid][pTempSQLFactMemberID] = -1;
        AccountData[playerid][pTempSQLFactRank] = 0;
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	switch(dialogid)
	{
		case DIALOG_BOSDESK_GOJEK:
		{
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Treasurer rank required to access the desk!");
			switch(listitem)
			{
				case 0:
				{
					new frmxt[522], count = 0;

					foreach(new i : Player) if(i != playerid) if(IsPlayerNearPlayer(playerid, i, 1.5))
					{
						format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
						NearestPlayer[playerid][count++] = i;
					}

					if(count == 0)
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Invite",
						"There are no players nearby!", "Close", "");
					}

					ShowPlayerDialog(playerid, DIALOG_GOJEK_INVITECONF, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Invite", frmxt, "Select", "Cancel");
				}
				case 1:
				{
					mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 7 ORDER BY Char_FactionRank DESC");

					new rows = cache_num_rows();
					if(rows)
					{
						new fckname[64], fckrank, fcklastlogin[30];

						AddDialogListitem(playerid, "Name\tRank\tLast Online");
						for(new i; i < rows; ++i)
						{
							cache_get_value_name(i, "Char_Name", fckname);
							cache_get_value_name_int(i, "Char_FactionRank", fckrank);
							cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

							AddDialogListitem(playerid, "%s\t%s\t%s", fckname, GojekRank[fckrank], fcklastlogin);
						}
						ShowPlayerDialogPages(playerid, "GojekSetRank", DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Set Position", "Select", "Cancel", 15, ""GREEN">> Next", ""ORANGE"<< Back");
					}
					else 
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Set Position", "No Gojek Members!", "Close", "");
					}
				}
				case 2:
				{
					mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 7 ORDER BY Char_FactionRank DESC");

					new rows = cache_num_rows();
					if(rows)
					{
						new fckname[64], fckrank, fcklastlogin[30];

						AddDialogListitem(playerid, "Name\tRank\tLast Online");
						for(new i; i < rows; ++i)
						{
							cache_get_value_name(i, "Char_Name", fckname);
							cache_get_value_name_int(i, "Char_FactionRank", fckrank);
							cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

							AddDialogListitem(playerid, "%s\t%s\t%s", fckname, GojekRank[fckrank], fcklastlogin);
						}
						ShowPlayerDialogPages(playerid, "GojekKickMember", DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Member", "Kick", "Cancel", 15, ""GREEN">> Next", ""ORANGE"<< Back");
					}
					else 
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Member", "No Gojek Members!", "Close", "");
					}
				}
				case 3:
				{
					new list[1218];
					format(list, sizeof(list), "Name\tRank\tStatus\n");
					foreach(new i : Player) if(AccountData[i][pFaction] == FACTION_RIDE_HAILING)
					{
						format(list, sizeof(list), "%s%s\t%s\t%s\n", list, AccountData[i][pName], GetFactionRank(i), AccountData[i][pDutyPD] ? ""GREEN"On Duty" : ""DARKRED"Off Duty");
					}
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Members", list, "Close", "");
				}
				case 4:
				{
					new frmxt[158];
					format(frmxt, sizeof(frmxt), "The Gojek company currently has a balance of\ 
					\n"DARKGREEN"%s", FormatMoney(GojekMoneyVault));
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Money", frmxt, "Close", "");
				}
				case 5:
				{
					ShowPlayerDialog(playerid, DIALOG_DEPOSIT_GOJEK, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Deposit",
					"Please enter the deposit amount for the company balance:", "Input", "Cancel");
				}
				case 6:
				{
					ShowPlayerDialog(playerid, DIALOG_WITHDRAW_GOJEK, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Withdraw",
					"Please enter the cash withdrawal amount from the company balance:", "Input", "Cancel");
				}
			}
		}
		case DIALOG_GOJEK_LOCKER:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			
			switch(listitem)
			{
				case 0:
				{
					SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
					AccountData[playerid][pUsingUniform] = false;
				}
				case 1:
				{
					AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (188) : (224);
					SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
					AccountData[playerid][pUsingUniform] = true;
					ShowTDN(playerid, NOTIFICATION_INFO, "You are now wearing work clothes");
				}
			}
		}
		case DIALOG_GOJEK_INVITECONF:
		{
			static icsr[855];
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Treasurer rank required to access the desk!");

			new targetid = NearestPlayer[playerid][listitem];
			if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
			AccountData[targetid][pFaction] = FACTION_RIDE_HAILING;
			AccountData[targetid][pFactionRank] = 1;
			RefreshFactionMap(targetid);
			mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`= 7, `Char_FactionRank` = 1 WHERE `pID`=%d", AccountData[targetid][pID]);
			mysql_tquery(g_SQL, icsr);
			ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully invited %s to the faction", AccountData[targetid][pName]));
		}
		case DIALOG_RANK_SET_GOJEK:
		{
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Assistant Boss Rank required to access the Boss Desk!");

			if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_GOJEK, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
			"Error: Cannot be empty!\n\
			Please select the position to be set (enter numbers only):\n\
			1. Intern\n\
			2. Junior\n\
			3. Senior\n\
			4. Treasurer\n\
			5. Assistant Boss\n\
			6. Gojek Boss", "Set", "Cancel");

			if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_GOJEK, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
			"Error: Only numbers can be entered!\n\
			Please select the position to be set (enter numbers only):\n\
			1. Intern\n\
			2. Junior\n\
			3. Senior\n\
			4. Treasurer\n\
			5. Assistant Boss\n\
			6. Gojek Boss", "Set", "Cancel");

			if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFactionRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_GOJEK, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
			"Error: Cannot be set to a rank lower than 1 or higher than your own!\n\
			Please select the position to be set (enter numbers only):\n\
			1. Intern\n\
			2. Junior\n\
			3. Senior\n\
			4. Treasurer\n\
			5. Assistant Boss\n\
			6. Gojek Boss", "Set", "Cancel");

			new affah[128];
			mysql_format(g_SQL, affah, sizeof(affah), "UPDATE `player_characters` SET `Char_FactionRank`=%d WHERE `pID`=%d", strval(inputtext), AccountData[playerid][pTempSQLFactMemberID]);
			mysql_tquery(g_SQL, affah);

			foreach(new i : Player)
			{
				if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && AccountData[playerid][pTempSQLFactMemberID] == AccountData[i][pID])
				{
					AccountData[i][pFactionRank] = strval(inputtext);
					ShowTDN(i, NOTIFICATION_INFO, "Your new position in the faction has been changed");
				}
			}

			ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the faction position of that player");
		}
		case DIALOG_DEPOSIT_GOJEK:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Treasurer rank required to access the desk!");
			new depocash = strval(inputtext), frmtmny[128];
			if(depocash > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
			if(depocash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for deposit!");
			TakePlayerMoneyEx(playerid, depocash);
			GojekMoneyVault += depocash;
			mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `gojekmoneyvault` = %d WHERE `ID` = 0", GojekMoneyVault);
			mysql_tquery(g_SQL, frmtmny);
			ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully deposited %s for Gojek", FormatMoney(depocash)));
		}
		case DIALOG_WITHDRAW_GOJEK:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Treasurer rank required to access the desk!");
			new withdrawcash = strval(inputtext), frmtmny[128];
			if(withdrawcash > GojekMoneyVault) return ShowTDN(playerid, NOTIFICATION_ERROR, "The company doesn't have that much money!");
			if(withdrawcash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter an amount less than $1 for withdrawal!");
			GojekMoneyVault -= withdrawcash;
			GivePlayerMoneyEx(playerid, withdrawcash);

			mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `gojekmoneyvault` = %d WHERE `ID` = 0", GojekMoneyVault);
			mysql_tquery(g_SQL, frmtmny);

			AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], withdrawcash, "Gojek");

			ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully withdrawn %s from Gojek", FormatMoney(withdrawcash)));
		}
		case DIALOG_GOJEK_GARAGE:
		{
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_INFO, "You are not a Gojek member");

			switch(listitem)
			{
				case 0: // Keluarkan
				{
					if(CountPlayerFactVehInGarage(playerid, FACTION_RIDE_HAILING) < 1) return ShowTDN(playerid, NOTIFICATION_WARNING, "You don't have any vehicles stored in this garage!");

					new id, count = CountPlayerFactVehInGarage(playerid, FACTION_RIDE_HAILING), list[596];
					format(list,sizeof(list),"No\tVehicle Model\tPlate Number\n");
					for(new iter = 0; iter < count; iter++)
					{
						id = GetVehicleIDStoredFactGarage(playerid, iter, FACTION_RIDE_HAILING);
						if(iter == count)
						{
							format(list,sizeof(list),"%s%d\t%s\t%s",list,iter+1,GetVehicleModelName(PlayerVehicle[id][pVehModelID]),PlayerVehicle[id][pVehPlate]);
						} else format(list,sizeof(list),"%s%d\t%s\t%s\n",list,iter+1,GetVehicleModelName(PlayerVehicle[id][pVehModelID]),PlayerVehicle[id][pVehPlate]);
					}
					ShowPlayerDialog(playerid, DIALOG_GOJEK_GARAGE_TAKEOUT, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Garage", list, "Select", "Cancel");
				}
				case 1:// Simpan Vehicle
				{
					new carid = -1, bool: foundnearby = false;
					if((carid = Vehicle_Nearest(playerid, 10.0)) != -1)
					{
						if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
						if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in the Faction garage!");
						if(PlayerVehicle[carid][pVehFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a Gojek vehicle!");
						
						Vehicle_GetStatus(carid);
						PlayerVehicle[carid][pVehFactStored] = FACTION_RIDE_HAILING;

						foundnearby = true;

						if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
						{
							DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
							SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

							DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
							PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
						}
					}
					if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no Gojek vehicles of yours nearby!");
				}
				case 2://Beli Vehicle
				{
					ShowPlayerDialog(playerid, DIALOG_GOJEK_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Buy Vehicle",
					"Model\tPrice\ 
					\nWayfarer\t$4000\ 
					\n"GRAY"FCR-900\t"GRAY"$5000\ 
					\nBF-400\t$5000\ 
					\n"GRAY"Stratum\t"GRAY"$8000", "Select", "Cancel");	
				}
				case 3:// Hapus Vehicle
				{
					new frmtdel[158];
					mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 7 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
					mysql_query(g_SQL, frmtdel);

					new rows = cache_num_rows();
					if(rows)
					{
						new list[255], havpid, havmod;
						
						format(list, sizeof(list), "Database ID\tModel\n");
						for(new x; x < rows; ++x)
						{
							cache_get_value_name_int(x, "id", havpid);
							cache_get_value_name_int(x, "PVeh_ModelID", havmod);

							format(list, sizeof(list), "%s%d\t%s\n", list, havpid, GetVehicleModelName(havmod));
						}
						ShowPlayerDialog(playerid, DIALOG_GOJEK_GARAGE_DELETE, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
					}
					else 
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Delete Vehicle", "You do not have a Gojek vehicle", "Close", "");
					}
				}
			}
		}
		case DIALOG_GOJEK_GARAGE_TAKEOUT:
		{
			if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            new id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_RIDE_HAILING);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            if(!IsPlayerInRangeOfPoint(playerid, 2.0, Gojek_Stuff[GojekGaragePOS][0], Gojek_Stuff[GojekGaragePOS][1], Gojek_Stuff[GojekGaragePOS][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Gojek Garage!");
            if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
            PlayerVehicle[id][pVehParked] = -1;
            PlayerVehicle[id][pVehHouseGarage] = -1;
			PlayerVehicle[id][pVehHelipadGarage] = -1;
            PlayerVehicle[id][pVehFamiliesGarage] = -1;
            PlayerVehicle[id][pVehFactStored] = -1;

			if(PlayerVehicle[id][pVehLocked])
				PlayerVehicle[id][pVehLocked] = false;

            PlayerVehicle[id][pVehPos][0] = Gojek_Stuff[GojekSpawnPOS][0];
            PlayerVehicle[id][pVehPos][1] = Gojek_Stuff[GojekSpawnPOS][1];
            PlayerVehicle[id][pVehPos][2] = Gojek_Stuff[GojekSpawnPOS][2];
            PlayerVehicle[id][pVehPos][3] = Gojek_Stuff[GojekSpawnPOS][3];

            OnPlayerVehicleRespawn(id);

            SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
		}
		case DIALOG_GOJEK_GARAGE_BUY:
		{
			if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
            if(!IsPlayerInRangeOfPoint(playerid, 2.0, Gojek_Stuff[GojekGaragePOS][0], Gojek_Stuff[GojekGaragePOS][1], Gojek_Stuff[GojekGaragePOS][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Gojek Garage!");

            new count = 0;
            foreach(new carid : PvtVehicles)
            {
                if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
                    count ++;
            }
            if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your vehicle slot is full!");

			switch(listitem)
			{
				case 0: //wayfarer
				{
					if(AccountData[playerid][pMoney] < 4000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 4000);
					VehicleFaction_Create(playerid, 586, FACTION_RIDE_HAILING, Gojek_Stuff[GojekSpawnPOS][0], Gojek_Stuff[GojekSpawnPOS][1], Gojek_Stuff[GojekSpawnPOS][2], Gojek_Stuff[GojekSpawnPOS][3], 86, 86);
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
				}
				case 1: //fcr 900
				{
					if(AccountData[playerid][pMoney] < 5000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 5000);
					VehicleFaction_Create(playerid, 521, FACTION_RIDE_HAILING, Gojek_Stuff[GojekSpawnPOS][0], Gojek_Stuff[GojekSpawnPOS][1], Gojek_Stuff[GojekSpawnPOS][2], Gojek_Stuff[GojekSpawnPOS][3], 86, 86);
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
				}
				case 2: //bf
				{
					if(AccountData[playerid][pMoney] < 5000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 5000);
					VehicleFaction_Create(playerid, 581, FACTION_RIDE_HAILING, Gojek_Stuff[GojekSpawnPOS][0], Gojek_Stuff[GojekSpawnPOS][1], Gojek_Stuff[GojekSpawnPOS][2], Gojek_Stuff[GojekSpawnPOS][3], 86, 86);
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
				}
				case 3: //stratum
				{
					if(AccountData[playerid][pMoney] < 8000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");
					TakePlayerMoneyEx(playerid, 8000);
					VehicleFaction_Create(playerid, 561, FACTION_RIDE_HAILING, Gojek_Stuff[GojekSpawnPOS][0], Gojek_Stuff[GojekSpawnPOS][1], Gojek_Stuff[GojekSpawnPOS][2], Gojek_Stuff[GojekSpawnPOS][3], 86, 86);
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
				}
			}
		}
		case DIALOG_GOJEK_GARAGE_DELETE:
		{
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_INFO, "You are not a Gojek member");

			new frmtdel[158];
			mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 7 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
			mysql_query(g_SQL, frmtdel);

			new rows = cache_num_rows();
			if(rows)
			{
				new havpid, havmods, kckstr[255], strgbg[128];
				
				cache_get_value_name_int(listitem, "id", havpid);
				cache_get_value_name_int(listitem, "PVeh_ModelID", havmods);

				format(kckstr, sizeof(kckstr), "You have successfully deleted the vehicle:\
				\nDatabase ID: %d\
				\nModel: %s", havpid, GetVehicleModelName(havmods));
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Delete Vehicle", kckstr, "Close", "");

				new pvid = GetFactionVehicleIDFromListitem(playerid, listitem, FACTION_RIDE_HAILING);

				PlayerVehicle[pvid][pVehExists] = false;
				if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
				{
					DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
					SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

					DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
					PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
				}
				mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `id` = %d", havpid);
				mysql_tquery(g_SQL, strgbg);

				Iter_SafeRemove(PvtVehicles, pvid, pvid);
			}
		}
		case DIALOG_GOJVAULT:
		{
			if(!response) return 0;
			if(AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Gojek member!");
			switch(listitem)
			{
				case 0: //deposit
                {
                    FactionBrankas[playerid][factionBrankasID] = 0;
                    FactionBrankas[playerid][factionBrankasTemp] = EOS;
                    FactionBrankas[playerid][factionBrankasModel] = 0;
                    FactionBrankas[playerid][factionBrankasQuant] = 0;

                    new str[1218], amounts, itemname[64], tss[125];
                    format(str, sizeof(str), "Item Name\tAmount\tWeight (-/-)\n");
                    mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
                    mysql_query(g_SQL, tss);
                    new rows = cache_num_rows();
                    if(rows) 
                    {
                        for(new x; x < rows; ++x)
                        {
                            cache_get_value_name(x, "invItem", itemname);
                            cache_get_value_name_int(x, "invQuantity", amounts);

                            format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_GOJVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe", str, "Select", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                        "You don't have any items to store!", "Close", "");
                    }
                }
                case 1: //withdraw
                {
                    new str[128], amounts, itemname[64];
                    format(str, sizeof(str), "Item Name\tAmount\tWeight (-/-)\n");
                    mysql_query(g_SQL, "SELECT * FROM `gojek_brankas` WHERE `PID`=0");
                    if(cache_num_rows() > 0)
                    {
                        for(new x; x < cache_num_rows(); ++x)
                        {
                            cache_get_value_name(x, "Item", itemname);
                            cache_get_value_name_int(x, "Quantity", amounts);

                            format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_GOJVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe", str, "Select", "Cancel");
                    }
                    else 
                    {
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                        "There are no items in the safe at the moment!", "Close", "");
                    }
                }
			}
		}
		case DIALOG_GOJVAULT_DEPOSIT:
		{
			if(!response)
            {
                return 1;
            }

            if(listitem == -1)
            {
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item!");
            }

            new tss[128];
            mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
            mysql_query(g_SQL, tss);
            if(cache_num_rows() > 0)
            {
                cache_get_value_name(listitem, "invItem", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "invModel", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "invQuantity", FactionBrankas[playerid][factionBrankasQuant]);

                new shstr[528];
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe", 
                shstr, "Input", "Cancel");
            }
		}
		case DIALOG_GOJVAULT_IN:
		{
			if(!response)
            {
                return 1;
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nCannot be empty!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe", 
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nOnly numbers are allowed!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe", 
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nInvalid amount!\nPlease enter the amount you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe", 
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext);
            Inventory_Remove(playerid, FactionBrankas[playerid][factionBrankasTemp], quantity);
            ShowItemBox(playerid, sprintf("Removed %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

            new invstr[1028];
            mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `gojek_brankas` WHERE `PID`=0 AND `Item` = '%s'", FactionBrankas[playerid][factionBrankasTemp]);
            mysql_query(g_SQL, shstr);
            new rows = cache_num_rows();
            if(rows > 0)
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `gojek_brankas` SET `Quantity` = `Quantity` + %d WHERE `PID` = 0 AND `Item`='%s'", quantity, FactionBrankas[playerid][factionBrankasTemp]);
                mysql_tquery(g_SQL, invstr, "OnGojekDeposit", "i", playerid);
            }
            else 
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `gojek_brankas` SET `PID`=0, `Item`='%s', `Model`=%d, `Quantity`=%d", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
                mysql_tquery(g_SQL, invstr, "OnGojekDeposit", "i", playerid);
            }
		}
		case DIALOG_GOJVAULT_WITHDRAW:
		{
			if(!response)
            {
                return 1;
            }

            if(listitem == -1)
            {
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item!");
            }

            new shstr[1218];
            mysql_query(g_SQL, "SELECT * FROM `gojek_brankas` WHERE `PID`=0");
            if(cache_num_rows() > 0)
            {
                cache_get_value_name_int(listitem, "ID", FactionBrankas[playerid][factionBrankasID]);
                cache_get_value_name(listitem, "Item", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "Model", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "Quantity", FactionBrankas[playerid][factionBrankasQuant]);

                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                shstr, "Input", "Cancel");
            }
            else 
            {
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                "This safe is empty!", "Close", "");
            }
		}
		case DIALOG_GOJVAULT_OUT:
		{
			if(!response)
            {
                return 1;
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nCannot be empty!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nOnly numbers are allowed!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                format(shstr, sizeof(shstr), "You are about to retrieve an item:\nName: %s\nAmount stored: %d\nInvalid amount!\nPlease enter the amount you want to retrieve:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_GOJVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Gojek Safe",
                shstr, "Input", "Cancel");
                return 1;
            }
            new quantity = strval(inputtext), jts[150];

            if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            FactionBrankas[playerid][factionBrankasQuant] -= quantity;
            if(FactionBrankas[playerid][factionBrankasQuant] > 0)
            {
                mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `gojek_brankas` SET `Quantity`=%d WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasQuant], FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            else 
            {
                mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `gojek_brankas` WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            Inventory_Add(playerid, FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);
        
            FactionBrankas[playerid][factionBrankasID] = 0;
            FactionBrankas[playerid][factionBrankasTemp] = EOS;
            FactionBrankas[playerid][factionBrankasModel] = 0;
            FactionBrankas[playerid][factionBrankasQuant] = 0;
		}
	}
	return 1;
}

forward OnGojekDeposit(playerid);
public OnGojekDeposit(playerid)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    FactionBrankas[playerid][factionBrankasID] = 0;
    FactionBrankas[playerid][factionBrankasTemp] = EOS;
    FactionBrankas[playerid][factionBrankasModel] = 0;
    FactionBrankas[playerid][factionBrankasQuant] = 0;
    return 1;
}