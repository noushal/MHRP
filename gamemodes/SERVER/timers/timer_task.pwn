task DetikFivem[4000]()
{
	DetikFivEm ++;

	if(DetikFivEm == 60)
	{
		DetikFivEm = 0;
		TambahJamFivEm();
	}

	SetWorldTime(JamFivEm);
	return 1;
}

task Server_FeatureUpdate[1000]()
{
	// Server Restart
	if(g_RestartServer)
    {
        switch(g_RestartTime)
        {
            case 1:
            {
                g_RestartServer = 0;
                g_RestartTime = 0;
                TextDrawHideForAll(gServerTextdraws[0]);

                SendRconCommand("Exit");
            }
            case 3:
            {
				SaveAll();
				
                foreach(new i : Player) if(IsPlayerConnected(i))
                    KickEx(i);

                g_RestartTime--;
            }
            default: {
                new times[3];
                GetElapsedTime(g_RestartTime--, times[0], times[1], times[2]);
                TextDrawSetString(gServerTextdraws[0], sprintf("~r~Server Restart:~w~ %02d:%02d", times[1], times[2]));
            }
        }
    }
	// Voting Time
	if(OpenVote)
	{
		if(VoteTime != 0 && VoteTime <= gettime())
		{
			SendClientMessageToAllEx(-1, ""YELLOW"VOTE:"WHITE" %s", VoteText); // "VOTE" is already in English.
			SendClientMessageToAllEx(-1, ""RED"<!>"WHITE" Voting time has ended // Yes: "GREEN"%d"WHITE" // No: "RED"%d", VoteYes, VoteNo);

			OpenVote = 0;
			VoteYes = 0;
			VoteNo = 0;
			VoteTime = 0;
			VoteText[0] = EOS;
			foreach(new i : Player) if (IsPlayerConnected(i) && PlayerVoting[i])
			{
				PlayerVoting[i] = false;
			}
		}
	}
	// Asuransi Keliling
	if(g_AsuransiAll)
    {
        switch(g_AsuransiTime)
        {
			case 1:
            {
				foreach(new i : PvtVehicles) if(!PlayerVehicle[i][pVehImpounded] && !PlayerVehicle[i][pVehInsuranced] && PlayerVehicle[i][pVehParked] < 0 && PlayerVehicle[i][pVehHelipadGarage] < 0 && PlayerVehicle[i][pVehHouseGarage] < 0 && PlayerVehicle[i][pVehFamiliesGarage] < 0 && PlayerVehicle[i][pVehFactStored] < 0)
                {
					if(PlayerVehicle[i][pVehRental] == -1)
					{
						if(IsVehicleEmpty(PlayerVehicle[i][pVehPhysic])) 
						{
							PlayerVehicle[i][pVehInsuranced] = true;
							
							if(IsValidVehicle(PlayerVehicle[i][pVehPhysic])) 
								DestroyVehicle(PlayerVehicle[i][pVehPhysic]);
							
							PlayerVehicle[i][pVehPhysic] = INVALID_VEHICLE_ID;
						}
					}
					else
					{
						if(IsVehicleEmpty(PlayerVehicle[i][pVehPhysic]))
						{
							PlayerVehicle[i][pVehRental] = -1;
							PlayerVehicle[i][pVehRentTime] = 0;
							PlayerVehicle[i][pVehExists] = false;

							foreach(new pid : Player) if(PlayerVehicle[i][pVehOwnerID] == AccountData[pid][pID])
							{
								Info(pid, "Your rental vehicle has been affected by the mobile insurance. The vehicle has been automatically removed!");
							}

							if(IsValidVehicle(PlayerVehicle[i][pVehPhysic])) 
							{
								DestroyVehicle(PlayerVehicle[i][pVehPhysic]);
								PlayerVehicle[i][pVehPhysic] = INVALID_VEHICLE_ID;
							}
							new cQuery[200];
							mysql_format(g_SQL, cQuery, sizeof(cQuery), "DELETE FROM `player_vehicles` WHERE `id` = '%d'", PlayerVehicle[i][pVehID]);
							mysql_tquery(g_SQL, cQuery);
							Iter_SafeRemove(PvtVehicles, i, i);
						}
					}
				} 
                g_AsuransiTime--;

                g_AsuransiAll = 0;
                g_AsuransiTime = 0;
                TextDrawHideForAll(gServerTextdraws[0]);

				foreach(new i : Player)
				{
					for(new txd = 0; txd < 11; txd++)
					{
						TextDrawHideForPlayer(i, Textdraw_Asuransi[txd]);
					}
					PlayAudioStreamForPlayer(i, "https://f.top4top.io/m_3285rf26u1.mp3");
				}

                SendClientMessageToAllEx(-1, ""YELLOW"[Insurance]"WHITE": Thank you, the Mobile Insurance is complete.");
            }
            default: {
                new times[3];
                GetElapsedTime(g_AsuransiTime--, times[0], times[1], times[2]);
                TextDrawSetString(Textdraw_Asuransi[10], sprintf("%02d:%02d", times[1], times[2]));
				TextDrawShowForAll(Textdraw_Asuransi[10]);
            }
        }
    }
	return 1;
}

ptask PlayerDelay[1000](playerid)
{
	if(!AccountData[playerid][pSpawned] && !AccountData[playerid][IsLoggedIn])
		return 0;
	
	if(AccountData[playerid][pHaswarehouseID] > -1)
	{
		if(AccountData[playerid][pwarehouseRentTime] != 0 && AccountData[playerid][pwarehouseRentTime] <= gettime())
		{
			AccountData[playerid][pHaswarehouseID] = -1;
			AccountData[playerid][pwarehouseRentTime] = 0; // The user is expected to input a time, which is not translatable.
			Info(playerid, "Your warehouse rental period of 30 days has expired. NOTE: Your items are still stored safely.");
		}
	}
	if(AccountData[playerid][pSKWB] > 0)
	{
		if(AccountData[playerid][pSKWBTime] != 0 && AccountData[playerid][pSKWBTime] <= gettime())
		{
			AccountData[playerid][pSKWB] = 0;
			AccountData[playerid][pSKWBTime] = 0; // The user is expected to input a time, which is not translatable.
			Info(playerid, "Your New Citizen Certificate/SKWB has expired. You are no longer considered a New Citizen.");
		}
	}
	if(AccountData[playerid][pVip] > 0)
	{
		if(AccountData[playerid][pVipTime] != 0 && AccountData[playerid][pVipTime] <= gettime())
		{
			AccountData[playerid][pVip] = 0;
			AccountData[playerid][pVipTime] = 0; // The user is expected to input a time, which is not translatable.
			Info(playerid, "Your VIP duration of 30 days has expired!");
		}
	}
	if(AccountData[playerid][pTheStars] > 0)
	{
		if(AccountData[playerid][pTheStarsTime] != 0 && AccountData[playerid][pTheStarsTime] <= gettime())
		{
			AccountData[playerid][pTheStars] = 0;
			AccountData[playerid][pTheStarsTime] = 0; // The user is expected to input a time, which is not translatable.
			Info(playerid, "Your The Stars duration of 30 days has expired.");
		}
	}
	if(AccountData[playerid][pXmasTime] != 0 && AccountData[playerid][pXmasTime] <= gettime())
	{
		AccountData[playerid][pXmasTime] = 0;
		Info(playerid, "You can now claim a gift from the Christmas tree again!");
	}
	if(AccountData[playerid][pGunLic] > 0)
	{
		if(AccountData[playerid][pGunLicTime] != 0 && AccountData[playerid][pGunLicTime] <= gettime())
		{
			AccountData[playerid][pGunLic] = 0;
			AccountData[playerid][pGunLicTime] = 0; // The user is expected to input a time, which is not translatable.
			Info(playerid, "Your Firearms License has expired, please renew it at the KCRP Police Department!");
		}
	}
	if(AccountData[playerid][pHuntingLic] > 0)
	{
		if(AccountData[playerid][pHuntingLicTime] != 0 && AccountData[playerid][pHuntingLicTime] <= gettime())
		{
			AccountData[playerid][pHuntingLic] = 0;
			AccountData[playerid][pHuntingLicTime] = 0; // The user is expected to input a time, which is not translatable.
			Info(playerid, "Your Hunting License has expired, please renew it at the KCRP Government!");
		}
	}
	// Sim Expired
	if(AccountData[playerid][pSimA] > 0)
	{
		if(AccountData[playerid][pSimATime] != 0 && AccountData[playerid][pSimATime] <= gettime())
		{
			AccountData[playerid][pSimA] = 0;
			AccountData[playerid][pSimATime] = 0; // The user is expected to input a time, which is not translatable.
			SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Your Class A Driver's License is no longer valid, you can renew it at the KCRP Police Department");
		}
	}
	if(AccountData[playerid][pSimB] > 0)
	{
		if(AccountData[playerid][pSimBTime] != 0 && AccountData[playerid][pSimBTime] <= gettime())
		{
			AccountData[playerid][pSimB] = 0;
			AccountData[playerid][pSimBTime] = 0; // The user is expected to input a time, which is not translatable.
			SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Your Class B Driver's License is no longer valid, you can renew it at the KCRP Police Department");
		}
	}
	if(AccountData[playerid][pSimC] > 0)
	{
		if(AccountData[playerid][pSimCTime] != 0 && AccountData[playerid][pSimCTime] <= gettime())
		{
			AccountData[playerid][pSimC] = 0;
			AccountData[playerid][pSimCTime] = 0; // The user is expected to input a time, which is not translatable.
			SendClientMessageEx(playerid, -1, ""YELLOW"INFORMATION:"WHITE" Your Class C Driver's License is no longer valid, you can renew it at the KCRP Police Department");
		}
	}
	// Credit Hour Expired Checking
	if(AccountData[playerid][pSKS] > 0)
	{
		if(AccountData[playerid][pSKSTime] != 0 && AccountData[playerid][pSKSTime] <= gettime())
		{
			Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Certificate of Good Health", "Your Certificate of Good Health has expired.\
			\nYou are required to renew it at a KCRP EMS Partner if you wish.", "Close", "");
			AccountData[playerid][pSKS] = 0;
			AccountData[playerid][pSKSTime] = 0; // The user is expected to input a time, which is not translatable.
			format(AccountData[playerid][pSKSNameDoc], 32, "None");
			format(AccountData[playerid][pSKSRankDoc], 32, "None");
			format(AccountData[playerid][pSKSReason], 32, "None");
		}
	}
	// Police Clearance Certificate Expired Checking
	if(AccountData[playerid][pSKCK] > 0)
	{
		if(AccountData[playerid][pSKCKTime] != 0 && AccountData[playerid][pSKCKTime] <= gettime())
		{
			Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Record Certificate", "Your Police Record Certificate/Police Clearance Certificate has expired.\
			\nYou are required to renew it at the KCRP Police Department if you wish.", "Close", "");
			AccountData[playerid][pSKCK] = 0;
			AccountData[playerid][pSKCKTime] = 0; // The user is expected to input a time, which is not translatable.
			format(AccountData[playerid][pSKCKNamePol], 32, "None");
			format(AccountData[playerid][pSKCKRankPol], 32, "None");
			format(AccountData[playerid][pSKCKReason], 32, "None");
		}
	}
	// Bpjs Expired Checking
	if(AccountData[playerid][pBPJS] > 0)
	{
		if(AccountData[playerid][pBPJSTime] != 0 && AccountData[playerid][pBPJSTime] <= gettime())
		{
			Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- KCRP Health Card", "Your KCRP Health Card/BPJS has expired.\
			\nYou are required to renew it at a KCRP EMS Partner if you wish.", "Close", "");
			AccountData[playerid][pBPJS] = 0;
			AccountData[playerid][pBPJSTime] = 0; // The user is expected to input a time, which is not translatable.
			format(AccountData[playerid][pBPJSLevel], 32, "None");
		}
	}
	if(AccountData[playerid][pSideJobTime] > 0)
	{
		AccountData[playerid][pSideJobTime]--;
	}
	if(AccountData[playerid][pForkliftTime] > 0)
	{
		AccountData[playerid][pForkliftTime]--;
		if(AccountData[playerid][pForkliftTime] == 0)
		{
			AccountData[playerid][pForkliftTime] = 0;
			SendClientMessageEx(playerid, -1, ""PINK"<!>"WHITE" You can now do the Forklift job again!");
		}
	}
	if(AccountData[playerid][pSweeperTime] > 0)
	{
		AccountData[playerid][pSweeperTime]--;
		if(AccountData[playerid][pSweeperTime] == 0) // The user is expected to input a time, which is not translatable.
		{
			AccountData[playerid][pSweeperTime] = 0;
			SendClientMessageEx(playerid, -1, ""PINK"<!>"WHITE" You can now do the Sweeper job again!");
		}
	}
	if(AccountData[playerid][pDeliveryTime] > 0)
	{
		AccountData[playerid][pDeliveryTime]--;
		if(AccountData[playerid][pDeliveryTime] == 0) // The user is expected to input a time, which is not translatable.
		{
			AccountData[playerid][pDeliveryTime] = 0;
			SendClientMessageEx(playerid, -1, ""PINK"<!>"WHITE" You can now do the Delivery job again!");
		}
	}
	if(AccountData[playerid][pTrashmasterDelay] > 0)
	{
		AccountData[playerid][pTrashmasterDelay]--;
		if(AccountData[playerid][pTrashmasterDelay] == 0) // The user is expected to input a time, which is not translatable.
		{
			AccountData[playerid][pTrashmasterDelay] = 0;
			SendClientMessageEx(playerid, -1, ""PINK"<!>"WHITE" You can now do the Trashmaster job again!");
		}
	}
	if(AccountData[playerid][pBusTime] > 0)
	{
		AccountData[playerid][pBusTime]--;
	}
	if(AccountData[playerid][pMowerTime] > 0)
	{
		AccountData[playerid][pMowerTime]--;
		if(AccountData[playerid][pMowerTime] == 0) // The user is expected to input a time, which is not translatable.
		{
			AccountData[playerid][pMowerTime] = 0;
			SendClientMessageEx(playerid, -1, ""LIGHTGREEN"[i]"WHITE" You can now do the mowing job again!");
		}
	}
	if(AccountData[playerid][pWarn] >= 20)
	{
		new query[525], PlayerIP[16], playerName[24];
		GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
		GetPlayerName(playerid, playerName, MAX_PLAYER_NAME);
		AccountData[playerid][pWarn] = 0;
		SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been automatically permanently banned from the server. "DARKORANGE"Reason: 20 Total Warnings", playerName, playerid);

		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO player_bans(name, ip, admin, reason, ban_date, ban_expire) VALUES ('%s', '%s', 'Server Ban', '20 Total Warning', %i, '0')", playerName, PlayerIP, gettime());
		mysql_tquery(g_SQL, query);
		KickEx(playerid);
	}
	return 1;
}

ptask playerLevel_Update[999](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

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

	if(AccountData[playerid][pLevelUp] >= scoremath)
	{
		if(AccountData[playerid][pLevel] > 0 && AccountData[playerid][pLevel] < 100) // Change the condition here
		{
			AccountData[playerid][pLevel]++;
			SetPlayerScore(playerid, AccountData[playerid][pLevel]);
		}
	} 

	if(AccountData[playerid][pLevel] >= 100)
	{
		AccountData[playerid][pLevel] = 100;
		SetPlayerScore(playerid, AccountData[playerid][pLevel]);
	}
	return 1;
}

ptask PlayerExpUp[1800000](playerid)
{
	if(!AccountData[playerid][pSpawned])	
		return 0;
	
	AccountData[playerid][pLevelUp] += 10;
	return 1;
}

/*ptask playerTimer[1000](playerid)
{
	if(SQL_IsCharacterLogged(playerid))
	{
		AccountData[playerid][pSeconds] ++, AccountData[playerid][pCurrSeconds] ++;
		if(AccountData[playerid][pSeconds] == 60)
		{
			AccountData[playerid][pMinutes] ++, AccountData[playerid][pCurrMinutes] ++;
			AccountData[playerid][pSeconds] = 0, AccountData[playerid][pCurrSeconds] = 0;

			switch(AccountData[playerid][pMinutes])
			{
				case 60:
				{
					AccountData[playerid][pHours] ++;
					AccountData[playerid][pLevelUp] += 5;
					AccountData[playerid][pMinutes] = 0;
					UpdatePlayerData(playerid);

					// if(++ AccountData[playerid][pLevelUp] >= scoremath)
					// {
					// 	if(AccountData[playerid][pLevel] <= 100)
					// 	{
					// 		AccountData[playerid][pLevel] ++;
					// 		AccountData[playerid][pHours] ++;
					// 		SetPlayerScore(playerid, AccountData[playerid][pLevel]);
					// 	}
					// }
				}
			}
			if(AccountData[playerid][pCurrMinutes] == 60)
			{
				AccountData[playerid][pCurrMinutes] = 0;
				AccountData[playerid][pCurrHours] ++;
			}
		}
	}
	return 1;
}*/

task SimpanSemua[60000]()
{
    static save_counter;

    if(save_counter++ >= 10)
    {
        SaveAll();    
        save_counter = 0;
    }
    return 1;
}
