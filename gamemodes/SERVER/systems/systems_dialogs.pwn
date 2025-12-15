Dialog:HouseSpawn_Option(playerid, response, listitem, inputtext[])
{
	if(!response)
	{
		ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWNEXPIRED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Spawn Location",
		"Spawn Point\tDetails\tLocation\
		\nMHRP Airport\tYou will spawn at the airport\t-", "Select", "");
		return 1;
	}
	if(response)
	{
		switch(listitem)
		{
			case 0: // Private
			{
				foreach(new i : House)
				{
					if(HouseData[i][hsOwnerID] == AccountData[playerid][pID] && !strcmp(HouseData[i][hsOwner], AccountData[playerid][pName], true))
					{
						AccountData[playerid][pPosX] = HouseData[i][hsExtPos][0];
						AccountData[playerid][pPosY] = HouseData[i][hsExtPos][1];
						AccountData[playerid][pPosZ] = HouseData[i][hsExtPos][2];
						AccountData[playerid][pPosA] = HouseData[i][hsExtPos][3];
						SetPlayerInteriorEx(playerid, 0);
						SetPlayerVirtualWorldEx(playerid, 0);

						SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
					}
				}
			}
			case 1: // Friend's House
			{
				foreach(new i : House)
				{
					if(AccountData[playerid][pFriendHouseID] == i)
					{
						AccountData[playerid][pPosX] = HouseData[i][hsExtPos][0];
						AccountData[playerid][pPosY] = HouseData[i][hsExtPos][1];
						AccountData[playerid][pPosZ] = HouseData[i][hsExtPos][2];
						AccountData[playerid][pPosA] = HouseData[i][hsExtPos][3];
						SetPlayerInteriorEx(playerid, 0);
						SetPlayerVirtualWorldEx(playerid, 0);

						SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
					}
				}
			}
		}
	}
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	printf("[OnDialogResponse]: %s(%d) has used dialog id: %d Listitem: %d", AccountData[playerid][pUCP], playerid, dialogid, listitem);
	if(dialogid == DIALOG_REGISTER)
    {
		if (!response) return Kick(playerid);
	
		if (strlen(inputtext) <= 5) return ShowPlayerDialog(playerid, DIALOG_REGISTER, DIALOG_STYLE_PASSWORD, "Register - "NEXODUS"Mallu Hub Roleplay", ""WHITE"Create your password correctly\n"WHITE"NOTE: Password must be at least 5 characters!\n\n"YELLOW"(Please fill and always remember your password below):", "Register", "Decline");
		
		if(!IsValidPassword(inputtext))
		{
			Error(playerid, "Valid password characters: A-Z, a-z, 0-9, _, [ ], ( )");
			ShowPlayerDialog(playerid, DIALOG_REGISTER, DIALOG_STYLE_PASSWORD, "Register - "NEXODUS"Mallu Hub Roleplay", ""WHITE"The password you are using contains invalid characters!\n\n"YELLOW"(Please fill and always remember your password below):", "Register", "Decline");
			return 1;
		}
		
		for (new i = 0; i < 16; i++) AccountData[playerid][pSalt][i] = random(94) + 33;
		SHA256_PassHash(inputtext, AccountData[playerid][pSalt], AccountData[playerid][pPassword], 65);

		new query[842], PlayerIP[16];
		GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
		AccountData[playerid][pExtraChar] = 0;
		mysql_format(g_SQL, query, sizeof query, "UPDATE playerucp SET password = '%s', salt = '%e', extrac = '%d' WHERE ucp = '%e'", AccountData[playerid][pPassword], AccountData[playerid][pSalt], AccountData[playerid][pExtraChar], AccountData[playerid][pUCP]);
		mysql_tquery(g_SQL, query, "CheckCharacters", "d", playerid);
		return 1;
	}
	if(dialogid == DIALOG_LOGIN)
	{
		if(!response) return KickEx(playerid);
		
		new hashed_pass[65], frmxtdialog[598];
		SHA256_PassHash(inputtext, AccountData[playerid][pSalt], hashed_pass, 65);

		SetPVarInt(playerid, "UCPBlacklist", 1);

		if (strcmp(hashed_pass, AccountData[playerid][pPassword]) == 0)
		{
			if(!Blacklist_Check(playerid, "name", AccountData[playerid][pUCP])) {
				CheckCharacters(playerid);
				DeletePVar(playerid, "UCPBlacklist");
			}
		}
		else
		{
			LoginAttemps[playerid] ++;

			if(LoginAttemps[playerid] >= 3)
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "UCP - Login", "The password you entered is incorrect!\n\n"YELLOW"You have been kicked from the server!", "Exit", "");
				KickEx(playerid);
			}
			else
			{
				format(frmxtdialog, sizeof(frmxtdialog), ""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"RED"Error: Incorrect Password! Login attempts %d/3\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
				\n"WHITE"Version: "NEXODUS"CRRP nex 1.0\n"YELLOW"(Please enter your password to login):", LoginAttemps[playerid], AccountData[playerid][pUCP]);
				ShowPlayerDialog(playerid, DIALOG_LOGIN, DIALOG_STYLE_PASSWORD, "UCP - Login", frmxtdialog, "Input", "Exit");
			}
		}
	}
	if(dialogid == DIALOG_LOGIN2)
	{
		if(!response) return KickEx(playerid);

		new hashed_pass[65], frmxtdialog[598];
		SHA256_PassHash(inputtext, AccountData[playerid][pSalt], hashed_pass, 65);

		SetPVarInt(playerid, "UCPBlacklist", 1);

		if (strcmp(hashed_pass, AccountData[playerid][pPassword]) == 0)
		{
			if(!Blacklist_Check(playerid, "name", AccountData[playerid][pUCP]))
			{
			    PlayerTextDrawHide(playerid,LoginTD[playerid][24]);
			    AccountData[playerid][pBetulPw] = 1;
			    PlayerTextDrawSetString(playerid, LoginTD[playerid][24], sprintf("-----"));
			    PlayerTextDrawShow(playerid,LoginTD[playerid][24]);
				//CheckCharacters(playerid);
				//DeletePVar(playerid, "UCPBlacklist");
			}
		}
		else
		{
			LoginAttemps[playerid] ++;

			if(LoginAttemps[playerid] >= 3)
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "UCP - Login", "The password you entered is incorrect!\n\n"YELLOW"You have been kicked from the server!", "Exit", "");
				KickEx(playerid);
			}
			else
			{
				format(frmxtdialog, sizeof(frmxtdialog), ""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"RED"Error: Incorrect Password! Login attempts %d/3\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
				\n"WHITE"Version: "NEXODUS"CRRP nex 1.0\n"YELLOW"(Please enter your password to login):", LoginAttemps[playerid], AccountData[playerid][pUCP]);
				ShowPlayerDialog(playerid, DIALOG_LOGIN, DIALOG_STYLE_PASSWORD, "UCP - Login", frmxtdialog, "Input", "Exit");
			}
		}
	}
	if(dialogid == DIALOG_MIXER)
	{
		if(!response) return SelectTextDraw(playerid, X11_PINK);
        if(isnull(inputtext)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Measurement cannot be empty!");
		if(!IsNumeric(inputtext)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Only numbers!");
		if(strval(inputtext) < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Measurement cannot be less than 1!");
		switch(jobs::mixer[playerid][mixerSelectCase])
		{
			case 1:
			{
                PlayerTextDrawSetString(playerid, jobs::Pmixer[playerid][5], inputtext);
				jobs::mixer[playerid][mixerConfirm][0] = strval(inputtext);
				ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully set cement measurement");
			}
			case 2:
			{
                PlayerTextDrawSetString(playerid, jobs::Pmixer[playerid][6], inputtext);
				jobs::mixer[playerid][mixerConfirm][1] = strval(inputtext);
				ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully set sand measurement");
			}
			case 3:
			{
                PlayerTextDrawSetString(playerid, jobs::Pmixer[playerid][7], inputtext);
				jobs::mixer[playerid][mixerConfirm][2] = strval(inputtext);
				ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully set gravel 1-2 measurement");
			}
			case 4:
			{
                PlayerTextDrawSetString(playerid, jobs::Pmixer[playerid][8], inputtext);
				jobs::mixer[playerid][mixerConfirm][3] = strval(inputtext);
				ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully set gravel 2-3 measurement");
			}
			case 5:
			{
                PlayerTextDrawSetString(playerid, jobs::Pmixer[playerid][9], inputtext);
				jobs::mixer[playerid][mixerConfirm][4] = strval(inputtext);
				ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully set water measurement");
			}
		}
		SelectTextDraw(playerid, X11_PINK);
	}
	if(dialogid == DIALOG_LIST_XO)
   	{
	        if(response)
	        {
	            switch(listitem)
	            {
	                case 0:
	                {
                      if(sltO == -1) return ShowPlayersList(sltX);
                      invitepl(playerid,sltO);
	                }
	                default:
 	                {
		              new string[128];
                      if(playerid == PlayerInfoXo[listitem-1][xoID]) return ShowPlayersList(sltX),SendClientMessage(playerid,COLOR_RED,"Error: You can't play with yourself");
                      format(string, sizeof(string), "{00BFFF}This Player Dont have {00D200}%d$\n",xocash);
                      if(GetPlayerMoney(PlayerInfoXo[listitem-1][xoID]) < xocash) return ShowPlayersList(sltX),SendClientMessage(playerid,COLOR_RED,string);
                      sltO = PlayerInfoXo[listitem-1][xoID],ShowPlayersList(sltX);
	                }
	            }
	        } else sltO=-1,sltX=-1,xocash = 0;
    }
    if(dialogid == DIALOG_ID_XO)
    {
	        if(response)
	        {
                new plid = strval(inputtext); // The user is expected to input an ID, which is not translatable.
                new string[128];
                if(!strlen(inputtext)) return ShowPlayerDialog(playerid, DIALOG_ID_XO, DIALOG_STYLE_INPUT, "X/O","{00FFFF}Type {FF0000}Player ID {00FFFF}Here.","Ok","Cancel");
                if(playerid == plid) return ShowPlayerDialog(playerid, DIALOG_ID_XO, DIALOG_STYLE_INPUT, "X/O","{00FFFF}Type {FF0000}Player ID {00FFFF}Here.","Ok","Cancel");
                if(!IsPlayerNearPlayer(playerid, plid, 5.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That person is not near you");
                if(IsPlayerConnected(plid)){} else return ShowPlayerDialog(playerid, DIALOG_ID_XO, DIALOG_STYLE_INPUT, "X/O","{00FFFF}Type {FF0000}Player ID {00FFFF}Here.","Ok","Cancel");
                format(string, sizeof(string), "{00BFFF}This Player Dont have {00D200}%d$\n",xocash);
                if(GetPlayerMoney(plid) < xocash) return ShowPlayerDialog(playerid, DIALOG_ID_XO, DIALOG_STYLE_INPUT, "X/O","{00FFFF}Type {FF0000}Player ID {00FFFF}Here.","Ok","Cancel"),SendClientMessage(playerid,COLOR_RED,string);
                invitepl(playerid,plid);
                new szname[MAX_PLAYER_NAME];
                GetPlayerName(plid,szname,sizeof(szname));
                format(string, sizeof(string), "{00BFFF}You sent the invitation to{00D200}%s$\n",szname);
                ShowPlayerDialog(sltX, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", string, "Okey", "");
	        } else sltO=-1,sltX=-1,xocash = 0,MatchInfo[playerid][Fullxo] = 0,MatchInfo[sltX][Fullxo] = 0,MatchInfo[sltO][Fullxo] = 0;
    }
    if(dialogid == DIALOG_INV_XO)
    {
            new string[128];
	        if(response)
	        {
				new szname[MAX_PLAYER_NAME];
				GetPlayerName(playerid,szname,sizeof(szname));
				format(string, sizeof(string), "%s {00D200}doesn't want to play X/O\n",szname);

				sltO = playerid;
    			AccountData[sltO][pMainXo] = 1;
				PlayerInfoXo[sltX][Turn] = 1;
				//MatchInfo[Fullxo] = 1;
				MatchInfo[playerid][Fullxo] = 1;
				MatchInfo[sltX][Fullxo] = 1;
				MatchInfo[sltO][Fullxo] = 1;
				//SetPlayerHealth(sltO,500),SetPlayerHealth(sltX,500);
				TogglePlayerControllable(sltO, false),TogglePlayerControllable(sltX, false);
				HideAllSmartphone(sltO);
				HideAllSmartphone(sltX);
				showxobody();
				turn();
	        } else sltO=-1,sltX=-1,xocash = 0,MatchInfo[playerid][Fullxo] = 0,MatchInfo[sltX][Fullxo] = 0,MatchInfo[sltO][Fullxo] = 0,SendClientMessage(sltX,COLOR_RED,string);
   	}
	if(dialogid == DIALOG_MONEY_XO)
   	{
   		if(response)
     	{
      		switch(listitem)
        	{
         		case 0:
           		{ // The user is expected to input a number, which is not translatable.
					   if(GetPlayerMoney(playerid) < 50) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 50;Moneylist(playerid);
        		}
          		case 1:
          		{
					   if(GetPlayerMoney(playerid) < 100) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 100;Moneylist(playerid);
        		}
          		case 2:
            	{
					   if(GetPlayerMoney(playerid) < 200) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 200;Moneylist(playerid);
        		}
          		case 3:
            	{
					   if(GetPlayerMoney(playerid) < 1000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 1000;Moneylist(playerid);
        		}
          		case 4:
            	{
					   if(GetPlayerMoney(playerid) < 1500) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 1500;Moneylist(playerid);
        		}
          		case 5:
       			{
					   if(GetPlayerMoney(playerid) < 2000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 2000;Moneylist(playerid);
        		}
          		case 6:
            	{
					   if(GetPlayerMoney(playerid) < 8000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 8000;Moneylist(playerid);
        		}
        		case 7:
        		{
					   if(GetPlayerMoney(playerid) < 10000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 10000;Moneylist(playerid);
        		}
        		case 8:
        		{
					   if(GetPlayerMoney(playerid) < 50000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 50000;Moneylist(playerid);
        		}
        		case 9:
        		{
					   if(GetPlayerMoney(playerid) < 1000000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: No enough Money");
					   xocash = 1000000;Moneylist(playerid);
        		}
        		case 10:
        		{ // The user is expected to input a number, which is not translatable.
					   if(GetPlayerMoney(playerid) < 2000000) return Moneylist(playerid),SendClientMessage(playerid,COLOR_RED,"Error: Not enough money");
					   xocash = 2000000;Moneylist(playerid);
        		}
				case 11:
				{
	                    if(xocash==0) return Moneylist(playerid);
	                    sltX = playerid;
						ShowPlayerDialog(playerid, DIALOG_ID_XO, DIALOG_STYLE_INPUT, "X/O","{00FFFF}Type {FF0000}Player ID {00FFFF}Here.","Ok","Cancel");
				}
			}
		} else sltO=-1,sltX=-1,xocash = 0,MatchInfo[playerid][Fullxo] = 0,MatchInfo[sltX][Fullxo] = 0,MatchInfo[sltO][Fullxo] = 0;
 	}
	if(dialogid == DIALOG_MY_WS)
	{
		if(!response) return true;
		new id = ReturnPlayerWorkshopID(playerid, (listitem + 1));
		SetPlayerRaceCheckpoint(playerid,1, wsData[id][wX], wsData[id][wY], wsData[id][wZ], 0.0, 0.0, 0.0, 3.5);
		Info(playerid, "Follow the checkpoint to find your Business!");
		return 1;
	}
	if(dialogid == WS_MENU)
	{
		if(response)
		{
			new id = AccountData[playerid][pInWs];
			switch(listitem)
			{
				case 0:
				{
					if(!IsWorkshopOwner(playerid, id))
						return Error(playerid, "Only Workshop Owner who can use this");

					new str[256];
					format(str, sizeof str,"Current Workshop Name:\n%s\n\nInput new name to change Workshop Name", wsData[id][wName]);
					ShowPlayerDialog(playerid, WS_SETNAME, DIALOG_STYLE_INPUT, "Change Workshop Name", str,"Change","Cancel");
				}
				case 1:
				{
					new str[556];
					format(str, sizeof str,"Name\tRank\n%s\tOwner\n",wsData[id][wOwner]);
					for(new z = 0; z < MAX_WORKSHOP_EMPLOYEE; z++)
					{
						format(str, sizeof str,"%s%s\tEmployee\n", str, wsEmploy[id][z]);
					}
					ShowPlayerDialog(playerid, WS_SETEMPLOYE, DIALOG_STYLE_TABLIST_HEADERS, "Employee Menu", str, "Change","Cancel");
				}
				case 2:
				{
					ShowPlayerDialog(playerid, WS_COMPONENT, DIALOG_STYLE_LIST, "Workshop Component", "Withdraw\nDeposit", "Select","Cancel"); // "Withdraw" and "Deposit" are already in English.
				}
				case 3:
				{
					ShowPlayerDialog(playerid, WS_MATERIAL, DIALOG_STYLE_LIST, "Workshop Material", "Withdraw\nDeposit", "Select","Cancel"); // "Withdraw" and "Deposit" are already in English.
				}
				case 4:
				{
					ShowPlayerDialog(playerid, WS_MONEY, DIALOG_STYLE_LIST, "Workshop Money", "Withdraw\nDeposit", "Select","Cancel");
				}
			}
		}
	}
	if(dialogid == WS_SETNAME)
	{
		if(response)
		{
			new id = AccountData[playerid][pInWs];

			if(!IsWorkshopOwner(playerid, id))
				return Error(playerid, "Only Workshop Owner who can use this");

			if(strlen(inputtext) > 24) 
				return Error(playerid, "Maximum 24 characters");

			if(strfind(inputtext, "'", true) != -1)
				return Error(playerid, "You can't use ' in the Workshop Name");
			
			SendClientMessageEx(playerid, ARWIN, "WORKSHOP: {ffffff}You've successfully set Workshop Name from {ffff00}%s{ffffff} to {7fffd4}%s", wsData[id][wName], inputtext);
			format(wsData[id][wName], 24, inputtext);
			Workshop_Save(id);
			Workshop_Refresh(id);
		}
	}
	if(dialogid == WS_SETEMPLOYE)
	{
		if(response)
		{
			new id = AccountData[playerid][pInWs], str[256];

			if(!IsWorkshopOwner(playerid, id))
				return Error(playerid, "Only Workshop Owner who can use this");

			switch(listitem)
			{
				case 0:
				{
					AccountData[playerid][pMenuType] = 0;
					format(str, sizeof str, "Current Owner:\n%s\n\nInput Player ID/Name to change Ownership", wsData[id][wOwner]);
				}
				case 1:
				{
					AccountData[playerid][pMenuType] = 1;
					format(str, sizeof str, "Current Employee:\n%s\n\nInput Player ID/Name to change", wsEmploy[id][0]);
				}
				case 2:
				{
					AccountData[playerid][pMenuType] = 2;
					format(str, sizeof str, "Current Employee:\n%s\n\nInput Player ID/Name to change", wsEmploy[id][1]);
				}
				case 3:
				{
					AccountData[playerid][pMenuType] = 3;
					format(str, sizeof str, "Current Employee:\n%s\n\nInput Player ID/Name to change", wsEmploy[id][2]);
				}
			}
			ShowPlayerDialog(playerid, WS_SETEMPLOYEE, DIALOG_STYLE_INPUT, "Employee Menu", str, "Change", "Cancel");
		}
	}
	if(dialogid == WS_SETEMPLOYEE)
	{
		if(response)
		{
			new otherid, id = AccountData[playerid][pInWs], eid = AccountData[playerid][pMenuType];
			if(!strcmp(inputtext, "-", true))
			{
				SendClientMessageEx(playerid, ARWIN, "WORKSHOP: {ffffff}You've successfully removed %s from the Workshop", wsEmploy[id][(eid - 1)]);
				format(wsEmploy[id][(eid - 1)], MAX_PLAYER_NAME, "-");
				Workshop_Save(id);
				return 1;
			}

			if(sscanf(inputtext,"u", otherid))
				return Error(playerid, "You must enter a Player ID/Name");

			if(!IsWorkshopOwner(playerid, id))
				return Error(playerid, "Only Workshop Owner who can use this");

			if(otherid == INVALID_PLAYER_ID || !NearPlayer(playerid, otherid, 5.0))
				return Error(playerid, "That player is disconnected or not near you.");

			if(otherid == playerid)
				return Error(playerid, "You can't set to yourself as owner.");

			if(eid == 0)
			{
				new str[128];
				AccountData[playerid][pTransferWS] = otherid;
				format(str, sizeof str,"Are you sure you want to transfer ownership to %s?", ReturnName(otherid));
				ShowPlayerDialog(playerid, WS_SETOWNERCONFIRM, DIALOG_STYLE_MSGBOX, "Transfer Ownership", str,"Confirm","Cancel");
			}
			else if(eid > 0 && eid < 4)
			{
				format(wsEmploy[id][(eid - 1)], MAX_PLAYER_NAME, AccountData[otherid][pName]);
				SendClientMessageEx(playerid, ARWIN, "WORKSHOP: {ffffff}You've successfully added %s to the Workshop", AccountData[otherid][pName]);
				SendClientMessageEx(otherid, ARWIN, "WORKSHOP: {ffffff}You've been hired in Workshop %s by %s", wsData[id][wName], AccountData[playerid][pName]);
				Workshop_Save(id);
			}
			Workshop_Save(id);
			Workshop_Refresh(id);
		}
	}
	if(dialogid == WS_SETOWNERCONFIRM)
	{
		if(!response) 
			AccountData[playerid][pTransferWS] = INVALID_PLAYER_ID;

		new otherid = AccountData[playerid][pTransferWS], id = AccountData[playerid][pInWs];
		if(response)
		{
			if(otherid == INVALID_PLAYER_ID || !NearPlayer(playerid, otherid, 5.0))
				return Error(playerid, "That player is disconnected or not near you.");

			SendClientMessageEx(playerid, ARWIN, "WORKSHOP: {ffffff}You've successfully transferred the %s Workshop to %s",wsData[id][wName], AccountData[otherid][pName]);
			SendClientMessageEx(otherid, ARWIN, "WORKSHOP: {ffffff}You've been made the owner of %s Workshop by %s", wsData[id][wName], AccountData[playerid][pName]);
			format(wsData[id][wOwner], MAX_PLAYER_NAME, AccountData[otherid][pName]);
			Workshop_Save(id);
			Workshop_Refresh(id);
		}
	}
	if(dialogid == WS_COMPONENT)
	{
		if(response)
		{
			new str[256], id = AccountData[playerid][pInWs];
			switch(listitem)
			{
				case 0:
				{
					AccountData[playerid][pMenuType] = 1;
					format(str, sizeof str,"Current Component: %d\n\nPlease input amount to withdraw", wsData[id][wComp]);
				}
				case 1:
				{
					AccountData[playerid][pMenuType] = 2;
					format(str, sizeof str,"Current Component: %d\n\nPlease input amount to deposit", wsData[id][wComp]);
				}
			}
			ShowPlayerDialog(playerid, WS_COMPONENT2, DIALOG_STYLE_INPUT, "Component Menu", str, "Input","Cancel");
		}
	}
	if(dialogid == WS_COMPONENT2)
	{
		if(response)
		{
			new amount = strval(inputtext), id = AccountData[playerid][pInWs];
			if(AccountData[playerid][pMenuType] == 1)
			{
				if(amount < 1)
					return Error(playerid, "Minimum amount is 1.");

				if(wsData[id][wComp] < amount) return Error(playerid, "Not enough Workshop Components.");

				if((AccountData[playerid][pComponent] + amount) >= 500)
					return Error(playerid, "You've reached the maximum amount of Components.");

				AccountData[playerid][pComponent] += amount;
				wsData[id][wComp] -= amount;
				Workshop_Save(id);
				Info(playerid, "You've successfully withdrawn %d Component(s) from the Workshop.", amount);
			}
			else if(AccountData[playerid][pMenuType] == 2)
			{
				if(amount < 1)
					return Error(playerid, "Minimum amount is 1.");

				if(AccountData[playerid][pComponent] < amount) return Error(playerid, "Not enough Components.");

				if((wsData[id][wComp] + amount) >= MAX_WORKSHOP_INT)
					return Error(playerid, "You've reached the maximum amount of Components.");

				AccountData[playerid][pComponent] -= amount;
				wsData[id][wComp] += amount;
				Workshop_Save(id);
				Info(playerid, "You've successfully deposit %d Component to Workshop", amount);
			}
		}
	}
	if(dialogid == WS_MATERIAL)
	{
		if(response)
		{
			new str[256], id = AccountData[playerid][pInWs];
			switch(listitem)
			{
				case 0:
				{
					AccountData[playerid][pMenuType] = 1;
					format(str, sizeof str,"Current Material: %d\n\nPlease input amount to withdraw", wsData[id][wMat]);
				}
				case 1:
				{
					AccountData[playerid][pMenuType] = 2;
					format(str, sizeof str,"Current Material: %d\n\nPlease input amount to deposit", wsData[id][wMat]);
				}
			}
			ShowPlayerDialog(playerid, WS_MATERIAL2, DIALOG_STYLE_INPUT, "Material Menu", str, "Input","Cancel");
		}
	}
	if(dialogid == WS_MATERIAL2)
	{
		if(response)
		{
			new amount = strval(inputtext), id = AccountData[playerid][pInWs];
			if(AccountData[playerid][pMenuType] == 1)
			{
				if(amount < 1)
					return Error(playerid, "Minimum amount is 1.");

				if(wsData[id][wMat] < amount) return Error(playerid, "Not enough Workshop Materials.");

				if((AccountData[playerid][pMaterial] + amount) >= 500)
					return Error(playerid, "You've reached the maximum amount of Materials.");

				AccountData[playerid][pMaterial] += amount;
				wsData[id][wMat] -= amount;
				Workshop_Save(id);
				Info(playerid, "You've successfully withdrawn %d Material(s) from the Workshop.", amount);
			}
			else if(AccountData[playerid][pMenuType] == 2)
			{
				if(amount < 1)
					return Error(playerid, "Minimum amount is 1.");

				if(AccountData[playerid][pMaterial] < amount) return Error(playerid, "Not enough Materials.");

				if((wsData[id][wMat] + amount) >= MAX_WORKSHOP_INT)
					return Error(playerid, "You've reached the maximum amount of Materials.");

				AccountData[playerid][pMaterial] -= amount;
				wsData[id][wMat] += amount;
				Workshop_Save(id);
				Info(playerid, "You've successfully deposit %d Material to Workshop", amount);
			}
		}
	}
	if(dialogid == WS_MONEY)
	{
		if(response)
		{
			new str[264], id = AccountData[playerid][pInWs];
			switch(listitem)
			{
				case 0:
				{
					if(!IsWorkshopOwner(playerid, id))
						return Error(playerid, "Only Workshop Owner who can use this");

					format(str, sizeof str, "Current Money:\n{7fff00}%s\n\n{ffffff}Input amount to withdraw", FormatMoney(wsData[id][wMoney]));
					ShowPlayerDialog(playerid, WS_WITHDRAWMONEY, DIALOG_STYLE_INPUT, "Withdraw Workshop Money",str,"Withdraw","Cancel");
				}
				case 1:
				{
					format(str, sizeof str, "Current Money:\n{7fff00}%s\n\n{ffffff}Input amount to deposit", FormatMoney(wsData[id][wMoney]));
					ShowPlayerDialog(playerid, WS_DEPOSITMONEY, DIALOG_STYLE_INPUT, "Deposit Workshop Money",str,"Deposit","Cancel");
				}
			}
		}
	}
	if(dialogid == WS_WITHDRAWMONEY)
	{
		if(response)
		{
			new amount = strval(inputtext), id = AccountData[playerid][pInWs];

			if(amount < 1)
				return Error(playerid, "Minimum amount is $1.");

			if(wsData[id][wMoney] < amount)
				return Error(playerid, "Not enough Workshop Money.");

			GivePlayerMoneyEx(playerid, amount);
			wsData[id][wMoney] -= amount;
			Workshop_Save(id);
		}
	}
	if(dialogid == WS_DEPOSITMONEY)
	{
		if(response)
		{
			new amount = strval(inputtext), id = AccountData[playerid][pInWs];
			
			if(amount < 1)
				return Error(playerid, "Minimum amount is $1.");

			if(AccountData[playerid][pMoney] < amount)
				return Error(playerid, "Not enough money.");

			GivePlayerMoneyEx(playerid, -amount);
			wsData[id][wMoney] += amount;
			Workshop_Save(id);
		}
	}
	if(dialogid == DIALOG_FIXMEACC)
	{
		new id = ListFixme[playerid][listitem];
		if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
		if(response)
		{
			if(!IsPlayerConnected(id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
			switch(FixmeOption[id])
			{
				case 1:
				{
					if(AccountData[id][pInRusun] != -1)
					{
						SetPlayerInteriorEx(id, 5);
						SetPlayerVirtualWorldEx(id, AccountData[id][pInRusun]);
						SetPlayerPositionEx(id, 2233.7300, -1115.1899, 1050.8828, 0.1506, 2500);
					}

					else if(AccountData[id][pInHouse] != -1)
					{
						SetPlayerInteriorEx(id, HouseData[AccountData[id][pInHouse]][hsInt]);
						SetPlayerVirtualWorldEx(id, AccountData[id][pInHouse]);
						SetPlayerPositionEx(id, HouseData[AccountData[id][pInHouse]][hsIntPos][0], HouseData[AccountData[id][pInHouse]][hsIntPos][1], HouseData[AccountData[id][pInHouse]][hsIntPos][2], HouseData[AccountData[id][pInHouse]][hsIntPos][3], 2500);
					}

					else if(AccountData[id][pInDoor] != -1)
					{
						SetPlayerInteriorEx(id, DoorData[AccountData[id][pInDoor]][dIntint]);
						SetPlayerVirtualWorldEx(id, DoorData[AccountData[id][pInDoor]][dIntvw]);
						SetPlayerPositionEx(id, DoorData[AccountData[id][pInDoor]][dIntposX], DoorData[AccountData[id][pInDoor]][dIntposY], DoorData[AccountData[id][pInDoor]][dIntposZ], DoorData[AccountData[id][pInDoor]][dIntposA], 2500);
					}

					else if(AccountData[id][pInFamily] != -1)
					{
						SetPlayerInteriorEx(id, FamData[AccountData[id][pInFamily]][famInterior]);
						SetPlayerVirtualWorldEx(id, AccountData[id][pInFamily]);
						SetPlayerPositionEx(id, FamData[AccountData[id][pInFamily]][famIntPos][0], FamData[AccountData[id][pInFamily]][famIntPos][1], FamData[AccountData[id][pInFamily]][famIntPos][2], FamData[AccountData[id][pInFamily]][famIntPos][3], 2500);
					}

					else
					{
						SetPlayerVirtualWorldEx(id, 0);
						SetPlayerInteriorEx(id, 0);
					}
					FixmeExists[id] = false;
					FixmeOption[id] = -1;
					FixmeTime[id] = 0;
					SendClientMessageEx(id, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has responded to your fix request", AccountData[playerid][pAdminname]);
					SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has responded to the fix request from "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[id][pName], id);
				}
				case 2: // stuck
				{
					if(AccountData[id][pArrest] != 0 && AccountData[id][pArrestTime] > 0)
						return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is currently in custody!");
						
					new Float:POS[3];
					GetPlayerPos(id, POS[0], POS[1], POS[2]);
					SetPlayerPos(id, POS[0], POS[1], POS[2] + 9.0);
					if(IsPlayerInAnyVehicle(id)) 
					{
						RemovePlayerFromVehicle(id);
					}
					FixmeExists[id] = false;
					FixmeOption[id] = -1;
					FixmeTime[id] = 0;
					SendClientMessageEx(id, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has responded to your fix request", AccountData[playerid][pAdminname]);
					SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has responded to the fix request from "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[id][pName], id);
				}
				case 3: //freezing
				{
					if(AccountData[id][pStunned]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is currently stunned by a taser!");

					AccountData[id][pFreeze] = 0;
					TogglePlayerControllable(id, 1);
				
					FixmeExists[id] = false;
					FixmeOption[id] = -1;
					FixmeTime[id] = 0;
					SendClientMessageEx(id, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has responded to your fix request", AccountData[playerid][pAdminname]);
					SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has responded to the fix request from "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[id][pName], id);
				}
			}
			if(id != playerid)
			{
				AccountData[playerid][aReceivedReports] ++;
			}
		}
	}
	if(dialogid == DIALOG_CHARLIST)//arch point
	{
		if(!response) 
		{
			SendClientMessage(playerid, X11_DARKORANGE, "[i] You have been kicked from the server for canceling character selection");
			return KickEx(playerid);
		}
		else
		{
			if(PlayerChar[playerid][listitem][0] == EOS) return ShowPlayerDialog(playerid, DIALOG_MAKE_CHAR, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pembuatan Karakter",
			""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"WHITE"Before playing, you must create a character first\
			\nEnter a character name using only an Indonesian name format\ne.g., Dudung_Sutarman, Aldy_Firmansyah", "Input", "");
			
			AccountData[playerid][pChar] = listitem;
			SetPlayerName(playerid, PlayerChar[playerid][listitem]);
			StopStream(playerid);
			
			if(!Blacklist_Check(playerid, "name", PlayerChar[playerid][listitem])) {
				mysql_tquery(g_SQL, sprintf("SELECT * FROM `player_characters` WHERE `Char_Name` = '%s' LIMIT 1;", PlayerChar[playerid][AccountData[playerid][pChar]]), "LoadPlayerData", "d", playerid);
			}
		}
		/*new query[255];
		mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `player_characters` WHERE `Char_Name`= '%s' LIMIT 1;", PlayerChar[playerid][AccountData[playerid][pChar]]);
		mysql_tquery(g_SQL, query, "LoadPlayerData", "d", playerid);*/
	}
	if(dialogid == DIALOG_MAKE_CHAR)
	{
		new shstr[596];
		format(shstr, sizeof(shstr), ""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\nBefore playing, you must create a character first\
		\nEnter a character name using only an Indonesian name format\n\ne.g., Ucok_Siregar, Dadang_Sucipto");
		if(!response) return KickEx(playerid);

		if(strlen(inputtext) < 1 || strlen(inputtext) > 24)
		{
			ShowPlayerDialog(playerid, DIALOG_MAKE_CHAR, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pembuatan Karakter",
			""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"WHITE"Error: Name cannot be less than 1 or more than 24 characters\nBefore playing, you must create a character first\
			\nEnter a character name using only an Indonesian name format\n\ne.g., Ucok_Siregar, Dadang_Sucipto", "Input", "Back");
			return 1;
		}

		if(!IsValidRoleplayName(inputtext))
		{
			ShowPlayerDialog(playerid, DIALOG_MAKE_CHAR, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pembuatan Karakter",
			""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"WHITE"Error: Invalid name!\nBefore playing, you must create a character first\
			\nEnter a character name using only an Indonesian name format\n\ne.g., Ucok_Siregar, Dadang_Sucipto", "Input", "Back");
			return 1;
		}

		new cQuery[225];
		mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `player_characters` WHERE `Char_Name` = '%s'", inputtext);
		mysql_tquery(g_SQL, cQuery, "InsertPlayerName", "ds", playerid, inputtext);
		format(AccountData[playerid][pUCP], 22, GetName(playerid));
	}
	if(dialogid == DIALOG_AGE)
    {
		if(!response) 
		{
			return ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Date of Birth", "Please enter your date of birth in dd/mm/yyyy format, e.g., (25/09/2001)", "Input", "");
		}
		if(response)
		{
			new
				iDay,
				iMonth,
				iYear,
				day,
				month,
				year;
				
			getdate(year, month, day);

			static const
					arrMonthDays[] = {31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};

			if(sscanf(inputtext, "p</>ddd", iDay, iMonth, iYear)) {
				ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Date of Birth", "Please enter your date of birth in dd/mm/yyyy format, e.g., (25/09/2001)", "Input", "");
			}
			else if(iYear < 1900 || iYear > year) {
				ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Year of Birth", "ERROR: Invalid Year of Birth\nPlease enter your date of birth in dd/mm/yyyy format, e.g., (25/09/2001)", "Input", "");
			}
			else if(iMonth < 1 || iMonth > 12) {
				ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Month of Birth", "ERROR: Invalid Month of Birth\nPlease enter your date of birth in dd/mm/yyyy format, e.g., (25/09/2001)", "Input", "");
			}
			else if(iDay < 1 || iDay > arrMonthDays[iMonth - 1]) {
				ShowPlayerDialog(playerid, DIALOG_AGE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Date of Birth", "ERROR: Invalid Date of Birth\nPlease enter your date of birth in dd/mm/yyyy format, e.g., (25/09/2001)", "Input", "");
			}
			else 
			{
				SetPVarInt(playerid, "CreateAge", 1);
				AccountData[playerid][pBetulAge] = 1;
				format(AccountData[playerid][pAge], 50, inputtext);
				new AtmInfo[256];
				format(AtmInfo,1000,"%s", inputtext);
				PlayerTextDrawSetString(playerid, RegisterPixel[playerid][32], AtmInfo);
				PlayerTextDrawShow(playerid, RegisterPixel[playerid][32]); // The user is expected to input a date, which is not translatable.
				//ShowPlayerDialog(playerid, DIALOG_ORIGIN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Negara Kelahiran", "Mohon masukkan kembali negara asal kelahiran karakter.\nPerhatian: Masukkan nama negara yang valid (cth: Indonesia).", "Input", "");
			}
		}
		return 1;
	}
	if(dialogid == DIALOG_ORIGIN)
	{
		if(response)
		{
			if(isnull(inputtext) || isnumeric(inputtext))
			{
				ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot contain numbers!");
				return ShowPlayerDialog(playerid, DIALOG_ORIGIN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Country of Birth", "Please re-enter your character's country of birth.\nNote: Enter a valid country name (e.g., Indonesia).", "Input", "");
			}
			
			if (isnull(inputtext) || strlen(inputtext) > 50) 
			{
				ShowTDN(playerid, NOTIFICATION_ERROR, "Country of birth is too long!");
		        return ShowPlayerDialog(playerid, DIALOG_ORIGIN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Country of Birth", "Please re-enter your character's country of birth.\nNote: Enter a valid country name (e.g., Indonesia).", "Input", "");
			}
			else for (new i = 0, len = strlen(inputtext); i != len; i ++) {
			    if ((inputtext[i] >= 'A' && inputtext[i] <= 'Z') || (inputtext[i] >= 'a' && inputtext[i] <= 'z') || (inputtext[i] >= '0' && inputtext[i] <= '9') || (inputtext[i] == ' ') || (inputtext[i] == ',') || (inputtext[i] == '.'))
					continue;

				else return ShowPlayerDialog(playerid, DIALOG_ORIGIN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Country of Birth", "Please re-enter your character's country of birth.\nNote: Enter a valid country name (e.g., Indonesia).", "Input", "");
			}
			new query[512];
			format(AccountData[playerid][pOrigin], 32, inputtext);
			SetPVarInt(playerid, "CreateOrigin", 1);
            AccountData[playerid][pBetulOrigin] = 1;
            new AtmInfo[128];
			format(AtmInfo,1000,"%s", inputtext);
			PlayerTextDrawSetString(playerid, RegisterPixel[playerid][31], AtmInfo);
			mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Origin` = '%s' WHERE `pID` = '%d'", inputtext, AccountData[playerid][pID]);
			mysql_tquery(g_SQL, query);
			//ShowPlayerDialog(playerid, DIALOG_TINGGIBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Tinggi Badan (cm)", "Mohon masukkan tinggi badan (cm) karakter!\nPerhatian: Format hanya berupa angka satuan cm (cth: 163).", "Input", "");
		}
		else ShowPlayerDialog(playerid, DIALOG_ORIGIN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Country of Birth", "Please re-enter your character's country of birth.\nNote: Enter a valid country name (e.g., Indonesia).", "Input", "");
	}
	if(dialogid == DIALOG_TINGGIBADAN)
	{
		if(response)
		{
			new tinggi = floatround(strval(inputtext));
			if(isnull(inputtext) || !isnumeric(inputtext))
			{
				ShowTDN(playerid, NOTIFICATION_ERROR, "Format must be in cm!");
				return ShowPlayerDialog(playerid, DIALOG_TINGGIBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Height (cm)", "Please enter your character's height (cm)!\nNote: Format is only numbers in cm (e.g., 163).", "Input", "");
			}
			
			if(tinggi <= 150 || tinggi >= 200)
			{
				ShowTDN(playerid, NOTIFICATION_ERROR, "Height must be between 150 cm and 200 cm.");
				return ShowPlayerDialog(playerid, DIALOG_TINGGIBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Height (cm)", "Please enter your character's height (cm)!\nNote: Format is only numbers in cm (e.g., 163).", "Input", "");
			}
			AccountData[playerid][pTinggiBadan] = tinggi;
			SetPVarInt(playerid, "CreateHeight", 1);
			new strgbg[200];
			mysql_format(g_SQL, strgbg, sizeof(strgbg), "UPDATE `player_characters` SET `Char_BodyHeight`='%d' WHERE `pID`='%d'", AccountData[playerid][pTinggiBadan], AccountData[playerid][pID]);
			mysql_tquery(g_SQL, strgbg);
			AccountData[playerid][pBetulHeight] = 1;
			new AtmInfo[256];
			format(AtmInfo,1000,"%s Cm", inputtext);
			PlayerTextDrawSetString(playerid, RegisterPixel[playerid][29], AtmInfo);
			//ShowPlayerDialog(playerid, DIALOG_BERATBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Berat Badan (kg)", "Mohon masukkan berat badan (kg) karakter!\nPerhatian: Format hanya berupa angka satuan kg (cth: 75).", "Input", "");
		}
		else return ShowPlayerDialog(playerid, DIALOG_TINGGIBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Height", "Please enter your character's height!\nNote: format is a number between 165-180cm (e.g., 160)", "Input", "Back");
	}
	if(dialogid == DIALOG_BERATBADAN)
	{
		if(response)
		{
			new berat = floatround(strval(inputtext));
			if(isnull(inputtext) || !isnumeric(inputtext))
				return ShowPlayerDialog(playerid, DIALOG_BERATBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Weight (kg)", "Please enter your character's weight (kg)!\nNote: Format is only numbers in kg (e.g., 75).", "Input", "");
			
			if(berat <= 40)
				return ShowPlayerDialog(playerid, DIALOG_BERATBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Weight (kg)", "Cannot be below 40kg!", "Input", "");

			if(berat >= 95)
				return ShowPlayerDialog(playerid, DIALOG_BERATBADAN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Weight (kg)", "Cannot be above 95kg!", "Input", "");

			AccountData[playerid][pBeratBadan] = berat;
			SetPVarInt(playerid, "CreateWeight", 1);
			new strgbg[200];
			mysql_format(g_SQL, strgbg, sizeof(strgbg), "UPDATE `player_characters` SET `Char_BodyWeight`='%d' WHERE `pID`='%d'", AccountData[playerid][pBeratBadan], AccountData[playerid][pID]);
			mysql_tquery(g_SQL, strgbg);
			AccountData[playerid][pBetulWeight] = 1;
			new AtmInfo[256];
			format(AtmInfo,1000,"%s Kg", inputtext);
			PlayerTextDrawSetString(playerid, RegisterPixel[playerid][30], AtmInfo);
			//ShowPlayerDialog(playerid, DIALOG_GENDER, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Jenis Kelamin", ""WHITE"Laki-Laki\n"GRAY"Perempuan", "Select", "");
		}
	}
	if(dialogid == DIALOG_GENDER)
    {
		if(response)
		{
			AccountData[playerid][pGender] = listitem + 1;
			AccountData[playerid][pSkin] = (listitem) ? (193) : (59);

			ShowTDN(playerid, NOTIFICATION_SUKSES, "Character creation successful!");
			SetPlayerCameraPos(playerid, 534.065, -2102.218, 98.480);
			SetPlayerCameraLookAt(playerid, 531.651, -2098.260, 96.606); // The user is expected to input a gender, which is not translatable.
			// ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWN, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Lokasi Spawn",
			// "Titik Spawn\tDetail\tLokasi\
			// \nLos Santos International Airport\tAnda mendarat dengan pesawat\tLos Santos\
			// \n"GRAY"Pelabuhan Merak ( Ocean Docks )\tAnda mendarat dengan kapal laut\tLos Santos", "Select", "");
		}
		SetSpawnInfo(playerid, NO_TEAM, AccountData[playerid][pSkin], 1694.7468, -2332.3428, 13.5469, 0.0377, 0, 0, 0, 0, 0, 0);
		Login::Screen_Show(playerid, 1);

		new characterQuery[178];
		if(GetPVarInt(playerid, "CreateName") && GetPVarInt(playerid, "CreateOrigin") && GetPVarInt(playerid, "CreateAge") && GetPVarInt(playerid, "CreateHeight") && GetPVarInt(playerid, "CreateWeight"))
		{
			mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "INSERT INTO `player_characters` (`Char_Name`, `Char_UCP`, `Char_RegisterDate`) VALUES ('%s', '%s', CURRENT_TIMESTAMP())", AccountData[playerid][pTempName], AccountData[playerid][pUCP]);
			mysql_tquery(g_SQL, characterQuery, "OnPlayerRegister", "d", playerid);
			SetPlayerName(playerid, AccountData[playerid][pTempName]);
		}
		return 1;
	}
	if(dialogid == DialogTrackMyVeh)
	{
		if(!response)
		{
			return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
		}

		if(PlayerKargoVars[playerid][KargoStarted])
			return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently working as a Cargo Driver!");

		new
			Float:POS[3];
		
		if(isnull(inputtext))
		{
			ShowPlayerDialog(playerid, DialogTrackMyVeh, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Track Vehicle",
			"Error: Cannot be empty!\nSearch Vehicle\n"YELLOW"(Enter the VID of the vehicle you want to find):", "Input", "Cancel");
			return 1;
		}

		if(!IsNumeric(inputtext))
		{
			ShowPlayerDialog(playerid, DialogTrackMyVeh, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Track Vehicle",
			"Error: Only numbers are allowed!\nSearch Vehicle\n"YELLOW"(Enter the VID of the vehicle you want to find):", "Input", "Cancel");
			return 1;
		}

		foreach(new i : PvtVehicles) if (PlayerVehicle[i][pVehExists])
		{
			if(strval(inputtext) == PlayerVehicle[i][pVehID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Vehicle tersebut No ter-spawn!");
			if(PlayerVehicle[i][pVehPhysic] == strval(inputtext))
			{
				if(IsValidVehicle(PlayerVehicle[i][pVehPhysic]))
				{
					if(PlayerVehicle[i][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
					
					GetVehiclePos(PlayerVehicle[i][pVehPhysic], POS[0], POS[1], POS[2]);
					AccountData[playerid][pTrackCar] = 1;

					SetPlayerRaceCheckpoint(playerid, 1, POS[0], POS[1], POS[2], 0.0, 0.0, 0.0, 3.5);
					SendClientMessageEx(playerid, -1, "[i] Our system has helped you find your lost vehicle. Follow the marker on the map!");
				}
			}
		}
	}
	if(dialogid == DIALOG_TOY)
	{
		if(response)
		{
			switch(listitem)
			{
				case 0: //slot 1
				{
					new status[256], status2[256];
					if(pToys[playerid][0][toy_status] == 1)
					{
						status = ""VERONA_ARWIN"Hide";
						status2 = ""VERONA_ARWIN"(If you want to hide it)";
					}
					else 
					{
						status = ""VERONA_ARWIN"Show";
						status2 = ""VERONA_ARWIN"(If you want to show it)";
					}

					AccountData[playerid][toySelected] = 0;
					if(pToys[playerid][0][toy_model] == 0)
					{
						ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Hat / Helmet yet");
					}
					else
					{
						new string[1800];
						format(string, sizeof string, "Setting\tParameter\n");
						format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
						format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
						format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
						format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
						format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
						format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
						format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"%s\t%s\n", string, status, status2);
						ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Fashion (Hat/Helmet)", string, "Select", "Cancel");
					}
				}
				case 1: //slot 2
				{
					new status[256], status2[256];
					if(pToys[playerid][1][toy_status] == 1)
					{
						status = ""VERONA_ARWIN"Hide";
						status2 = ""VERONA_ARWIN"(If you want to hide it)";
					}
					else 
					{
						status = ""VERONA_ARWIN"Show";
						status2 = ""VERONA_ARWIN"(If you want to show it)";
					}
					
					AccountData[playerid][toySelected] = 1;
					if(pToys[playerid][1][toy_model] == 0)
					{
						ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have Glasses yet!");
					}
					else
					{
						new string[1800];
						format(string, sizeof string, "Setting\tParameter\n");
						format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
						format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
						format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
						format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
						format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
						format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
						format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"%s\t%s\n", string, status, status2);
						ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Fashion (Glasses)", string, "Select", "Cancel");
					}
				}
				case 2: //slot 3
				{
					new status[256], status2[256];
					if(pToys[playerid][2][toy_status] == 1)
					{
						status = ""VERONA_ARWIN"Hide";
						status2 = ""VERONA_ARWIN"(If you want to hide it)";
					}
					else 
					{
						status = ""VERONA_ARWIN"Show";
						status2 = ""VERONA_ARWIN"(If you want to show it)";
					}

					AccountData[playerid][toySelected] = 2;
					if(pToys[playerid][2][toy_model] == 0)
					{
						ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Accessories yet");
					}
					else
					{
						new string[1800];
						format(string, sizeof string, "Setting\tParameter\n");
						format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
						format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
						format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
						format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
						format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
						format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
						format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"%s\t%s\n", string, status, status2);
						ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Fashion (Accessories)", string, "Select", "Cancel");
					}
				}
				case 3: //slot 4
				{
					new status[256], status2[256];
					if(pToys[playerid][3][toy_status] == 1)
					{
						status = ""VERONA_ARWIN"Hide";
						status2 = ""VERONA_ARWIN"(If you want to hide it)";
					}
					else 
					{
						status = ""VERONA_ARWIN"Show";
						status2 = ""VERONA_ARWIN"(If you want to show it)";
					}

					AccountData[playerid][toySelected] = 3;
					if(pToys[playerid][3][toy_model] == 0)
					{
						ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Bag / Suitcase yet");
					}
					else
					{
						new string[1800];
						format(string, sizeof string, "Setting\tParameter\n");
						format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
						format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
						format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
						format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
						format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
						format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
						format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
						format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
						format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
						format(string, sizeof string, "%s"VERONA_ARWIN"%s\t%s\n", string, status, status2);
						ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Fashion (Bag/Suitcase)", string, "Select", "Cancel");
					}
				}
				case 4:
				{
					if(AccountData[playerid][PurchasedToy] == true)
					{
						for(new i = 0; i < 4; i++)
						{
							pToys[playerid][i][toy_model] = 0;
							pToys[playerid][i][toy_bone] = 1;
							pToys[playerid][i][toy_status] = 1;
							pToys[playerid][i][toy_x] = 0.0;
							pToys[playerid][i][toy_y] = 0.0;
							pToys[playerid][i][toy_z] = 0.0;
							pToys[playerid][i][toy_rx] = 0.0;
							pToys[playerid][i][toy_ry] = 0.0;
							pToys[playerid][i][toy_rz] = 0.0;
							pToys[playerid][i][toy_sx] = 1.0;
							pToys[playerid][i][toy_sy] = 1.0;
							pToys[playerid][i][toy_sz] = 1.0;
							
							if(IsPlayerAttachedObjectSlotUsed(playerid, i))
							{
								RemovePlayerAttachedObject(playerid, i);
							}
						}
						new string[128];
						mysql_format(g_SQL, string, sizeof(string), "DELETE FROM toys WHERE Owner = '%s'", AccountData[playerid][pName]);
						mysql_tquery(g_SQL, string);
						AccountData[playerid][PurchasedToy] = false;
						GameTextForPlayer(playerid, "~r~~h~All Toys Reset!~y~!", 3000, 4);
					}
				}
			}
		}
		return 1;
	}
	if(dialogid == DialogToyEdit)
	{
		new id = AccountData[playerid][toySelected];
		if(response)
		{
			switch(listitem)
			{
				case 0: // Edit Pc
				{
					if(EditingWeapon[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already in edit mode!");

					if(IsPlayerAttachedObjectSlotUsed(playerid, id))
					{
						EditAttachedObject(playerid, id);
					}
					else ShowTDN(playerid, NOTIFICATION_ERROR, "Toys not attached!");
				}
				case 1: // Edit Android
				{
					ShowTDToys(playerid);
				}
				case 2: // change bone
				{
					ShowPlayerDialog(playerid, DIALOG_TOYPOSISI, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay"WHITE"- Change Bone",
					"Spine\
					\n"GRAY"Head\
					\nLeft Upper Arm\
					\n"GRAY"Right Upper Arm\
					\nLeft Hand\
					\n"GRAY"Right Hand\
					\nLeft Thigh\
					\n"GRAY"Right Thigh\
					\nLeft Foot\
					\n"GRAY"Right Foot\
					\nRight Calf\
					\n"GRAY"Left Calf\
					\nLeft Forearm\
					\n"GRAY"Right Forearm\
					\nLeft Clavicle\
					\n"GRAY"Right Clavicle\
					\nNeck\
					\n"GRAY"Jaw", "Select", "Cancel");
				}
				case 3:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"X-Axis (current): %f\n"YELLOW"(Enter the new X-Axis):", pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSX, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit X-Axis", mstr, "Edit", "Cancel");
				}
				case 4:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"Y-Axis (current): %f\n"YELLOW"(Enter the new Y-Axis):", pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSY, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Y-Axis", mstr, "Edit", "Cancel");
				}
				case 5:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"Z-Axis (current): %f\n"YELLOW"(Enter the new Z-Axis):", pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSZ, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Z-Axis", mstr, "Edit", "Cancel");
				}
				case 6:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"X-Rotation (current): %f\n"YELLOW"(Enter the new X-Rotation):", pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSRX, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit X-Rotation", mstr, "Edit", "Cancel");
				}
				case 7:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"Y-Rotation (current): %f\n"YELLOW"(Enter the new Y-Rotation):", pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSRY, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Y-Rotation", mstr, "Edit", "Cancel");
				}
				case 8:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"Z-Rotation (current): %f\n"YELLOW"(Enter the new Z-Rotation):", pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSRZ, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Z-Rotation", mstr, "Edit", "Cancel");
				}
				case 9:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"X-Scale (current): %f\n"YELLOW"(Enter the new X-Scale):", pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSSX, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit X-Scale", mstr, "Edit", "Cancel");
				}
				case 10:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"Y-Scale (current): %f\n"YELLOW"(Enter the new Y-Scale):", pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSSY, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Y-Scale", mstr, "Edit", "Cancel");
				}
				case 11:
				{
					new mstr[128];
					format(mstr, sizeof mstr, ""WHITE"Z-Scale (current): %f\n"YELLOW"(Enter the new Z-Scale):", pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSSZ, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Z-Scale", mstr, "Edit", "Cancel");
				}
				case 12: // remove toy
				{
					if(IsPlayerAttachedObjectSlotUsed(playerid, AccountData[playerid][toySelected]))
					{
						RemovePlayerAttachedObject(playerid, AccountData[playerid][toySelected]);
					}
					pToys[playerid][AccountData[playerid][toySelected]][toy_model] = 0;
					ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully deleted Accessory");
					SetPVarInt(playerid, "UpdatedToy", 1);
					TogglePlayerControllable(playerid, true);
				}
				case 13:
				{
					if(pToys[playerid][AccountData[playerid][toySelected]][toy_status] == 1)
					{
						if(IsPlayerAttachedObjectSlotUsed(playerid, AccountData[playerid][toySelected]))
						{
							RemovePlayerAttachedObject(playerid, AccountData[playerid][toySelected]);
						}
						pToys[playerid][AccountData[playerid][toySelected]][toy_status] = 0;
						ShowTDN(playerid, NOTIFICATION_INFO, "The toy has been hidden!");
					}
					else
					{
						SetPlayerAttachedObject(playerid,
							AccountData[playerid][toySelected],
							pToys[playerid][AccountData[playerid][toySelected]][toy_model],
							pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
							pToys[playerid][AccountData[playerid][toySelected]][toy_x],
							pToys[playerid][AccountData[playerid][toySelected]][toy_y],
							pToys[playerid][AccountData[playerid][toySelected]][toy_z],
							pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
							pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
							pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
							pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
							pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
							pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);

						SetPVarInt(playerid, "UpdatedToy", 1);
						pToys[playerid][AccountData[playerid][toySelected]][toy_status] = 1;
						ShowTDN(playerid, NOTIFICATION_INFO, "The toy has been shown!");
					}
				}
				case 14:	//share toy pos
				{
					SendNearbyMessage(playerid, 10.0, -1, ""VERONA_ARWIN"[Cordinate By %s] "WHITE_E"PosX: %.3f | PosY: %.3f | PosZ: %.3f | PosRX: %.3f | PosRY: %.3f | PosRZ: %.3f",
					AccountData[playerid][pName], pToys[playerid][AccountData[playerid][toySelected]][toy_x], pToys[playerid][AccountData[playerid][toySelected]][toy_y], pToys[playerid][AccountData[playerid][toySelected]][toy_z],
					pToys[playerid][AccountData[playerid][toySelected]][toy_rx], pToys[playerid][AccountData[playerid][toySelected]][toy_ry], pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
				}
			}
		}
		else
		{
			new string[350];
			if(pToys[playerid][0][toy_model] == 0)
			{
				strcat(string, ""WHITE"Hat/Helmet\n"); // "Hat" and "Helmet" are already in English.
			}
			else strcat(string, ""WHITE"Hat/Helmet\n");

			if(pToys[playerid][1][toy_model] == 0)
			{
				strcat(string, ""VERONA_ARWIN"Kacamata\n");
			}
			else strcat(string, ""VERONA_ARWIN"Glasses\n");

			if(pToys[playerid][2][toy_model] == 0)
			{
				strcat(string, ""WHITE"Accessories\n");
			}
			else strcat(string, ""WHITE"Accessories\n");

			if(pToys[playerid][3][toy_model] == 0)
			{
				strcat(string, ""VERONA_ARWIN"Bag/Suitcase\n");
			}
			else strcat(string, ""VERONA_ARWIN"Bag/Suitcase\n");

			ShowPlayerDialog(playerid, DIALOG_TOY, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Edit Fashion", string, "Select", "Cancel"); // "Select" and "Cancel" are already in English.
		}
		return 1;
	}
	if(dialogid == DIALOG_TOYEDIT_ANDROID)
	{
		if(response)
		{
			switch(listitem)
			{
				case 0: //Pos X
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy PosX: %f\nInput new Toy PosX (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSX, DIALOG_STYLE_INPUT, "Toy PosX", mstr, "Edit", "Cancel");
				}
				case 1: //Pos Y
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy PosY: %f\nInput new Toy PosY (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSY, DIALOG_STYLE_INPUT, "Toy PosY", mstr, "Edit", "Cancel");
				}
				case 2: //Pos Z
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy PosZ: %f\nInput new Toy PosZ (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSZ, DIALOG_STYLE_INPUT, "Toy PosZ", mstr, "Edit", "Cancel");
				}
				case 3: //Pos RX
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy PosRX: %f\nInput new Toy PosRX (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSRX, DIALOG_STYLE_INPUT, "Toy PosRX", mstr, "Edit", "Cancel");
				}
				case 4: //Pos RY
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy PosRY: %f\nInput new Toy PosRY (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSRY, DIALOG_STYLE_INPUT, "Toy PosRY", mstr, "Edit", "Cancel");
				}
				case 5: //Pos RZ
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy PosRZ: %f\nInput new Toy PosRZ (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSRZ, DIALOG_STYLE_INPUT, "Toy PosRZ", mstr, "Edit", "Cancel");
				}
				case 6: //Pos ScaleX
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy ScaleX: %f\nInput new Toy ScaleX (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSSX, DIALOG_STYLE_INPUT, "Toy ScaleX", mstr, "Edit", "Cancel");
				}
				case 7: //Pos ScaleY
				{
					new mstr[128];
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy ScaleY: %f\nInput new Toy ScaleY:(Float)", pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSSY, DIALOG_STYLE_INPUT, "Toy ScaleY", mstr, "Edit", "Cancel");
				}
				case 8: //Pos ScaleZ
				{
					new mstr[128]; // The user is expected to input a number, which is not translatable.
					format(mstr, sizeof(mstr), ""WHITE_E"Current Toy ScaleZ: %f\nInput new Toy ScaleZ (Float):", pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
					ShowPlayerDialog(playerid, DIALOG_TOYPOSSZ, DIALOG_STYLE_INPUT, "Toy ScaleZ", mstr, "Edit", "Cancel");
				}
			}
		}
		else
		{
			new string[512]; // "Select" and "Cancel" are already in English.
			format(string, sizeof(string), ""dot"Edit Toy Position (PC Only)\n"dot"Edit Toy Coordinate (Android)\n"dot"Change Bone\n"dot""GREY_E"Remove Toy\n"dot"Share Toy Pos");
			ShowPlayerDialog(playerid, DIALOG_TOYEDIT, DIALOG_STYLE_LIST, ""WHITE_E"Player Toys", string, "Select", "Cancel"); // "Select" and "Cancel" are already in English.
		}
	}
	if(dialogid == DIALOG_TOYPOSISI)
	{
		if(response)
		{
			listitem++;
			pToys[playerid][AccountData[playerid][toySelected]][toy_bone] = listitem;
			if(IsPlayerAttachedObjectSlotUsed(playerid, AccountData[playerid][toySelected]))
			{
				RemovePlayerAttachedObject(playerid, AccountData[playerid][toySelected]);
			}
			listitem = AccountData[playerid][toySelected];
			SetPlayerAttachedObject(playerid,
					listitem,
					pToys[playerid][listitem][toy_model],
					pToys[playerid][listitem][toy_bone],
					pToys[playerid][listitem][toy_x],
					pToys[playerid][listitem][toy_y],
					pToys[playerid][listitem][toy_z],
					pToys[playerid][listitem][toy_rx],
					pToys[playerid][listitem][toy_ry],
					pToys[playerid][listitem][toy_rz],
					pToys[playerid][listitem][toy_sx],
					pToys[playerid][listitem][toy_sy],
					pToys[playerid][listitem][toy_sz]);
			ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the fashion bone!");
			// GameTextForPlayer(playerid, "~g~~h~Bone Changed~y~!", 3000, 4);
			SetPVarInt(playerid, "UpdatedToy", 1);
		}
		return 1;
	}
	if(dialogid == DIALOG_TOYPOSISIBUY)
	{
		if(response)
		{
			listitem++;
			pToys[playerid][AccountData[playerid][toySelected]][toy_bone] = listitem;
			SetPlayerAttachedObject(playerid, AccountData[playerid][toySelected], pToys[playerid][AccountData[playerid][toySelected]][toy_model], listitem);
			if(AccountData[playerid][PurchasedToy] == false)
			{
				new query[255];
				mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `toys` (`Owner`) VALUES ('%s')" , AccountData[playerid][pName]);
				mysql_tquery(g_SQL, query);
			}
			
			MySQL_SavePlayerToys(playerid);
		}
		return 1;
	}
	if(dialogid == DIALOG_TOYPOSX)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);

			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_x] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);

			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSY)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_y] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSZ)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_z] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSRX)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_rx] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSRY)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_ry] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Topi/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Kacamata";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Aksesoris";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Koper";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Pengaturan\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Posisi\t(Khusus PC)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Posisi\t(Khusus Android)\n", string);
			format(string, sizeof string, "%s"WHITE"Ubah Posisi Tulang\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Sumbu X:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Sumbu Y:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Sumbu Z:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"Rotasi X:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Rotasi Y:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Rotasi Z:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Skala X:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Skala Y:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Skala Z:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Hapus\t(Select jika anda ingin menghapus permanent)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Sembunyikan\t(Jika ingin disembunyikan)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSRZ)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_rz] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Topi/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Kacamata";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Aksesoris";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Koper";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Pengaturan\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Posisi\t(Khusus PC)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Posisi\t(Khusus Android)\n", string);
			format(string, sizeof string, "%s"WHITE"Ubah Posisi Tulang\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Sumbu X:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Sumbu Y:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Sumbu Z:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"Rotasi X:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Rotasi Y:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Rotasi Z:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Skala X:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Skala Y:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Skala Z:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Hapus\t(Select jika anda ingin menghapus permanent)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Sembunyikan\t(Jika ingin disembunyikan)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
		
	}
	if(dialogid == DIALOG_TOYPOSSX)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext);
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_sx] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSSY)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext); // The user is expected to input a number, which is not translatable.
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				posisi,
				pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_sy] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_TOYPOSSZ)
	{
		if(response)
		{
			new Float:posisi = floatstr(inputtext); // The user is expected to input a number, which is not translatable.
			
			SetPlayerAttachedObject(playerid,
				AccountData[playerid][toySelected],
				pToys[playerid][AccountData[playerid][toySelected]][toy_model],
				pToys[playerid][AccountData[playerid][toySelected]][toy_bone],
				pToys[playerid][AccountData[playerid][toySelected]][toy_x],
				pToys[playerid][AccountData[playerid][toySelected]][toy_y],
				pToys[playerid][AccountData[playerid][toySelected]][toy_z],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_ry],
				pToys[playerid][AccountData[playerid][toySelected]][toy_rz],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sx],
				pToys[playerid][AccountData[playerid][toySelected]][toy_sy],
				posisi);
			
			pToys[playerid][AccountData[playerid][toySelected]][toy_sz] = posisi;
			SetPVarInt(playerid, "UpdatedToy", 1);
			//MySQL_SavePlayerToys(playerid);
			
			new minsty[612];
			if(AccountData[playerid][toySelected] == 0)
			{
				minsty = "Hat/Helmet";
			}
			else if(AccountData[playerid][toySelected] == 1)
			{
				minsty = "Glasses";
			}
			else if(AccountData[playerid][toySelected] == 2)
			{
				minsty = "Accessories";
			}
			else if(AccountData[playerid][toySelected] == 3)
			{
				minsty = "Bag/Suitcase";
			}
			new string[1800], toys[128];
			format(toys, sizeof(toys), ""NEXODUS"Mallu Hub Roleplay"WHITE" - Edit Fashion (%s)", minsty);
			format(string, sizeof string, "Setting\tParameter\n");
			format(string, sizeof string, "%s"WHITE"Edit Position\t(PC Only)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Edit Position\t(Android Only)\n", string);
			format(string, sizeof string, "%s"WHITE"Change Bone Position\t(Bone)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_x]);
			format(string, sizeof string, "%s"WHITE"Y-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_y]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Axis:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_z]);
			format(string, sizeof string, "%s"WHITE"X-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rx]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Y-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_ry]);
			format(string, sizeof string, "%s"WHITE"Z-Rotation:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_rz]);
			format(string, sizeof string, "%s"VERONA_ARWIN"X-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sx]);
			format(string, sizeof string, "%s"WHITE"Y-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sy]);
			format(string, sizeof string, "%s"VERONA_ARWIN"Z-Scale:\t%f\n", string, pToys[playerid][AccountData[playerid][toySelected]][toy_sz]);
			format(string, sizeof string, "%s"WHITE"Delete\t(Select if you want to permanently delete)\n", string);
			format(string, sizeof string, "%s"VERONA_ARWIN"Hide\t(If you want to hide it)\n", string);
			ShowPlayerDialog(playerid, DialogToyEdit, DIALOG_STYLE_TABLIST_HEADERS, toys, string, "Select", "Cancel");
		}
	}
	if(dialogid == DIALOG_EDITBONE)
	{
		if(response)
		{
			new weaponid = EditingWeapon[playerid], weaponname[18], string[150]; // The user is expected to input a number, which is not translatable.
	 
			GetWeaponName(weaponid, weaponname, sizeof(weaponname));
		   
			WeaponSettings[playerid][weaponid - 22][Bone] = listitem + 1;

			ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully changed bone position for %s", weaponname));
			// SendClientMessageEx(playerid, -1, ""GREEN"[!] "WHITE"You have successfully changed the bone of your %s.", weaponname);
		   
			mysql_format(g_SQL, string, sizeof(string), "INSERT INTO weaponsettings (Owner, WeaponID, Bone) VALUES ('%d', %d, %d) ON DUPLICATE KEY UPDATE Bone = VALUES(Bone)", AccountData[playerid][pID], weaponid, listitem + 1);
			mysql_tquery(g_SQL, string);
		}
		EditingWeapon[playerid] = 0;
	}
	if(dialogid == DIALOG_DYNAMIC_HELP)
	{
		if(!response) return 1;
		if(AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);
		switch(listitem)
		{
			case 0:// Actor
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Actor",
				"Command\tDescription\n\
				/addactor [skinid] [name]\tCreate an Actor\n\
				"GRAY"/editactor [id] [model] [new model]\t"GRAY"Change Actor's Skin Model\n\
				/editactor [id] [name] [new name]\tChange Actor's Name\n\
				"GRAY"/editactor [id] [pos]\t"GRAY"Change Actor's position\n\
				/editactor [id] [anim] [anim index]\tChange Actor's Animation\n\
				"GRAY"/editactor [id] [clearanim]\t"GRAY"Remove Animation from Actor\n\
				/gotoactor [id]\tTeleport to Actor\n\
				"GRAY"/destroyactor [id]\t"GRAY"Delete Dynamic Actor", "Close", "");
			}
			case 1: // Dynamic Rental
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Rents",
				"Command\tDescription\n\
				/addrent\tAdd Dynamic Rents\n\
				"GRAY"/editrent [id] [location]\t"GRAY"Change the position of Dynamic Rents\n\
				/editrent [id] [delete]\tDelete Dynamic Rents\n\
				"GRAY"/editrent [id] [spawnpos]\t"GRAY"Set the spawn position for Rent vehicles", "Close", "");
			}
			case 2: // Dynamic Door
			{
				static str[4046];

				format(str, sizeof(str), "Command\tDescription\n\
				/createdoor [name]\tCreate a Dynamic Door\n\
				"GRAY"/gotodoor [id]\t"GRAY"Teleport to a Dynamic Door\n\
				/editdoor [id] [location]\tChange Exterior Door Position\n\
				"GRAY"/editdoor [id] [interior]\t"GRAY"Change Interior Door Position\n\
				/editdoor [id] [password] [input]\tSet a Password for a Dynamic Door\n\
				"GRAY"/editdoor [id] [locked] [0/1]\t"GRAY"Lock or Unlock a Dynamic Door\n\
				/editdoor [id] [name] [new name]\tChange the Name of a Dynamic Door\n\
				"GRAY"/editdoor [id] [admin] [level] [1 - 7]\t"GRAY"Create Admin-only access for a Dynamic Door\n\
				/editdoor [id] [vip]\tCreate a Dynamic VIP Door\n\
				"GRAY"/editdoor [id] [faction] [id faction]\t"GRAY"Create Faction-only access for a Dynamic Door\n\
				/editdoor [id] [family] [id family]\tCreate Family-only access for a Dynamic Door\n\
				"GRAY"/editdoor [id] [garage] [0 - 1]\t"GRAY"Make a Door access a Garage\n\
				/editdoor [id] [iconmap] [0 - 63]\tCreate a Dynamic Door Icon on the Map\n\
				"GRAY"/editdoor [id] [delete]\t"GRAY"Delete a Dynamic Door");
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Door", str, "Close", "");
			}
			case 3: // Fivem Label
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Label",
				"Command\tDescription\n\
				/addlabel [text]\tAdd a label using Text\n\
				"GRAY"/gotolabel [id]\t"GRAY"Teleport to a Dynamic Label\n\
				/removelabel [id]\tRemove a Dynamic Label", "Close", "");
			}
			case 4: //public garage
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Public Garage",
				"Command\tDescription\n\
				/addgarkot\tAdd a Dynamic Public Garage\n\
				"GRAY"/editgarkot [id] [name]\t"GRAY"Change the name of a Public Garage\n\
				/editgarkot [id] [location]\tChange the position of a Public Garage\n\
				"GRAY"/editgarkot [id] [spawnpos]\t"GRAY"Change the spawn position of vehicles in a Public Garage", "Close", "");
			}
			case 5: //Tong Sampah
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Trash",
				"Command\tDescription\n\
				/addtrash\tCreate a Dynamic Trash Can\n\
				"GRAY"/edittrash [id] [model] [model id]\t"GRAY"Change the Object ID of a Dynamic Trash Can\n\
				/edittrash [id] [position]\tChange the position of a Dynamic Trash Can\n\
				"GRAY"/edittrash [id] [delete]\t"GRAY"Delete a Dynamic Trash Can\n\
				/gototrash [id]\tTeleport to a Dynamic Trash Can", "Close", "");
			}
			case 6: //Dynamic ATM
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic ATM",
				"Command\tDescription\n\
				/createatm\tCreate a Dynamic ATM\n\
				"GRAY"/editatm [id]\t"GRAY"Edit the position of a Dynamic ATM\n\
				/gotoatm [id]\tTeleport to a Dynamic ATM\n\
				"GRAY"/removeatm [id]\t"GRAY"Remove a Dynamic ATM", "Close", "");
			}
			case 7: //Kanabis
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Ladang",
				"Command\tDescription\n\
				/addkanabis\tCreate a Dynamic Cannabis Field\n\
				"GRAY"/editkanabis [id]\t"GRAY"Edit the position of a Dynamic Cannabis Field\n\
				/gotokanabis [id]\tTeleport to a Dynamic Cannabis Field\n\
				"GRAY"/removekanabis [id]\t"GRAY"Remove a Dynamic Cannabis Field", "Close", "");
			}
			case 8: //Rampok Warung
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Robbery",
				"Command\tDescription\n\
				/createrobber\tCreate a Dynamic Store Robbery\n\
				"GRAY"/editrobbery [id]\t"GRAY"Edit the position of a Dynamic Store Robbery\n\
				/gotorobbery [id]\tTeleport to a Dynamic Store Robbery\n\
				"GRAY"/removerobbery [id]\t"GRAY"Remove a Dynamic Store Robbery", "Close", "");
			}
			case 9: //Warung
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Robbery",
				"Command\tDescription\n\
				/addwarung [type 1 - 3]\tCreate a Dynamic Store with a choice of Type\n\
				"GRAY"/gotowarung [id]\t"GRAY"Teleport to a Dynamic Store\n\
				/removewarung [id]\tRemove a Dynamic Store", "Close", "");
			}
			case 10: //Hunting
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Hunting",
				"Command\tDescription\n\
				/adddeer\tCreate a Dynamic Deer\n\
				"GRAY"/editdeer [id]\t"GRAY"Edit the position of a Dynamic Deer\n\
				/gotodeer [id]\tTeleport to a Dynamic Deer\n\
				"GRAY"/removedeer [id]\t"GRAY"Remove a Dynamic Deer", "Close", "");
			}
			case 11: //Gudang
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Gudang",
				"Command\tDescription\n\
				/addgudang [warehouse name] [30-day rental price]\tAdd a Dynamic Warehouse\n\
				"GRAY"/gotogudang [id]\t"GRAY"Teleport to a Dynamic Warehouse\n\
				/removegudang [id]\tRemove a Dynamic Warehouse", "Close", "");
			}
			case 12: //Garasi Families
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Gudang",
				"Command\tDescription\n\
				/addfamgarkot\tAdd a Dynamic Family Garage\n\
				"GRAY"/editfamgarkot [id] [famid] [id families]\t"GRAY"Set the Garage to belong to a specific Family ID\n\
				/editfamgarkot [id] [position]\tChange the position of a Dynamic Family Garage\n\
				"GRAY"/editfamgarkot [id] [spawnpos]\t"GRAY"Change the spawn position of vehicles in a Family Garage\n\
				/editfamgarkot [id] [delete]\tDelete a Dynamic Family Garage\n\
				"GRAY"/gotofamgarkot [id]\t"GRAY"Teleport to a Dynamic Family Garage", "Close", "");
			}
			case 13: //Dynamic Rumah
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Houses",
				"Command\tDescription\n\
				/addhouse [type]\tAdd a Dynamic House based on Type\n\
				"GRAY"/edithouse [id] [garage]\t"GRAY"Add a Garage to a Dynamic House\n\
				/edithouse [id] [garagespawn]\tChange the spawn position of a Dynamic House Garage\n\
				"GRAY"/edithouse [id] [garageremove]\t"GRAY"Remove a Garage from a Dynamic House\n\
				/edithouse [id] [type]\tChange the type of a Dynamic House\n\
				"GRAY"/edithouse [id] [delete]\t"GRAY"Delete a Dynamic House\n\
				/gotohouse [id]\tTeleport to a Dynamic House", "Close", "");
			}
			case 14: //Dynamic Map Icon
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Icon",
				"Command\tDescription\n\
				/addicon [icon id]\tAdd a Dynamic Map Icon based on Icon ID\n\
				"GRAY"/destroyicon [id]\t"GRAY"Remove a Dynamic Map Icon", "Close", "");
			}
			case 15: //Dynamic Button
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Buttons",
				"Command\tDescription\n\
				/addbutton\tAdd a Dynamic Button\n\
				"GRAY"/editbutton [id] [buttonpos]\t"GRAY"Change the position of a Dynamic Button\n\
				/editbutton [id] [doormodel] [model id]\tAdd a Door to a Dynamic Button\n\
				"GRAY"/editbutton [id] [close]\t"GRAY"Change the door's position to closed\n\
				/editbutton [id] [open]\tChange the door's position to open\n\
				"GRAY"/editbutton [id] [speed] [speed]\t"GRAY"Set how fast/slow the door opens/closes\n\
				/editbutton [id] [faction] [faction id]\tSet the Dynamic to be accessible only by a specific Faction\n\
				"GRAY"/editbutton [id] [family] [family id]\t"GRAY"Set the Dynamic to be accessible only by a specific Family\n\
				/removebutton [id]\tRemove a dynamic button", "Close", "");
			}
			case 16: // Object
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Object",
				"Command\tDescription\n\
				/createobject [model id]\tAdd an object based on the model you input\n\
				"GRAY"/editobject [id object]\t"GRAY"To edit the position of the object\n\
				/clone [id object]\tTo clone the object you want to clone\n\
				"GRAY"/deleteobject\t"GRAY"To delete an object that has been created from the server\n\
				/oswap [id object] [model id]\tTo change the model of an object that has been created", "Close", "");
			}
			case 17: // Uranium
			{
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dynamic Object",
				"Command\tDescription\n\
				/adduranium\tTo add Dynamic Uranium\
				\n"GRAY"/edituranium [id] [delete]\t"GRAY"To delete Dynamic Uranium\
				\n/edituranium [id] [pos]\tTo edit the position of Dynamic Uranium", "Close", "");
			}
		}
	}
	if(dialogid == DIALOG_ADMIN_HELP)
	{
		if(!response) return 1;
		switch(listitem)
		{
			case 0: // Trial & The Stars
			{
				if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Trial Admins and The Stars only!");

				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Trial Admin",
				"Command\tDescription\n\
				/a\tAccess Staff Chat\n\
				"GRAY"/aduty\t"GRAY"Go On Duty as Admin / The Stars\n\
				/ans\tAnswer questions on the server\n\
				"GRAY"/ar\t"GRAY"Answer reports on the server\n\
				/asks\tView the list of questions on the server\n\
				"GRAY"/reports\t"GRAY"View the list of reports on the server\n\
				/spec\tSpectate a player\n\
				"GRAY"/astats\t"GRAY"View a player's stats\n\
				/ostats\tView a player's stats (offline)\n\
				"GRAY"/checkucp\t"GRAY"View a player's UCP and their character list\n\
				/avehlist\tView a player's vehicle list\n\
				"GRAY"/ntag\t"GRAY"View all players' nicknames and UCPs\n\
				/gotoveh\tTeleport to a vehicle\n\
				"GRAY"/getveh\t"GRAY"Get a vehicle\n\
				/gotols\tTeleport to Los Santos\n\
				"GRAY"/goto\t"GRAY"Teleport to a player\n\
				/gethere\tBring a player here\n\
				"GRAY"/getip\t"GRAY"Get a player's IP\n\
				/sendto\tSend a player to a location\n\
				"GRAY"/dveh\t"GRAY"Destroy a vehicle (insure it)\n\
				/kick\tKick a player from the server\n\
				"GRAY"/slap\t"GRAY"Slap a player\n\
				/ainv\tCheck a player's inventory\n\
				"GRAY"/jail\t"GRAY"Jail a player\n\
				/unjail\tUnjail a player\n\
				"GRAY"/arevive\t"GRAY"Revive an unconscious player\n\
				/takeoutveh\tForce spawn a despawned vehicle (Not for TheStars)", "Close", "");
			}
			case 1: //AL2
			{
				if(AccountData[playerid][pAdmin] < 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Helpers only!");
				
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Helper",
				"Command\tDescription\n\
				/makequiz\tCreate a server quiz\n\
				"GRAY"/togooc\t"GRAY"Open Global Server Chat\n\
				/unfreeze\tUnfreeze a character\n\
				"GRAY"/freeze\t"GRAY"Freeze a player\n\
				/reviveall\tRevive all unconscious players\n\
				"GRAY"/owarn\t"GRAY"Give a warning to a player (offline)\n\
				/ojail\tJail a player (offline)\n\
				"GRAY"/ann\t"GRAY"Make an announcement on all players' screens\n\
				/banip\tBlock a player's IP from the server\n\
				"GRAY"/unbanip\t"GRAY"Remove an IP block from a player", "Close", "");
			}
			case 2:// AL3
			{
				if(AccountData[playerid][pAdmin] < 3) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Admin I only!");
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Admin I",
				"Command\tDescription\n\
				/makewargaoff\tSet Faction and Family status to citizen (offline)\n\
				"GRAY"/makewarga\t"GRAY"Set Faction and Family status to citizen\n\
				/near\tView nearby Dynamic Object IDs\n\
				"GRAY"/peject\t"GRAY"Forcefully eject a player from a vehicle\n\
				/acuff\tHandcuff a player\n\
				"GRAY"/auncuff\t"GRAY"Remove a player's handcuffs\n\
				/ban\tBan a player's account from the server\n\
				"GRAY"/unban\t"GRAY"Unban a player from the server\n\
				/unbanucp\tUnban a player's UCP from the server\n\
				"GRAY"/sethp\t"GRAY"Set a player's health\n\
				/sethpall\tSet the health of all online players\n\
				"GRAY"/setam\t"GRAY"Set a player's armor\n\
				/afix\tRepair a vehicle's health\n\
				"GRAY"/setskin\t"GRAY"Change a player's skin model\n\
				/reloadweap\tReload a player's weapon if it's missing / not loaded\n\
				"GRAY"/resetweap\t"GRAY"Reset all of a player's weapons\n\
				/setstress\tSet a player's stress level\n\
				"GRAY"/setstressall\t"GRAY"Set the stress level of all online players\n\
				/sethbe\tSet a player's hunger and thirst levels\n\
				"GRAY"/sethbeall\t"GRAY"Set the hunger and thirst levels of all online players\n\
				/takemoney\tTake money from a player\n\
				"GRAY"/explode\t"GRAY"Explode a player", "Close", "");
			}
			case 3: //AL4
			{
				if(AccountData[playerid][pAdmin] < 4) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Admin II only!");
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Admin II",
				"Command\tDescription\n\
				/ntag\tShow Name Tag with Name, UCP, ID, Health, Armor\n\
				"GRAY"/aduty\t"GRAY"To start duty as an administrator\n\
				/arevive\tRevive an unconscious player\n\
				"GRAY"/sethpall\t"GRAY"Set the health level of all online players\n\
				/setstressall\tSet the stress level of all online players\n\
				"GRAY"/setvw\t"GRAY"Set a player's virtual world ID\n\
				/setint\tSet a player's interior ID\n\
				"GRAY"/fixes\t"GRAY"View player fixme requests\n\
				/asks\tView the list of questions on the server\n\
				"GRAY"/reports\t"GRAY"View the list of reports on the server\n\
				/reviveall\tRevive all unconscious players\n\
				"GRAY"/sethp\t"GRAY"Set a player's health level\n\
				/setbone\tSet a player's bone health level\n\
				"GRAY"/sethbe\t"GRAY"Set a player's Hunger and Thirst\n\
				/sethbeall\tSet the hunger and thirst of all online players\n\
				"GRAY"/takemoney\t"GRAY"Take money from a player\n\
				/dveh\tDestroy a vehicle and send it to insurance\n\
				"GRAY"/setam\t"GRAY"Set a player's armor level\n\
				/setskin\tChange a player's skin model ID\n\
				"GRAY"/explode\t"GRAY"Apply an explosion effect to a player\n\
				/clearask\tClear all questions on the server\n\
				"GRAY"/clearreports\t"GRAY"Clear all reports on the server\n\
				/setmoney\tSet a player's money amount\n\
				"GRAY"/givemoney\t"GRAY"Give money to a player\n\
				/givemoneyall\tGive money to all online players\n\
				"GRAY"/dpv\t"GRAY"Delete a player's vehicle from the database", "Close", "");
			}
			case 4: // AL5
			{
				if(AccountData[playerid][pAdmin] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Admin III only!");
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Admin III",
				"Command\tDescription\n\
				/setfaction\tSet a player's status to a specific Faction\n\
				"GRAY"/playnearsong\t"GRAY"Play music for nearby players to hear\n\
				/fightstyle\tChange fighting style\n\
				"GRAY"/addkompensasi\t"GRAY"Add server compensation\n\
				/expiredallkompensasi\tDelete all compensations on the server\n\
				"GRAY"/restart\t"GRAY"Restart the server\n\
				/avehall\tCreate a mobile insurance service for a specified time\n\
				"GRAY"/oreco\t"GRAY"Reset a player's economy (offline)\n\
				/reco\tReset a player's economy\n\
				"GRAY"/playsong\t"GRAY"Play music for yourself\n\
				/saveallplayer\tSave all player data to the database", "Close", "");
			}
			case 5: //
			{
				if(AccountData[playerid][pAdmin] < 6) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Staff only!");
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pengurus",
				"Command\tDescription\n\
				/setadminname\tChange a player's Administrator name\n\
				"GRAY"/setadmin\t"GRAY"Set a player's Administrator level\n\
				/kickall\tKick all online players from the server\n\
				"GRAY"/panel\t"GRAY"Server Needs Settings\n\
				/setvip\tSet a player's VIP level\n\
				"GRAY"/makepv\t"GRAY"Create a player vehicle", "Close", "");
			}
			case 6: //management
			{
				if(AccountData[playerid][pAdmin] < 7) return ShowTDN(playerid, NOTIFICATION_ERROR, "This is for Management only!");
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Management",
				"Command\tDescription\n\
				/dynhelp\tYou can access everything", "Close", "");
			}
		}
	}
	if(dialogid == DIALOG_SETAMOUNT)
	{
		if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");

		if(isnull(inputtext))
		{
			ShowPlayerDialog(playerid, DIALOG_SETAMOUNT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Set Amount",
			"Error: Cannot be empty!\nPlease enter the number of items to be given:", "Set", "Cancel");
			return 1;
		}

		if(!IsNumeric(inputtext))
		{
			ShowPlayerDialog(playerid, DIALOG_SETAMOUNT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Set Amount",
			"Error: Only numbers are allowed!\nPlease enter the number of items to be given:", "Set", "Cancel");
			return 1;
		}

		if(strval(inputtext) < 1) 
		{
			ShowPlayerDialog(playerid, DIALOG_SETAMOUNT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Set Amount",
			"Error: Invalid amount!\nPlease enter the number of items to be given:", "Set", "Cancel");
			return 1;
		}

		AccountData[playerid][pAmountInv] = strval(inputtext);
		//PlayerTextDrawSetString(playerid, InventoryTD[playerid][11], inputtext);
		//PlayerTextDrawShow(playerid, InventoryTD[playerid][11]);
	}
	if(dialogid == DIALOG_MEMBERI)
	{
		if(!response)
		{
			return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
		}
		new itemid = AccountData[playerid][pSelectItem];
		new amount = AccountData[playerid][pAmountInv];
		new model = InventoryData[playerid][itemid][invModel];
		static itemname[125];
		strunpack(itemname, InventoryData[playerid][itemid][invItem]);

		new targetid = NearestPlayer[playerid][listitem];
		if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
		if(GetTotalWeightFloat(targetid) > 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player's inventory is full!");
		if(Inventory_Items(targetid) >= MAX_INVENTORY) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no empty inventory slots!");
		if(itemid == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected an item yet!");
		if(amount > InventoryData[playerid][itemid][invQuantity]) return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You don't have that many %s!", itemname));

		Inventory_Remove(playerid, itemname, amount);
		Inventory_Add(targetid, itemname, model, amount);

		ShowItemBox(playerid, sprintf("Removed %dx", amount), itemname, model);
		ShowItemBox(targetid, sprintf("Received %dx", amount), itemname, model);
		Inventory_Close(playerid);
	}
	if(dialogid == DIALOG_GOPAYWITHDRAW)
	{
		if(!response) return true;
		new amount = floatround(strval(inputtext));
		if(amount > AccountData[playerid][pSaldoGopay]) return ShowPlayerDialog(playerid, DIALOG_GOPAYWITHDRAW, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Withdraw Gopay Balance", "ERROR: You do not have that much balance\n\nInput the amount of Gopay balance you want to withdraw:", "Submit", "Cancel");
		if(amount < 1) return ShowPlayerDialog(playerid, DIALOG_GOPAYWITHDRAW, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay"WHITE" - Withdraw Gopay Balance", "ERROR: You entered an invalid number!\n\nInput the amount of Gopay balance you want to withdraw:", "Submit", "Cancel");

		else
		{
			new query[512];
			AccountData[playerid][pSaldoGopay] -= amount;
			GivePlayerMoneyEx(playerid, amount);
			mysql_format(g_SQL, query, sizeof(query), "UPDATE player_characters SET Char_Money=%d,Char_Gopay=%d WHERE pID=%d", AccountData[playerid][pMoney], AccountData[playerid][pSaldoGopay], AccountData[playerid][pID]);
			mysql_tquery(g_SQL, query);

			new str[100];
			format(str, sizeof(str), "Successfully withdrew Gopay balance of ~g~%s", FormatMoney(amount));
			ShowTDN(playerid, NOTIFICATION_SUKSES, str);
		}
	}
	if(dialogid == DialogElist)
	{
		if(!response) return 0;
		if(response)
		{
			switch(listitem)
			{
				case 0:
				{
					new str[15000];
					
					strcat(str, "liptang\nliptang2\nliptang3\nliptang4\nrokok\nrokok2\nrokok3\nmedis\nmedis2\n");
					strcat(str, "cium\ncium2\ncium3\ncium4\ncium5\ncium6\njoget\njoget2\njoget3\njoget4\njoget5\n");
					strcat(str, "joget6\njoget7\njoget8\njoget9\njoget10\nonani\nonani2\nonani3\nangtang\n");
					strcat(str, "baseball\nbaseball2\nbaseball3\nbaseball4\nbaseball5\ntampar\n");
					strcat(str, "bartender\nbartender2\nbartender3\nbartender4\nbartender5\nbartender6\nbartender7\nbartender8\n");
					strcat(str, "geledah\nsantai\nsantai2\nsantai3\nsantai4\nsantai5\ngatal\ngang\ngang2\ngang3\ngang4\ngang5\ngang6\ngang7\ngang8\n");
					strcat(str, "bicara\nbicara2\nbicara3\nbicara4\nbicara5\nbicara6\n");
					strcat(str, "angkat\nangkat2\nangkat3\nangkat4\nkesakitan\nturu\nturu2\nlompat\bmuntah\n");
					strcat(str, "sorak\nsorak2\nsorak3\nsorak4\nsorak5\nsorak6\nsorak7\nsorak8\n");
					strcat(str, "lambai\nlambai2\nlambai3\nWork\nWork2\nWork3\nWork4\nWork5\nWork6\ntusuk\ntusuk2\ntertusuk\n");
					strcat(str, "dj\ndj2\ndj3\nnodong\nnodong2\nnodong3\nnodong4\nkungfu\nnunduk\nnunjuk\nmabuk\nnangis\nlelah\nlelah2\n");
					strcat(str, "duduk\nduduk2\nduduk3\nduduk4\nduduk5\nduduk6\njarteng\n"); // These are animation names, they should not be translated.
					strcat(str, "pusing\nped\nped2\nped3\nped4\nped5\nped6\nped7\nped8\nped9\nped10\nped11\nped12\nped13\nped14\nped15\nped15\nkencing\nx\n");
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay"WHITE" - List Animasi", str, "Close", "");
				}
				case 1:
				{
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Emote Property",
					"TV\
					\nBan\
					\nBesbol\
					\nBasket\
					\nBunga\
					\nBox\
					\nBox1\
					\nBox2\
					\nBox3\
					\nBox 4\
					\nBendera\
					\nBendera2\
					\nBumper\
					\nGuitar\
					\nKamera\
					\nKamera2\
					\nKamera3\
					\nKursi\
					\nKursi2\
					\nNitro\
					\nMic", "Close", "");
				}
				case 2:
				{
					new str[512];
					format(str, sizeof(str), "Hug\n"GRAY"Greet\n");
					ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- List Animasi Interaksi", str, "Close", "");
				}
			}
		}
	}
	if(dialogid == DIALOG_VERIFYCODE)
	{
		if(!response) return KickEx(playerid);

		new shstr[525];
		if(isnull(inputtext))
		{
			format(shstr, sizeof(shstr), ""WHITE"Error: Cannot be empty!\n"WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
			\n"WHITE"Version: "NEXODUS"CRRP 2025\n"YELLOW"(Please enter the PIN sent by the Nexodus Bot to your Discord below):", AccountData[playerid][pUCP]);
			ShowPlayerDialog(playerid, DIALOG_VERIFYCODE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Verifikasi Akun",
			shstr, "Input", "Cancel");
			return 1;
		}
		
		if(!IsNumeric(inputtext))
		{
			format(shstr, sizeof(shstr), ""WHITE"Error: Only numbers are allowed!\n"WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
			\n"WHITE"Version: "NEXODUS"CRRP 2025\n"YELLOW"(Please enter the PIN sent by the Nexodus Bot to your Discord below):", AccountData[playerid][pUCP]);
			ShowPlayerDialog(playerid, DIALOG_VERIFYCODE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Verifikasi Akun",
			shstr, "Input", "Cancel");
			return 1;
		}

		if(strval(inputtext) == AccountData[playerid][pVerifyCode])
		{
			format(shstr, sizeof(shstr), ""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay"WHITE"\nThis UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\n"WHITE"Version: "NEXODUS"CRRP 2025\n"YELLOW"(Please create a new password below):", AccountData[playerid][pUCP]);
			ShowPlayerDialog(playerid, DIALOG_REGISTER, DIALOG_STYLE_PASSWORD, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Pembuatan Password",
			shstr, "Input", "Cancel");
			printf("[debug] OnPlayerVerifyCode(PID: %d UCP: %s) terpanggil", playerid, ReturnName(playerid));
			return 1;
		}

		format(shstr, sizeof(shstr), ""WHITE"Welcome to "NEXODUS"Mallu Hub Roleplay\n"WHITE"This UCP is already registered!\nUCP Name: "LIGHTGREEN"%s\
		\n"WHITE"Version: "NEXODUS"CRRP 2025\n"YELLOW"(Please enter the PIN sent by the MHRP Bot to your Discord below):", AccountData[playerid][pUCP]);
		return ShowPlayerDialog(playerid, DIALOG_VERIFYCODE, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Verifikasi Akun",
		shstr, "Input", "Cancel");
	}
	/*if(dialogid == DialogMyVeh)
	{
		if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
		ShowPlayerDialog(playerid, DialogTrackMyVeh, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Lacak Vehicle",
		""WHITE"Cari Vehicle\n"YELLOW"(Masukkan VID Vehicle yang ingin anda cari):", "Input", "Cancel");
		return 1;
	}*/
	if(dialogid == DialogMyVeh)
	{
		if(!response) return Info(playerid, "You have canceled the selection");
		SetPVarInt(playerid, "ClickVehicle", ReturnPlayerVehID(playerid, (listitem+1)));

		ShowPlayerDialog(playerid, DIALOG_MYV_MENU, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Vehicle Saya",
		"Find Vehicle\
		\n"GRAY"Vehicle Details", "Select", "Cancel");
		return 1;
	}
	if(dialogid == DIALOG_MYV_MENU)
	{
		if(!response) return Info(playerid, "You have canceled the selection");
		switch(listitem)
		{
			case 0: // cari Vehicle
			{
				ShowPlayerDialog(playerid, DialogTrackMyVeh, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Lacak Vehicle",
				""WHITE"Find vehicle\n"YELLOW"(Enter the VID of the vehicle you want to find):", "Input", "Cancel");
			}
			case 1: // Detail Vehicle
			{
				static strings[3048], Float:vHealth;
				new vehid = GetPVarInt(playerid, "ClickVehicle");
				if(!IsValidVehicle(PlayerVehicle[vehid][pVehPhysic])) return ShowTDN(playerid, NOTIFICATION_ERROR, "Vehicle tersebut belum spawn!");
				if(GetNearestVehicle(playerid) != PlayerVehicle[vehid][pVehPhysic]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No didekat Vehicle yang ingin anda cek detailnya!");
				
				GetVehicleHealth(PlayerVehicle[vehid][pVehPhysic], vHealth);

				format(strings, sizeof(strings), ""PINK"Utama\
				\n"WHITE"VID (Database):"YELLOW" %d\
				\n"WHITE"Vehicle:"YELLOW" %s\
				\n"WHITE"Nomor Plat"YELLOW" %s\
				\n\n"PINK"Upgrade:\
				\n"WHITE"- Engine Upgrade %s\
				\n"WHITE"- Body Upgrade %s\
				\n\n"PINK"Selebihnya\
				\n"WHITE"Fuel Capacity:"YELLOW" %d.0/100.0\
				\n"WHITE"Max Vehicle Health:"YELLOW" %.1f/%s\
				\n"WHITE"Vehicle Body Health:"YELLOW" %.1f/1000.0\
				\n\nEnter Player ID or Name to show this information to them"LIGHTGREEN" (Input)", PlayerVehicle[vehid][pVehID], GetVehicleName(PlayerVehicle[vehid][pVehPhysic]), PlayerVehicle[vehid][pVehPlate],
				(PlayerVehicle[vehid][pVehEngineUpgrade] != 1) ? ""RED"None" : ""GREEN"Upgrade", (PlayerVehicle[vehid][pVehBodyUpgrade] != 3) ? ""RED"None" : ""GREEN"Upgrade",
				GetFuel(PlayerVehicle[vehid][pVehPhysic]), vHealth, (PlayerVehicle[vehid][pVehEngineUpgrade] != 1) ? "1000.0" : "2000.0", PlayerVehicle[vehid][pVehBodyRepair]);
				ShowPlayerDialog(playerid, DIALOG_VEHICLE_DETAIL, DIALOG_STYLE_INPUT, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- %s Vehicle Details", AccountData[playerid][pName]), strings, "Submit", "Cancel");
			}
		}
	}
	if(dialogid == DIALOG_VEHICLE_DETAIL)
	{
		if(!response) return Info(playerid, "You have canceled the selection");
		new otherid = strval(inputtext);
		if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
		if(!IsPlayerNearPlayer(playerid, otherid, 4.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near that player!");
		
		static strings[3048], Float:vHealth;
		new vehid = GetPVarInt(playerid, "ClickVehicle");
		if(!IsValidVehicle(PlayerVehicle[vehid][pVehPhysic])) return ShowTDN(playerid, NOTIFICATION_ERROR, "Vehicle tersebut belum spawn!");
		if(GetNearestVehicle(playerid) != PlayerVehicle[vehid][pVehPhysic]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No didekat Vehicle yang ingin anda cek detailnya!");

		GetVehicleHealth(PlayerVehicle[vehid][pVehPhysic], vHealth);

		format(strings, sizeof(strings), ""PINK"Utama\
		\n"WHITE"VID (Database):"YELLOW" %d\
		\n"WHITE"Vehicle:"YELLOW" %s\
		\n"WHITE"Nomor Plat"YELLOW" %s\
		\n\n"PINK"Upgrade:\
		\n"WHITE"- Engine Upgrade %s\
		\n"WHITE"- Body Upgrade %s\
		\n\n"PINK"Selebihnya\
		\n"WHITE"Fuel Capacity:"YELLOW" %d.0/100.0\
		\n"WHITE"Max Vehicle Health:"YELLOW" %.1f/%s\
		\n"WHITE"Vehicle Body Health:"YELLOW" %.1f/1000.0", PlayerVehicle[vehid][pVehID], GetVehicleName(PlayerVehicle[vehid][pVehPhysic]), PlayerVehicle[vehid][pVehPlate],
		(PlayerVehicle[vehid][pVehEngineUpgrade] != 1) ? ""RED"None" : ""GREEN"Upgrade", (PlayerVehicle[vehid][pVehBodyUpgrade] != 3) ? ""RED"None" : ""GREEN"Upgrade",
		GetFuel(PlayerVehicle[vehid][pVehPhysic]), vHealth, (PlayerVehicle[vehid][pVehEngineUpgrade] != 1) ? "1000.0" : "2000.0", PlayerVehicle[vehid][pVehBodyRepair]);
		ShowPlayerDialog(otherid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- %s Vehicle Details", AccountData[playerid][pName]), strings, "Close", "");
	}
	if(dialogid == DIALOG_SELECT_SPAWNEXPIRED)
	{
		if(!response) 
		{
			ShowTDN(playerid, NOTIFICATION_ERROR, "You must set a spawn location!");
			ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWNEXPIRED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Lokasi Spawn",
			"Spawn Point\tDetails\tLocation\
			\nNexodus Airport\tYou will spawn at the airport\t-", "Select", "");
			return 1;
		}

		switch(listitem)
		{
			case 0: //bandara
			{
				new rand = random(sizeof(SpawnBandara));
				AccountData[playerid][pPosX] = SpawnBandara[rand][0];
				AccountData[playerid][pPosY] = SpawnBandara[rand][1];
				AccountData[playerid][pPosZ] = SpawnBandara[rand][2];
				AccountData[playerid][pPosA] = SpawnBandara[rand][3];
				SetPlayerInteriorEx(playerid, 0);
				SetPlayerVirtualWorldEx(playerid, 0);

				SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
			}
			case 1: //Pelabuhan
			{
				new rand = random(sizeof(SpawnPelabuhan));
				AccountData[playerid][pPosX] = SpawnPelabuhan[rand][0];
				AccountData[playerid][pPosY] = SpawnPelabuhan[rand][1];
				AccountData[playerid][pPosZ] = SpawnPelabuhan[rand][2];
				AccountData[playerid][pPosA] = SpawnPelabuhan[rand][3];
				SetPlayerInteriorEx(playerid, 0);
				SetPlayerVirtualWorldEx(playerid, 0);

				SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
			}
			case 2: //Bandara Las Venturas
			{
				new rand = random(sizeof(SpawnVenturas));
				AccountData[playerid][pPosX] = SpawnVenturas[rand][0];
				AccountData[playerid][pPosY] = SpawnVenturas[rand][1];
				AccountData[playerid][pPosZ] = SpawnVenturas[rand][2];
				AccountData[playerid][pPosA] = SpawnVenturas[rand][3];
				SetPlayerInteriorEx(playerid, 0);
				SetPlayerVirtualWorldEx(playerid, 0);

				SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
			}
			case 3: // Carnaval
			{
				AccountData[playerid][pPosX] = 375.5105;
				AccountData[playerid][pPosY] = -1899.5723;
				AccountData[playerid][pPosZ] = 7.8359;
				AccountData[playerid][pPosA] = 88.7574;
				SetPlayerInteriorEx(playerid, 0);
				SetPlayerVirtualWorldEx(playerid, 0);

				SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
			}
			case 4: // Rumah
			{
				foreach(new hid : House) 
				{
					if(AccountData[playerid][pOwnedHouse] == -1 && AccountData[playerid][pFriendHouseID] == -1)
					{
						ShowTDN(playerid, NOTIFICATION_ERROR, "You don't own a house!");
						ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWNEXPIRED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Lokasi Spawn",
						"Spawn Point\tDetails\tLocation\
						\nInternational Airport\tYou will spawn at the airport\tLos Santos\
						\nMerak Harbor\tYou will spawn at the harbor\tOcean Docks\
						\nLas Venturas Airport\tYou will spawn at the airport\tLas Venturas\
						\nCarnival\tYou will spawn at the carnival rides\tSanta Maria Beach\
						\nHouse\tYou will spawn in front of your house\t-\
						\nApartment\tYou will spawn in front of your rented motel\t-", "Select", "");
						return 1;
					}
					else if(AccountData[playerid][pOwnedHouse] != -1 && AccountData[playerid][pFriendHouseID] == -1)
					{
						if(HouseData[hid][hsOwnerID] == AccountData[playerid][pID] && !strcmp(HouseData[hid][hsOwner], AccountData[playerid][pName], true))
						{
							AccountData[playerid][pPosX] = HouseData[hid][hsExtPos][0];
							AccountData[playerid][pPosY] = HouseData[hid][hsExtPos][1];
							AccountData[playerid][pPosZ] = HouseData[hid][hsExtPos][2];
							AccountData[playerid][pPosA] = HouseData[hid][hsExtPos][3];
							SetPlayerInteriorEx(playerid, 0);
							SetPlayerVirtualWorldEx(playerid, 0);

							SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
						}
					}
					else if(AccountData[playerid][pOwnedHouse] == -1 && AccountData[playerid][pFriendHouseID] == hid)
					{
						AccountData[playerid][pPosX] = HouseData[AccountData[playerid][pFriendHouseID]][hsExtPos][0];
						AccountData[playerid][pPosY] = HouseData[AccountData[playerid][pFriendHouseID]][hsExtPos][1];
						AccountData[playerid][pPosZ] = HouseData[AccountData[playerid][pFriendHouseID]][hsExtPos][2];
						AccountData[playerid][pPosA] = HouseData[AccountData[playerid][pFriendHouseID]][hsExtPos][3];
						SetPlayerInteriorEx(playerid, 0);
						SetPlayerVirtualWorldEx(playerid, 0);

						SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
					}
					else if(AccountData[playerid][pOwnedHouse] != -1 && AccountData[playerid][pFriendHouseID] != -1)
					{
						Dialog_Show(playerid, HouseSpawn_Option, DIALOG_STYLE_TABLIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- House Options", "Private House\n"GRAY"Friend's House", "Select", "Cancel");
					}
				}
			}
			case 5: // rusun
			{
				if(AccountData[playerid][pOwnedRusun] == -1) 
				{
					ShowTDN(playerid, NOTIFICATION_ERROR, "You don't own an apartment!");
					ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWNEXPIRED, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Lokasi Spawn",
					"Spawn Point\tDetails\tLocation\
					\nNexodus Airport\tYou will spawn at the airport\t-", "Select", "");
					return 1;
				}

				foreach(new rsid : Rusun) 
				{
					if(RusunData[rsid][rusunOwnerID] == AccountData[playerid][pID])
					{
						AccountData[playerid][pPosX] = RusunData[rsid][rusunExtPos][0];
						AccountData[playerid][pPosY] = RusunData[rsid][rusunExtPos][1];
						AccountData[playerid][pPosZ] = RusunData[rsid][rusunExtPos][2];
						AccountData[playerid][pPosA] = RusunData[rsid][rusunExtPos][3];
						SetPlayerInteriorEx(playerid, 0);
						SetPlayerVirtualWorldEx(playerid, 0);

						SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
					}
				}
			}
		}
		AccountData[playerid][playerClickSpawn] = 1;
		// SetPVarInt(playerid, "SpawnExpired", 1);
	}
	// if(dialogid == DIALOG_SELECT_SPAWN)
	// {
	// 	if(!response)
	// 	{
	// 		ShowTDN(playerid, NOTIFICATION_ERROR, "You must set a spawn location!");
	// 		ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWN, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Lokasi Spawn",
	// 		"Titik Spawn\tDetail\tLokasi\
	// 		\nBandara International\tAnda akan spawn di bandara\tLos Santos\
	// 		\nPelabuhan Merak\tAnda akan spawn di pelabuhan\tOcean Docs", "Select", "");
	// 		return 1;
	// 	}

	// 	switch(listitem)
	// 	{
	// 		case 0: //bandara
	// 		{
	// 			new rand = random(sizeof(SpawnBandara));
	// 			AccountData[playerid][pPosX] = SpawnBandara[rand][0];
	// 			AccountData[playerid][pPosY] = SpawnBandara[rand][1];
	// 			AccountData[playerid][pPosZ] = SpawnBandara[rand][2];
	// 			AccountData[playerid][pPosA] = SpawnBandara[rand][3];
	// 			SetPlayerVirtualWorldEx(playerid, 0);
	// 			SetPlayerInteriorEx(playerid, 0);
	// 		}
	// 		case 1: //pelabuhan
	// 		{
	// 			new rand = random(sizeof(SpawnPelabuhan));
	// 			AccountData[playerid][pPosX] = SpawnPelabuhan[rand][0];
	// 			AccountData[playerid][pPosY] = SpawnPelabuhan[rand][1];
	// 			AccountData[playerid][pPosZ] = SpawnPelabuhan[rand][2];
	// 			AccountData[playerid][pPosA] = SpawnPelabuhan[rand][3];
	// 			SetPlayerVirtualWorldEx(playerid, 0);
	// 			SetPlayerInteriorEx(playerid, 0);
	// 		}
	// 	}
	// 	TogglePlayerControllable(playerid, false);
	// 	SetPlayerPositionEx(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ], AccountData[playerid][pPosA], 6000);
	// 	AccountData[playerid][playerClickSpawn] = 1;
	// }
	if(dialogid == DIALOG_SELECT_SPAWN)
	{
		if(!response)
		{
			ShowTDN(playerid, NOTIFICATION_ERROR, "You must set a spawn location!");
			ShowPlayerDialog(playerid, DIALOG_SELECT_SPAWN, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Select Lokasi Spawn",
			"Spawn Point\tDetails\tLocation\nInternational Airport\tYou will spawn at the airport\tLos Santos\n", "Select", "");
			return 1;
		}

		switch(listitem)
		{
			case 0: //bandara
			{
				Login::Screen_Show(playerid, 1);
			}
			/*case 1: //pelabuhan
			{
				new rand = random(sizeof(SpawnPelabuhan));
				AccountData[playerid][pPosX] = SpawnPelabuhan[rand][0];
				AccountData[playerid][pPosY] = SpawnPelabuhan[rand][1];
				AccountData[playerid][pPosZ] = SpawnPelabuhan[rand][2];
				AccountData[playerid][pPosA] = SpawnPelabuhan[rand][3];
				SetPlayerVirtualWorldEx(playerid, 0);
				SetPlayerInteriorEx(playerid, 0);
			}*/
		}
	}
	if(dialogid == DIALOG_CLICKPLAYER)
	{
		if(!response)
		{
			ClickPlayerID[playerid] = -1;
			ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			return 1;
		}

		if(ClickPlayerID[playerid] == -1)
		{
			return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected any player!");
		}

		new targetid = ClickPlayerID[playerid];
		if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No terkoneksi ke server!");
		switch(listitem)
		{
			case 2:// spectator
			{
				if(AccountData[playerid][pAdmin] < AccountData[targetid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this to a higher-level Admin!");
				if(!AccountData[targetid][pSpawned]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not spawned!");
				if(GetPlayerState(playerid) != PLAYER_STATE_SPECTATING)
				{
					GetPlayerPos(playerid, AccountData[playerid][pPosX], AccountData[playerid][pPosY], AccountData[playerid][pPosZ]);
					GetPlayerFacingAngle(playerid, AccountData[playerid][pPosA]);

					AccountData[playerid][pInt] = GetPlayerInterior(playerid);
					AccountData[playerid][pWorld] = GetPlayerVirtualWorld(playerid);
				}
				SetPlayerInterior(playerid, GetPlayerInterior(targetid));
				SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(targetid));
				TogglePlayerSpectating(playerid, true);

				if(IsPlayerInAnyVehicle(targetid))
				{
					new vehid = GetPlayerVehicleID(targetid);
					PlayerSpectateVehicle(playerid, GetPlayerVehicleID(targetid));
					if(GetPlayerState(targetid) == PLAYER_STATE_DRIVER)
					{
						SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You are now spectating "YELLOW"%s(%d)"ARWIN1" who is driving "YELLOW"%s(%d)", AccountData[targetid][pName], targetid, GetVehicleModelName(GetPlayerVehicleID(targetid)), vehid);
					}
					else
					{
						SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You are now spectating "YELLOW"%s(%d)"ARWIN1" who is a passenger in "YELLOW"%s(%d)", AccountData[targetid][pName], targetid, GetVehicleModelName(GetPlayerVehicleID(targetid)), vehid);
					}
				}
				else
				{
					PlayerSpectatePlayer(playerid, targetid);
				}
				AccountData[targetid][playerSpectated] ++;
				AccountData[playerid][pSpec] = targetid;
				ShowSpectatorInfo(playerid, true);
				SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" is spectating "YELLOW"%s(%d)", AccountData[playerid][pAdminname], AccountData[targetid][pName], targetid);
			}
			case 3:// Gethere
			{
				if(AccountData[targetid][pJail]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is in admin jail!");
				if(AccountData[targetid][pArrest]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is in police jail!");
				if(AccountData[playerid][pAdmin] < AccountData[targetid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this to a higher-level Admin!");

				SendPlayerToPlayer(targetid, playerid);
				SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd]"YELLOW" %s(%d)"ARWIN1" has been brought to your position!", AccountData[targetid][pName], targetid);
				SendClientMessageEx(targetid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has brought you to their position", AccountData[playerid][pAdminname]);
			}
			case 4:// Goto
			{
				SendPlayerToPlayer(playerid, targetid);
				SendClientMessageEx(playerid, X11_YELLOW, "[AdmCmd] You teleported to "YELLOW"%s(%d)'s position", AccountData[targetid][pName], targetid);
				SendClientMessageEx(targetid, X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has teleported to your position", AccountData[playerid][pAdminname]);
			}
			case 5: // banned
			{
				if(AccountData[playerid][pAdmin] < 3) return ShowTDN(playerid, NOTIFICATION_ERROR, "Only level 3 and above can use this command!");
				if(AccountData[playerid][pAdmin] < AccountData[targetid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this to a higher-level Admin!");
				if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");

				new title[100];
				format(title, sizeof(title), "Banned Time - %s(%d)", ReturnName(targetid), targetid);
				ShowPlayerDialog(playerid, DIALOG_BANNEDTIME, DIALOG_STYLE_INPUT, title, "Mohon masukkan berapa hari pemain tersebut akan dibanned [masukkan 0 untuk permanent]\n"YELLOW"(Mohon masukkan value dibawah ini):", "Input", "Cancel");
			}
			case 6:// kick
			{
				if(AccountData[playerid][pAdmin] < AccountData[targetid][pAdmin]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this to a higher-level Admin!");
				SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"YELLOW" %s(%d)"ARWIN1" has been kicked from the server by "RED"%s.", AccountData[targetid][pName], targetid, AccountData[playerid][pAdminname]);
				SendClientMessageToAllEx(X11_YELLOW, "~> Reason: .");
				KickEx(targetid);
			}
			case 7: //statistik
			{
				Player_Stats(playerid, targetid);
			}
		}
	}
	if(dialogid == DIALOG_BANNEDTIME)
	{
		if(!response)
		{
			ClickPlayerID[playerid] = -1;
			ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			return 1;
		}
		
		new time = strval(inputtext);
		if(time < 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot enter a time less than 0!");
		if(AccountData[playerid][pAdmin] < 2)
		{
			if(time > 10 || time <= 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You can only ban for 1 to 10 days!");
		}
		
		SetPVarInt(playerid, "BannedTime", time);
		new title[100];
		format(title, sizeof(title), "Banned Reason - %s(%d)", ReturnName(ClickPlayerID[playerid]), ClickPlayerID[playerid]);
		ShowPlayerDialog(playerid, DIALOG_BANNEDREASON, DIALOG_STYLE_INPUT, title, "Please enter the reason why this player is being banned\n"YELLOW"(Please enter below):", "Input", "Cancel");
	}
	if(dialogid == DIALOG_BANNEDREASON)
	{
		if(!response)
		{
			ClickPlayerID[playerid] = -1;
			ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
			return 1;
		}

		new time = GetPVarInt(playerid, "BannedTime");
		new banTime;

		if(strlen(inputtext) > 128)
		{
			new title[100];
			format(title, sizeof(title), "Banned Reason - %s(%d)", ReturnName(ClickPlayerID[playerid]), ClickPlayerID[playerid]);
			ShowPlayerDialog(playerid, DIALOG_BANNEDREASON, DIALOG_STYLE_INPUT, title, "Error: You cannot enter more than 128 words!\nPlease enter the reason why this player is being banned\n"YELLOW"(Please enter below):", "Input", "Cancel");
			return 1;
		}

		new PlayerIP[16], PlayerName[32];
		GetPlayerName(ClickPlayerID[playerid], PlayerName, sizeof(PlayerName));
		GetPlayerIp(ClickPlayerID[playerid], PlayerIP, sizeof(PlayerIP));

		if(time != 0)
		{
			SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has banned player"YELLOW" %s(%d)"ARWIN1" for "YELLOW"%d days", AccountData[playerid][pAdminname], PlayerName, ClickPlayerID[playerid], time);
			SendClientMessageToAllEx(X11_YELLOW, "~> Reason: %s", inputtext);

			new shstr[128];
			format(shstr, sizeof(shstr), "Banned %s for %d days with reason %s", PlayerName, time, inputtext);
			AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
		}
		else
		{
			SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has "RED"Permanently"ARWIN1" banned player"YELLOW" %s(%d)", AccountData[playerid][pAdminname], PlayerName, ClickPlayerID[playerid]);
			SendClientMessageToAllEx(X11_YELLOW, "~> Reason: %s", inputtext);

			new shstr[128];
			format(shstr, sizeof(shstr), "Permanently banned %s with reason %s", PlayerName, inputtext);
			AddAdminLog(AccountData[playerid][pName], AccountData[playerid][pUCP], GetStaffRank(playerid), shstr);
		}
		if(time != 0)
		{
			banTime = gettime() + (time * 86400);
			SendClientMessageEx(ClickPlayerID[playerid], X11_YELLOW, "[AdmCmd] Your account has been banned for "YELLOW"%d days"ARWIN1" with the reason: %s", time, inputtext);
		}
		else
		{
			SendClientMessageEx(ClickPlayerID[playerid], X11_YELLOW, "[AdmCmd] Your account has been "RED"Permanently "ARWIN1" banned with the reason: %s", inputtext);
			banTime = time;
		}
		new query[248], date;
		date = gettime();
		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `player_bans` (`name`, `ip`, `admin`, `reason`, `ban_date`, `ban_expire`) VALUES ('%s', '%s', '%s', '%s', '%d', '%d')", AccountData[ClickPlayerID[playerid]][pUCP], PlayerIP, AccountData[playerid][pAdminname], inputtext, gettime(), banTime);
		mysql_tquery(g_SQL, query);

		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `warninglogs` SET `pID`=%d, `WarnTime`=%d, `WarnType`=3, `WarnSender`='%s', `WarnReason`='%s'", AccountData[ClickPlayerID[playerid]][pID], date, AccountData[playerid][pAdminname], inputtext);
		mysql_tquery(g_SQL, query);

		new Status[128];
		if(time != 0) {
			format(Status, sizeof(Status), "%d Days", time);
		} else {
			format(Status, sizeof(Status), "Permanent");
		}
		// format(shstr, sizeof(shstr), "**Admin:** %s\n**UCP Banned:** %s\n**Durasi Banned:** %s\n**Tanggal Banned:** %s\n**Alasan:** %s", AccountData[playerid][pAdminname], AccountData[ClickPlayerID[playerid]][pUCP], Status, ReturnDate(gettime()), inputtext);
		// SendEmbedMessage("Mallu Hub Roleplay", shstr, "Kemanan Nexodus #1", "", "", "1152229209498980392", 0xff8fd5);
		KickEx(ClickPlayerID[playerid]);

		SetPVarInt(playerid, "BannedTime", -1);
		ClickPlayerID[playerid] = -1;
	}
	if(dialogid == DIALOG_VIP_NAME)
	{
		if(!response) return 1;
		if(!AccountData[playerid][pVip]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a VIP user!");

		if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_VIP_NAME, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Vip Name Custom",
		"Error: Cannot be empty!\nUse the format below to add colors\
		\n- (b) = Blue\
		\n- (p) = Pink\
		\n- (bl) = Black\
		\b- (w) = White\
		\n- (r) = Red\
		\n- (g) = Green\
		\n- (y) = Yellow\
		\n\nExample: (r)Red (y)Yellow (g)Green = The color will be Red Yellow Green\
		\n(Enter your custom VIP name below):", "Submit", "Cancel");

		format(AccountData[playerid][pVipNameCustom], 256, ReplaceString(inputtext));
		ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully changed VIP Name Tag!");
	}
	if(dialogid == DIALOG_DISPLAYBANNED)
	{
		if(!response) return KickEx(playerid);

		KickEx(playerid);
	}
    return 1;
}

Dialog:RadialGeneral(playerid, response, listitem, inputtext[]) {
	if(!response) return 1;

	switch(listitem) {
		case 0: {
			if(AccountData[playerid][ActivityTime] != 0)
			{
				CancelSelectTextDraw(playerid);
				return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, tunggu sampai progress selesai!");
			}
			
			ShowInventory(playerid);
			PlayerPlaySound(playerid, 1039, 0.0, 0.0, 0.0);
		}
		case 1: {
			Dialog_Show(playerid, DOKUMENT_MENU, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Dokument",
			""YELLOW"Identitas:\
			\n\n> Lihat KTP\
			\n"GRAY"> Tunjukan KTP\
			\n> Lihat SIM\
			\n"GRAY"> Tunjukan SIM\
			\n> Lihat SKWB\
			\n"GRAY"> Tunjukan SKWB\
			\n\n"YELLOW"Dokument:\
			\n\n> Lihat BPJS\
			\n"GRAY"> Perlihatkan BPJS\
			\n> Lihat SKCK\
			\n"GRAY"> Perlihatkan SKCK\
			\n> Lihat SKS\
			\n"GRAY"> Perlihatkan SKS", "Select", "Cancel");
		}
		case 2: {
			ShowingSmartphone(playerid);
		}
		case 3: {
			ShowPlayerInvoice(playerid);
		}
		case 4: {
			callcmd::fashion(playerid);
		}
	}
	return 1;
}
