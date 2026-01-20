
//#define ferror                   if(MatchInfo[Fullxo] == 1) return SendClientMessage(playerid,COLOR_RED,"Error: Match is Already Stared");
#define cerror                   if(playerid == sltX) return ShowPlayersList(sltX);
#define dirbzafp                 for (new i = 0; i < MAX_PLAYERS; i++)
//#define COLOR_RED                0xAA3333AA
enum infoxo
{
	rb7a1,
	rb7a2,
	rb7a3,
	rb7a4,
	rb7a5,
	rb7a6,
	rb7a7,
    rb7a8,
    xoID,
    Turn
}
new erblasa[MAX_PLAYERS][10];
new PlayerInfoXo[MAX_PLAYERS][infoxo];

enum mInfo
{
   Fullxo
}
new
   sltX=-1,
   sltO=-1,
   xocash,
   MatchInfo[MAX_PLAYERS][mInfo];

CMD:xo(playerid,params[])
{
	//ferror
	if(MatchInfo[playerid][Fullxo] == 1) return SendClientMessage(playerid,COLOR_RED,"Error: Your Match is Already Stared");
	xocash = 0;
//	MatchInfo[Fullxo] = 1;
	Moneylist(playerid);
	return 1;
}
stock ShowPlayersList(playerid)
{
	new string[MAX_PLAYERS],sstring[128],String_Large[MAX_PLAYERS],szName[MAX_PLAYER_NAME],countid = 0;
	strcat(String_Large, "Next >>\n");
	dirbzafp
	{
		if(IsPlayerConnected(i))
		{
			GetPlayerName( i, szName, MAX_PLAYER_NAME );
			if(i == sltO) format(string, sizeof(string), "{00BFFF}(%d)%s | {00D200}%d$\n",i,szName,GetPlayerMoney(i)); else if(i == sltX)format(string, sizeof(string), "{FF0000}(%d)%s | {00D200}%d$\n",i,szName,GetPlayerMoney(i)); else format(string, sizeof(string), "(%d)%s | {00D200}%d$\n",i,szName,GetPlayerMoney(i));
			strcat(String_Large, string),PlayerInfoXo[i][xoID]=countid,countid +=1;
		}
	}
	GetPlayerName( sltO, szName, MAX_PLAYER_NAME );
	if(sltO == -1)
	{
		format(sstring, sizeof(sstring), "Select a Player");
	}
	else
	{
		format(sstring, sizeof(sstring), "Play With %s",szName);
	}
	return ShowPlayerDialog(playerid, DIALOG_LIST_XO, DIALOG_STYLE_LIST, sstring, String_Large, "Okey", "Cancel");
}

stock invitepl(playerid,player2)
{
	new pl1[MAX_PLAYER_NAME],pl2[MAX_PLAYER_NAME],string[128];
	GetPlayerName(playerid,pl1,MAX_PLAYER_NAME);
	GetPlayerName(player2,pl2,MAX_PLAYER_NAME);
	format(string, sizeof(string), "{00BFFF}%s: Hi %s You Want Play X/O with me For %d$",pl1,pl2,xocash);
	ShowPlayerDialog(player2, DIALOG_INV_XO, DIALOG_STYLE_MSGBOX, "X/O", string, "Yes", "No");
	sltX = playerid;
    AccountData[playerid][pMainXo] = 1;
	return 1;
}

CMD:place(playerid,params[])
{
	cmdplay(playerid,strval(params));
	return 1;
}
stock cmdplay(playerid,tdid)
{
	if (tdid >9 || tdid <1) return SendClientMessage(playerid,COLOR_RED,"Error: min is 1 & max is 9");
	if (PlayerInfoXo[playerid][Turn] == 0) return SendClientMessage(playerid,COLOR_RED,"Error: Not Ur Turn");
	if(erblasa[playerid][tdid] == 1) return SendClientMessage(playerid,COLOR_RED,"ERROR: Place Full");
	erblasa[playerid][tdid] = 1;
	if(tdid == 1)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][50]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][50]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][32]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][32]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][41]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][41]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a1] += 1,PlayerInfoXo[playerid][rb7a3] += 1,PlayerInfoXo[playerid][rb7a8] += 1;
	 return 1;
	}
	if(tdid == 2)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][51]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][51]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][33]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][33]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][42]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][42]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a3] += 1,PlayerInfoXo[playerid][rb7a7] += 1;
	 return 1;
	}
	if(tdid == 3)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][52]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][52]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][34]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][34]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][43]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][43]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a2] += 1,PlayerInfoXo[playerid][rb7a3] += 1,PlayerInfoXo[playerid][rb7a6] += 1;
	 return 1;
	}
	if(tdid == 4)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][53]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][53]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][35]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][35]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][44]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][44]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a4] += 1,PlayerInfoXo[playerid][rb7a8] += 1;
	 return 1;
	}
	if(tdid == 5)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][54]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][54]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][36]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][36]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][45]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][45]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a4] += 1,PlayerInfoXo[playerid][rb7a1] += 1,PlayerInfoXo[playerid][rb7a2] += 1,PlayerInfoXo[playerid][rb7a7] += 1;
	 return 1;
	}
	if(tdid == 6)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][55]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][55]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][37]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][37]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][46]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][46]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a4] += 1,PlayerInfoXo[playerid][rb7a6] += 1;
	 return 1;
	}
	if(tdid == 7)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][56]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][56]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][38]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][38]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][49]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][49]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a2] += 1,PlayerInfoXo[playerid][rb7a5] += 1,PlayerInfoXo[playerid][rb7a8] += 1;
	 return 1;
	}
	if(tdid == 8)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][57]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][57]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][39]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][39]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][48]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][48]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a5] += 1,PlayerInfoXo[playerid][rb7a7] += 1;
	 return 1;
	}
	if(tdid == 9)
	{
	 PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][58]),PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][58]);
	 if(playerid == sltO)  PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][40]),PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][40]),CancelSelectTextDraw(sltO),SelectTextDraw(sltX, 0xA3B4C5FF),PlayerInfoXo[sltX][Turn] = 1,PlayerInfoXo[sltO][Turn] = 0;
	 if(playerid == sltX)  PlayerTextDrawShow(sltX,HandphoneGameXo[playerid][49]),PlayerTextDrawShow(sltO,HandphoneGameXo[playerid][49]),CancelSelectTextDraw(sltX),SelectTextDraw(sltO, 0xA3B4C5FF),PlayerInfoXo[sltO][Turn] = 1,PlayerInfoXo[sltX][Turn] = 0;
	 PlayerInfoXo[playerid][rb7a1] += 1,PlayerInfoXo[playerid][rb7a5] += 1,PlayerInfoXo[playerid][rb7a6] += 1;
	 return 1;
	}
	return 1;
}
stock turn()
{
	if(PlayerInfoXo[sltX][Turn] == 1) SelectTextDraw(sltX, 0xA3B4C5FF);
	if(PlayerInfoXo[sltO][Turn] == 1) SelectTextDraw(sltO, 0xA3B4C5FF);
	return 1;
}
stock showxobody()
{
    /*for(new i=0; i < 64; i++)
    {
   		PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][i]);
	    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][i]);
	}*/
	for(new i=0; i < 32; i++)
    {
   		PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][i]);
	    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][i]);
	}
	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][59]);
 	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][60]);
  	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][61]);
   	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][62]);
   	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][63]);
    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][59]);
    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][60]);
    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][61]);
    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][62]);
    PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][63]);
	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][50]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][51]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][52]),
	PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][53]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][54]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][55]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][56]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][57]),PlayerTextDrawShow(sltX,HandphoneGameXo[sltX][58]);
	PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][50]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][51]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][52]),
	PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][53]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][54]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][55]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][56]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][57]),PlayerTextDrawShow(sltO,HandphoneGameXo[sltO][58]);
	GivePlayerMoneyEx(sltO,-xocash),GivePlayerMoneyEx(sltX,-xocash);
	return 1;
}
stock Moneylist(playerid)
{
	new string[128];
	format(string, sizeof(string), "{00BFFF}Play For %d$",xocash);

	if(xocash <= 0)
	{
	 ShowPlayerDialog(playerid, DIALOG_MONEY_XO, DIALOG_STYLE_LIST, "Select Cash", "50$\n100$\n200$\n1000$\n1500$\n2000$\n8000$\n10000$\n50000$\n1000000$\n2000000$\nNext >>", "Okey", "Cancel");
	}
	else
	{
	 ShowPlayerDialog(playerid, DIALOG_MONEY_XO, DIALOG_STYLE_LIST, string, "50$\n100$\n200$\n1000$\n1500$\n2000$\n8000$\n10000$\n50000$\n1000000$\n2000000$\n{00BFFF}Next >>", "Okey", "Cancel");
	}
	return 1;
}
stock xowin(playerid)
{
		GivePlayerMoneyEx(playerid, xocash*2);
		SetPlayerScore(playerid,GetPlayerScore(playerid)+1);
		PlayerInfoXo[sltO][rb7a1] = 0;
		PlayerInfoXo[sltO][rb7a2] = 0;
		PlayerInfoXo[sltO][rb7a3] = 0;
		PlayerInfoXo[sltO][rb7a4] = 0;
		PlayerInfoXo[sltO][rb7a5] = 0;
		PlayerInfoXo[sltO][rb7a6] = 0;
		PlayerInfoXo[sltO][rb7a7] = 0;
		PlayerInfoXo[sltO][rb7a8] = 0;
		PlayerInfoXo[sltX][rb7a1] = 0;
		PlayerInfoXo[sltX][rb7a2] = 0;
		PlayerInfoXo[sltX][rb7a3] = 0;
		PlayerInfoXo[sltX][rb7a4] = 0;
		PlayerInfoXo[sltX][rb7a5] = 0;
		PlayerInfoXo[sltX][rb7a6] = 0;
		PlayerInfoXo[sltX][rb7a7] = 0;
		PlayerInfoXo[sltX][rb7a8] = 0;
		SetPlayerHealth(sltO,100),SetPlayerHealth(sltX,100);
		TogglePlayerControllable(sltO, true),TogglePlayerControllable(sltX, true);
		MatchInfo[playerid][Fullxo] = 0;
		MatchInfo[sltX][Fullxo] = 0;
		MatchInfo[sltO][Fullxo] = 0;
		AccountData[playerid][pMainXo] = 1;
		AccountData[sltX][pMainXo] = 1;
		AccountData[sltO][pMainXo] = 1;
		SelectTextDraw(playerid, COLOR_LOGS);
		SelectTextDraw(sltX, COLOR_LOGS);
		SelectTextDraw(sltO, COLOR_LOGS);
		for(new i=0; i < 64; i++)
	    {
	    	PlayerTextDrawHide(sltX,HandphoneGameXo[playerid][i]);
	    	PlayerTextDrawHide(sltO,HandphoneGameXo[playerid][i]);
	    }
//		if(playerid == sltX) ShowPlayerDialog(sltX, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", "! You :D Win !", "Okey", ""),ShowPlayerDialog(sltO, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", "! You :( Lose !", "Okey", "");
//		if(playerid == sltO) ShowPlayerDialog(sltO, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", "! You :D Win !", "Okey", ""),ShowPlayerDialog(sltX, DIALOG_UWR_XO, DIALOG_STYLE_MSGBOX, "X/O", "! You :( Lose !", "Okey", "");
		if(playerid == sltX)
		{
			for(new ix = 0; ix < 33; ix++) PlayerTextDrawShow(sltX, HandphoneGameXoWin[sltX][ix]);
			for(new ik = 0; ik < 33; ik++) PlayerTextDrawShow(sltO, HandphoneGameXoLose[sltO][ik]);
		}
		if(playerid == sltO)
		{
			for(new ij = 0; ij < 33; ij++) PlayerTextDrawShow(sltO, HandphoneGameXoWin[sltO][ij]);
			for(new il = 0; il < 33; il++) PlayerTextDrawShow(sltX, HandphoneGameXoLose[sltX][il]);
		}
		sltX=-1,sltO=-1,xocash=0;
		fuller(playerid);
}
stock fuller(playerid)
{
	for(new er=1; er < 10; er++)
	{
		erblasa[playerid][er] = 0;
	}
}

