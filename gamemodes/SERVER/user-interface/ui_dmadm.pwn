#include <YSI_Coding\y_hooks>
new PlayerText: DMADM[MAX_PLAYERS][11];
hook OnPlayerConnect(playerid) {
    DMADM[playerid][0] = CreatePlayerTextDraw(playerid, 261.000, 9.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][0], 128.000, 51.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][0], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][0], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][0], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][0], 1);

    DMADM[playerid][1] = CreatePlayerTextDraw(playerid, 266.000, 20.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][1], 15.000, 19.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][1], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][1], 255);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][1], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][1], 1);

    DMADM[playerid][2] = CreatePlayerTextDraw(playerid, 272.000, 23.000, "i");
    PlayerTextDrawLetterSize(playerid, DMADM[playerid][2], 0.280, 1.299);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][2], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][2], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][2], 150);
    PlayerTextDrawFont(playerid, DMADM[playerid][2], 1);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][2], 1);

    DMADM[playerid][3] = CreatePlayerTextDraw(playerid, 282.000, 15.000, "DM from Admin:");
    PlayerTextDrawLetterSize(playerid, DMADM[playerid][3], 0.200, 0.999);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][3], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][3], 255);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][3], 150);
    PlayerTextDrawFont(playerid, DMADM[playerid][3], 1);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][3], 1);

    DMADM[playerid][4] = CreatePlayerTextDraw(playerid, 282.000, 26.000, "Direct message content will appear here.");
    PlayerTextDrawLetterSize(playerid, DMADM[playerid][4], 0.149, 0.999);
    PlayerTextDrawTextSize(playerid, DMADM[playerid][4], 384.000, 0.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][4], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][4], 255);
    PlayerTextDrawUseBox(playerid, DMADM[playerid][4], 1);
    PlayerTextDrawBoxColor(playerid, DMADM[playerid][4], 0);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][4], 150);
    PlayerTextDrawFont(playerid, DMADM[playerid][4], 1);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][4], 1);

    DMADM[playerid][5] = CreatePlayerTextDraw(playerid, 257.000, 8.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][5], 7.000, 6.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][5], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][5], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][5], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][5], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][5], 1);

    DMADM[playerid][6] = CreatePlayerTextDraw(playerid, 257.000, 55.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][6], 8.000, 6.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][6], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][6], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][6], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][6], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][6], 1);

    DMADM[playerid][7] = CreatePlayerTextDraw(playerid, 386.000, 8.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][7], 7.000, 6.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][7], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][7], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][7], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][7], 1);

    DMADM[playerid][8] = CreatePlayerTextDraw(playerid, 386.000, 54.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][8], 7.000, 7.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][8], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][8], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][8], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][8], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][8], 1);

    DMADM[playerid][9] = CreatePlayerTextDraw(playerid, 258.000, 11.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][9], 3.000, 48.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][9], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][9], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][9], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][9], 1);

    DMADM[playerid][10] = CreatePlayerTextDraw(playerid, 389.000, 11.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, DMADM[playerid][10], 3.000, 46.000);
    PlayerTextDrawAlignment(playerid, DMADM[playerid][10], 1);
    PlayerTextDrawColor(playerid, DMADM[playerid][10], 2214625791);
    PlayerTextDrawSetShadow(playerid, DMADM[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, DMADM[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, DMADM[playerid][10], 255);
    PlayerTextDrawFont(playerid, DMADM[playerid][10], 4);
    PlayerTextDrawSetProportional(playerid, DMADM[playerid][10], 1);
    return 1;
}

CMD:adm(playerid, params[])
{
	static
		userid,
	    teks[100];

	if(AccountData[playerid][pAdmin] < 2) 
		return PermissionError(playerid);

	if (sscanf(params, "us[100]", userid, teks))
		return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/adm [playerid/PartOfName] [text]");

	if (userid == INVALID_PLAYER_ID)
	    return ShowTDN(playerid, NOTIFICATION_ERROR, "You have specified an invalid player.");

    if(strlen(teks) < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Text is too short.");
    forex(i, 11)
    {
        PlayerTextDrawShow(userid, DMADM[userid][i]);
    }
    for(new x = 0; x < 3; x ++)
	{
		PlayerTextDrawHide(playerid, KCRPTD[playerid][x]);
	}
    PlayerTextDrawSetString(userid, DMADM[userid][3], sprintf("DM from admin %s:", AccountData[playerid][pUCP]));
    PlayerTextDrawSetString(userid, DMADM[userid][4], sprintf("%s", teks));
    SetTimerEx("hideadm", 5000, false, "i", userid);
    return 1;
}

function hideadm(playerid)
{
    forex(i, 11)
    {
        PlayerTextDrawHide(playerid, DMADM[playerid][i]);
    }    
 	for(new x = 0; x < 3; x ++)
	{
		PlayerTextDrawShow(playerid, KCRPTD[playerid][x]);
	}
    return 1;
}
