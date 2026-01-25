#include <YSI_Coding\y_hooks>
#define hud_transparant 100
#define hud_transparant_blue 1097458070   

new Text: PLAYERINFOTD[12];
new PlayerText: JOB[MAX_PLAYERS];
new PlayerText: Name[MAX_PLAYERS];
new PlayerText: PING[MAX_PLAYERS];
new PlayerText: Money[MAX_PLAYERS];
new TextdrawUpdateTimer[MAX_PLAYERS];
hook OnPlayerConnect(playerid)
{
	CreateTdPlayerInfo(playerid);
	return 1;
}
hook OnGameModeInit()
{
	CreateTdInfo();
	return 1;
}
hook OnPlayerSpawn(playerid)
{
	//showinfoplayerid(playerid);         // Displaying HUD textdraw
	return 1;
}
hook OnPlayerDisconnect(playerid, reason)
{
    if (TextdrawUpdateTimer[playerid])
    {
        KillTimer(TextdrawUpdateTimer[playerid]);
        TextdrawUpdateTimer[playerid] = 0;
    }
    return 1;
}
stock CreateTdInfo()
{
	PLAYERINFOTD[0] = TextDrawCreate(523.000, 82.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[0], 49.000, 17.000);
	TextDrawAlignment(PLAYERINFOTD[0], 1);
	TextDrawColor(PLAYERINFOTD[0], 2214625791);
	TextDrawSetShadow(PLAYERINFOTD[0], 0);
	TextDrawSetOutline(PLAYERINFOTD[0], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[0], 255);
	TextDrawFont(PLAYERINFOTD[0], 4);
	TextDrawSetProportional(PLAYERINFOTD[0], 1);

	PLAYERINFOTD[1] = TextDrawCreate(576.000, 82.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[1], 62.000, 17.000);
	TextDrawAlignment(PLAYERINFOTD[1], 1);
	TextDrawColor(PLAYERINFOTD[1], 2214625791);
	TextDrawSetShadow(PLAYERINFOTD[1], 0);
	TextDrawSetOutline(PLAYERINFOTD[1], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[1], 255);
	TextDrawFont(PLAYERINFOTD[1], 4);
	TextDrawSetProportional(PLAYERINFOTD[1], 1);

	PLAYERINFOTD[2] = TextDrawCreate(536.000, 101.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[2], 32.000, 17.000);
	TextDrawAlignment(PLAYERINFOTD[2], 1);
	TextDrawColor(PLAYERINFOTD[2], 2214625791);
	TextDrawSetShadow(PLAYERINFOTD[2], 0);
	TextDrawSetOutline(PLAYERINFOTD[2], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[2], 255);
	TextDrawFont(PLAYERINFOTD[2], 4);
	TextDrawSetProportional(PLAYERINFOTD[2], 1);

	PLAYERINFOTD[3] = TextDrawCreate(572.000, 101.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[3], 61.000, 17.000);
	TextDrawAlignment(PLAYERINFOTD[3], 1);
	TextDrawColor(PLAYERINFOTD[3], 2214625791);
	TextDrawSetShadow(PLAYERINFOTD[3], 0);
	TextDrawSetOutline(PLAYERINFOTD[3], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[3], 255);
	TextDrawFont(PLAYERINFOTD[3], 4);
	TextDrawSetProportional(PLAYERINFOTD[3], 1);

	PLAYERINFOTD[4] = TextDrawCreate(526.000, 90.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[4], 10.000, 6.000);
	TextDrawAlignment(PLAYERINFOTD[4], 1);
	TextDrawColor(PLAYERINFOTD[4], -1);
	TextDrawSetShadow(PLAYERINFOTD[4], 0);
	TextDrawSetOutline(PLAYERINFOTD[4], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[4], 255);
	TextDrawFont(PLAYERINFOTD[4], 4);
	TextDrawSetProportional(PLAYERINFOTD[4], 1);

	PLAYERINFOTD[5] = TextDrawCreate(527.000, 83.000, "O");
	TextDrawLetterSize(PLAYERINFOTD[5], 0.300, 1.500);
	TextDrawAlignment(PLAYERINFOTD[5], 1);
	TextDrawColor(PLAYERINFOTD[5], -1);
	TextDrawSetShadow(PLAYERINFOTD[5], 0);
	TextDrawSetOutline(PLAYERINFOTD[5], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[5], 150);
	TextDrawFont(PLAYERINFOTD[5], 1);
	TextDrawSetProportional(PLAYERINFOTD[5], 1);

	PLAYERINFOTD[6] = TextDrawCreate(578.000, 84.000, "LD_BEAT:chit");
	TextDrawTextSize(PLAYERINFOTD[6], 10.000, 9.000);
	TextDrawAlignment(PLAYERINFOTD[6], 1);
	TextDrawColor(PLAYERINFOTD[6], -1);
	TextDrawSetShadow(PLAYERINFOTD[6], 0);
	TextDrawSetOutline(PLAYERINFOTD[6], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[6], 255);
	TextDrawFont(PLAYERINFOTD[6], 4);
	TextDrawSetProportional(PLAYERINFOTD[6], 1);

	PLAYERINFOTD[7] = TextDrawCreate(576.000, 89.000, "LD_BEAT:chit");
	TextDrawTextSize(PLAYERINFOTD[7], 14.000, 9.000);
	TextDrawAlignment(PLAYERINFOTD[7], 1);
	TextDrawColor(PLAYERINFOTD[7], -1);
	TextDrawSetShadow(PLAYERINFOTD[7], 0);
	TextDrawSetOutline(PLAYERINFOTD[7], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[7], 255);
	TextDrawFont(PLAYERINFOTD[7], 4);
	TextDrawSetProportional(PLAYERINFOTD[7], 1);

	PLAYERINFOTD[8] = TextDrawCreate(538.000, 101.000, "( )");
	TextDrawLetterSize(PLAYERINFOTD[8], 0.250, 1.500);
	TextDrawAlignment(PLAYERINFOTD[8], 1);
	TextDrawColor(PLAYERINFOTD[8], -1);
	TextDrawSetShadow(PLAYERINFOTD[8], 0);
	TextDrawSetOutline(PLAYERINFOTD[8], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[8], 150);
	TextDrawFont(PLAYERINFOTD[8], 1);
	TextDrawSetProportional(PLAYERINFOTD[8], 1);

	PLAYERINFOTD[9] = TextDrawCreate(540.000, 103.000, "()");
	TextDrawLetterSize(PLAYERINFOTD[9], 0.250, 1.199);
	TextDrawAlignment(PLAYERINFOTD[9], 1);
	TextDrawColor(PLAYERINFOTD[9], -1);
	TextDrawSetShadow(PLAYERINFOTD[9], 0);
	TextDrawSetOutline(PLAYERINFOTD[9], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[9], 150);
	TextDrawFont(PLAYERINFOTD[9], 1);
	TextDrawSetProportional(PLAYERINFOTD[9], 1);

	PLAYERINFOTD[10] = TextDrawCreate(575.000, 105.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[10], 16.000, 9.000);
	TextDrawAlignment(PLAYERINFOTD[10], 1);
	TextDrawColor(PLAYERINFOTD[10], -1);
	TextDrawSetShadow(PLAYERINFOTD[10], 0);
	TextDrawSetOutline(PLAYERINFOTD[10], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[10], 255);
	TextDrawFont(PLAYERINFOTD[10], 4);
	TextDrawSetProportional(PLAYERINFOTD[10], 1);

	PLAYERINFOTD[11] = TextDrawCreate(575.000, 106.000, "LD_DUAL:white");
	TextDrawTextSize(PLAYERINFOTD[11], 16.000, 1.000);
	TextDrawAlignment(PLAYERINFOTD[11], 1);
	TextDrawColor(PLAYERINFOTD[11], 2214625791);
	TextDrawSetShadow(PLAYERINFOTD[11], 0);
	TextDrawSetOutline(PLAYERINFOTD[11], 0);
	TextDrawBackgroundColor(PLAYERINFOTD[11], 255);
	TextDrawFont(PLAYERINFOTD[11], 4);
	TextDrawSetProportional(PLAYERINFOTD[11], 1);
	return 1;

}
stock CreateTdPlayerInfo(playerid)
{
	JOB[playerid] = CreatePlayerTextDraw(playerid, 554.000, 87.000, "Bus Driver");
	PlayerTextDrawLetterSize(playerid, JOB[playerid], 0.137, 0.799);
	PlayerTextDrawAlignment(playerid, JOB[playerid], 2);
	PlayerTextDrawColor(playerid, JOB[playerid], -1);
	PlayerTextDrawSetShadow(playerid, JOB[playerid], 0);
	PlayerTextDrawSetOutline(playerid, JOB[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, JOB[playerid], 150);
	PlayerTextDrawFont(playerid, JOB[playerid], 1);
	PlayerTextDrawSetProportional(playerid, JOB[playerid], 1);

	Name[playerid] = CreatePlayerTextDraw(playerid, 590.000, 86.000, "Player Name (124)");
	PlayerTextDrawLetterSize(playerid, Name[playerid], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, Name[playerid], 1);
	PlayerTextDrawColor(playerid, Name[playerid], -1);
	PlayerTextDrawSetShadow(playerid, Name[playerid], 0);
	PlayerTextDrawSetOutline(playerid, Name[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, Name[playerid], 150);
	PlayerTextDrawFont(playerid, Name[playerid], 1);
	PlayerTextDrawSetProportional(playerid, Name[playerid], 1);

	PING[playerid] = CreatePlayerTextDraw(playerid, 556.000, 105.000, "789");
	PlayerTextDrawLetterSize(playerid, PING[playerid], 0.158, 0.799);
	PlayerTextDrawAlignment(playerid, PING[playerid], 1);
	PlayerTextDrawColor(playerid, PING[playerid], -1);
	PlayerTextDrawSetShadow(playerid, PING[playerid], 0);
	PlayerTextDrawSetOutline(playerid, PING[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, PING[playerid], 150);
	PlayerTextDrawFont(playerid, PING[playerid], 1);
	PlayerTextDrawSetProportional(playerid, PING[playerid], 1);

	Money[playerid] = CreatePlayerTextDraw(playerid, 594.000, 105.000, "$1,200,000"); // Already in English
	PlayerTextDrawLetterSize(playerid, Money[playerid], 0.158, 0.799);
	PlayerTextDrawAlignment(playerid, Money[playerid], 1);
	PlayerTextDrawColor(playerid, Money[playerid], -1);
	PlayerTextDrawSetShadow(playerid, Money[playerid], 0);
	PlayerTextDrawSetOutline(playerid, Money[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, Money[playerid], 150);
	PlayerTextDrawFont(playerid, Money[playerid], 1);
	PlayerTextDrawSetProportional(playerid, Money[playerid], 1);
	return 1;
}
showinfoplayerid(playerid)
{
	forex(txd, 12){ TextDrawShowForPlayer(playerid, PLAYERINFOTD[txd]); }
	PlayerTextDrawShow(playerid, JOB[playerid]);
	PlayerTextDrawShow(playerid, Name[playerid]);
	PlayerTextDrawShow(playerid, PING[playerid]);
	PlayerTextDrawShow(playerid, Money[playerid]);
    TextdrawUpdateTimer[playerid] = SetTimerEx("LoopTextdrawUpdate", 1000, true, "d", playerid);
	return 1;
}
hideinfo(playerid)
{
	forex(txd, 12){ TextDrawHideForPlayer(playerid, PLAYERINFOTD[txd]); }
	PlayerTextDrawHide(playerid, JOB[playerid]);
	PlayerTextDrawHide(playerid, Name[playerid]);
	PlayerTextDrawHide(playerid, PING[playerid]);
	PlayerTextDrawHide(playerid, Money[playerid]);
	return 1;
}
// HUD Update Function
stock UpdatePlayerHUD(playerid)
{
    if (!IsPlayerConnected(playerid)) return;

    // Update JOB
    PlayerTextDrawSetString(playerid, JOB[playerid], sprintf("%s", GetPlayerJobName(playerid)));

    // Update NAME and ID
    PlayerTextDrawSetString(playerid, Name[playerid], sprintf("%s (%d)", AccountData[playerid][pName], playerid));

    // Update FPS (as a replacement for PING if you use GetPlayerFPS)
    PlayerTextDrawSetString(playerid, PING[playerid], sprintf("%d", GetPlayerPing(playerid)));

    // Update MONEY
    PlayerTextDrawSetString(playerid, Money[playerid], sprintf("%s", FormatMoney(AccountData[playerid][pMoney])));
}

// Timer loop every second
forward LoopTextdrawUpdate(playerid);
public LoopTextdrawUpdate(playerid)
{
    UpdatePlayerHUD(playerid);
    return 1;
}
CMD:hideinfo(playerid, params[])
{
	hideinfo(playerid);
	return 1;
}
CMD:showinfo(playerid, params[])
{
	showinfoplayerid(playerid);
	return 1;
}
