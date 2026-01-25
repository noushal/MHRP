#include <YSI\y_hooks>

CreateTDShortKey(playerid)
{
    PlayerTextdraws[playerid][textdraw_interaksi][0] = CreatePlayerTextDraw(playerid, 563.000, 223.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 16.000, 18.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 505753343);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][1] = CreatePlayerTextDraw(playerid, 564.000, 225.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 1.000, 15.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 2214625791);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][2] = CreatePlayerTextDraw(playerid, 564.000, 225.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 14.000, -1.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 2214625791);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][3] = CreatePlayerTextDraw(playerid, 564.000, 240.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 13.000, -1.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 2214625791);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][4] = CreatePlayerTextDraw(playerid, 577.000, 225.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 1.000, 15.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 2214625791);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][5] = CreatePlayerTextDraw(playerid, 568.000, 224.000, "Y");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 0.259, 1.600);
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], -220.000, -147.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 150);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][6] = CreatePlayerTextDraw(playerid, 580.000, 223.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 59.000, 18.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 505753343);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][7] = CreatePlayerTextDraw(playerid, 582.000, 224.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 2.000, 2.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 2214625791);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][8] = CreatePlayerTextDraw(playerid, 588.000, 227.000, "take SaltCrystal");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 0.140, 0.999);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 150);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], 1);

    /*
    PlayerTextdraws[playerid][textdraw_interaksi][0] = CreatePlayerTextDraw(playerid, 11.000, 195.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 96.000, 20.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], -1);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][1] = CreatePlayerTextDraw(playerid, 11.000, 195.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 6.000, 20.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], -6710785);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][2] = CreatePlayerTextDraw(playerid, 21.000, 201.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 9.000, 8.000);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 255);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 4);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2], 1);

    PlayerTextdraws[playerid][textdraw_interaksi][3] = CreatePlayerTextDraw(playerid, 32.000, 199.000, "[Y] Akses Garage Umum");
    PlayerTextDrawLetterSize(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 0.170, 1.098);
    PlayerTextDrawAlignment(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 1);
    PlayerTextDrawColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 255);
    PlayerTextDrawSetShadow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 0);
    PlayerTextDrawSetOutline(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 0);
    PlayerTextDrawBackgroundColor(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 150);
    PlayerTextDrawFont(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 1);
    PlayerTextDrawSetProportional(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3], 1);

    */
}

hook OnPlayerConnect(playerid)
{
    CreateTDShortKey(playerid);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    for(new x = 0; x < 9; x++)
    {
        PlayerTextDrawDestroy(playerid, PlayerTextdraws[playerid][textdraw_interaksi][x]);
    }
}

ShowKey(playerid, const text[], const textkey[])
{
    PlayerTextDrawSetString(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8], text);
    PlayerTextDrawSetString(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5], textkey);

    for(new x = 0; x < 9; x++)
    {
        PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_interaksi][x]);
    }
    PlayerPlaySound(playerid, 1058, 0, 0, 0);
    return 1;
}

HideShortKey(playerid)
{
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][0]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][1]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][2]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][3]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][4]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][5]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][6]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][7]);
    PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_interaksi][8]);
    return 1;
}
