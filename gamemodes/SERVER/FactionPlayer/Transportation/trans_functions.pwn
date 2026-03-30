#include <YSI\y_hooks>
static const TransRank[6][] = 
{
    "N/A",
    "Trainee",
    "Junior",
    "Senior",
    "Transport Manager",
    "Transportation CEO"
};
enum e_stufftrans
{
    STREAMER_TAG_AREA:TransDuty,
    STREAMER_TAG_AREA:TransLocker,
    STREAMER_TAG_AREA:TransGarage,
    STREAMER_TAG_AREA:TransDesk,
    STREAMER_TAG_AREA:TransStorage,
    
    Float:TransgaragePos[3],
    Float:TransgaragespawnPos[4]
};
new Trans_Stuff[e_stufftrans];
new STREAMER_TAG_OBJECT: Trans_Object[MAX_PLAYERS][5];

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pFaction] == FACTION_TRANSPORT)
    {
        if(areaid == Trans_Stuff[TransDuty])
        {
            if(!AccountData[playerid][pDutyTrans])
			{
				ShowKey(playerid, " ~g~On Duty", "Y");
			}
			else 
			{
				ShowKey(playerid, " ~r~Off Duty", "Y");
			}
        }

        if(areaid == Trans_Stuff[TransLocker] && AccountData[playerid][pDutyTrans])
		{
			ShowKey(playerid, "Locker Transportation", "Y");
		}

		if(areaid == Trans_Stuff[TransGarage] && AccountData[playerid][pDutyTrans])
		{
			ShowKey(playerid, "Garage Transportation", "Y");
		}

		if(areaid == Trans_Stuff[TransDesk] && AccountData[playerid][pDutyTrans])
		{
			ShowKey(playerid, "Transportation Desk", "Y");
		}

		if(areaid == Trans_Stuff[TransStorage] && AccountData[playerid][pDutyTrans])
		{
			ShowKey(playerid, "Safe Transportation", "Y");
		}
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
	if(areaid == Trans_Stuff[TransDuty])
	{
		HideShortKey(playerid);
	}

	if(areaid == Trans_Stuff[TransLocker])
	{
		HideShortKey(playerid);
	}

	if(areaid == Trans_Stuff[TransGarage])
	{
		HideShortKey(playerid);
	}

	if(areaid == Trans_Stuff[TransDesk])
	{
		HideShortKey(playerid);
	}

	if(areaid == Trans_Stuff[TransStorage])
	{
		HideShortKey(playerid);
	}
	return 1;
}

hook OnGameModeInit()
{
    Trans_Stuff[TransDuty] = CreateDynamicSphere(1547.8783, -2163.1912, 13.7381, 1.5, 0, 0, -1);
    Trans_Stuff[TransDesk] = CreateDynamicSphere(1555.9905, -2179.6467, 13.7381, 1.5, 0, 0, -1);
    Trans_Stuff[TransLocker] = CreateDynamicSphere(1549.8779, -2179.3242, 13.7381, 1.5, 0, 0, -1);
    Trans_Stuff[TransStorage] = CreateDynamicSphere(1557.0094, -2170.8276, 13.7381, 1.5, 0, 0, -1);
    Trans_Stuff[TransGarage] = CreateDynamicSphere(1501.7401, -2160.7627, 13.5650, 1.5, 0, 0, -1);

    Trans_Stuff[TransgaragePos][0] = 1501.6421;
    Trans_Stuff[TransgaragePos][1] = -2160.8196;
    Trans_Stuff[TransgaragePos][2] = 13.5650;

    Trans_Stuff[TransgaragespawnPos][0] = 1493.0099;
    Trans_Stuff[TransgaragespawnPos][1] = -2164.2546;
    Trans_Stuff[TransgaragespawnPos][2] = 13.6225;
    Trans_Stuff[TransgaragespawnPos][3] = 178.8717;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pFaction] == FACTION_TRANSPORT)
        {
            if(IsPlayerInDynamicArea(playerid, Trans_Stuff[TransDuty]))
            {
                if(!AccountData[playerid][pDutyTrans])
                {
                    AccountData[playerid][pDutyTrans] = true;
                    AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "i", playerid);
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~g~On Duty~w~ in Transportation");
                }
                else
                {
                    if(AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are still wearing your Work uniform!");
                    AccountData[playerid][pDutyTrans] = false;
                    ShowTDN(playerid, NOTIFICATION_INFO, "You are now ~r~Off Duty~w~ in Transportation");
                }
                RefreshFactionMap(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, Trans_Stuff[TransStorage]) && AccountData[playerid][pDutyTrans])
            {
                if(NearPlayerOpenStorage(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "A nearby player is opening the safe!");
                if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the safe!");

                AccountData[playerid][menuShowed] = true;
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                "Store Item\n"GRAY"Take Item", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, Trans_Stuff[TransLocker]) && AccountData[playerid][pDutyTrans])
            {
                ShowPlayerDialog(playerid, DIALOG_TRANS_LOCKER, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Locker Transportation",
                "Normal Clothes\n"GRAY"Clothes 1\nClothes 2", "Select", "Cancel");
            }

            if(IsPlayerInDynamicArea(playerid, Trans_Stuff[TransDesk]) && AccountData[playerid][pDutyTrans])
            {
                if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");

				ShowPlayerDialog(playerid, DIALOG_TRANS_DESK, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Boss Desk",
				"Invite\
				\n"GRAY"Manage Positions\
				\nKick\
				\n"GRAY"View Members\
				\nAccount Balance\
				\n"GRAY"Deposit\
				\nWithdraw", "Select", "Cancel");
            }

            if(IsPlayerInRangeOfPoint(playerid, 2.0, Trans_Stuff[TransgaragePos][0], Trans_Stuff[TransgaragePos][1], Trans_Stuff[TransgaragePos][2]) && AccountData[playerid][pDutyTrans])
            {
                ShowPlayerDialog(playerid, DIALOG_TRANS_GARAGE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Vehicle Garage",
                "Take out vehicle\
                \n"GRAY"Store Vehicle\
                \nBeli Vehicle\
                \n"GRAY"Delete Vehicle", "Select", "Cancel");
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_TRANS_DESK:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");
            switch(listitem)
            {
                case 0:
                {
                    new frmxt[525], count = 0;

                    foreach(new i : Player) if((i != playerid) && IsPlayerNearPlayer(playerid, i, 1.5))
                    {
                        format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
                        NearestPlayer[playerid][count++] = i;
                    }

                    if(count == 0)
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite",
						"There is no one around you!", "Close", "");
					}

					ShowPlayerDialog(playerid, DIALOG_TRANS_INVITECONF, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite", frmxt, "Select", "Cancel");
                }
                case 1:
                {
                    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 4 ORDER BY `Char_FactionRank` DESC");

					new rows = cache_num_rows();
					if(rows)
					{
						new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

						format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
						for(new i; i < rows; ++i)
						{
							cache_get_value_name(i, "Char_Name", fckname);
							cache_get_value_name_int(i, "Char_FactionRank", fckrank);
							cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

							format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, TransRank[fckrank], fcklastlogin);
						}
						ShowPlayerDialog(playerid, DIALOG_TRANSSETRANK, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", shstr, "Select", "Cancel");
					}
					else 
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Set Position", "There are no Transportation members!", "Close", "");
					}
                }
                case 2:
                {
                    mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 4 ORDER BY Char_FactionRank DESC");

					new rows = cache_num_rows();
					if(rows)
					{
						new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

						format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
						for(new i; i < rows; ++i)
						{
							cache_get_value_name(i, "Char_Name", fckname);
							cache_get_value_name_int(i, "Char_FactionRank", fckrank);
							cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

							format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, TransRank[fckrank], fcklastlogin);
						}
						ShowPlayerDialog(playerid, DIALOG_TRANSKICKMEMBER, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member", shstr, "Kick", "Cancel");
					}
					else 
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member", "There are no Transportation members!", "Close", "");
					}
                }
                case 3:
                {
                    new list[1218];
					format(list, sizeof(list), "Name\tRank\tStatus\n");
					foreach(new i : Player) if(AccountData[i][pFaction] == FACTION_TRANSPORT)
					{
						format(list, sizeof(list), "%s%s\t%s\t%s\n", list, AccountData[i][pName], GetFactionRank(i), AccountData[i][pDutyTrans] ? ""GREEN"On Duty" : ""DARKRED"Off Duty");
					}
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Member", list, "Close", "");
                }
                case 4:
                {
                    new frmxt[158];
					format(frmxt, sizeof(frmxt), "The KCRP Transportation Company currently has a balance of:\
					\n"DARKGREEN"%s", FormatMoney(TransMoneyVault));
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transportation Money", frmxt, "Close", "");
                }
				case 5:
				{
					ShowPlayerDialog(playerid, DIALOG_DEPOSIT_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transportation Deposit",
					"Please enter the deposit amount for the company balance:", "Input", "Cancel");
				}
				case 6:
				{
					ShowPlayerDialog(playerid, DIALOG_WITHDRAW_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transportation Withdraw",
					"Please enter the cash withdrawal amount from the company balance:", "Input", "Cancel");
				}
            }
        }
        case DIALOG_TRANS_LOCKER:
        {
            if(!response) return 0;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");

            switch(listitem)
            {
                case 0: SetPlayerSkin(playerid, AccountData[playerid][pSkin]), AccountData[playerid][pUsingUniform] = false;
                case 1: AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (20) : (76), SetPlayerSkin(playerid, AccountData[playerid][pUniform]), AccountData[playerid][pUsingUniform] = true;
                case 2: AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (142) : (41), SetPlayerSkin(playerid, AccountData[playerid][pUniform]), AccountData[playerid][pUsingUniform ] = true;
            }
        }
        case DIALOG_TRANS_INVITECONF:
        {
            static icsr[855];
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");

            new targetid = NearestPlayer[playerid][listitem];
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            AccountData[targetid][pFaction] = FACTION_TRANSPORT;
            AccountData[targetid][pFactionRank] = 1;
            RefreshFactionMap(targetid);
            mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=4, `Char_FactionRank`=1 WHERE `pID`=%d", AccountData[targetid][pID]);
            mysql_tquery(g_SQL, icsr);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully invited faction %s!", AccountData[targetid][pName]));
        }
        case DIALOG_TRANSSETRANK:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction`= 4 ORDER BY `Char_FactionRank` DESC");
            new rows = cache_num_rows();
            if(rows)
            {
                cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
                cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot assign a rank higher than yours!");
                ShowPlayerDialog(playerid, DIALOG_RANK_SET_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions",
                "Please select a position to assign (enter numbers only):\
                \n1. Trainee\
                \n2. Junior\
                \n3. Senior\
                \n4. Transport Manager\
                \n5. Transportation CEO", "Set", "Cancel");
            }
        }
        case DIALOG_TRANSKICKMEMBER:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 4 ORDER BY `Char_FactionRank` DESC");
            if(cache_num_rows())
            {
                new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

                cache_get_value_name_int(listitem, "pID", pidrow);
                cache_get_value_name(listitem, "Char_Name", fckname);
                cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
                cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick someone with a higher rank than yours!");

                /* Vehicle pribadi yg milik faction di cek*/
                new strgbg[158];
                mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 4", pidrow);
                mysql_tquery(g_SQL, strgbg);

                foreach(new i : Player)
                {
                    if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
                    {
                        AccountData[i][pFaction] = 0;
                        AccountData[i][pFactionRank] = 0;

                        //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik diDelete
                        foreach(new pvid : PvtVehicles)
                        {
                            if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                            {
                                if(PlayerVehicle[pvid][pVehFaction] == FACTION_TRANSPORT)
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
                        if(AccountData[i][pDutyTrans])
                            AccountData[i][pDutyTrans] = false;
                        if(AccountData[i][pUsingUniform])
                            AccountData[i][pUsingUniform] = false;
                        SetPlayerSkin(i, AccountData[i][pSkin]);
                        RefreshFactionMap(i);
                        ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the KCRP Transportation faction!");
                    }
                }
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
                mysql_tquery(g_SQL, icsr);
                format(kckstr, sizeof(kckstr), "You have successfully kicked the member:\
                \nName: %s\
                \nRank: %s\
                \nLast Online: %s", fckname, TransRank[fckrank], fcklastlogin);
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member",
                kckstr, "Close", "");

                AccountData[playerid][pTempSQLFactMemberID] = -1;
                AccountData[playerid][pTempSQLFactRank] = 0;
            }
        }
        case DIALOG_RANK_SET_TRANS:
		{
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");

			if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
			"Error: Cannot be left empty!\n\
			Please select a position to assign (enter numbers only):\
			\n1. Trainee\
			\n2. Junior\
			\n3. Senior\
			\n4. Transport Manager\
			\n5. Transportation CEO", "Set", "Cancel");

			if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
			"Error: Numbers only!\n\
			Please select a position to assign (enter numbers only):\
			\n1. Trainee\
			\n2. Junior\
			\n3. Senior\
			\n4. Transport Manager\
			\n5. Transportation CEO", "Set", "Cancel");

			if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFactionRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions", \
			"Error: Cannot be set below 1 or higher than your position!\n\
			Please select a position to assign (enter numbers only):\
			\n1. Trainee\
			\n2. Junior\
			\n3. Senior\
			\n4. Transport Manager\
			\n5. Transportation CEO", "Set", "Cancel");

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

			ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the playerâ€™s faction position");
		}
        case DIALOG_DEPOSIT_TRANS:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");
			new depocash = strval(inputtext), frmtmny[128];
			if(depocash > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You donâ€™t have that much money!");
			if(depocash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot deposit an amount less than $1!");
			TakePlayerMoneyEx(playerid, depocash);
			TransMoneyVault += depocash;
			mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `transmoneyvault` = %d WHERE `ID` = 0", TransMoneyVault);
			mysql_tquery(g_SQL, frmtmny);
			ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully deposited %s into KCRP Transportation", FormatMoney(depocash)));
		}
		case DIALOG_WITHDRAW_TRANS:
		{
			if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
			if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");
			new withdrawcash = strval(inputtext), frmtmny[128];
			if(withdrawcash > TransMoneyVault) return ShowTDN(playerid, NOTIFICATION_ERROR, "The company doesnâ€™t have that much money!");
			if(withdrawcash < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot withdraw an amount less than $1!");
			TransMoneyVault -= withdrawcash;
			GivePlayerMoneyEx(playerid, withdrawcash);

			mysql_format(g_SQL, frmtmny, sizeof(frmtmny), "UPDATE `stuffs` SET `transmoneyvault` = %d WHERE `ID` = 0", TransMoneyVault);
			mysql_tquery(g_SQL, frmtmny);

			AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], withdrawcash, "Transportation");

			ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully withdrawn %s from KCRP Transportation", FormatMoney(withdrawcash)));
		}
        case DIALOG_TRANS_GARAGE:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");

            switch(listitem)
            {
                case 0: //takeout
                {
                    if(CountPlayerFactVehInGarage(playerid, FACTION_TRANSPORT) < 1) return ShowTDN(playerid, NOTIFICATION_WARNING, "You donâ€™t have any vehicles stored in this garage!");

                    new id, count = CountPlayerFactVehInGarage(playerid, FACTION_TRANSPORT), list[596];
                    format(list,sizeof(list),"No\tVehicle Model\tNumber Plate\n");
                    for(new x = 0; x < count; x ++)
                    {
                        id = GetVehicleIDStoredFactGarage(playerid, x, FACTION_TRANSPORT);
                        if(x == count)
						{
							format(list,sizeof(list),"%s%d\t%s\t%s",list,x+1,GetVehicleModelName(PlayerVehicle[id][pVehModelID]),PlayerVehicle[id][pVehPlate]);
						} else format(list,sizeof(list),"%s%d\t%s\t%s\n",list,x+1,GetVehicleModelName(PlayerVehicle[id][pVehModelID]),PlayerVehicle[id][pVehPlate]);
                    }
                    ShowPlayerDialog(playerid, DIALOG_TRANS_GARAGE_TAKEOUT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Garage Transportation", list, "Select", "Cancel");
                }
                case 1:// in
				{
					new carid = -1, bool: foundnearby = false;
					if((carid = Vehicle_Nearest(playerid, 10.0)) != -1)
					{
						if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
						if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in faction garages!");
						if(PlayerVehicle[carid][pVehFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not an KCRP Transportation vehicle!");
						
						Vehicle_GetStatus(carid);
						PlayerVehicle[carid][pVehFactStored] = FACTION_TRANSPORT;

						foundnearby = true;

						if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
						{
							DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
							SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

							DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
							PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
						}
					}
					if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no KCRP Transportation vehicles of yours nearby!");
				}
                case 2: //buy
                {
                    ShowPlayerDialog(playerid, DIALOG_TRANS_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Buy Vehicle",
                    "Model\tHarga\
                    \nTaxi\t$8500\
                    \n"GRAY"Cabbie\t"GRAY"$5000\
                    \nStratum\t$15000\
                    \n"GRAY"Sentinel Taxi\t"GRAY"$8000", "Select", "Cancel");
                }
                case 3:// Delete Vehicle
				{
					new frmtdel[158];
					mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 4 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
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
						ShowPlayerDialog(playerid, DIALOG_TRANS_GARAGE_DELETE, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
					}
					else 
					{
						PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
						return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", "You donâ€™t have a Transportation vehicle!", "Close", "");
					}
				}
            }
        }
        case DIALOG_TRANS_GARAGE_TAKEOUT:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havenâ€™t selected a vehicle to take out!");

            new id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_TRANSPORT);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You havenâ€™t selected a vehicle to take out!");

            if(!IsPlayerInRangeOfPoint(playerid, 2.0, Trans_Stuff[TransgaragePos][0], Trans_Stuff[TransgaragePos][1], Trans_Stuff[TransgaragePos][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Transportation Garage!");
            if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle does not belong to you!");
            PlayerVehicle[id][pVehParked] = -1;
            PlayerVehicle[id][pVehHouseGarage] = -1;
            PlayerVehicle[id][pVehHelipadGarage] = -1;
            PlayerVehicle[id][pVehFamiliesGarage] = -1;
            PlayerVehicle[id][pVehFactStored] = -1;

            PlayerVehicle[id][pVehWorld] = GetPlayerVirtualWorld(playerid);
            PlayerVehicle[id][pVehInterior] = GetPlayerInterior(playerid);
            
			if(PlayerVehicle[id][pVehLocked])
				PlayerVehicle[id][pVehLocked] = false;

            PlayerVehicle[id][pVehPos][0] = Trans_Stuff[TransgaragespawnPos][0];
            PlayerVehicle[id][pVehPos][1] = Trans_Stuff[TransgaragespawnPos][1];
            PlayerVehicle[id][pVehPos][2] = Trans_Stuff[TransgaragespawnPos][2];
            PlayerVehicle[id][pVehPos][3] = Trans_Stuff[TransgaragespawnPos][3];

            OnPlayerVehicleRespawn(id);

            SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
        }
        case DIALOG_TRANS_GARAGE_BUY:
        {
            if(!response) return 1;
            if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            if(!IsPlayerInRangeOfPoint(playerid, 2.0, Trans_Stuff[TransgaragePos][0], Trans_Stuff[TransgaragePos][1], Trans_Stuff[TransgaragePos][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the Transportation Garage!");

            // new count = 0;
            // foreach(new carid : PvtVehicles)
            // {
            //     if(PlayerVehicle[carid][pVehExists] && PlayerVehicle[carid][pVehOwnerID] == AccountData[playerid][pID])
            //         count ++;
            // }
            // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda sudah penuh!");

            switch(listitem)
            {
                case 0:// Taxi
                {
                    if(AccountData[playerid][pMoney] < 8500) return ShowTDN(playerid, NOTIFICATION_ERROR, "You donâ€™t have enough money!");
                    TakePlayerMoneyEx(playerid, 8500);
                    VehicleFaction_Create(playerid, 420, FACTION_TRANSPORT, Trans_Stuff[TransgaragespawnPos][0], Trans_Stuff[TransgaragespawnPos][1], Trans_Stuff[TransgaragespawnPos][2], Trans_Stuff[TransgaragespawnPos][3], 6, 6, 8500);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
                }
                case 1:// Cabbie
                {
                    if(AccountData[playerid][pMoney] < 5000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You donâ€™t have enough money!");
                    TakePlayerMoneyEx(playerid, 5000);
                    VehicleFaction_Create(playerid, 438, FACTION_TRANSPORT, Trans_Stuff[TransgaragespawnPos][0], Trans_Stuff[TransgaragespawnPos][1], Trans_Stuff[TransgaragespawnPos][2], Trans_Stuff[TransgaragespawnPos][3], 6, 6, 5000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
                }
                case 2:// Stratum
                {
                    if(AccountData[playerid][pMoney] < 15000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You donâ€™t have enough money!");
                    TakePlayerMoneyEx(playerid, 15000);
                    VehicleFaction_Create(playerid, 561, FACTION_TRANSPORT, Trans_Stuff[TransgaragespawnPos][0], Trans_Stuff[TransgaragespawnPos][1], Trans_Stuff[TransgaragespawnPos][2], Trans_Stuff[TransgaragespawnPos][3], 6, 6, 15000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
                }
                case 3:// Sentinel
                {
                    if(AccountData[playerid][pMoney] < 8000) return ShowTDN(playerid, NOTIFICATION_ERROR, "You donâ€™t have enough money!");
                    TakePlayerMoneyEx(playerid, 8000);
                    VehicleFaction_Create(playerid, 405, FACTION_TRANSPORT, Trans_Stuff[TransgaragespawnPos][0], Trans_Stuff[TransgaragespawnPos][1], Trans_Stuff[TransgaragespawnPos][2], Trans_Stuff[TransgaragespawnPos][3], 6, 6, 8000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase completed successfully");
                }
            }
        }
        case DIALOG_TRANS_GARAGE_DELETE:
		{
			if(!response) return 1;
			if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_INFO, "You are not a member of KCRP Transportation!");

			new frmtdel[158], Cache:execute;
			mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 4 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
			execute = mysql_query(g_SQL, frmtdel, true);

			new rows = cache_num_rows();
			if(rows)
			{
				new havpid, havmods, havprice, kckstr[255], strgbg[128];
				
                if(listitem >= 0 && listitem < rows)
                {
                    cache_get_value_name_int(listitem, "id", havpid);
                    cache_get_value_name_int(listitem, "PVeh_ModelID", havmods);
                    cache_get_value_name_int(listitem, "PVeh_Price", havprice);

                    format(kckstr, sizeof(kckstr), "You have successfully deleted the vehicle:\
                    \nDatabase ID: %d\
                    \nModel: %s", havpid, GetVehicleModelName(havmods));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Delete Vehicle", kckstr, "Close", "");

                    new pvid = GetFactionVehicleIDFromListitem(playerid, listitem, FACTION_TRANSPORT);

                    PlayerVehicle[pvid][pVehExists] = false;
                    if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                        PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }
                    GivePlayerMoneyEx(playerid, havprice);
                    mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `id` = %d", havpid);
                    mysql_tquery(g_SQL, strgbg);

                    Iter_SafeRemove(PvtVehicles, pvid, pvid);
                }
			}
            cache_delete(execute);
		}
        case DIALOG_TRANSVAULT:
		{
			if(!response) 
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }
			if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) 
            {
                AccountData[playerid][menuShowed] = false;   
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
            }
			switch(listitem)
			{
				case 0: //deposit
                {
                    FactionBrankas[playerid][factionBrankasID] = 0;
                    FactionBrankas[playerid][factionBrankasTemp] = EOS;
                    FactionBrankas[playerid][factionBrankasModel] = 0;
                    FactionBrankas[playerid][factionBrankasQuant] = 0;

                    new str[1218], amounts, itemname[64], tss[125];
                    format(str, sizeof(str), "Item Name\tamount\tWeight (-/-)\n");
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
                        ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation", str, "Select", "Cancel");
                    }
                    else 
                    {
                        AccountData[playerid][menuShowed] = false;
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                        "You donâ€™t have any items stored!", "Close", "");
                    }
                }
                case 1: //withdraw
                {
                    new str[128], amounts, itemname[64];
                    format(str, sizeof(str), "Item Name\tamount\tWeight (-/-)\n");
                    mysql_query(g_SQL, "SELECT * FROM `trans_safe` WHERE `PID`=0");
                    if(cache_num_rows() > 0)
                    {
                        for(new x; x < cache_num_rows(); ++x)
                        {
                            cache_get_value_name(x, "Item", itemname);
                            cache_get_value_name_int(x, "Quantity", amounts);

                            format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                        }
                        ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation", str, "Select", "Cancel");
                    }
                    else 
                    {
                        AccountData[playerid][menuShowed] = false;
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                        "There are no items in the safe right now!", "Close", "");
                    }
                }
			}
		}
        case DIALOG_TRANSVAULT_DEPOSIT:
		{
			if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }

            if(listitem == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You havenâ€™t selected an item yet!");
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
                format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
            }
		}
		case DIALOG_TRANSVAULT_IN:
		{
			if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\nCannot be left empty!\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\nNumbers only!\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to store the item:\nName: %s\nAmount in bag: %d\namount No valid!\nPlease enter the amount of items you want to store:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_IN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
                return 1;
            }

            new quantity = strval(inputtext);
            Inventory_Remove(playerid, FactionBrankas[playerid][factionBrankasTemp], quantity);
            ShowItemBox(playerid, sprintf("Removed %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);

            new invstr[1028];
            mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `trans_safe` WHERE `PID`=0 AND `Item` = '%s'", FactionBrankas[playerid][factionBrankasTemp]);
            mysql_query(g_SQL, shstr);
            new rows = cache_num_rows();
            if(rows > 0)
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `trans_safe` SET `Quantity` = `Quantity` + %d WHERE `PID` = 0 AND `Item`='%s'", quantity, FactionBrankas[playerid][factionBrankasTemp]);
                mysql_tquery(g_SQL, invstr, "OnTransDeposit", "i", playerid);
            }
            else 
            {
                mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `trans_safe` SET `PID`=0, `Item`='%s', `Model`=%d, `Quantity`=%d", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
                mysql_tquery(g_SQL, invstr, "OnTransDeposit", "i", playerid);
            }
            AccountData[playerid][menuShowed] = false;
		}
        case DIALOG_TRANSVAULT_WITHDRAW:
		{
			if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }

            if(listitem == -1)
            {
                AccountData[playerid][menuShowed] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You havenâ€™t selected an item yet!");
            }

            new shstr[1218];
            mysql_query(g_SQL, "SELECT * FROM `trans_safe` WHERE `PID`=0");
            if(cache_num_rows() > 0)
            {
                cache_get_value_name_int(listitem, "ID", FactionBrankas[playerid][factionBrankasID]);
                cache_get_value_name(listitem, "Item", FactionBrankas[playerid][factionBrankasTemp]);
                cache_get_value_name_int(listitem, "Model", FactionBrankas[playerid][factionBrankasModel]);
                cache_get_value_name_int(listitem, "Quantity", FactionBrankas[playerid][factionBrankasQuant]);

                format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
            }
            else 
            {
                AccountData[playerid][menuShowed] = false;
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                "This safe is empty!", "Close", "");
            }
		}
		case DIALOG_TRANSVAULT_OUT:
		{
			if(!response)
            {
                AccountData[playerid][menuShowed] = false;
                return 1;
            }

            new shstr[512];
            if(isnull(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\nCannot be left empty!\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\nNumbers only!\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
                return 1;
            }

            if(strval(inputtext) < 1 || strval(inputtext) > FactionBrankas[playerid][factionBrankasQuant])
            {
                AccountData[playerid][menuShowed] = true;
                format(shstr, sizeof(shstr), "You are about to take the item:\nName: %s\nStored amount: %d\namount No valid!\nPlease enter the amount you want to take:", FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasQuant]);
                ShowPlayerDialog(playerid, DIALOG_TRANSVAULT_OUT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Safe Transportation",
                shstr, "Input", "Cancel");
                return 1;
            }
            new quantity = strval(inputtext), jts[150];

            if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!"), AccountData[playerid][menuShowed] = false;

            FactionBrankas[playerid][factionBrankasQuant] -= quantity;
            if(FactionBrankas[playerid][factionBrankasQuant] > 0)
            {
                mysql_format(g_SQL, jts, sizeof(jts), "UPDATE `trans_safe` SET `Quantity`=%d WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasQuant], FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            else 
            {
                mysql_format(g_SQL, jts, sizeof(jts), "DELETE FROM `trans_safe` WHERE `ID`=%d", FactionBrankas[playerid][factionBrankasID]);
                mysql_tquery(g_SQL, jts);
            }
            Inventory_Add(playerid, FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel], quantity);
            ShowItemBox(playerid, sprintf("Received %dx", quantity), FactionBrankas[playerid][factionBrankasTemp], FactionBrankas[playerid][factionBrankasModel]);
        
            FactionBrankas[playerid][factionBrankasID] = 0;
            FactionBrankas[playerid][factionBrankasTemp] = EOS;
            FactionBrankas[playerid][factionBrankasModel] = 0;
            FactionBrankas[playerid][factionBrankasQuant] = 0;
            AccountData[playerid][menuShowed] = false;
		}
    }
    return 1;
}

forward OnTransDeposit(playerid);
public OnTransDeposit(playerid)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully stored the item");
    FactionBrankas[playerid][factionBrankasID] = 0;
    FactionBrankas[playerid][factionBrankasTemp] = EOS;
    FactionBrankas[playerid][factionBrankasModel] = 0;
    FactionBrankas[playerid][factionBrankasQuant] = 0;
    return 1;
}

/*DialogPages:TransSetRank(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
    if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction`= 4 ORDER BY `Char_FactionRank` DESC");
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
        cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot assign a rank higher than yours!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_TRANS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Manage Positions",
		"Please select a position to assign (enter numbers only):\
		\n1. Trainee\
		\n2. Junior\
		\n3. Senior\
		\n4. Transport Manager\
		\n5. Transportation CEO", "Set", "Cancel");
    }
    return 1;
}

DialogPages:TransKickMember(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP Transportation!");
    if(AccountData[playerid][pFactionRank] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must have at least Transport Manager rank to access the Boss Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 4 ORDER BY `Char_FactionRank` DESC");
    if(cache_num_rows())
    {
        new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

        cache_get_value_name_int(listitem, "pID", pidrow);
        cache_get_value_name(listitem, "Char_Name", fckname);
        cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
        cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick someone with a higher rank than yours!");

        // Vehicle pribadi yg milik faction di cek
        new strgbg[158];
        mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 4", pidrow);
        mysql_tquery(g_SQL, strgbg);

        foreach(new i : Player)
        {
            if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
            {
                AccountData[i][pFaction] = 0;
                AccountData[i][pFactionRank] = 0;

                //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik diDelete
                foreach(new pvid : PvtVehicles)
                {
                    if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                    {
                        if(PlayerVehicle[pvid][pVehFaction] == FACTION_TRANSPORT)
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
                if(AccountData[i][pDutyTrans])
                    AccountData[i][pDutyTrans] = false;
				if(AccountData[i][pUsingUniform])
					AccountData[i][pUsingUniform] = false;
				SetPlayerSkin(i, AccountData[i][pSkin]);
				RefreshFactionMap(i);
                ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the KCRP Transportation faction!");
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "You have successfully kicked the member:\
        \nName: %s\
        \nRank: %s\
        \nLast Online: %s", fckname, TransRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Kick Member",
        kckstr, "Close", "");

		AccountData[playerid][pTempSQLFactMemberID] = -1;
        AccountData[playerid][pTempSQLFactRank] = 0;
    }
    return 1;
}*/
