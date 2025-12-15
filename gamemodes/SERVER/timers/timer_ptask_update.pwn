ptask PlayerUpdate[1000](playerid)
{
	if (AccountData[playerid][IsLoggedIn] && AccountData[playerid][pSpawned])
	{
		if(AccountData[playerid][newCitizen]) {
			new weap = GetPlayerWeaponEx(playerid);
			SetPlayerArmedWeapon(playerid, weap);
		}

		if(CompassVisible[playerid])
	    {
	        if(IsPlayerInAnyVehicle(playerid))
	    	{
	        new Float:angle;
	        GetPlayerFacingAngle(playerid, angle);

	        // Update compass direction based on angle
	        if(angle >= 337.5 || angle < 22.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "N");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 22.5 && angle < 67.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "NE");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 67.5 && angle < 112.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "E");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 112.5 && angle < 157.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "SE");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 157.5 && angle < 202.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "S");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 202.5 && angle < 247.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "SW");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 247.5 && angle < 292.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "W");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        else if(angle >= 292.5 && angle < 337.5)
	        {
	            PlayerTextDrawSetString(playerid, JADENCOMPAS[playerid][5], "NW");
	            PlayerTextDrawShow(playerid, JADENCOMPAS[playerid][5]);
	        }
	        }
	    }
	    if(IsPlayerInAnyVehicle(playerid))
	    {
	        new vehicleid = GetPlayerVehicleID(playerid);
	        new Float:speedX, Float:speedY, Float:speedZ;
	        GetVehicleVelocity(vehicleid, speedX, speedY, speedZ);

	        new Float:speed = floatsqroot(speedX*speedX + speedY*speedY + speedZ*speedZ);

	        if(speed > 2.5) // Normal kecepatan Vehicle ~0.5 - 1.2
	        {
	            SendStaffMessage(0xFF0000FF, "[ANTICHEAT] Suspicious speed detected by player %s[%d]!", GetPlayerNameEx(playerid), playerid);
	        }
	    }
	    if(AccountData[playerid][pMainXo] == 1)
	    {
	    if (PlayerInfoXo[sltX][rb7a1] == 3 || PlayerInfoXo[sltX][rb7a2] == 3 || PlayerInfoXo[sltX][rb7a3] == 3 || PlayerInfoXo[sltX][rb7a4] == 3 || PlayerInfoXo[sltX][rb7a5] == 3 || PlayerInfoXo[sltX][rb7a6] == 3 || PlayerInfoXo[sltX][rb7a7] == 3 || PlayerInfoXo[sltX][rb7a8] == 3)
	    {
	        	xowin(sltX);
		}
		if (PlayerInfoXo[sltO][rb7a1] == 3 || PlayerInfoXo[sltO][rb7a2] == 3 || PlayerInfoXo[sltO][rb7a3] == 3 || PlayerInfoXo[sltO][rb7a4] == 3 || PlayerInfoXo[sltO][rb7a5] == 3 || PlayerInfoXo[sltO][rb7a6] == 3 || PlayerInfoXo[sltO][rb7a7] == 3 || PlayerInfoXo[sltO][rb7a8] == 3)
		{
	        	xowin(sltO);
		}
		if (erblasa[playerid][1] == 1 && erblasa[playerid][2] == 1 && erblasa[playerid][3] == 1 && erblasa[playerid][4] == 1 && erblasa[playerid][5] == 1 && erblasa[playerid][6] == 1 && erblasa[playerid][7] == 1 && erblasa[playerid][8] == 1 && erblasa[playerid][9] == 1)
		{
	        	fuller(playerid);
	        	AccountData[playerid][pMainXo] = 1;
				AccountData[sltX][pMainXo] = 1;
				AccountData[sltO][pMainXo] = 1;
				SelectTextDraw(playerid, COLOR_LOGS);
				SelectTextDraw(sltX, COLOR_LOGS);
				SelectTextDraw(sltO, COLOR_LOGS);
	        	//for(new i = 0; i < 29; i++) PlayerTextDrawShow(playerid, HandphoneLockScreen[playerid][i]);
	        	//ShowPlayerDialog(sltO, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", "!  :/ Draw !", "Okey", ""),ShowPlayerDialog(sltX, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", "!  :/ Draw !", "Okey", "");
				for(new i=0; i < 64; i++)
			    {
			    	PlayerTextDrawHide(sltX,HandphoneGameXo[sltX][i]);
			    	PlayerTextDrawHide(sltO,HandphoneGameXo[sltO][i]);
			    }
			    for(new i = 0; i < 33; i++) PlayerTextDrawShow(sltX, HandphoneGameXoDraw[sltX][i]);
			    for(new i = 0; i < 33; i++) PlayerTextDrawShow(sltO, HandphoneGameXoDraw[sltO][i]);
			    //SetPlayerHealth(sltO,100),SetPlayerHealth(sltX,100);
			    MatchInfo[playerid][Fullxo] = 0,MatchInfo[sltX][Fullxo] = 0,MatchInfo[sltO][Fullxo] = 0,TogglePlayerControllable(sltO, true),TogglePlayerControllable(sltX, true);
				sltX=-1,sltO=-1,xocash=0;
		}
		}
	    new Float:x, Float:y, Float:z;
	    GetPlayerPos(playerid, x, y, z);

	    if (x > 3000.0 || x < -3000.0 || y > 3000.0 || y < -3000.0)
	    {
	        g_WarningCount[playerid]++;
	        SendClientMessage(playerid, 0xFF0000FF, "[ANTI-CHEAT] You are outside the map area!");

	        // Teleport kembali ke lokasi aman (spawn)

	        SetPlayerPos(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ]);
	        SetPlayerFacingAngle(playerid, AccountData[playerid][pPosA]);
	        SetPlayerInterior(playerid, AccountData[playerid][pInt]);
	        SetPlayerVirtualWorld(playerid, AccountData[playerid][pWorld]);

	        if (g_WarningCount[playerid] >= MAX_AREA_WARNINGS)
	        {
	            SendStaffMessage(0xFF0000FF, "[ANTICHEAT] Player trying to exit the map detected by %s[%d]!", GetPlayerNameEx(playerid), playerid);
	        }
	    }

	    new Float: HealthPlayers[MAX_PLAYERS], Float:ArmorPlayers[MAX_PLAYERS];
	   	GetPlayerHealth(playerid, HealthPlayers[playerid]);
		GetPlayerArmour(playerid, ArmorPlayers[playerid]);
	    if(HealthPlayers[playerid] < 0)
		{
		   HealthPlayers[playerid] = 0.0;
		}
		if(ArmorPlayers[playerid] < 0)
		{
		   ArmorPlayers[playerid] = 0.0;
		}
		if(HealthPlayers[playerid] > 100)
		{
		   HealthPlayers[playerid] = 100;
		}
		if(ArmorPlayers[playerid] > 100)
		{
		   ArmorPlayers[playerid] = 100;
		}
		if(AccountData[playerid][pHealth] < 0)
		{
		   AccountData[playerid][pHealth] = 0;
		}
		if(AccountData[playerid][pArmour] < 0)
		{
		  	AccountData[playerid][pArmour] = 0;
		}
		if(AccountData[playerid][pHealth] > 100)
		{
		  	AccountData[playerid][pHealth] = 100;
		}
		if(AccountData[playerid][pHealth] > AccountData[playerid][pHealth])
		{
		  	AccountData[playerid][pHealth] = AccountData[playerid][pHealth];
		  	SetPlayerHealth(playerid, AccountData[playerid][pHealth]);
		}
		if(AccountData[playerid][pArmour] > 100)
		{
		   AccountData[playerid][pArmour] = 100;
		}
		if(HealthPlayers[playerid] > 100 && AccountData[playerid][pAdmin] < 1)
		{
		    Kick(playerid);
		    new strrcheat[42+10+145];
			format(strrcheat, 42+10+145, "{FFFFFF}Mallu Hub Roleplay - Anti Cheat\n\n{FF9200}You have been kicked for suspected Health Cheat\n\nIf you were kicked incorrectly, take a screenshot (F8) and go to the technical section of the forum.");
			ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "{FFD300}IND-AC", strrcheat , "OK","");

			return 1;
		}
		 	//Anti Armour Hacks
		if(ArmorPlayers[playerid] > 100 && AccountData[playerid][pAdmin] < 1)
		{
			new strrcheat[42+10+145];
			format(strrcheat, 42+10+145, "{FFFFFF}Mallu Hub Roleplay - Anti Cheat\n\n{FF9200}You have been kicked for suspected Health Cheat\n\nIf you were kicked incorrectly, take a screenshot (F8) and go to the technical section of the forum.");
			ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "{FFD300}AG-AC", strrcheat , "OK","");
			Kick(playerid);
		}
		if(AccountData[playerid][pSpec] != -1)
		{
			new
				targetid = AccountData[playerid][pSpec];
		
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][1], sprintf("~g~%s_(%d)", ReturnName(targetid), targetid));
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][2], sprintf("Cash:~y~_%s", FormatMoney(AccountData[targetid][pMoney])));
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][3], sprintf("HP:~y~_%d.0", GetHealth(targetid)));
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][4], sprintf("AM:~y~_%d.0", GetArmor(targetid)));
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][5], sprintf("Int:~y~_%d_~w~WID:~y~_%d", GetPlayerInterior(targetid), GetPlayerVirtualWorld(targetid)));
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][6], sprintf("Hungry:~y~_%d%%_~w~Thirst:~y~_%d%%", AccountData[targetid][pHunger] , AccountData[targetid][pThirst]));
			PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][7], sprintf("FPS:~y~_%d_~w~Ping:~y~_%dms", GetPlayerFPS(targetid), GetPlayerPing(targetid)));
		}
		
		/* Anti Jetpack Hacks */
		if(GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_USEJETPACK && !AccountData[playerid][pJetpack])
		{
			SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd] "YELLOW"%s(%d)"ARWIN1" has been kicked from the server for using Jetpack Hacks", ReturnName(playerid), playerid);
			KickEx(playerid);
		}
		
		/* FPS Info */
		if(AccountData[playerid][ToggleFPS])
		{
			PlayerTextDrawSetString(playerid, FPStextdraws[playerid][0], sprintf("~r~FPS:_~w~%d~n~~r~PL:_~w~%.2f", GetPlayerFPS(playerid), GetPlayerPacketLoss(playerid)));
			PlayerTextDrawShow(playerid, FPStextdraws[playerid][0]);
		}

		/* Weapon Attachment */
		if(NetStats_GetConnectedTime(playerid) - WeaponTick[playerid] >= 250)
		{
			static weaponid, ammo, objectslot, count, index;

			for (new i = 2; i <= 7; i++) //Loop only through the slots that may contain the wearable weapons
			{
				GetPlayerWeaponData(playerid, i, weaponid, ammo);
				index = weaponid - 22;

				if (weaponid && ammo && !WeaponSettings[playerid][index][Hidden] && IsWeaponWearable(weaponid) && EditingWeapon[playerid] != weaponid)
				{
					objectslot = GetWeaponObjectSlot(weaponid);

					if (GetPlayerWeapon(playerid) != weaponid)
						SetPlayerAttachedObject(playerid, objectslot, GetWeaponModel(weaponid), WeaponSettings[playerid][index][Bone], WeaponSettings[playerid][index][Position][0], WeaponSettings[playerid][index][Position][1], WeaponSettings[playerid][index][Position][2], WeaponSettings[playerid][index][Position][3], WeaponSettings[playerid][index][Position][4], WeaponSettings[playerid][index][Position][5], 1.0, 1.0, 1.0);

					else if (IsPlayerAttachedObjectSlotUsed(playerid, objectslot)) RemovePlayerAttachedObject(playerid, objectslot);
				}
			}
			for (new i = 6; i <= 8; i++) if (IsPlayerAttachedObjectSlotUsed(playerid, i))
			{
				count = 0;

				for (new j = 22; j <= 38; j++) if (PlayerHasWeapon(playerid, j) && GetWeaponObjectSlot(j) == i)
					count++;

				if(!count) RemovePlayerAttachedObject(playerid, i);
			}
			WeaponTick[playerid] = NetStats_GetConnectedTime(playerid);
		}

		/* Anti Money Hack */
		if(GetPlayerMoney(playerid) != AccountData[playerid][pMoney])
		{
			ResetPlayerMoney(playerid);
			GivePlayerMoney(playerid, AccountData[playerid][pMoney]);
		}

		/* Pengurangan Data */
		if(AccountData[playerid][pJail] <= 0) // jika sedang No dipenjara admin
		{
			if(AccountData[playerid][pStress] > 100)
			{
				AccountData[playerid][pStress] = 100;
			}
			if(AccountData[playerid][pStress] < 0)
			{
				AccountData[playerid][pStress] = 0;
			}
			if(AccountData[playerid][pHunger] > 100)
			{
				AccountData[playerid][pHunger] = 100;
			}
			if(AccountData[playerid][pHunger] < 0)
			{
				AccountData[playerid][pHunger] = 0;
			}
			if(AccountData[playerid][pThirst] > 100)
			{
				AccountData[playerid][pThirst] = 100;
			}
			if(AccountData[playerid][pThirst] < 0)
			{
				AccountData[playerid][pThirst] = 0;
			}
		}

		/* Textdraw Death */
		if(AccountData[playerid][pInjured])
		{
			if(AccountData[playerid][pInjuredTime] > 0)
			{
				static hours, minutes, seconds;
				GetElapsedTime(AccountData[playerid][pInjuredTime] --, hours, minutes, seconds);

				// Split minutes into tens and ones
				new minutes_tens = minutes / 10;
				new minutes_ones = minutes % 10;

				// Split seconds into tens and ones
				new seconds_tens = seconds / 10;
				new seconds_ones = seconds % 10;

				PlayerTextDrawSetString(playerid, DeathTD[playerid][5], sprintf("%d", minutes_tens)); // minutes tens
				PlayerTextDrawSetString(playerid, DeathTD[playerid][6], sprintf("%d", minutes_ones)); // minutes ones
				PlayerTextDrawSetString(playerid, DeathTD[playerid][7], sprintf("%d", seconds_tens)); // seconds tens
				PlayerTextDrawSetString(playerid, DeathTD[playerid][8], sprintf("%d", seconds_ones)); // seconds ones

				forex(u, 21)
				{
					PlayerTextDrawShow(playerid, DeathTD[playerid][u]);
				}

				ApplyAnimationEx(playerid, "WUZI", "CS_DEAD_GUY", 4.1, 0, 0, 0, 1, 0, 1);
				SetPlayerHealthEx(playerid, 99999);

				if(!AccountData[playerid][pInjuredTime])
				{
					SetPlayerHealthEx(playerid, 100.0);
					AccountData[playerid][pHunger] = 100;
					AccountData[playerid][pThirst] = 100;
					AccountData[playerid][pStress] = 0;
					AccountData[playerid][pInjured] = 0;
					AccountData[playerid][pInjuredTime] = 0;
					Inventory_Clear(playerid);
					ResetPlayerWeaponsEx(playerid);

					SendClientMessageEx(playerid, -1, ""YELLOW"[COMA]: {ffffff}Your character is in a coma due to loss of "RED"blood "WHITE"and all your "ORANGE"items "WHITE"and "GREEN"money "RED"are gone!");

					SetPlayerPositionEx(playerid, 1333.4708,722.0023,11.6093,93.9083, 5000);
					SetPlayerVirtualWorldEx(playerid, 1);
					SetPlayerInteriorEx(playerid, 1);
				}
			}
		}

		/* Pengurangan Data 2 */
		if(AccountData[playerid][pInjured] == 0 && AccountData[playerid][pGender] != 0) 
		{
			//PlayerTextDrawHide(playerid, NXRP_Injured[playerid][0]);
			for(new i; i < 21; i++) PlayerTextDrawHide(playerid, DeathTD[playerid][i]);

			if(AccountData[playerid][pStress] < 99)
			{
				TextDrawHideForPlayer(playerid, StressPurple[0]);
			}
			if(++ AccountData[playerid][pStressTime] >= 105 && GetPlayerVIPLevel(playerid) < 3)
			{
				if(AccountData[playerid][pInjured] != 1 && !IsPlayerInEvent(playerid))
				{
					if(!IsAUnstressArea(playerid))
					{
						AccountData[playerid][pStress]++;

						if(AccountData[playerid][pStress] >= 99)
						{
							TextDrawShowForPlayer(playerid, StressPurple[0]);
							SetPlayerDrunkLevel(playerid, 10000);
						}
					}
					else
					{
						AccountData[playerid][pStress] -= 10;

						if(AccountData[playerid][pStress] < 97)
						{
							SetPlayerDrunkLevel(playerid, 0);
							TextDrawHideForPlayer(playerid, StressPurple[0]);
						}
					}
				}
				AccountData[playerid][pStressTime] = 0;
			}
			if(++ AccountData[playerid][pHungerTime] >= 525)
			{
				if(AccountData[playerid][pHunger] > 0 && AccountData[playerid][pInjured] != 1 && !IsPlayerInEvent(playerid))
				{
					AccountData[playerid][pHunger] -= 5;
				}
				else if(AccountData[playerid][pHunger] <= 0 && AccountData[playerid][pInjured] != 1)
				{
					if(IsPlayerInAnyVehicle(playerid))
						RemovePlayerFromVehicle(playerid);
					SetPlayerHealth(playerid, 0.0);
				}
				AccountData[playerid][pHungerTime] = 0;
			}
			if(++ AccountData[playerid][pThirstTime] >= 500)
			{
				if(AccountData[playerid][pThirst] > 0 && AccountData[playerid][pInjured] != 1 && !IsPlayerInEvent(playerid))
				{
					AccountData[playerid][pThirst] -= 5;
				}
				else if(AccountData[playerid][pThirst] <= 0 && AccountData[playerid][pInjured] != 1)
				{
					if(IsPlayerInAnyVehicle(playerid))
						RemovePlayerFromVehicle(playerid);
					SetPlayerHealth(playerid, 0.0);
				}
				AccountData[playerid][pThirstTime] = 0;
			}
		}

		/* Admin Duty Timer */
		if(AccountData[playerid][pAdminDuty])
		{
			AccountData[playerid][aDutyTimer] ++;
		}

		/* Masker Label Update */
		if(AccountData[playerid][pMaskOn])
		{
			new Float:health, Float:armor;
			GetPlayerHealth(playerid, health);
			GetPlayerArmour(playerid, armor);
			if(IsValidDynamic3DTextLabel(AccountData[playerid][pMaskLabel]))
			{
				UpdateDynamic3DTextLabelText(AccountData[playerid][pMaskLabel], -1, sprintf("Mask #%d\nH: ["RED_E"%.2f"WHITE"] A: [%.2f]", AccountData[playerid][pMaskID], health, armor));
			}
		}

		/* Taser Update */
		if(AccountData[playerid][pStunned] > 0)
		{
			AccountData[playerid][pStunned]--;

			if(GetPlayerAnimationIndex(playerid) != 388)
				ApplyAnimation(playerid, "CRACK", "crckdeth4", 4.0, 0, 0, 0, 1, 0, 1);
			
			if(!AccountData[playerid][pStunned])
			{
				TogglePlayerControllable(playerid, 1);
				ShowPlayerFooter(playerid, "~w~You are no longer ~r~stunned");
			}
		}
 
		/* HUD Update */
		if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT && !AccountData[playerid][pProgress])
		{
		    PlayerTextDrawTextSize(playerid, HBEDITZY[playerid][1], 14.500000, GetHealth(playerid) * (-18.000000/100));
			PlayerTextDrawTextSize(playerid, HBEDITZY[playerid][4], 14.500000, GetArmor(playerid) * (-18.000000/100));
			PlayerTextDrawTextSize(playerid, HBEDITZY[playerid][7], 14.500000, AccountData[playerid][pHunger] * (-18.000000/100));
			PlayerTextDrawTextSize(playerid, HBEDITZY[playerid][10], 14.500000, AccountData[playerid][pThirst] * (-18.000000/100));
			PlayerTextDrawTextSize(playerid, HBEDITZY[playerid][13], 14.500000, AccountData[playerid][pStress] * (-18.000000/100));
			//PlayerTextDrawSetString(playerid, HbeStuffs[playerid][40], sprintf("%d", GetHealth(playerid)));
			//PlayerTextDrawSetString(playerid, HbeStuffs[playerid][41], sprintf("%d", GetArmor(playerid)));
			//PlayerTextDrawSetString(playerid, HbeStuffs[playerid][42], sprintf("%d", AccountData[playerid][pHunger]));
		//	PlayerTextDrawSetString(playerid, HbeStuffs[playerid][43], sprintf("%d", AccountData[playerid][pThirst]));
			//PlayerTextDrawSetString(playerid, HbeStuffs[playerid][44], sprintf("%d", AccountData[playerid][pStress]));
		}
		
		/* Good Mood Mode */
		if(AccountData[playerid][pGoodMood])
		{
			AccountData[playerid][pHunger] = 100;
			AccountData[playerid][pThirst] = 100;
			AccountData[playerid][pStress] = 0;
		}

		/* Enum Berat */
		if(AccountData[playerid][pBeratItem] <= 0)
		{
			AccountData[playerid][pBeratItem] = 0;
		}
		else if(AccountData[playerid][pBeratItem] > 50)
		{
			AccountData[playerid][pBeratItem] = 50;
		}

		/* Signal EMS */
		if(SignalExists[playerid] && SignalTimer[playerid] > 0)
		{
			SignalTimer[playerid] --;
			if(!SignalTimer[playerid])
			{
				SignalExists[playerid] = false;
				SignalTimer[playerid] = 0;
				SignalPos[playerid][0] = SignalPos[playerid][1] = SignalPos[playerid][2] = 0.0;
				Info(playerid, "You can now send a signal to EMS again!");
			}
		}

		/* Fixme */
		if(FixmeExists[playerid])
		{
			if(FixmeTime[playerid] != 0 && FixmeTime[playerid] <= gettime())
			{
				FixmeExists[playerid] = false;
				FixmeOption[playerid] = 0;
				FixmeTime[playerid] = 0;
				Info(playerid, "No one responded to your fixme. You can submit it again!");
			}
		}
	}
	return 1;
}

ptask NewCitizenTick[1000](playerid)
{
	if(!AccountData[playerid][pSpawned] && AccountData[playerid][newCitizenTimer] > 0)
		return 0;

	AccountData[playerid][newCitizenTimer]--;
	new hours, minutes, seconds;
	GetElapsedTime(AccountData[playerid][newCitizenTimer], hours, minutes, seconds);                    
	PlayerTextDrawSetString(playerid, UI_NEWPLAYER[playerid][9], sprintf("%02dh:%02dm", hours, minutes));
	if(AccountData[playerid][newCitizenTimer] == 0)
	{
		AccountData[playerid][newCitizenTimer] = 0;
		AccountData[playerid][newCitizen] = false;
		forex(i, 10) PlayerTextDrawHide(playerid, UI_NEWPLAYER[playerid][i]);
	}
	return 1;
}

ptask OnlineTimerUpdate[1500](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	AccountData[playerid][OnlineTimer] ++;
	return 1;
}

ptask AlertNeeds_Player[180000](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	if(AccountData[playerid][pHunger] <= 20) {
		SendClientMessageEx(playerid, -1, ""VERONADOT"Your character is feeling hungry // %d Percent", AccountData[playerid][pHunger]);
	}
	if(AccountData[playerid][pThirst] <= 20) {
		SendClientMessageEx(playerid, -1, ""VERONADOT"Your character is feeling thirsty // %d Percent", AccountData[playerid][pThirst]);
	}
	if(AccountData[playerid][pStress] >= 90) {
		SendClientMessageEx(playerid, -1, ""VERONADOT"Your character is about to get stressed // %d Percent", AccountData[playerid][pStress]);
	}
	return 1;
}

ptask ac_PlayerUpdate[800](playerid)
{
	if(!AccountData[playerid][pSpawned] || !AccountData[playerid][IsLoggedIn]) 
		return 0;

	if (GetPlayerWeapon(playerid) != AccountData[playerid][pWeapon])
    {
        AccountData[playerid][pWeapon] = GetPlayerWeapon(playerid);

        if (AccountData[playerid][pWeapon] >= 1 && AccountData[playerid][pWeapon] <= 45 && AccountData[playerid][pWeapon] != 40 && AccountData[playerid][pGuns][g_aWeaponSlots[AccountData[playerid][pWeapon]]] != GetPlayerWeapon(playerid) && !DurringHunting[playerid] && !IsPlayerInEvent(playerid) && !PlayerTaserOn[playerid] && !AccountData[playerid][menuShowed])
        {
            printf("[debug] OnPlayerWeaponHack (UCP: %s Name: %s WeaponID: %d Ammo: %d)", AccountData[playerid][pUCP], ReturnPlayerName(playerid), GetPlayerWeapon(playerid), GetPlayerAmmo(playerid));

            SendAdminMessage(X11_RED, "[AntiCheat]: "YELLOW"%s(%d)"LIGHTGREY" detected using (Weapon Hacks: {FFFF00}%s"LIGHTGREY")", ReturnName(playerid), playerid, ReturnWeaponName(AccountData[playerid][pWeapon]));
            ResetWeapons(playerid);
            KickEx(playerid);
        }
        else if (AccountData[playerid][pWeapon] >= 1 && AccountData[playerid][pWeapon] <= 45 && AccountData[playerid][pWeapon] == 40 && AccountData[playerid][pGuns][g_aWeaponSlots[AccountData[playerid][pWeapon]]] != GetPlayerWeapon(playerid) && !DurringHunting[playerid] && !IsPlayerInEvent(playerid) && !PlayerTaserOn[playerid] && !AccountData[playerid][menuShowed])
        {
            printf("[debug] OnPlayerCrasher (UCP: %s Name: %s)", AccountData[playerid][pUCP], ReturnPlayerName(playerid));

            SendAdminMessage(X11_RED, "[AntiCheat]: "YELLOW"%s(%d)"LIGHTGREY" has been kicked from the server for detected use of Crasher.luac", ReturnName(playerid), playerid);
            ResetWeapons(playerid);
            KickEx(playerid);
        }
    }
	static Float:AM;
	GetPlayerArmour(playerid, AM);
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1 && AccountData[playerid][pFaction] != FACTION_POLICE && !IsPlayerInEvent(playerid))
	{
		if(AM >= 100)
		{
			SetPlayerArmourEx(playerid, 0);
			SendClientMessageToAllEx(X11_RED, "[AntiCheat]: "YELLOW"[%s] %s (%d)"ARWIN1" detected using armor hack "YELLOW"New :[100.0]", AccountData[playerid][pUCP], ReturnName(playerid), playerid);
			KickEx(playerid);
		}
	}
	new Float:H;
	GetPlayerHealth(playerid, H);
	if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1 && !AccountData[playerid][pInjured] && !IsPlayerInEvent(playerid))
	{
		if(H > 105.0)
		{
			SetPlayerHealthEx(playerid, 100.0);
			SendClientMessage(playerid, -1, "[i] Our system has successfully restored your health to no more than "YELLOW"100%%");
		}
	}
	return 1;
}

ptask PlayerDragging_Update[550](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	if(IsDragging[playerid] != INVALID_PLAYER_ID)
	{
		new targetid = IsDragging[playerid];
		AccountData[targetid][pInBiz] = AccountData[playerid][pInBiz];
		AccountData[targetid][pInHouse] = AccountData[playerid][pInHouse];
		AccountData[targetid][pInDoor] = AccountData[playerid][pInDoor];

		new Float:X, Float:Y, Float:Z, Float:Ang;
		GetPlayerPos(playerid, X, Y, Z);
		GetPlayerFacingAngle(playerid, Ang);

		X += (0.75 * -floatsin(-Ang, degrees));
		Y += (0.75 * -floatcos(-Ang, degrees));
		SetPlayerPos(targetid, X, Y, Z);
		if(GetPlayerInterior(targetid) != GetPlayerInterior(playerid))
		{
			SetPlayerInterior(targetid, GetPlayerInterior(playerid));
		}
		if(GetPlayerVirtualWorld(targetid) != GetPlayerVirtualWorld(playerid))
		{
			SetPlayerVirtualWorld(targetid, GetPlayerVirtualWorld(playerid));
		}
	}
	return 1;
}

ptask PlayerCompassUpdate[950](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

	if(IsPlayerConnected(playerid))
	{
		new Float:X, Float:Y, Float:Z, Float:Ang;
		GetPlayerPos(playerid, X, Y, Z);

		if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{
			GetVehicleZAngle(GetPlayerVehicleID(playerid), Ang);
		}
		else
		{
			GetPlayerFacingAngle(playerid, Ang);
		}

		static frmtcompass[258]; // "frmtcompass" is a variable name, it should not be translated.
		if (Ang >= 348.75 || Ang < 11.25) frmtcompass = "North";
		else if (Ang >= 258.75 && Ang < 281.25) frmtcompass = "East";
		else if (Ang >= 303.75 && Ang < 326.25) frmtcompass = "Northeast";
		else if (Ang >= 168.75 && Ang < 191.25) frmtcompass = "South";
		else if (Ang >= 213.75 && Ang < 236.25) frmtcompass = "Southeast";
		else if (Ang >= 78.75 && Ang < 101.25) frmtcompass = "West";
		else if (Ang >= 33.75 && Ang < 56.25) frmtcompass = "Northwest";
		else if (Ang >= 123.25 && Ang < 146.25) frmtcompass = "Southwest";
		//PlayerTextDrawSetString(playerid, VehicleTextdraws[playerid][0], sprintf("%s_l_%s", frmtcompass, GetLocation(X, Y, Z)));
	}
	return 1;
}

ptask PlayerVehUpdate[1000](playerid)
{
	if(!AccountData[playerid][pSpawned])
		return 0;

    new vehid = GetPlayerVehicleID(playerid);

	if(IsValidVehicle(GetPlayerVehicleID(playerid)))
	{
		if(!GetEngineStatus(GetPlayerVehicleID(playerid)) && IsEngineVehicle(GetPlayerVehicleID(playerid)) && !IsABike(GetPlayerVehicleID(playerid)))
		{
			SwitchVehicleEngine(GetPlayerVehicleID(playerid), false);
		}
		if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{
			new Float:vHealth;
			GetVehicleHealth(GetPlayerVehicleID(playerid), vHealth);
			if(IsValidVehicle(GetPlayerVehicleID(playerid)) && vHealth <= 350.0)
			{
				SwitchVehicleEngine(GetPlayerVehicleID(playerid), false);
				ShowPlayerFooter(playerid, "~w~Engine~r~ Totalled", 2000);
			}
		}
		if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{
			new vFuel = GetFuel(vehid);

			if(vFuel < 0) vFuel = 0;
			else if(vFuel >= 100) vFuel = 100;

			static Float:kecepatan;
			kecepatan = GetVehicleSpeed(vehid);

			PlayerTextDrawSetString(playerid, speedoBaru[playerid][20], sprintf("%.0f", GetVehicleSpeed(vehid)));
			PlayerTextDrawTextSize(playerid, speedoBaru[playerid][64], 3.000, VehicleCore[vehid][vCoreFuel] * (-38.000/100));
            PlayerTextDrawShow(playerid, speedoBaru[playerid][64]);
			//bargearbox
			if(kecepatan < 0.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "R");
			}
			else
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "N");
			}
			//barspeed
			if(kecepatan > 1.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "1");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][46]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][46]);
			}
			if(kecepatan > 10.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][47]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][47]);
			}
			if(kecepatan > 20.0)
			{
				PlayerTextDrawSetString(playerid,speedoBaru[playerid][32], "2");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][48]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][48]);
			}
			if(kecepatan > 30.0)
			{

				PlayerTextDrawShow(playerid, speedoBaru[playerid][49]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][49]);
			}
			if(kecepatan > 40.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "3");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][50]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][50]);
			}
			if(kecepatan > 50.0)
			{

				PlayerTextDrawShow(playerid, speedoBaru[playerid][51]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][51]);
			}
			if(kecepatan > 60.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][52]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][52]);
			}
			if(kecepatan > 70.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "4");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][53]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][53]);
			}
			if(kecepatan > 80.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][54]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][54]);
			}
			if(kecepatan > 90.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "5");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][55]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][55]);
			}
			if(kecepatan > 100.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][56]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][56]);
			}
			if(kecepatan > 110.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][57]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][57]);
			}
			if(kecepatan > 120.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "6");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][58]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][58]);
			}
			if(kecepatan > 130.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][59]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][59]);
			}
			if(kecepatan > 145.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][60]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][60]);
			}
			if(kecepatan > 160.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][61]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][61]);
			}
			if(kecepatan > 170.0)
			{
				PlayerTextDrawShow(playerid, speedoBaru[playerid][62]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][62]);
			}
			if(kecepatan > 180.0)
			{
				PlayerTextDrawSetString(playerid, speedoBaru[playerid][32], "7");
				PlayerTextDrawShow(playerid, speedoBaru[playerid][63]);
			}
			else
			{
				PlayerTextDrawHide(playerid, speedoBaru[playerid][63]);
			}
			//PlayerCompassUpdate(playerid, vehid);
		}
	}
	return 1;
}
