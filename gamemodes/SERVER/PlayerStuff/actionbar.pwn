enum BarData
{
	Float:BarGreent,
	bool:BarShowt,
	Float:BarSpeedt,
	Float:BarPost,
	Float:BarMaxt,
	bool:BarMovetTo,
};
new ActionBar[MAX_PLAYERS][BarData];

new PlayerText:BarBgt[MAX_PLAYERS];
new PlayerText:BarZonet[MAX_PLAYERS];
new PlayerText:BarMovet[MAX_PLAYERS];
ShowActionBar(playerid, Float:speed = 0.5, bool:showText = true, Float:greenzone = 18.0000)
{
	new Float:rand = RandomEx(266, 349);
	BarBgt[playerid] = CreatePlayerTextDraw(playerid, 266.000000, 252.000000, "ld_bum:blkdot");
	PlayerTextDrawFont(playerid, BarBgt[playerid], 4);
	PlayerTextDrawLetterSize(playerid, BarBgt[playerid], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, BarBgt[playerid], 106.500000, 17.000000);
	PlayerTextDrawSetOutline(playerid, BarBgt[playerid], 1);
	PlayerTextDrawSetShadow(playerid, BarBgt[playerid], 0);
	PlayerTextDrawAlignment(playerid, BarBgt[playerid], 1);
	PlayerTextDrawColor(playerid, BarBgt[playerid], -61);
	PlayerTextDrawBackgroundColor(playerid, BarBgt[playerid], 255);
	PlayerTextDrawBoxColor(playerid, BarBgt[playerid], 50);
	PlayerTextDrawUseBox(playerid, BarBgt[playerid], 1);
	PlayerTextDrawSetProportional(playerid, BarBgt[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, BarBgt[playerid], 0);

	BarZonet[playerid] = CreatePlayerTextDraw(playerid, rand, 252.000000, "ld_bum:blkdot");
	PlayerTextDrawFont(playerid, BarZonet[playerid], 4);
	PlayerTextDrawLetterSize(playerid, BarZonet[playerid], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, BarZonet[playerid], greenzone, 17.000000);
	PlayerTextDrawSetOutline(playerid, BarZonet[playerid], 1);
	PlayerTextDrawSetShadow(playerid, BarZonet[playerid], 0);
	PlayerTextDrawAlignment(playerid, BarZonet[playerid], 1);
	PlayerTextDrawColor(playerid, BarZonet[playerid], 2094792899);
	PlayerTextDrawBackgroundColor(playerid, BarZonet[playerid], 255);
	PlayerTextDrawBoxColor(playerid, BarZonet[playerid], 50);
	PlayerTextDrawUseBox(playerid, BarZonet[playerid], 1);
	PlayerTextDrawSetProportional(playerid, BarZonet[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, BarZonet[playerid], 0);

	BarMovet[playerid] = CreatePlayerTextDraw(playerid, ActionBar[playerid][BarPost], 252.000000, "ld_bum:blkdot");
	PlayerTextDrawFont(playerid, BarMovet[playerid], 4);
	PlayerTextDrawLetterSize(playerid, BarMovet[playerid], 0.600000, 2.000000);
	PlayerTextDrawTextSize(playerid, BarMovet[playerid], 12.500000, 17.000000);
	PlayerTextDrawSetOutline(playerid, BarMovet[playerid], 1);
	PlayerTextDrawSetShadow(playerid, BarMovet[playerid], 0);
	PlayerTextDrawAlignment(playerid, BarMovet[playerid], 1);
	PlayerTextDrawColor(playerid, BarMovet[playerid], -16777021);
	PlayerTextDrawBackgroundColor(playerid, BarMovet[playerid], 255);
	PlayerTextDrawBoxColor(playerid, BarMovet[playerid], 50);
	PlayerTextDrawUseBox(playerid, BarMovet[playerid], 1);
	PlayerTextDrawSetProportional(playerid, BarMovet[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, BarMovet[playerid], 0);
	PlayerTextDrawShow(playerid, BarMovet[playerid]);

	ActionBar[playerid][BarShowt] = true;
	ActionBar[playerid][BarMovetTo] = true;
	ActionBar[playerid][BarGreent] = rand;
	ActionBar[playerid][BarSpeedt] = speed;
	ActionBar[playerid][BarPost] = 266;
	ActionBar[playerid][BarMaxt] = 361.00;

	PlayerTextDrawShow(playerid, BarBgt[playerid]);
	PlayerTextDrawShow(playerid, BarZonet[playerid]);
	PlayerTextDrawShow(playerid, BarMovet[playerid]); // "Please press {ffff00}H {ffffff}when the Red color is in the Green Zone"
	if(showText) Info(playerid, "Please press {ffff00}H {ffffff}when the Red color is in the Green Zone");
	return 1;
}

Test_BarUpdate(playerid)
{
	PlayerTextDrawSetPos(playerid, BarMovet[playerid], ActionBar[playerid][BarPost], 252.000000);
	PlayerTextDrawShow(playerid, BarMovet[playerid]);
}

HideActionBar(playerid)
{
	PlayerTextDrawDestroy(playerid, BarBgt[playerid]);
	PlayerTextDrawDestroy(playerid, BarZonet[playerid]);
	PlayerTextDrawDestroy(playerid, BarMovet[playerid]);
	ActionBar[playerid][BarShowt] = false;
	return 1;
}

SuccesActionBar(playerid)
{
	HideActionBar(playerid);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	if(AccountData[playerid][pRobBank])
	{
		AccountData[playerid][pValueAction] -= 2.0;
		if(AccountData[playerid][pValueAction] >= 14.0)
		{
			ShowActionBar(playerid, 0.5, false, AccountData[playerid][pValueAction]);
			return 1;
		}
		ApplyAnimation(playerid, "POLICE", "Door_Kick", 4.1, 0,  0, 0, 0, 0);
		RobBank_Open(AccountData[playerid][pRobBank]);
		AccountData[playerid][pRobBank]=0;
		AccountData[playerid][pValueAction] = 0.0;
		AccountData[playerid][pLockpick]--;

		new playerName[MAX_PLAYER_NAME];
	    GetPlayerName(playerid, playerName, sizeof(playerName));
	    
		new string[128];
	    format(string, sizeof(string), "Player %s is robbing the bank!", playerName);

	    for(new i = 0; i < MAX_PLAYERS; i++)
	    {
	        if(IsPlayerConnected(i) && AccountData[i][pFaction] == 1)
	        {
	            SendClientMessage(i, COLOR_RED, string); // "Player %s is robbing the bank!"
	        }
	        if(IsPlayerConnected(i) && AccountData[i][pFaction] == 3)
	        {
	            SendClientMessage(i, COLOR_RED, string); // "Player %s is robbing the bank!"
	        }
	        if(IsPlayerConnected(i) && AccountData[i][pFaction] == 4)
	        {
	            SendClientMessage(i, COLOR_RED, string);
	        }
	    }
	}
	return 1;
}

FailedActionBar(playerid)
{
	HideActionBar(playerid);
	return 1;
}
