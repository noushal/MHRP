#define BAR_MIN 280     // Minimum bar position
#define BAR_MAX 380    	// Maximum bar position
#define TARGET_POS 50  	// Target position to win
#define TOLERANCE 5    	// Tolerance to consider the player successful
#define BAR_SPEED 5 	// bar speed
#define	MAX_CALLBACK 34
#define LebarTarget 5

new bool:BarDirection[MAX_PLAYERS];   // Bar movement direction (true = forward, false = backward)
new showBarGames[MAX_PLAYERS];
new Float:BarPosition[MAX_PLAYERS];   // Current bar position for each player
new Float:BarMove[MAX_PLAYERS];   // Current bar position for each player
new BarTimer[MAX_PLAYERS];      // Timer to move the bar

new Float:targetlokasi[MAX_PLAYERS];
new PlayerText:PlayerTD[MAX_PLAYERS][4];

new LoadingCallback[MAX_PLAYERS][MAX_CALLBACK];


stock IsValidBarQTE(playerid)
	return showBarGames[playerid];

//call it BarQTE(playerid, "HKeziiteks", "Callback");

stock BarQTE(playerid, HKeziiteks[] = "_",const callback[] = "")
{
	if(showBarGames[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Bar is currently active");
	BarPosition[playerid] = 0.0;
    BarDirection[playerid] = true;
    showBarGames[playerid] = 1;
    // If callback is not empty, then do something
    if(callback[0] != EOS)
	{
		format(LoadingCallback[playerid], MAX_CALLBACK, "%s", callback);
	}
	//for(new i = 0; i < 1; i++) PlayerTextDrawShow(playerid, PlayerTD[playerid][i]);

    CreateBar(playerid, HKeziiteks);
    return 1;
}



Function: CreateBar(playerid, HKeziiteks[])
{
    BarMove[playerid] = BAR_MIN, BarTimer[playerid] = SetTimerEx("MoveBar", 100, true, "i", playerid);
	targetlokasi[playerid] = RandomEx(BAR_MIN , BAR_MAX - LebarTarget);

	PlayerTD[playerid][0] = CreatePlayerTextDraw(playerid, 330.000000, 341.000000, "_");
	PlayerTextDrawFont(playerid, PlayerTD[playerid][0], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTD[playerid][0], 0.500000, 1.500000);
	PlayerTextDrawTextSize(playerid, PlayerTD[playerid][0], 160.000000, 100.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTD[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid, PlayerTD[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, PlayerTD[playerid][0], 2);
	PlayerTextDrawColor(playerid, PlayerTD[playerid][0], -1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTD[playerid][0], 255);
	PlayerTextDrawBoxColor(playerid, PlayerTD[playerid][0], 505428735);
	PlayerTextDrawUseBox(playerid, PlayerTD[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTD[playerid][0], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTD[playerid][0], 0);

	PlayerTD[playerid][1] = CreatePlayerTextDraw(playerid, BAR_MIN, 342.000000, "_");// geser
	PlayerTextDrawFont(playerid, PlayerTD[playerid][1], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTD[playerid][1], 1.000000, 1.297999);
	PlayerTextDrawTextSize(playerid, PlayerTD[playerid][1], 380.000000, 89.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTD[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid, PlayerTD[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, PlayerTD[playerid][1], 1);
	PlayerTextDrawColor(playerid, PlayerTD[playerid][1], -1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTD[playerid][1], 505428735);
	PlayerTextDrawBoxColor(playerid, PlayerTD[playerid][1], 1377852664);
	PlayerTextDrawUseBox(playerid, PlayerTD[playerid][1], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTD[playerid][1], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTD[playerid][1], 0);

	PlayerTD[playerid][2] = CreatePlayerTextDraw(playerid, 311.000, 343.000, HKeziiteks);
	PlayerTextDrawLetterSize(playerid, PlayerTD[playerid][2], 0.200, 0.799);
	PlayerTextDrawAlignment(playerid, PlayerTD[playerid][2], 1);
	PlayerTextDrawColor(playerid, PlayerTD[playerid][2], -1);
	PlayerTextDrawSetShadow(playerid, PlayerTD[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, PlayerTD[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, PlayerTD[playerid][2], 150);
	PlayerTextDrawFont(playerid, PlayerTD[playerid][2], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTD[playerid][2], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTD[playerid][2], 0);

	PlayerTD[playerid][3] = CreatePlayerTextDraw(playerid, targetlokasi[playerid], 341.000000, "_"); // target
	PlayerTextDrawFont(playerid, PlayerTD[playerid][3], 1);
	PlayerTextDrawLetterSize(playerid, PlayerTD[playerid][3], 0.536000, 1.500000);
	PlayerTextDrawTextSize(playerid, PlayerTD[playerid][3], targetlokasi[playerid] + LebarTarget, 70.000000);
	PlayerTextDrawSetOutline(playerid, PlayerTD[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, PlayerTD[playerid][3], 0);
	PlayerTextDrawAlignment(playerid, PlayerTD[playerid][3], 1);
	PlayerTextDrawColor(playerid, PlayerTD[playerid][3], -1);
	PlayerTextDrawBackgroundColor(playerid, PlayerTD[playerid][3], 255);
	PlayerTextDrawBoxColor(playerid, PlayerTD[playerid][3], -1448498689);
	PlayerTextDrawUseBox(playerid, PlayerTD[playerid][3], 1);
	PlayerTextDrawSetProportional(playerid, PlayerTD[playerid][3], 1);
	PlayerTextDrawSetSelectable(playerid, PlayerTD[playerid][3], 0);

	for(new i = 0; i < 4; i++) PlayerTextDrawShow(playerid, PlayerTD[playerid][i]);

	return 1;
}

Function: MoveBar(playerid)
{
    if (!BarDirection[playerid])
    {
        BarMove[playerid] = BarMove[playerid] - BAR_SPEED;
        if (BarMove[playerid] <= BAR_MIN)
        {
            BarDirection[playerid] = true;
            BarMove[playerid] = BAR_MIN;
        }
    }
    else
    {
		BarMove[playerid] = BarMove[playerid] + BAR_SPEED;
		if (BarMove[playerid] >= BAR_MAX)
		{
		    BarDirection[playerid] = false;
		    BarMove[playerid] = BAR_MAX;
		}
	}

    // Mengatur posisi bar menggunakan TextDraw
    PlayerTextDrawTextSize(playerid, PlayerTD[playerid][1], BarMove[playerid], 71.000000);
    PlayerTextDrawShow(playerid, PlayerTD[playerid][1]);
}

Function: StopBar(playerid)
{
    if (floatabs(BarMove[playerid] - targetlokasi[playerid]) <= LebarTarget)
    {
		if(LoadingCallback[playerid][0] != EOS)
		{
			CallLocalFunction(LoadingCallback[playerid], "d", playerid);
			printf("memanggil %s", LoadingCallback[playerid]);
		}
   	}
    else
    {
    	ShowTDN(playerid, NOTIFICATION_ERROR, "Activity failed, because the dotted line was not precise");
    }
	LoadingCallback[playerid][0] = EOS;
    KillTimer(BarTimer[playerid]);
    showBarGames[playerid] = 0;

	// Or
	for(new i = 0; i < 4; i++)
	{
		// i == 0  :: OK
		// i == 1  :: Error
		PlayerTextDrawDestroy(playerid, PlayerTD[playerid][i]);
	}
	RemovePlayerAttachedObject(playerid, 0);
	ClearAnimations(playerid, 0);
    return 1;
}

CMD:Message(playerid, params[])
{
	//call it BarQTE(playerid, "HKeziiteks", "Callback");
    BarQTE(playerid, "Message", "Message");
    return 1;
}

Function:Message(playerid)
{
	SendClientMessage(playerid, -1, "Test Message");
	return 1;
}
