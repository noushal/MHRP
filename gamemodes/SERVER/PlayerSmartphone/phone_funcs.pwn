#include <YSI\y_hooks>

new PlayerText: HandphoneLockScreen[MAX_PLAYERS][29];
new PlayerText: HandphoneMenuApk[MAX_PLAYERS][84];
new PlayerText: HandphoneSetting[MAX_PLAYERS][38];
new PlayerText: HandphoneSpotify[MAX_PLAYERS][40];
new PlayerText: HandphoneMbanking[MAX_PLAYERS][52];
new PlayerText: HandphoneMenuVehicle[MAX_PLAYERS][64];
new PlayerText: HandphoneAds[MAX_PLAYERS][61];
new PlayerText: HandphoneTwitter[MAX_PLAYERS][61];
new PlayerText: HandphoneTrans[MAX_PLAYERS][35];
new PlayerText: HandphoneAirdrop[MAX_PLAYERS][35];
new PlayerText: HandphoneTelponAngka[MAX_PLAYERS][55];
new PlayerText: HandphoneMenuGame[MAX_PLAYERS][61];

new PlayerText: HandphoneTelpon[MAX_PLAYERS][29];
new PlayerText: ContactNameTD[MAX_PLAYERS];
new PlayerText: StatusDialingTD[MAX_PLAYERS];
new PlayerText: GreenCButtonincomingCall[MAX_PLAYERS];
new PlayerText: RedButtonoutComingCall[MAX_PLAYERS];
new PlayerText: RedCButtonoutComingCall[MAX_PLAYERS];
new PlayerText: RedCButtonincomingCall[MAX_PLAYERS];
new PlayerText: RedButtonincomingCall[MAX_PLAYERS];
new PlayerText: GreenButtonincomingCall[MAX_PLAYERS];
new PlayerText: HandphoneGps[MAX_PLAYERS][54];

new TweetPage[MAX_PLAYERS];
new YellowPage[MAX_PLAYERS];

KCRPPhoneLoad(playerid)
{
	//handphone gps
	HandphoneGps[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][0], 1);

	HandphoneGps[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][1], 1);

	HandphoneGps[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][2], 1);

	HandphoneGps[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][3], 1);

	HandphoneGps[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][4], 1);

	HandphoneGps[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][5], 1);

	HandphoneGps[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][6], 1);

	HandphoneGps[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][7], 1);

	HandphoneGps[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][8], 1);

	HandphoneGps[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][9], 1);

	HandphoneGps[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][10], 1);

	HandphoneGps[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][11], 1);

	HandphoneGps[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][12], 1);

	HandphoneGps[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][13], 1);

	HandphoneGps[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][14], 1);

	HandphoneGps[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][15], 1);

	HandphoneGps[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][16], 1);

	HandphoneGps[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][17], 1);

	HandphoneGps[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][18], 1);

	HandphoneGps[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][19], 1);

	HandphoneGps[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][20], 1);

	HandphoneGps[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][21], 1);

	HandphoneGps[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][22], 1);

	HandphoneGps[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][23], 1);

	HandphoneGps[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][24], 1);

	HandphoneGps[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][25], 1);

	HandphoneGps[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][26], 1);

	HandphoneGps[playerid][27] = CreatePlayerTextDraw(playerid, 530.000, 215.000, "KRYPTON CITY ROLEPLAY - GPS");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][27], 0.150, 0.899); //"KRYPTON CITY ROLEPLAY - GPS"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][27], 1);

	HandphoneGps[playerid][28] = CreatePlayerTextDraw(playerid, 530.000, 234.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][28], 40.000, 10.000); //"Public Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][28], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][28], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][28], 1);

	HandphoneGps[playerid][29] = CreatePlayerTextDraw(playerid, 577.000, 234.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][29], 40.000, 10.000); //"Public Garage Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][29], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][29], 1);

	HandphoneGps[playerid][30] = CreatePlayerTextDraw(playerid, 577.000, 251.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][30], 40.000, 10.000); //"Trash Bin Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][30], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][30], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][30], 1);

	HandphoneGps[playerid][31] = CreatePlayerTextDraw(playerid, 530.000, 251.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][31], 40.000, 10.000); //"Job Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][31], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][31], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][31], 1);

	HandphoneGps[playerid][32] = CreatePlayerTextDraw(playerid, 530.000, 268.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][32], 40.000, 10.000); //"Hobby Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][32], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][32], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][32], 1);

	HandphoneGps[playerid][33] = CreatePlayerTextDraw(playerid, 577.000, 268.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][33], 40.000, 10.000); //"Stall Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][33], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][33], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][33], 1);

	HandphoneGps[playerid][34] = CreatePlayerTextDraw(playerid, 577.000, 285.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][34], 40.000, 10.000); //"Gas Station Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][34], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][34], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][34], 1);

	HandphoneGps[playerid][35] = CreatePlayerTextDraw(playerid, 530.000, 285.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][35], 40.000, 10.000); //"Store Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][35], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][35], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][35], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][35], 1);

	HandphoneGps[playerid][36] = CreatePlayerTextDraw(playerid, 530.000, 304.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][36], 40.000, 10.000); //"ATM Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][36], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][36], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][36], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][36], 1);

	HandphoneGps[playerid][37] = CreatePlayerTextDraw(playerid, 577.000, 304.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][37], 40.000, 10.000); //"Modshop Locations"
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][37], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][37], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][37], 1);

	HandphoneGps[playerid][38] = CreatePlayerTextDraw(playerid, 531.000, 234.000, "Public Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][38], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][38], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][38], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][38], 1);

	HandphoneGps[playerid][39] = CreatePlayerTextDraw(playerid, 531.000, 251.000, "Job Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][39], 0.140, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][39], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][39], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][39], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][39], 1);

	HandphoneGps[playerid][40] = CreatePlayerTextDraw(playerid, 531.000, 268.000, "Hobby Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][40], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][40], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][40], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][40], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][40], 1);

	HandphoneGps[playerid][41] = CreatePlayerTextDraw(playerid, 531.000, 285.000, "Store Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][41], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][41], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][41], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][41], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][41], 1);

	HandphoneGps[playerid][42] = CreatePlayerTextDraw(playerid, 531.000, 304.000, "ATM Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][42], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][42], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][42], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][42], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][42], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][42], 1);

	HandphoneGps[playerid][43] = CreatePlayerTextDraw(playerid, 578.000, 234.000, "Public Garage Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][43], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][43], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][43], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][43], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][43], 1);

	HandphoneGps[playerid][44] = CreatePlayerTextDraw(playerid, 578.000, 251.000, "Trash Bin Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][44], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][44], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][44], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][44], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][44], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][44], 1);

	HandphoneGps[playerid][45] = CreatePlayerTextDraw(playerid, 578.000, 268.000, "Stall Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][45], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][45], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][45], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][45], 1);

	HandphoneGps[playerid][46] = CreatePlayerTextDraw(playerid, 578.000, 285.000, "Gas Station Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][46], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][46], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][46], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][46], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][46], 1);

	HandphoneGps[playerid][47] = CreatePlayerTextDraw(playerid, 578.000, 304.000, "Modshop Locations");
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][47], 0.140, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][47], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][47], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][47], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][47], 1);

	HandphoneGps[playerid][48] = CreatePlayerTextDraw(playerid, 548.000, 321.000, "LD_SPAC:white"); //"Disable Checkpoint"
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][48], 51.000, 10.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][48], -16776961);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][48], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][48], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][48], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][48], 1);

	HandphoneGps[playerid][49] = CreatePlayerTextDraw(playerid, 548.000, 337.000, "LD_SPAC:white"); //"Disable Shareloc"
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][49], 51.000, 10.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][49], -16776961);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][49], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][49], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][49], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGps[playerid][49], 1);

	HandphoneGps[playerid][50] = CreatePlayerTextDraw(playerid, 550.000, 321.000, "Disable Checkpoint"); //"Disable Checkpoint"
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][50], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][50], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][50], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][50], 1);

	HandphoneGps[playerid][51] = CreatePlayerTextDraw(playerid, 553.000, 337.000, "Disable Shareloc"); //"Disable Shareloc"
	PlayerTextDrawLetterSize(playerid, HandphoneGps[playerid][51], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][51], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][51], 1);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][51], 1);

	HandphoneGps[playerid][52] = CreatePlayerTextDraw(playerid, 529.000, 352.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][52], 89.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][52], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][52], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][52], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][52], 1);

	HandphoneGps[playerid][53] = CreatePlayerTextDraw(playerid, 529.000, 227.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGps[playerid][53], 89.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneGps[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneGps[playerid][53], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneGps[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGps[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGps[playerid][53], 255);
	PlayerTextDrawFont(playerid, HandphoneGps[playerid][53], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGps[playerid][53], 1);
	//game xo

	HandphoneGameXo[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][0], 1);

	HandphoneGameXo[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][1], 1);

	HandphoneGameXo[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][2], 1);

	HandphoneGameXo[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][3], 1);

	HandphoneGameXo[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][4], 1);

	HandphoneGameXo[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][5], 1);

	HandphoneGameXo[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][6], 1);

	HandphoneGameXo[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][7], 1);

	HandphoneGameXo[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][8], 1);

	HandphoneGameXo[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][9], 1);

	HandphoneGameXo[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][10], 1);

	HandphoneGameXo[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][11], 1);

	HandphoneGameXo[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][12], 1);

	HandphoneGameXo[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][13], 1);

	HandphoneGameXo[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][14], 1);

	HandphoneGameXo[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][15], 1);

	HandphoneGameXo[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][16], 1);

	HandphoneGameXo[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneGameXo[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][17], 1);

	HandphoneGameXo[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneGameXo[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][18], 1);

	HandphoneGameXo[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneGameXo[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][19], 1);

	HandphoneGameXo[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][20], 1);

	HandphoneGameXo[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][21], 1);

	HandphoneGameXo[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][22], 1);

	HandphoneGameXo[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][23], 1);

	HandphoneGameXo[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][24], 1);

	HandphoneGameXo[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][25], 1);

	HandphoneGameXo[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][26], 1);

	HandphoneGameXo[playerid][27] = CreatePlayerTextDraw(playerid, 529.000, 260.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][27], 90.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][27], 1);

	HandphoneGameXo[playerid][28] = CreatePlayerTextDraw(playerid, 529.000, 226.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][28], 90.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][28], 1);

	HandphoneGameXo[playerid][29] = CreatePlayerTextDraw(playerid, 557.000, 230.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][29], 3.000, 99.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][29], 1);

	HandphoneGameXo[playerid][30] = CreatePlayerTextDraw(playerid, 589.000, 230.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][30], 3.000, 100.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][30], 1);

	HandphoneGameXo[playerid][31] = CreatePlayerTextDraw(playerid, 529.000, 295.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][31], 90.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][31], 1);

	HandphoneGameXo[playerid][32] = CreatePlayerTextDraw(playerid, 532.000, 232.583, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][32], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][32], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][32], 0);

	HandphoneGameXo[playerid][33] = CreatePlayerTextDraw(playerid, 565.500, 233.000, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][33], 19.000, 22.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][33], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][33], 0);

	HandphoneGameXo[playerid][34] = CreatePlayerTextDraw(playerid, 596.500, 233.416, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][34], 19.000, 21.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][34], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][34], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][34], 0);

	HandphoneGameXo[playerid][35] = CreatePlayerTextDraw(playerid, 532.000, 266.666, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][35], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][35], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][35], 0);

	HandphoneGameXo[playerid][36] = CreatePlayerTextDraw(playerid, 566.000, 266.666, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][36], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][36], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][36], 0);

	HandphoneGameXo[playerid][37] = CreatePlayerTextDraw(playerid, 597.000, 266.666, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][37], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][37], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][37], 0);

	HandphoneGameXo[playerid][38] = CreatePlayerTextDraw(playerid, 533.000, 301.666, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][38], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][38], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][38], 0);

	HandphoneGameXo[playerid][39] = CreatePlayerTextDraw(playerid, 566.000, 301.666, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][39], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][39], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][39], 0);

	HandphoneGameXo[playerid][40] = CreatePlayerTextDraw(playerid, 598.000, 301.666, "LD_BEAT:circle");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][40], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][40], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][40], 0);

	HandphoneGameXo[playerid][41] = CreatePlayerTextDraw(playerid, 531.374, 231.416, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][41], 20.000, 24.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][41], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][41], 0);

	HandphoneGameXo[playerid][42] = CreatePlayerTextDraw(playerid, 564.874, 231.833, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][42], 20.000, 24.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][42], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][42], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][42], 0);

	HandphoneGameXo[playerid][43] = CreatePlayerTextDraw(playerid, 595.874, 232.666, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][43], 21.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][43], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][43], 0);

	HandphoneGameXo[playerid][44] = CreatePlayerTextDraw(playerid, 532.374, 267.083, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][44], 19.000, 22.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][44], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][44], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][44], 0);

	HandphoneGameXo[playerid][45] = CreatePlayerTextDraw(playerid, 566.374, 266.499, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][45], 19.000, 24.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][45], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][45], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][45], 0);

	HandphoneGameXo[playerid][46] = CreatePlayerTextDraw(playerid, 596.874, 266.666, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][46], 19.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][46], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][46], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][46], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][46], 0);

	HandphoneGameXo[playerid][47] = CreatePlayerTextDraw(playerid, 533.374, 300.999, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][47], 19.000, 24.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][47], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][47], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][47], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][47], 0);

	HandphoneGameXo[playerid][48] = CreatePlayerTextDraw(playerid, 565.874, 301.166, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][48], 19.000, 24.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][48], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][48], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][48], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][48], 0);

	HandphoneGameXo[playerid][49] = CreatePlayerTextDraw(playerid, 597.374, 301.416, "LD_BEAT:cross");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][49], 20.000, 23.833);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][49], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][49], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][49], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][49], 0);

	HandphoneGameXo[playerid][50] = CreatePlayerTextDraw(playerid, 530.374, 230.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][50], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][50], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][50], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][50], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][50], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][50], 1);

	HandphoneGameXo[playerid][51] = CreatePlayerTextDraw(playerid, 563.374, 230.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][51], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][51], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][51], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][51], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][51], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][51], 1);

	HandphoneGameXo[playerid][52] = CreatePlayerTextDraw(playerid, 595.374, 230.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][52], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][52], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][52], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][52], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][52], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][52], 1);

	HandphoneGameXo[playerid][53] = CreatePlayerTextDraw(playerid, 530.374, 264.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][53], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][53], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][53], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][53], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][53], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][53], 1);

	HandphoneGameXo[playerid][54] = CreatePlayerTextDraw(playerid, 564.374, 265.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][54], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][54], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][54], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][54], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][54], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][54], 1);

	HandphoneGameXo[playerid][55] = CreatePlayerTextDraw(playerid, 595.374, 265.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][55], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][55], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][55], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][55], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][55], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][55], 1);

	HandphoneGameXo[playerid][56] = CreatePlayerTextDraw(playerid, 531.374, 299.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][56], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][56], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][56], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][56], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][56], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][56], 1);

	HandphoneGameXo[playerid][57] = CreatePlayerTextDraw(playerid, 564.374, 300.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][57], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][57], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][57], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][57], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][57], 1);

	HandphoneGameXo[playerid][58] = CreatePlayerTextDraw(playerid, 596.374, 300.083, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][58], 22.500, 27.749);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][58], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][58], 0);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][58], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][58], 0);
	PlayerTextDrawSetSelectable(playerid, HandphoneGameXo[playerid][58], 1);

	HandphoneGameXo[playerid][59] = CreatePlayerTextDraw(playerid, 529.000, 329.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][59], 90.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][59], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][59], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][59], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][59], 1);

	HandphoneGameXo[playerid][60] = CreatePlayerTextDraw(playerid, 530.000, 211.000, "Tic Tac Toe");
	PlayerTextDrawLetterSize(playerid, HandphoneGameXo[playerid][60], 0.150, 0.899);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][60], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][60], 150);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][60], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][60], 1);

	HandphoneGameXo[playerid][61] = CreatePlayerTextDraw(playerid, 530.000, 336.000, "Multiplayer Game");
	PlayerTextDrawLetterSize(playerid, HandphoneGameXo[playerid][61], 0.160, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][61], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][61], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][61], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][61], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][61], 150);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][61], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][61], 1);

	HandphoneGameXo[playerid][62] = CreatePlayerTextDraw(playerid, 529.000, 346.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][62], 90.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][62], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][62], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][62], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][62], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][62], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][62], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][62], 1);

	HandphoneGameXo[playerid][63] = CreatePlayerTextDraw(playerid, 529.000, 207.000, "LD_SPAC:white"); //"Tic Tac Toe"
	PlayerTextDrawTextSize(playerid, HandphoneGameXo[playerid][63], 90.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneGameXo[playerid][63], 1);
	PlayerTextDrawColor(playerid, HandphoneGameXo[playerid][63], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneGameXo[playerid][63], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneGameXo[playerid][63], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneGameXo[playerid][63], 255);
	PlayerTextDrawFont(playerid, HandphoneGameXo[playerid][63], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneGameXo[playerid][63], 1);


	//game
	HandphoneMenuGame[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][0], 1);

	HandphoneMenuGame[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][1], 1);

	HandphoneMenuGame[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][2], 1);

	HandphoneMenuGame[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][3], 1);

	HandphoneMenuGame[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][4], 1);

	HandphoneMenuGame[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][5], 1);

	HandphoneMenuGame[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][6], 1);

	HandphoneMenuGame[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][7], 1);

	HandphoneMenuGame[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][8], 1);

	HandphoneMenuGame[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][9], 1);

	HandphoneMenuGame[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][10], 1);

	HandphoneMenuGame[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][11], 1);

	HandphoneMenuGame[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][12], 1);

	HandphoneMenuGame[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuGame[playerid][13], 1);

	HandphoneMenuGame[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][14], 1);

	HandphoneMenuGame[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][15], 1);

	HandphoneMenuGame[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][16], 1);

	HandphoneMenuGame[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][17], 1);

	HandphoneMenuGame[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][18], 1);

	HandphoneMenuGame[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][19], 1);

	HandphoneMenuGame[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][20], 1);

	HandphoneMenuGame[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][21], 1);

	HandphoneMenuGame[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][22], 1);

	HandphoneMenuGame[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][23], 1);

	HandphoneMenuGame[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][24], 1);

	HandphoneMenuGame[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][25], 1);

	HandphoneMenuGame[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][26], 1);

	HandphoneMenuGame[playerid][27] = CreatePlayerTextDraw(playerid, 600.000, 212.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][27], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][27], 1);

	HandphoneMenuGame[playerid][28] = CreatePlayerTextDraw(playerid, 598.000, 219.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][28], 12.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][28], 1);

	HandphoneMenuGame[playerid][29] = CreatePlayerTextDraw(playerid, 532.000, 221.000, "Games");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][29], 0.180, 0.999);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][29], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][29], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][29], 1);

	HandphoneMenuGame[playerid][30] = CreatePlayerTextDraw(playerid, 532.000, 236.000, "Phone Game List");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][30], 0.119, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][30], 12582911);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][30], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][30], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][30], 1);

	HandphoneMenuGame[playerid][31] = CreatePlayerTextDraw(playerid, 532.500, 251.298, "LD_BUM:blkdot"); //"Tic Tac Toe"
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][31], 17.799, 17.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][31], -2686721);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][31], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuGame[playerid][31], 1);

	HandphoneMenuGame[playerid][32] = CreatePlayerTextDraw(playerid, 538.500, 251.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][32], 0.800, 17.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][32], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][32], 1);

	HandphoneMenuGame[playerid][33] = CreatePlayerTextDraw(playerid, 532.500, 255.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][33], 18.799, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][33], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][33], 1);

	HandphoneMenuGame[playerid][34] = CreatePlayerTextDraw(playerid, 532.500, 262.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][34], 18.799, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][34], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][34], 1);

	HandphoneMenuGame[playerid][35] = CreatePlayerTextDraw(playerid, 544.500, 251.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][35], 0.800, 17.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][35], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][35], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][35], 1);

	HandphoneMenuGame[playerid][36] = CreatePlayerTextDraw(playerid, 553.000, 251.000, "Tic Tac Toe"); //"Tic Tac Toe"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][36], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][36], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][36], 1);

	HandphoneMenuGame[playerid][37] = CreatePlayerTextDraw(playerid, 553.000, 259.000, "Multiplayer"); //"Multiplayer"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][37], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][37], 2096890111);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][37], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][37], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][37], 1);

	HandphoneMenuGame[playerid][38] = CreatePlayerTextDraw(playerid, 532.500, 279.299, "LD_BUM:blkdot"); //"Slot Card"
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][38], 17.799, 17.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][38], 780883967);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][38], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][38], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuGame[playerid][38], 1);

	HandphoneMenuGame[playerid][39] = CreatePlayerTextDraw(playerid, 534.000, 282.000, "LD_CARD:cd11c");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][39], 8.000, 12.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][39], 1);

	HandphoneMenuGame[playerid][40] = CreatePlayerTextDraw(playerid, 542.000, 282.000, "LD_CARD:cd13d");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][40], 7.000, 12.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][40], 1);

	HandphoneMenuGame[playerid][41] = CreatePlayerTextDraw(playerid, 553.000, 280.000, "Slot Card"); //"Slot Card"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][41], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][41], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][41], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][41], 1);

	HandphoneMenuGame[playerid][42] = CreatePlayerTextDraw(playerid, 553.000, 288.000, "Singleplayer"); //"Singleplayer"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][42], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][42], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][42], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][42], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][42], 1);

	HandphoneMenuGame[playerid][43] = CreatePlayerTextDraw(playerid, 532.000, 305.000, "LD_SPAC:backgnd"); //"Plane war"
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][43], 19.000, 18.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][43], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuGame[playerid][43], 1);

	HandphoneMenuGame[playerid][44] = CreatePlayerTextDraw(playerid, 536.000, 310.000, "LD_SPAC:rockshp");
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][44], 11.000, 10.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][44], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][44], 1);

	HandphoneMenuGame[playerid][45] = CreatePlayerTextDraw(playerid, 553.000, 306.000, "Plane war"); //"Plane war"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][45], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][45], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][45], 1);

	HandphoneMenuGame[playerid][46] = CreatePlayerTextDraw(playerid, 553.000, 313.000, "Singleplayer"); //"Singleplayer"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][46], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][46], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][46], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][46], 1);

	HandphoneMenuGame[playerid][47] = CreatePlayerTextDraw(playerid, 532.500, 332.299, "LD_BUM:blkdot"); //"Calculator"
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][47], 17.799, 17.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][47], 852308735);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][47], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][47], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][47], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuGame[playerid][47], 1);

	HandphoneMenuGame[playerid][48] = CreatePlayerTextDraw(playerid, 535.000, 336.000, "+ =");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][48], 0.219, 1.199);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][48], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][48], 1);

	HandphoneMenuGame[playerid][49] = CreatePlayerTextDraw(playerid, 553.000, 333.000, "Calculator");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][49], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][49], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][49], 1);

	HandphoneMenuGame[playerid][50] = CreatePlayerTextDraw(playerid, 553.000, 340.000, "Singleplayer"); //"Singleplayer"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][50], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][50], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][50], 1);

	HandphoneMenuGame[playerid][51] = CreatePlayerTextDraw(playerid, 532.500, 360.299, "LD_BUM:blkdot"); //"Trading"
	PlayerTextDrawTextSize(playerid, HandphoneMenuGame[playerid][51], 17.799, 17.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][51], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][51], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][51], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][51], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuGame[playerid][51], 1);

	HandphoneMenuGame[playerid][52] = CreatePlayerTextDraw(playerid, 537.000, 359.000, "B");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][52], 0.319, 1.899);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][52], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][52], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][52], 1);

	HandphoneMenuGame[playerid][53] = CreatePlayerTextDraw(playerid, 538.000, 372.000, "I");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][53], 0.319, 0.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][53], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][53], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][53], 1);

	HandphoneMenuGame[playerid][54] = CreatePlayerTextDraw(playerid, 540.000, 372.000, "I");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][54], 0.319, 0.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][54], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][54], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][54], 1);

	HandphoneMenuGame[playerid][55] = CreatePlayerTextDraw(playerid, 540.000, 361.000, "I");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][55], 0.319, 0.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][55], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][55], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][55], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][55], 1);

	HandphoneMenuGame[playerid][56] = CreatePlayerTextDraw(playerid, 538.000, 361.000, "I");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][56], 0.319, 0.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][56], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][56], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][56], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][56], 1);

	HandphoneMenuGame[playerid][57] = CreatePlayerTextDraw(playerid, 535.000, 363.000, "I");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][57], 0.378, 0.398);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][57], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][57], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][57], 1);

	HandphoneMenuGame[playerid][58] = CreatePlayerTextDraw(playerid, 535.000, 370.000, "I");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][58], 0.378, 0.398);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][58], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][58], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][58], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][58], 1);

	HandphoneMenuGame[playerid][59] = CreatePlayerTextDraw(playerid, 553.000, 360.000, "Trading"); //"Trading"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][59], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][59], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][59], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][59], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][59], 1);

	HandphoneMenuGame[playerid][60] = CreatePlayerTextDraw(playerid, 553.000, 368.000, "Singleplayer"); //"Singleplayer"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuGame[playerid][60], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuGame[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuGame[playerid][60], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuGame[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuGame[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuGame[playerid][60], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuGame[playerid][60], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuGame[playerid][60], 1);
	//Call angka
	HandphoneTelponAngka[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][0], 1);

	HandphoneTelponAngka[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][1], 1);

	HandphoneTelponAngka[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][2], 1);

	HandphoneTelponAngka[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][3], 1);

	HandphoneTelponAngka[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][4], 1);

	HandphoneTelponAngka[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][5], 1);

	HandphoneTelponAngka[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][6], 1);

	HandphoneTelponAngka[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][7], 1);

	HandphoneTelponAngka[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][8], 1);

	HandphoneTelponAngka[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][9], 1);

	HandphoneTelponAngka[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][10], 1);

	HandphoneTelponAngka[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][11], 1);

	HandphoneTelponAngka[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][12], 1);

	HandphoneTelponAngka[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][13], 1);

	HandphoneTelponAngka[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][14], 1);

	HandphoneTelponAngka[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][15], 1);

	HandphoneTelponAngka[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][16], 1);

	HandphoneTelponAngka[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][17], 1);

	HandphoneTelponAngka[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][18], 1);

	HandphoneTelponAngka[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][19], 1);

	HandphoneTelponAngka[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][20], 1);

	HandphoneTelponAngka[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][21], 1);

	HandphoneTelponAngka[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][22], 1);

	HandphoneTelponAngka[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][23], 1);

	HandphoneTelponAngka[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][24], 1);

	HandphoneTelponAngka[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][25], 1);

	HandphoneTelponAngka[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][26], 1);

	HandphoneTelponAngka[playerid][27] = CreatePlayerTextDraw(playerid, 528.000, 225.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][27], 91.000, 29.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][27], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][27], 1);

	HandphoneTelponAngka[playerid][28] = CreatePlayerTextDraw(playerid, 531.000, 256.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][28], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][28], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][28], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][28], 1);

	HandphoneTelponAngka[playerid][29] = CreatePlayerTextDraw(playerid, 559.000, 256.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][29], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][29], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][29], 1);

	HandphoneTelponAngka[playerid][30] = CreatePlayerTextDraw(playerid, 588.000, 256.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][30], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][30], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][30], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][30], 1);

	HandphoneTelponAngka[playerid][31] = CreatePlayerTextDraw(playerid, 588.000, 284.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][31], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][31], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][31], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][31], 1);

	HandphoneTelponAngka[playerid][32] = CreatePlayerTextDraw(playerid, 559.000, 285.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][32], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][32], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][32], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][32], 1);

	HandphoneTelponAngka[playerid][33] = CreatePlayerTextDraw(playerid, 531.000, 285.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][33], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][33], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][33], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][33], 1);

	HandphoneTelponAngka[playerid][34] = CreatePlayerTextDraw(playerid, 531.000, 314.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][34], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][34], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][34], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][34], 1);

	HandphoneTelponAngka[playerid][35] = CreatePlayerTextDraw(playerid, 559.000, 314.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][35], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][35], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][35], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][35], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][35], 1);

	HandphoneTelponAngka[playerid][36] = CreatePlayerTextDraw(playerid, 587.000, 315.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][36], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][36], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][36], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][36], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][36], 1);

	HandphoneTelponAngka[playerid][37] = CreatePlayerTextDraw(playerid, 532.000, 344.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][37], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][37], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][37], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][37], 1);

	HandphoneTelponAngka[playerid][38] = CreatePlayerTextDraw(playerid, 561.000, 344.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][38], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][38], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][38], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][38], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][38], 1);

	HandphoneTelponAngka[playerid][39] = CreatePlayerTextDraw(playerid, 588.000, 344.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][39], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][39], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][39], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][39], 1);

	HandphoneTelponAngka[playerid][40] = CreatePlayerTextDraw(playerid, 561.000, 372.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelponAngka[playerid][40], 28.000, 33.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][40], 852308735);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][40], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelponAngka[playerid][40], 1);

	HandphoneTelponAngka[playerid][41] = CreatePlayerTextDraw(playerid, 573.000, 237.000, "");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][41], 0.240, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][41], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][41], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][41], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][41], 1);

	HandphoneTelponAngka[playerid][42] = CreatePlayerTextDraw(playerid, 544.000, 265.000, "1");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][42], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][42], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][42], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][42], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][42], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][42], 1);

	HandphoneTelponAngka[playerid][43] = CreatePlayerTextDraw(playerid, 573.000, 265.000, "2");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][43], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][43], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][43], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][43], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][43], 1);

	HandphoneTelponAngka[playerid][44] = CreatePlayerTextDraw(playerid, 602.000, 265.000, "3");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][44], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][44], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][44], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][44], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][44], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][44], 1);

	HandphoneTelponAngka[playerid][45] = CreatePlayerTextDraw(playerid, 545.000, 294.000, "4");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][45], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][45], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][45], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][45], 1);

	HandphoneTelponAngka[playerid][46] = CreatePlayerTextDraw(playerid, 573.000, 294.000, "5");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][46], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][46], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][46], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][46], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][46], 1);

	HandphoneTelponAngka[playerid][47] = CreatePlayerTextDraw(playerid, 602.000, 293.000, "6");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][47], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][47], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][47], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][47], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][47], 1);

	HandphoneTelponAngka[playerid][48] = CreatePlayerTextDraw(playerid, 545.000, 323.000, "7");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][48], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][48], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][48], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][48], 1);

	HandphoneTelponAngka[playerid][49] = CreatePlayerTextDraw(playerid, 573.000, 323.000, "8");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][49], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][49], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][49], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][49], 1);

	HandphoneTelponAngka[playerid][50] = CreatePlayerTextDraw(playerid, 601.000, 323.000, "9");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][50], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][50], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][50], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][50], 1);

	HandphoneTelponAngka[playerid][51] = CreatePlayerTextDraw(playerid, 575.000, 353.000, "0");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][51], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][51], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][51], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][51], 1);

	HandphoneTelponAngka[playerid][52] = CreatePlayerTextDraw(playerid, 602.000, 353.000, "<");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][52], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][52], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][52], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][52], 1);

	HandphoneTelponAngka[playerid][53] = CreatePlayerTextDraw(playerid, 546.000, 353.000, "#");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][53], 0.190, 1.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][53], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][53], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][53], 1);

	HandphoneTelponAngka[playerid][54] = CreatePlayerTextDraw(playerid, 576.000, 379.000, "C");
	PlayerTextDrawLetterSize(playerid, HandphoneTelponAngka[playerid][54], -0.279, 1.899);
	PlayerTextDrawAlignment(playerid, HandphoneTelponAngka[playerid][54], 2);
	PlayerTextDrawColor(playerid, HandphoneTelponAngka[playerid][54], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelponAngka[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelponAngka[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelponAngka[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneTelponAngka[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelponAngka[playerid][54], 1);
	//airdrop
	HandphoneAirdrop[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][0], 1);

	HandphoneAirdrop[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][1], 1);

	HandphoneAirdrop[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][2], 1);

	HandphoneAirdrop[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][3], 1);

	HandphoneAirdrop[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][4], 1);

	HandphoneAirdrop[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][5], 1);

	HandphoneAirdrop[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][6], 1);

	HandphoneAirdrop[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][7], 1);

	HandphoneAirdrop[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][8], 1);

	HandphoneAirdrop[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][9], 1);

	HandphoneAirdrop[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][10], 1);

	HandphoneAirdrop[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][11], 1);

	HandphoneAirdrop[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][12], 1);

	HandphoneAirdrop[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAirdrop[playerid][13], 1);

	HandphoneAirdrop[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][14], 1);

	HandphoneAirdrop[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][15], 1);

	HandphoneAirdrop[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][16], 1);

	HandphoneAirdrop[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][17], 1);

	HandphoneAirdrop[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][18], 1);

	HandphoneAirdrop[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][19], 1);

	HandphoneAirdrop[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][20], 1);

	HandphoneAirdrop[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][21], 1);

	HandphoneAirdrop[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][22], 1);

	HandphoneAirdrop[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][23], 1);

	HandphoneAirdrop[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][24], 1);

	HandphoneAirdrop[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][25], 1);

	HandphoneAirdrop[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][26], 1);

	HandphoneAirdrop[playerid][27] = CreatePlayerTextDraw(playerid, 529.000, 240.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][27], 89.000, 16.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][27], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][27], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAirdrop[playerid][27], 1);

	HandphoneAirdrop[playerid][28] = CreatePlayerTextDraw(playerid, 529.000, 262.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][28], 89.000, 16.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][28], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][28], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAirdrop[playerid][28], 1);

	HandphoneAirdrop[playerid][29] = CreatePlayerTextDraw(playerid, 530.000, 243.000, "Status:");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][29], 0.160, 1.099);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][29], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][29], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][29], 1);

	HandphoneAirdrop[playerid][30] = CreatePlayerTextDraw(playerid, 549.000, 243.000, "Izinkan");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][30], 0.160, 1.099); // "Allow"
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][30], 1); // "Allow"
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][30], 2096890111);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][30], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][30], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][30], 1);

	HandphoneAirdrop[playerid][31] = CreatePlayerTextDraw(playerid, 530.000, 264.000, "Share Contact");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][31], 0.160, 1.099);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][31], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][31], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][31], 1);

	HandphoneAirdrop[playerid][32] = CreatePlayerTextDraw(playerid, 529.000, 219.000, "AIRDROP");
	PlayerTextDrawLetterSize(playerid, HandphoneAirdrop[playerid][32], 0.240, 1.199);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][32], 150);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][32], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][32], 1);

	HandphoneAirdrop[playerid][33] = CreatePlayerTextDraw(playerid, 529.000, 230.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][33], 89.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][33], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][33], 1);

	HandphoneAirdrop[playerid][34] = CreatePlayerTextDraw(playerid, 529.000, 288.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAirdrop[playerid][34], 89.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneAirdrop[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneAirdrop[playerid][34], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAirdrop[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAirdrop[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAirdrop[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneAirdrop[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAirdrop[playerid][34], 1);
	//Transportation
	HandphoneTrans[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][0], 1);

	HandphoneTrans[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][1], 1);

	HandphoneTrans[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][2], 1);

	HandphoneTrans[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][3], 1);

	HandphoneTrans[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][4], 1);

	HandphoneTrans[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][5], 1);

	HandphoneTrans[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][6], 1);

	HandphoneTrans[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][7], 1);

	HandphoneTrans[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][8], 1);

	HandphoneTrans[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][9], 1);

	HandphoneTrans[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][10], 1);

	HandphoneTrans[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][11], 1);

	HandphoneTrans[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][12], 1);

	HandphoneTrans[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTrans[playerid][13], 1);

	HandphoneTrans[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][14], 1);

	HandphoneTrans[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][15], 1);

	HandphoneTrans[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][16], 1);

	HandphoneTrans[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][17], 1);

	HandphoneTrans[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][18], 1);

	HandphoneTrans[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][19], 1);

	HandphoneTrans[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][20], 1);

	HandphoneTrans[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][21], 1);

	HandphoneTrans[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][22], 1);

	HandphoneTrans[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][23], 1);

	HandphoneTrans[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][24], 1);

	HandphoneTrans[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][25], 1);

	HandphoneTrans[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][26], 1);

	HandphoneTrans[playerid][27] = CreatePlayerTextDraw(playerid, 551.000, 203.000, "Trans");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][27], 0.260, 2.698);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][27], 1);

	HandphoneTrans[playerid][28] = CreatePlayerTextDraw(playerid, 580.000, 203.000, "GO");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][28], 0.260, 2.698);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][28], -2686721);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][28], 1);

	HandphoneTrans[playerid][29] = CreatePlayerTextDraw(playerid, 546.000, 252.000, "amount Transportation Online");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][29], 0.170, 1.199); // "Total Transportation Online"
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][29], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][29], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][29], 1);

	HandphoneTrans[playerid][30] = CreatePlayerTextDraw(playerid, 554.000, 273.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][30], 40.000, 47.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][30], -2686721);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][30], 1);

	HandphoneTrans[playerid][31] = CreatePlayerTextDraw(playerid, 556.000, 274.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][31], 36.000, 45.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][31], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][31], 1);

	HandphoneTrans[playerid][32] = CreatePlayerTextDraw(playerid, 574.000, 287.000, "10");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][32], 0.230, 1.899);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][32], 2);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][32], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][32], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][32], 1);

	HandphoneTrans[playerid][33] = CreatePlayerTextDraw(playerid, 544.000, 332.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTrans[playerid][33], 64.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][33], -1329275137);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][33], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTrans[playerid][33], 1);

	HandphoneTrans[playerid][34] = CreatePlayerTextDraw(playerid, 552.000, 331.000, "ORDER Transportation");
	PlayerTextDrawLetterSize(playerid, HandphoneTrans[playerid][34], 0.220, 1.499); // "ORDER Transportation"
	PlayerTextDrawAlignment(playerid, HandphoneTrans[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneTrans[playerid][34], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTrans[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTrans[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTrans[playerid][34], 150);
	PlayerTextDrawFont(playerid, HandphoneTrans[playerid][34], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTrans[playerid][34], 1);
	//Call
	HandphoneTelpon[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][0], 1);

	HandphoneTelpon[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][1], 1);

	HandphoneTelpon[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][2], 1);

	HandphoneTelpon[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][3], 1);

	HandphoneTelpon[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][4], 1);

	HandphoneTelpon[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][5], 1);

	HandphoneTelpon[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][6], 1);

	HandphoneTelpon[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][7], 1);

	HandphoneTelpon[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][8], 1);

	HandphoneTelpon[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][9], 1);

	HandphoneTelpon[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][10], 1);

	HandphoneTelpon[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][11], 1);

	HandphoneTelpon[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][12], 1);

	HandphoneTelpon[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTelpon[playerid][13], 1);

	HandphoneTelpon[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][14], 1);

	HandphoneTelpon[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][15], 1);

	HandphoneTelpon[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][16], 1);

	HandphoneTelpon[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneTelpon[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][17], 1);

	HandphoneTelpon[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneTelpon[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][18], 1);

	HandphoneTelpon[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneTelpon[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][19], 1);

	HandphoneTelpon[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][20], 1);

	HandphoneTelpon[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][21], 1);

	HandphoneTelpon[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][22], 1);

	HandphoneTelpon[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][23], 1);

	HandphoneTelpon[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][24], 1);

	HandphoneTelpon[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][25], 1);

	HandphoneTelpon[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][26], 1);

	HandphoneTelpon[playerid][27] = CreatePlayerTextDraw(playerid, 563.000, 223.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][27], 21.000, 23.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][27], 1);

	HandphoneTelpon[playerid][28] = CreatePlayerTextDraw(playerid, 557.000, 241.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTelpon[playerid][28], 34.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneTelpon[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneTelpon[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTelpon[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTelpon[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTelpon[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneTelpon[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTelpon[playerid][28], 1);
	
	RedButtonincomingCall[playerid] = CreatePlayerTextDraw(playerid, 578.000, 340.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, RedButtonincomingCall[playerid], 30.000, 31.000);
	PlayerTextDrawAlignment(playerid, RedButtonincomingCall[playerid], 1);
	PlayerTextDrawColor(playerid, RedButtonincomingCall[playerid], -602653441);//RED
	PlayerTextDrawSetShadow(playerid, RedButtonincomingCall[playerid], 0);
	PlayerTextDrawSetOutline(playerid, RedButtonincomingCall[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, RedButtonincomingCall[playerid], 255);
	PlayerTextDrawFont(playerid, RedButtonincomingCall[playerid], 4);
	PlayerTextDrawSetProportional(playerid, RedButtonincomingCall[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, RedButtonincomingCall[playerid], 1);

	RedCButtonincomingCall[playerid] = CreatePlayerTextDraw(playerid, 551.000, 346.000, "C");//RED
	PlayerTextDrawLetterSize(playerid, RedCButtonincomingCall[playerid], 0.300, 1.899);
	PlayerTextDrawAlignment(playerid, RedCButtonincomingCall[playerid], 1);
	PlayerTextDrawColor(playerid, RedCButtonincomingCall[playerid], -1);
	PlayerTextDrawSetShadow(playerid, RedCButtonincomingCall[playerid], 0);
	PlayerTextDrawSetOutline(playerid, RedCButtonincomingCall[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, RedCButtonincomingCall[playerid], 150);
	PlayerTextDrawFont(playerid, RedCButtonincomingCall[playerid], 1);
	PlayerTextDrawSetProportional(playerid, RedCButtonincomingCall[playerid], 1);

	GreenButtonincomingCall[playerid] = CreatePlayerTextDraw(playerid, 539.000, 340.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, GreenButtonincomingCall[playerid], 30.000, 31.000);
	PlayerTextDrawAlignment(playerid, GreenButtonincomingCall[playerid], 1);
	PlayerTextDrawColor(playerid, GreenButtonincomingCall[playerid], 16744447);//GREEN
	PlayerTextDrawSetShadow(playerid, GreenButtonincomingCall[playerid], 0);
	PlayerTextDrawSetOutline(playerid, GreenButtonincomingCall[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, GreenButtonincomingCall[playerid], 255);
	PlayerTextDrawFont(playerid, GreenButtonincomingCall[playerid], 4);
	PlayerTextDrawSetProportional(playerid, GreenButtonincomingCall[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, GreenButtonincomingCall[playerid], 1);

	GreenCButtonincomingCall[playerid] = CreatePlayerTextDraw(playerid, 597.000, 346.000, "C");//GREEN
	PlayerTextDrawLetterSize(playerid, GreenCButtonincomingCall[playerid], -0.309, 1.899);
	PlayerTextDrawAlignment(playerid, GreenCButtonincomingCall[playerid], 1);
	PlayerTextDrawColor(playerid, GreenCButtonincomingCall[playerid], -1);
	PlayerTextDrawSetShadow(playerid, GreenCButtonincomingCall[playerid], 0);
	PlayerTextDrawSetOutline(playerid, GreenCButtonincomingCall[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, GreenCButtonincomingCall[playerid], 150);
	PlayerTextDrawFont(playerid, GreenCButtonincomingCall[playerid], 1);
	PlayerTextDrawSetProportional(playerid, GreenCButtonincomingCall[playerid], 1);

	ContactNameTD[playerid] = CreatePlayerTextDraw(playerid, 572.000, 211.000, "Angga Kairi");
	PlayerTextDrawLetterSize(playerid, ContactNameTD[playerid], 0.180, 0.898);
	PlayerTextDrawAlignment(playerid, ContactNameTD[playerid], 2);
	PlayerTextDrawColor(playerid, ContactNameTD[playerid], -1);
	PlayerTextDrawSetShadow(playerid, ContactNameTD[playerid], 0);
	PlayerTextDrawSetOutline(playerid, ContactNameTD[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, ContactNameTD[playerid], 150);
	PlayerTextDrawFont(playerid, ContactNameTD[playerid], 1);
	PlayerTextDrawSetProportional(playerid, ContactNameTD[playerid], 1);

	StatusDialingTD[playerid] = CreatePlayerTextDraw(playerid, 574.000, 263.000, "Ringing");
	PlayerTextDrawLetterSize(playerid, StatusDialingTD[playerid], 0.180, 0.998);
	PlayerTextDrawAlignment(playerid, StatusDialingTD[playerid], 2);
	PlayerTextDrawColor(playerid, StatusDialingTD[playerid], -1);
	PlayerTextDrawSetShadow(playerid, StatusDialingTD[playerid], 0);
	PlayerTextDrawSetOutline(playerid, StatusDialingTD[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, StatusDialingTD[playerid], 150);
	PlayerTextDrawFont(playerid, StatusDialingTD[playerid], 1);
	PlayerTextDrawSetProportional(playerid, StatusDialingTD[playerid], 1);

	RedButtonoutComingCall[playerid] = CreatePlayerTextDraw(playerid, 559.000, 340.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, RedButtonoutComingCall[playerid], 30.000, 31.000);
	PlayerTextDrawAlignment(playerid, RedButtonoutComingCall[playerid], 1);
	PlayerTextDrawColor(playerid, RedButtonoutComingCall[playerid], -602653441);
	PlayerTextDrawSetShadow(playerid, RedButtonoutComingCall[playerid], 0);
	PlayerTextDrawSetOutline(playerid, RedButtonoutComingCall[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, RedButtonoutComingCall[playerid], 255);
	PlayerTextDrawFont(playerid, RedButtonoutComingCall[playerid], 4);
	PlayerTextDrawSetProportional(playerid, RedButtonoutComingCall[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, RedButtonoutComingCall[playerid], 1);

	RedCButtonoutComingCall[playerid] = CreatePlayerTextDraw(playerid, 578.000, 346.000, "C");
	PlayerTextDrawLetterSize(playerid, RedCButtonoutComingCall[playerid], -0.309, 1.899);
	PlayerTextDrawAlignment(playerid, RedCButtonoutComingCall[playerid], 1);
	PlayerTextDrawColor(playerid, RedCButtonoutComingCall[playerid], -1);
	PlayerTextDrawSetShadow(playerid, RedCButtonoutComingCall[playerid], 0);
	PlayerTextDrawSetOutline(playerid, RedCButtonoutComingCall[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, RedCButtonoutComingCall[playerid], 150);
	PlayerTextDrawFont(playerid, RedCButtonoutComingCall[playerid], 1);
	PlayerTextDrawSetProportional(playerid, RedCButtonoutComingCall[playerid], 1);

	//twitter
	HandphoneTwitter[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][0], 1);

	HandphoneTwitter[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][1], 1);

	HandphoneTwitter[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][2], 1);

	HandphoneTwitter[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][3], 1);

	HandphoneTwitter[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][4], 1);

	HandphoneTwitter[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][5], 1);

	HandphoneTwitter[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][6], 1);

	HandphoneTwitter[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][7], 1);

	HandphoneTwitter[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][8], 1);

	HandphoneTwitter[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][9], 1);

	HandphoneTwitter[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][10], 1);

	HandphoneTwitter[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][11], 1);

	HandphoneTwitter[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][12], 1);

	HandphoneTwitter[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTwitter[playerid][13], 1);

	HandphoneTwitter[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][14], 1);

	HandphoneTwitter[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][15], 1);

	HandphoneTwitter[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][16], 1);

	HandphoneTwitter[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][17], 1);

	HandphoneTwitter[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][18], 1);

	HandphoneTwitter[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][19], 1);

	HandphoneTwitter[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][20], 1);

	HandphoneTwitter[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][21], 1);

	HandphoneTwitter[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][22], 1);

	HandphoneTwitter[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][23], 1);

	HandphoneTwitter[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][24], 1);

	HandphoneTwitter[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][25], 1);

	HandphoneTwitter[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][26], 1);

	HandphoneTwitter[playerid][27] = CreatePlayerTextDraw(playerid, 534.000, 197.000, "Twitter");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][27], 0.218, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][27], 1);

	HandphoneTwitter[playerid][28] = CreatePlayerTextDraw(playerid, 604.000, 197.000, "+");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][28], 0.218, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][28], 1);

	HandphoneTwitter[playerid][29] = CreatePlayerTextDraw(playerid, 601.000, 196.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][29], 12.000, 13.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][29], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTwitter[playerid][29], 1);

	HandphoneTwitter[playerid][30] = CreatePlayerTextDraw(playerid, 539.000, 211.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][30], 68.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][30], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][30], 1);

	HandphoneTwitter[playerid][31] = CreatePlayerTextDraw(playerid, 532.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][31], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][31], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][31], 1);

	HandphoneTwitter[playerid][32] = CreatePlayerTextDraw(playerid, 600.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][32], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][32], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][32], 1);

	HandphoneTwitter[playerid][33] = CreatePlayerTextDraw(playerid, 539.000, 211.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][33], 5.000, 6.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][33], 1);

	HandphoneTwitter[playerid][34] = CreatePlayerTextDraw(playerid, 540.000, 212.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][34], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][34], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][34], 1);

	HandphoneTwitter[playerid][35] = CreatePlayerTextDraw(playerid, 544.000, 214.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][35], -0.167, 0.398);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][35], 1);

	HandphoneTwitter[playerid][36] = CreatePlayerTextDraw(playerid, 547.000, 211.000, "Search");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][36], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][36], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][36], 1);

	HandphoneTwitter[playerid][37] = CreatePlayerTextDraw(playerid, 535.000, 224.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][37], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][37], 1);

	HandphoneTwitter[playerid][38] = CreatePlayerTextDraw(playerid, 535.000, 259.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][38], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][38], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][38], 1);

	HandphoneTwitter[playerid][39] = CreatePlayerTextDraw(playerid, 535.000, 294.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][39], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][39], 1);

	HandphoneTwitter[playerid][40] = CreatePlayerTextDraw(playerid, 535.000, 328.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][40], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][40], 1);

	HandphoneTwitter[playerid][41] = CreatePlayerTextDraw(playerid, 535.000, 362.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][41], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][41], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][41], 1);

	HandphoneTwitter[playerid][42] = CreatePlayerTextDraw(playerid, 535.000, 232.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][42], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][42], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][42], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][42], 1);

	HandphoneTwitter[playerid][43] = CreatePlayerTextDraw(playerid, 535.000, 267.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][43], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][43], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][43], 1);

	HandphoneTwitter[playerid][44] = CreatePlayerTextDraw(playerid, 535.000, 301.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][44], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][44], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][44], 1);

	HandphoneTwitter[playerid][45] = CreatePlayerTextDraw(playerid, 535.000, 335.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][45], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][45], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][45], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][45], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][45], 1);

	HandphoneTwitter[playerid][46] = CreatePlayerTextDraw(playerid, 535.000, 369.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][46], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][46], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][46], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][46], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][46], 1);

	HandphoneTwitter[playerid][47] = CreatePlayerTextDraw(playerid, 537.000, 224.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][47], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][47], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][47], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][47], 1);

	HandphoneTwitter[playerid][48] = CreatePlayerTextDraw(playerid, 537.000, 259.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][48], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][48], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][48], 1);

	HandphoneTwitter[playerid][49] = CreatePlayerTextDraw(playerid, 537.000, 293.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][49], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][49], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][49], 1);

	HandphoneTwitter[playerid][50] = CreatePlayerTextDraw(playerid, 537.000, 327.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][50], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][50], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][50], 1);

	HandphoneTwitter[playerid][51] = CreatePlayerTextDraw(playerid, 537.000, 361.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][51], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][51], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][51], 1);

	HandphoneTwitter[playerid][52] = CreatePlayerTextDraw(playerid, 537.000, 235.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][52], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][52], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][52], -1);
	PlayerTextDrawUseBox(playerid, HandphoneTwitter[playerid][52], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneTwitter[playerid][52], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][52], 1);

	HandphoneTwitter[playerid][53] = CreatePlayerTextDraw(playerid, 537.000, 270.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][53], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][53], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][53], -1);
	PlayerTextDrawUseBox(playerid, HandphoneTwitter[playerid][53], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneTwitter[playerid][53], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][53], 1);

	HandphoneTwitter[playerid][54] = CreatePlayerTextDraw(playerid, 537.000, 306.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][54], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][54], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][54], -1);
	PlayerTextDrawUseBox(playerid, HandphoneTwitter[playerid][54], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneTwitter[playerid][54], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][54], 1);

	HandphoneTwitter[playerid][55] = CreatePlayerTextDraw(playerid, 537.000, 339.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][55], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][55], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][55], -1);
	PlayerTextDrawUseBox(playerid, HandphoneTwitter[playerid][55], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneTwitter[playerid][55], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][55], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][55], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][55], 1);

	HandphoneTwitter[playerid][56] = CreatePlayerTextDraw(playerid, 537.000, 373.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][56], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][56], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][56], -1);
	PlayerTextDrawUseBox(playerid, HandphoneTwitter[playerid][56], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneTwitter[playerid][56], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][56], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][56], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][56], 1);

	HandphoneTwitter[playerid][57] = CreatePlayerTextDraw(playerid, 604.000, 396.000, ">");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][57], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][57], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][57], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][57], 1);

	HandphoneTwitter[playerid][58] = CreatePlayerTextDraw(playerid, 538.000, 396.000, "<");
	PlayerTextDrawLetterSize(playerid, HandphoneTwitter[playerid][58], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][58], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][58], 150);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][58], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][58], 1);

	HandphoneTwitter[playerid][59] = CreatePlayerTextDraw(playerid, 601.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][59], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][59], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][59], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][59], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][59], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTwitter[playerid][59], 1);

	HandphoneTwitter[playerid][60] = CreatePlayerTextDraw(playerid, 535.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneTwitter[playerid][60], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneTwitter[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneTwitter[playerid][60], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneTwitter[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneTwitter[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneTwitter[playerid][60], 255);
	PlayerTextDrawFont(playerid, HandphoneTwitter[playerid][60], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneTwitter[playerid][60], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneTwitter[playerid][60], 1);

	//ads
	HandphoneAds[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][0], 1);

	HandphoneAds[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][1], 1);

	HandphoneAds[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][2], 1);

	HandphoneAds[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][3], 1);

	HandphoneAds[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][4], 1);

	HandphoneAds[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][5], 1);

	HandphoneAds[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][6], 1);

	HandphoneAds[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][7], 1);

	HandphoneAds[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][8], 1);

	HandphoneAds[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][9], 1);

	HandphoneAds[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][10], 1);

	HandphoneAds[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][11], 1);

	HandphoneAds[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][12], 1);

	HandphoneAds[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAds[playerid][13], 1);

	HandphoneAds[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][14], 1);

	HandphoneAds[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][15], 1);

	HandphoneAds[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][16], 1);

	HandphoneAds[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][17], 1);

	HandphoneAds[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][18], 1);

	HandphoneAds[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][19], 1);

	HandphoneAds[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][20], 1);

	HandphoneAds[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][21], 1);

	HandphoneAds[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][22], 1);

	HandphoneAds[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][23], 1);

	HandphoneAds[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][24], 1);

	HandphoneAds[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][25], 1);

	HandphoneAds[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][26], 1);

	HandphoneAds[playerid][27] = CreatePlayerTextDraw(playerid, 534.000, 197.000, "Ads");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][27], 0.217, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][27], 1);

	HandphoneAds[playerid][28] = CreatePlayerTextDraw(playerid, 604.000, 197.000, "+");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][28], 0.217, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][28], 1);

	HandphoneAds[playerid][29] = CreatePlayerTextDraw(playerid, 601.000, 196.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][29], 12.000, 13.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][29], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAds[playerid][29], 1);

	HandphoneAds[playerid][30] = CreatePlayerTextDraw(playerid, 539.000, 211.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][30], 68.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][30], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][30], 1);

	HandphoneAds[playerid][31] = CreatePlayerTextDraw(playerid, 532.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][31], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][31], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][31], 1);

	HandphoneAds[playerid][32] = CreatePlayerTextDraw(playerid, 600.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][32], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][32], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][32], 1);

	HandphoneAds[playerid][33] = CreatePlayerTextDraw(playerid, 539.000, 211.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][33], 5.000, 6.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][33], 1);

	HandphoneAds[playerid][34] = CreatePlayerTextDraw(playerid, 540.000, 212.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][34], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][34], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][34], 1);

	HandphoneAds[playerid][35] = CreatePlayerTextDraw(playerid, 544.000, 214.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][35], -0.166, 0.398);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][35], 1);

	HandphoneAds[playerid][36] = CreatePlayerTextDraw(playerid, 547.000, 211.000, "Search");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][36], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][36], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][36], 1);

	HandphoneAds[playerid][37] = CreatePlayerTextDraw(playerid, 535.000, 224.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][37], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][37], 1);

	HandphoneAds[playerid][38] = CreatePlayerTextDraw(playerid, 535.000, 259.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][38], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][38], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][38], 1);

	HandphoneAds[playerid][39] = CreatePlayerTextDraw(playerid, 535.000, 294.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][39], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][39], 1);

	HandphoneAds[playerid][40] = CreatePlayerTextDraw(playerid, 535.000, 328.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][40], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][40], 1);

	HandphoneAds[playerid][41] = CreatePlayerTextDraw(playerid, 535.000, 362.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][41], 75.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][41], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][41], 1);

	HandphoneAds[playerid][42] = CreatePlayerTextDraw(playerid, 535.000, 232.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][42], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][42], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][42], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][42], 1);

	HandphoneAds[playerid][43] = CreatePlayerTextDraw(playerid, 535.000, 267.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][43], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][43], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][43], 1);

	HandphoneAds[playerid][44] = CreatePlayerTextDraw(playerid, 535.000, 301.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][44], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][44], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][44], 1);

	HandphoneAds[playerid][45] = CreatePlayerTextDraw(playerid, 535.000, 335.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][45], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][45], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][45], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][45], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][45], 1);

	HandphoneAds[playerid][46] = CreatePlayerTextDraw(playerid, 535.000, 369.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][46], 75.000, 24.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][46], -5963521);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][46], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][46], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][46], 1);

	HandphoneAds[playerid][47] = CreatePlayerTextDraw(playerid, 537.000, 225.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][47], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][47], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][47], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][47], 1);

	HandphoneAds[playerid][48] = CreatePlayerTextDraw(playerid, 537.000, 260.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][48], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][48], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][48], 1);

	HandphoneAds[playerid][49] = CreatePlayerTextDraw(playerid, 537.000, 294.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][49], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][49], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][49], 1);

	HandphoneAds[playerid][50] = CreatePlayerTextDraw(playerid, 537.000, 328.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][50], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][50], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][50], 1);

	HandphoneAds[playerid][51] = CreatePlayerTextDraw(playerid, 537.000, 362.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][51], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][51], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][51], 1);

	HandphoneAds[playerid][52] = CreatePlayerTextDraw(playerid, 537.000, 235.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][52], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][52], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][52], -1);
	PlayerTextDrawUseBox(playerid, HandphoneAds[playerid][52], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneAds[playerid][52], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][52], 1);

	HandphoneAds[playerid][53] = CreatePlayerTextDraw(playerid, 537.000, 270.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][53], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][53], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][53], -1);
	PlayerTextDrawUseBox(playerid, HandphoneAds[playerid][53], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneAds[playerid][53], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][53], 1);

	HandphoneAds[playerid][54] = CreatePlayerTextDraw(playerid, 537.000, 306.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][54], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][54], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][54], -1);
	PlayerTextDrawUseBox(playerid, HandphoneAds[playerid][54], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneAds[playerid][54], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][54], 1);

	HandphoneAds[playerid][55] = CreatePlayerTextDraw(playerid, 537.000, 339.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][55], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][55], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][55], -1);
	PlayerTextDrawUseBox(playerid, HandphoneAds[playerid][55], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneAds[playerid][55], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][55], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][55], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][55], 1);

	HandphoneAds[playerid][56] = CreatePlayerTextDraw(playerid, 537.000, 373.000, "Hallo Teman Teman, Pada dimana nih semuanya? Saya ga di ajak nih?");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][56], 0.118, 0.898);
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][56], 608.000, 0.000);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][56], -1);
	PlayerTextDrawUseBox(playerid, HandphoneAds[playerid][56], 1);
	PlayerTextDrawBoxColor(playerid, HandphoneAds[playerid][56], 0);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][56], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][56], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][56], 1);

	HandphoneAds[playerid][57] = CreatePlayerTextDraw(playerid, 604.000, 396.000, ">");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][57], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][57], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][57], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][57], 1);

	HandphoneAds[playerid][58] = CreatePlayerTextDraw(playerid, 538.000, 396.000, "<");
	PlayerTextDrawLetterSize(playerid, HandphoneAds[playerid][58], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][58], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][58], 150);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][58], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][58], 1);

	HandphoneAds[playerid][59] = CreatePlayerTextDraw(playerid, 601.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][59], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][59], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][59], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][59], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][59], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAds[playerid][59], 1);

	HandphoneAds[playerid][60] = CreatePlayerTextDraw(playerid, 535.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneAds[playerid][60], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneAds[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneAds[playerid][60], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneAds[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneAds[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneAds[playerid][60], 255);
	PlayerTextDrawFont(playerid, HandphoneAds[playerid][60], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneAds[playerid][60], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneAds[playerid][60], 1);
	//Contact
	HandphoneKontak[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][0], 1);

	HandphoneKontak[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][1], 1);

	HandphoneKontak[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][2], 1);

	HandphoneKontak[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][3], 1);

	HandphoneKontak[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][4], 1);

	HandphoneKontak[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][5], 1);

	HandphoneKontak[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][6], 1);

	HandphoneKontak[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][7], 1);

	HandphoneKontak[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][8], 1);

	HandphoneKontak[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][9], 1);

	HandphoneKontak[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][10], 1);

	HandphoneKontak[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][11], 1);

	HandphoneKontak[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][12], 1);

	HandphoneKontak[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][13], 1);

	HandphoneKontak[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][14], 1);

	HandphoneKontak[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][15], 1);

	HandphoneKontak[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][16], 1);

	HandphoneKontak[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][17], 1);

	HandphoneKontak[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][18], 1);

	HandphoneKontak[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][19], 1);

	HandphoneKontak[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][20], 1);

	HandphoneKontak[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][21], 1);

	HandphoneKontak[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][22], 1);

	HandphoneKontak[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][23], 1);

	HandphoneKontak[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][24], 1);

	HandphoneKontak[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][25], 1);

	HandphoneKontak[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][26], 1);

	HandphoneKontak[playerid][27] = CreatePlayerTextDraw(playerid, 534.000, 197.000, "Contacts");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][27], 0.217, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][27], 1);

	HandphoneKontak[playerid][28] = CreatePlayerTextDraw(playerid, 604.000, 197.000, "+");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][28], 0.217, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][28], 1);

	HandphoneKontak[playerid][29] = CreatePlayerTextDraw(playerid, 601.000, 196.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][29], 12.000, 13.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][29], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][29], 1);

	HandphoneKontak[playerid][30] = CreatePlayerTextDraw(playerid, 539.000, 211.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][30], 68.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][30], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][30], 1);

	HandphoneKontak[playerid][31] = CreatePlayerTextDraw(playerid, 532.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][31], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][31], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][31], 1);

	HandphoneKontak[playerid][32] = CreatePlayerTextDraw(playerid, 600.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][32], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][32], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][32], 1);

	HandphoneKontak[playerid][33] = CreatePlayerTextDraw(playerid, 539.000, 211.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][33], 5.000, 6.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][33], 1);

	HandphoneKontak[playerid][34] = CreatePlayerTextDraw(playerid, 540.000, 212.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][34], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][34], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][34], 1);

	HandphoneKontak[playerid][35] = CreatePlayerTextDraw(playerid, 544.000, 214.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][35], -0.166, 0.398);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][35], 1);

	HandphoneKontak[playerid][36] = CreatePlayerTextDraw(playerid, 547.000, 211.000, "Search");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][36], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][36], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][36], 1);

	HandphoneKontak[playerid][37] = CreatePlayerTextDraw(playerid, 604.000, 396.000, ">");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][37], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][37], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][37], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][37], 1);

	HandphoneKontak[playerid][38] = CreatePlayerTextDraw(playerid, 538.000, 396.000, "<");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][38], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][38], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][38], 1);

	HandphoneKontak[playerid][39] = CreatePlayerTextDraw(playerid, 601.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][39], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][39], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][39], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][39], 1);

	HandphoneKontak[playerid][40] = CreatePlayerTextDraw(playerid, 535.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][40], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][40], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][40], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][40], 1);

	HandphoneKontak[playerid][41] = CreatePlayerTextDraw(playerid, 535.000, 224.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][41], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][41], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][41], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][41], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][41], 1);

	HandphoneKontak[playerid][42] = CreatePlayerTextDraw(playerid, 535.000, 248.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][42], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][42], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][42], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][42], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][42], 1);

	HandphoneKontak[playerid][43] = CreatePlayerTextDraw(playerid, 535.000, 272.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][43], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][43], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][43], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][43], 1);

	HandphoneKontak[playerid][44] = CreatePlayerTextDraw(playerid, 535.000, 296.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][44], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][44], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][44], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][44], 1);

	HandphoneKontak[playerid][45] = CreatePlayerTextDraw(playerid, 535.000, 320.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][45], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][45], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][45], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][45], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][45], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][45], 1);

	HandphoneKontak[playerid][46] = CreatePlayerTextDraw(playerid, 535.000, 344.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][46], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][46], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][46], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][46], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][46], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][46], 1);

	HandphoneKontak[playerid][47] = CreatePlayerTextDraw(playerid, 535.000, 369.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][47], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][47], -602653441);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][47], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][47], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][47], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneKontak[playerid][47], 1);

	HandphoneKontak[playerid][48] = CreatePlayerTextDraw(playerid, 599.000, 241.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][48], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][48], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][48], 1);

	HandphoneKontak[playerid][49] = CreatePlayerTextDraw(playerid, 599.000, 265.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][49], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][49], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][49], 1);

	HandphoneKontak[playerid][50] = CreatePlayerTextDraw(playerid, 599.000, 289.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][50], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][50], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][50], 1);

	HandphoneKontak[playerid][51] = CreatePlayerTextDraw(playerid, 599.000, 313.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][51], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][51], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][51], 1);

	HandphoneKontak[playerid][52] = CreatePlayerTextDraw(playerid, 599.000, 337.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][52], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][52], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][52], 1);

	HandphoneKontak[playerid][53] = CreatePlayerTextDraw(playerid, 599.000, 361.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][53], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][53], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][53], 1);

	HandphoneKontak[playerid][54] = CreatePlayerTextDraw(playerid, 599.000, 386.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][54], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][54], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][54], 1);

	HandphoneKontak[playerid][55] = CreatePlayerTextDraw(playerid, 536.000, 225.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][55], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][55], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][55], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][55], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][55], 1);

	HandphoneKontak[playerid][56] = CreatePlayerTextDraw(playerid, 536.000, 249.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][56], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][56], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][56], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][56], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][56], 1);

	HandphoneKontak[playerid][57] = CreatePlayerTextDraw(playerid, 536.000, 273.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][57], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][57], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][57], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][57], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][57], 1);

	HandphoneKontak[playerid][58] = CreatePlayerTextDraw(playerid, 536.000, 297.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][58], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][58], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][58], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][58], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][58], 1);

	HandphoneKontak[playerid][59] = CreatePlayerTextDraw(playerid, 536.000, 321.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][59], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][59], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][59], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][59], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][59], 1);

	HandphoneKontak[playerid][60] = CreatePlayerTextDraw(playerid, 536.000, 345.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][60], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][60], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][60], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][60], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][60], 1);

	HandphoneKontak[playerid][61] = CreatePlayerTextDraw(playerid, 536.000, 370.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][61], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][61], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][61], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][61], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][61], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][61], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][61], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][61], 1);

	HandphoneKontak[playerid][62] = CreatePlayerTextDraw(playerid, 541.000, 230.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][62], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][62], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][62], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][62], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][62], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][62], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][62], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][62], 1);

	HandphoneKontak[playerid][63] = CreatePlayerTextDraw(playerid, 541.000, 254.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][63], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][63], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][63], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][63], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][63], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][63], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][63], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][63], 1);

	HandphoneKontak[playerid][64] = CreatePlayerTextDraw(playerid, 541.000, 278.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][64], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][64], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][64], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][64], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][64], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][64], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][64], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][64], 1);

	HandphoneKontak[playerid][65] = CreatePlayerTextDraw(playerid, 541.000, 302.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][65], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][65], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][65], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][65], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][65], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][65], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][65], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][65], 1);

	HandphoneKontak[playerid][66] = CreatePlayerTextDraw(playerid, 541.000, 326.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][66], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][66], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][66], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][66], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][66], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][66], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][66], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][66], 1);

	HandphoneKontak[playerid][67] = CreatePlayerTextDraw(playerid, 541.000, 350.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][67], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][67], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][67], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][67], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][67], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][67], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][67], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][67], 1);

	HandphoneKontak[playerid][68] = CreatePlayerTextDraw(playerid, 541.000, 375.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][68], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][68], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][68], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][68], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][68], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][68], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][68], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][68], 1);

	HandphoneKontak[playerid][69] = CreatePlayerTextDraw(playerid, 540.000, 234.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][69], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][69], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][69], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][69], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][69], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][69], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][69], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][69], 1);

	HandphoneKontak[playerid][70] = CreatePlayerTextDraw(playerid, 540.000, 258.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][70], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][70], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][70], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][70], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][70], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][70], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][70], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][70], 1);

	HandphoneKontak[playerid][71] = CreatePlayerTextDraw(playerid, 540.000, 282.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][71], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][71], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][71], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][71], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][71], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][71], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][71], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][71], 1);

	HandphoneKontak[playerid][72] = CreatePlayerTextDraw(playerid, 540.000, 306.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][72], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][72], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][72], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][72], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][72], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][72], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][72], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][72], 1);

	HandphoneKontak[playerid][73] = CreatePlayerTextDraw(playerid, 540.000, 330.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][73], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][73], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][73], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][73], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][73], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][73], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][73], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][73], 1);

	HandphoneKontak[playerid][74] = CreatePlayerTextDraw(playerid, 540.000, 354.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][74], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][74], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][74], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][74], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][74], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][74], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][74], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][74], 1);

	HandphoneKontak[playerid][75] = CreatePlayerTextDraw(playerid, 540.000, 379.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneKontak[playerid][75], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][75], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][75], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][75], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][75], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][75], 255);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][75], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][75], 1);

	HandphoneKontak[playerid][76] = CreatePlayerTextDraw(playerid, 551.000, 227.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][76], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][76], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][76], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][76], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][76], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][76], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][76], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][76], 1);

	HandphoneKontak[playerid][77] = CreatePlayerTextDraw(playerid, 551.000, 252.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][77], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][77], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][77], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][77], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][77], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][77], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][77], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][77], 1);

	HandphoneKontak[playerid][78] = CreatePlayerTextDraw(playerid, 551.000, 276.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][78], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][78], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][78], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][78], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][78], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][78], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][78], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][78], 1);

	HandphoneKontak[playerid][79] = CreatePlayerTextDraw(playerid, 551.000, 300.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][79], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][79], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][79], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][79], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][79], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][79], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][79], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][79], 1);

	HandphoneKontak[playerid][80] = CreatePlayerTextDraw(playerid, 551.000, 324.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][80], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][80], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][80], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][80], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][80], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][80], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][80], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][80], 1);

	HandphoneKontak[playerid][81] = CreatePlayerTextDraw(playerid, 551.000, 348.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][81], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][81], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][81], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][81], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][81], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][81], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][81], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][81], 1);

	HandphoneKontak[playerid][82] = CreatePlayerTextDraw(playerid, 551.000, 372.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneKontak[playerid][82], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneKontak[playerid][82], 1);
	PlayerTextDrawColor(playerid, HandphoneKontak[playerid][82], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneKontak[playerid][82], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneKontak[playerid][82], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneKontak[playerid][82], 150);
	PlayerTextDrawFont(playerid, HandphoneKontak[playerid][82], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneKontak[playerid][82], 1);
	//whatsapp
	HandphoneWhatsapp[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][0], 1);

	HandphoneWhatsapp[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][1], 1);

	HandphoneWhatsapp[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][2], 1);

	HandphoneWhatsapp[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][3], 1);

	HandphoneWhatsapp[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][4], 1);

	HandphoneWhatsapp[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][5], 1);

	HandphoneWhatsapp[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][6], 1);

	HandphoneWhatsapp[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][7], 1);

	HandphoneWhatsapp[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][8], 1);

	HandphoneWhatsapp[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][9], 1);

	HandphoneWhatsapp[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][10], 1);

	HandphoneWhatsapp[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][11], 1);

	HandphoneWhatsapp[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][12], 1);

	HandphoneWhatsapp[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][13], 1);

	HandphoneWhatsapp[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][14], 1);

	HandphoneWhatsapp[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][15], 1);

	HandphoneWhatsapp[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][16], 1);

	HandphoneWhatsapp[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][17], 1);

	HandphoneWhatsapp[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][18], 1);

	HandphoneWhatsapp[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][19], 1);

	HandphoneWhatsapp[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][20], 1);

	HandphoneWhatsapp[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][21], 1);

	HandphoneWhatsapp[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][22], 1);

	HandphoneWhatsapp[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][23], 1);

	HandphoneWhatsapp[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][24], 1);

	HandphoneWhatsapp[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][25], 1);

	HandphoneWhatsapp[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][26], 1);

	HandphoneWhatsapp[playerid][27] = CreatePlayerTextDraw(playerid, 534.000, 197.000, "Whatsapp");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][27], 0.216, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][27], 1);

	HandphoneWhatsapp[playerid][28] = CreatePlayerTextDraw(playerid, 604.000, 197.000, "+");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][28], 0.216, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][28], 1);

	HandphoneWhatsapp[playerid][29] = CreatePlayerTextDraw(playerid, 601.000, 196.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][29], 12.000, 13.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][29], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][29], 1);

	HandphoneWhatsapp[playerid][30] = CreatePlayerTextDraw(playerid, 539.000, 211.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][30], 68.000, 8.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][30], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][30], 1);

	HandphoneWhatsapp[playerid][31] = CreatePlayerTextDraw(playerid, 532.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][31], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][31], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][31], 1);

	HandphoneWhatsapp[playerid][32] = CreatePlayerTextDraw(playerid, 600.000, 209.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][32], 14.000, 13.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][32], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][32], 1);

	HandphoneWhatsapp[playerid][33] = CreatePlayerTextDraw(playerid, 539.000, 211.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][33], 5.000, 6.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][33], 1);

	HandphoneWhatsapp[playerid][34] = CreatePlayerTextDraw(playerid, 540.000, 212.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][34], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][34], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][34], 1);

	HandphoneWhatsapp[playerid][35] = CreatePlayerTextDraw(playerid, 544.000, 214.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][35], -0.165, 0.398);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][35], 1);

	HandphoneWhatsapp[playerid][36] = CreatePlayerTextDraw(playerid, 547.000, 211.000, "Search");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][36], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][36], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][36], 1);

	HandphoneWhatsapp[playerid][37] = CreatePlayerTextDraw(playerid, 604.000, 396.000, ">");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][37], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][37], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][37], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][37], 1);

	HandphoneWhatsapp[playerid][38] = CreatePlayerTextDraw(playerid, 538.000, 396.000, "<");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][38], 0.140, 1.399);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][38], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][38], 1);

	HandphoneWhatsapp[playerid][39] = CreatePlayerTextDraw(playerid, 601.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][39], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][39], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][39], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][39], 1);

	HandphoneWhatsapp[playerid][40] = CreatePlayerTextDraw(playerid, 535.000, 397.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][40], 9.000, 10.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][40], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][40], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][40], 1);

	HandphoneWhatsapp[playerid][41] = CreatePlayerTextDraw(playerid, 535.000, 224.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][41], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][41], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][41], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][41], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][41], 1);

	HandphoneWhatsapp[playerid][42] = CreatePlayerTextDraw(playerid, 535.000, 248.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][42], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][42], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][42], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][42], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][42], 1);

	HandphoneWhatsapp[playerid][43] = CreatePlayerTextDraw(playerid, 535.000, 272.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][43], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][43], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][43], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][43], 1);

	HandphoneWhatsapp[playerid][44] = CreatePlayerTextDraw(playerid, 535.000, 296.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][44], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][44], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][44], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][44], 1);

	HandphoneWhatsapp[playerid][45] = CreatePlayerTextDraw(playerid, 535.000, 320.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][45], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][45], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][45], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][45], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][45], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][45], 1);

	HandphoneWhatsapp[playerid][46] = CreatePlayerTextDraw(playerid, 535.000, 344.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][46], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][46], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][46], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][46], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][46], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][46], 1);

	HandphoneWhatsapp[playerid][47] = CreatePlayerTextDraw(playerid, 535.000, 369.298, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][47], 77.000, 22.500);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][47], 1211993087);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][47], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][47], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][47], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneWhatsapp[playerid][47], 1);

	HandphoneWhatsapp[playerid][48] = CreatePlayerTextDraw(playerid, 599.000, 241.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][48], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][48], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][48], 1);

	HandphoneWhatsapp[playerid][49] = CreatePlayerTextDraw(playerid, 599.000, 265.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][49], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][49], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][49], 1);

	HandphoneWhatsapp[playerid][50] = CreatePlayerTextDraw(playerid, 599.000, 289.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][50], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][50], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][50], 1);

	HandphoneWhatsapp[playerid][51] = CreatePlayerTextDraw(playerid, 599.000, 313.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][51], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][51], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][51], 1);

	HandphoneWhatsapp[playerid][52] = CreatePlayerTextDraw(playerid, 599.000, 337.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][52], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][52], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][52], 1);

	HandphoneWhatsapp[playerid][53] = CreatePlayerTextDraw(playerid, 599.000, 361.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][53], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][53], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][53], 1);

	HandphoneWhatsapp[playerid][54] = CreatePlayerTextDraw(playerid, 599.000, 386.000, "Online");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][54], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][54], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][54], 1);

	HandphoneWhatsapp[playerid][55] = CreatePlayerTextDraw(playerid, 536.000, 225.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][55], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][55], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][55], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][55], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][55], 1);

	HandphoneWhatsapp[playerid][56] = CreatePlayerTextDraw(playerid, 536.000, 249.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][56], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][56], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][56], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][56], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][56], 1);

	HandphoneWhatsapp[playerid][57] = CreatePlayerTextDraw(playerid, 536.000, 273.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][57], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][57], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][57], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][57], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][57], 1);

	HandphoneWhatsapp[playerid][58] = CreatePlayerTextDraw(playerid, 536.000, 297.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][58], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][58], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][58], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][58], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][58], 1);

	HandphoneWhatsapp[playerid][59] = CreatePlayerTextDraw(playerid, 536.000, 321.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][59], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][59], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][59], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][59], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][59], 1);

	HandphoneWhatsapp[playerid][60] = CreatePlayerTextDraw(playerid, 536.000, 345.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][60], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][60], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][60], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][60], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][60], 1);

	HandphoneWhatsapp[playerid][61] = CreatePlayerTextDraw(playerid, 536.000, 370.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][61], 14.000, 19.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][61], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][61], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][61], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][61], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][61], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][61], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][61], 1);

	HandphoneWhatsapp[playerid][62] = CreatePlayerTextDraw(playerid, 541.000, 230.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][62], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][62], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][62], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][62], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][62], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][62], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][62], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][62], 1);

	HandphoneWhatsapp[playerid][63] = CreatePlayerTextDraw(playerid, 541.000, 254.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][63], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][63], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][63], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][63], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][63], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][63], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][63], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][63], 1);

	HandphoneWhatsapp[playerid][64] = CreatePlayerTextDraw(playerid, 541.000, 278.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][64], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][64], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][64], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][64], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][64], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][64], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][64], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][64], 1);

	HandphoneWhatsapp[playerid][65] = CreatePlayerTextDraw(playerid, 541.000, 302.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][65], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][65], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][65], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][65], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][65], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][65], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][65], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][65], 1);

	HandphoneWhatsapp[playerid][66] = CreatePlayerTextDraw(playerid, 541.000, 326.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][66], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][66], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][66], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][66], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][66], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][66], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][66], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][66], 1);

	HandphoneWhatsapp[playerid][67] = CreatePlayerTextDraw(playerid, 541.000, 350.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][67], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][67], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][67], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][67], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][67], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][67], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][67], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][67], 1);

	HandphoneWhatsapp[playerid][68] = CreatePlayerTextDraw(playerid, 541.000, 375.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][68], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][68], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][68], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][68], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][68], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][68], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][68], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][68], 1);

	HandphoneWhatsapp[playerid][69] = CreatePlayerTextDraw(playerid, 540.000, 234.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][69], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][69], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][69], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][69], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][69], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][69], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][69], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][69], 1);

	HandphoneWhatsapp[playerid][70] = CreatePlayerTextDraw(playerid, 540.000, 258.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][70], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][70], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][70], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][70], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][70], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][70], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][70], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][70], 1);

	HandphoneWhatsapp[playerid][71] = CreatePlayerTextDraw(playerid, 540.000, 282.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][71], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][71], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][71], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][71], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][71], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][71], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][71], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][71], 1);

	HandphoneWhatsapp[playerid][72] = CreatePlayerTextDraw(playerid, 540.000, 306.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][72], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][72], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][72], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][72], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][72], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][72], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][72], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][72], 1);

	HandphoneWhatsapp[playerid][73] = CreatePlayerTextDraw(playerid, 540.000, 330.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][73], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][73], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][73], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][73], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][73], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][73], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][73], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][73], 1);

	HandphoneWhatsapp[playerid][74] = CreatePlayerTextDraw(playerid, 540.000, 354.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][74], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][74], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][74], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][74], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][74], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][74], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][74], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][74], 1);

	HandphoneWhatsapp[playerid][75] = CreatePlayerTextDraw(playerid, 540.000, 379.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneWhatsapp[playerid][75], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][75], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][75], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][75], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][75], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][75], 255);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][75], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][75], 1);

	HandphoneWhatsapp[playerid][76] = CreatePlayerTextDraw(playerid, 551.000, 227.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][76], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][76], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][76], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][76], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][76], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][76], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][76], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][76], 1);

	HandphoneWhatsapp[playerid][77] = CreatePlayerTextDraw(playerid, 551.000, 252.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][77], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][77], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][77], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][77], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][77], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][77], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][77], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][77], 1);

	HandphoneWhatsapp[playerid][78] = CreatePlayerTextDraw(playerid, 551.000, 276.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][78], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][78], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][78], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][78], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][78], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][78], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][78], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][78], 1);

	HandphoneWhatsapp[playerid][79] = CreatePlayerTextDraw(playerid, 551.000, 300.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][79], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][79], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][79], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][79], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][79], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][79], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][79], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][79], 1);

	HandphoneWhatsapp[playerid][80] = CreatePlayerTextDraw(playerid, 551.000, 324.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][80], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][80], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][80], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][80], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][80], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][80], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][80], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][80], 1);

	HandphoneWhatsapp[playerid][81] = CreatePlayerTextDraw(playerid, 551.000, 348.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][81], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][81], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][81], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][81], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][81], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][81], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][81], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][81], 1);

	HandphoneWhatsapp[playerid][82] = CreatePlayerTextDraw(playerid, 551.000, 372.000, "Angga Ali");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][82], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][82], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][82], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][82], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][82], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][82], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][82], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][82], 1);

	HandphoneWhatsapp[playerid][83] = CreatePlayerTextDraw(playerid, 551.000, 235.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][83], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][83], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][83], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][83], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][83], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][83], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][83], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][83], 1);

	HandphoneWhatsapp[playerid][84] = CreatePlayerTextDraw(playerid, 551.000, 260.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][84], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][84], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][84], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][84], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][84], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][84], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][84], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][84], 1);

	HandphoneWhatsapp[playerid][85] = CreatePlayerTextDraw(playerid, 551.000, 284.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][85], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][85], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][85], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][85], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][85], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][85], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][85], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][85], 1);

	HandphoneWhatsapp[playerid][86] = CreatePlayerTextDraw(playerid, 551.000, 308.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][86], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][86], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][86], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][86], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][86], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][86], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][86], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][86], 1);

	HandphoneWhatsapp[playerid][87] = CreatePlayerTextDraw(playerid, 551.000, 332.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][87], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][87], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][87], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][87], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][87], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][87], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][87], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][87], 1);

	HandphoneWhatsapp[playerid][88] = CreatePlayerTextDraw(playerid, 551.000, 356.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][88], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][88], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][88], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][88], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][88], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][88], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][88], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][88], 1);

	HandphoneWhatsapp[playerid][89] = CreatePlayerTextDraw(playerid, 551.000, 380.000, "2 Unread");
	PlayerTextDrawLetterSize(playerid, HandphoneWhatsapp[playerid][89], 0.078, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneWhatsapp[playerid][89], 1);
	PlayerTextDrawColor(playerid, HandphoneWhatsapp[playerid][89], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneWhatsapp[playerid][89], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneWhatsapp[playerid][89], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneWhatsapp[playerid][89], 150);
	PlayerTextDrawFont(playerid, HandphoneWhatsapp[playerid][89], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneWhatsapp[playerid][89], 1);
	//menu vehicle
	HandphoneMenuVehicle[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][0], 1);

	HandphoneMenuVehicle[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][1], 1);

	HandphoneMenuVehicle[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][2], 1);

	HandphoneMenuVehicle[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][3], 1);

	HandphoneMenuVehicle[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][4], 1);

	HandphoneMenuVehicle[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][5], 1);

	HandphoneMenuVehicle[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][6], 1);

	HandphoneMenuVehicle[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][7], 1);

	HandphoneMenuVehicle[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][8], 1);

	HandphoneMenuVehicle[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][9], 1);

	HandphoneMenuVehicle[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][10], 1);

	HandphoneMenuVehicle[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][11], 1);

	HandphoneMenuVehicle[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][12], 1);

	HandphoneMenuVehicle[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuVehicle[playerid][13], 1);

	HandphoneMenuVehicle[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][14], 1);

	HandphoneMenuVehicle[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][15], 1);

	HandphoneMenuVehicle[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][16], 1);

	HandphoneMenuVehicle[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][17], 1);

	HandphoneMenuVehicle[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][18], 1);

	HandphoneMenuVehicle[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][19], 1);

	HandphoneMenuVehicle[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][20], 1);

	HandphoneMenuVehicle[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][21], 1);

	HandphoneMenuVehicle[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][22], 1);

	HandphoneMenuVehicle[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][23], 1);

	HandphoneMenuVehicle[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][24], 1);

	HandphoneMenuVehicle[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][25], 1);

	HandphoneMenuVehicle[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][26], 1);

	HandphoneMenuVehicle[playerid][27] = CreatePlayerTextDraw(playerid, 532.000, 201.000, "Garage");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][27], 0.280, 1.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][27], 1);

	HandphoneMenuVehicle[playerid][28] = CreatePlayerTextDraw(playerid, 533.000, 224.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][28], 80.000, 37.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][28], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][28], 1);

	HandphoneMenuVehicle[playerid][29] = CreatePlayerTextDraw(playerid, 533.000, 266.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][29], 80.000, 37.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][29], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][29], 1);

	HandphoneMenuVehicle[playerid][30] = CreatePlayerTextDraw(playerid, 533.000, 308.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][30], 80.000, 37.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][30], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][30], 1);

	HandphoneMenuVehicle[playerid][31] = CreatePlayerTextDraw(playerid, 533.000, 350.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][31], 80.000, 37.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][31], 1887473919);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][31], 1);

	HandphoneMenuVehicle[playerid][32] = CreatePlayerTextDraw(playerid, 534.000, 234.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][32], 77.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][32], 1);

	HandphoneMenuVehicle[playerid][33] = CreatePlayerTextDraw(playerid, 534.000, 278.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][33], 77.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][33], 1);

	HandphoneMenuVehicle[playerid][34] = CreatePlayerTextDraw(playerid, 534.000, 319.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][34], 77.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][34], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][34], 1);

	HandphoneMenuVehicle[playerid][35] = CreatePlayerTextDraw(playerid, 534.000, 361.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuVehicle[playerid][35], 77.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][35], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][35], 1);

	HandphoneMenuVehicle[playerid][36] = CreatePlayerTextDraw(playerid, 548.000, 224.000, "Vehicle Information");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][36], 0.150, 0.898);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][36], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][36], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][36], 1);

	HandphoneMenuVehicle[playerid][37] = CreatePlayerTextDraw(playerid, 548.000, 268.000, "Vehicle Information");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][37], 0.150, 0.898);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][37], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][37], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][37], 1);

	HandphoneMenuVehicle[playerid][38] = CreatePlayerTextDraw(playerid, 548.000, 309.000, "Vehicle Information");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][38], 0.150, 0.898);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][38], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][38], 1);

	HandphoneMenuVehicle[playerid][39] = CreatePlayerTextDraw(playerid, 548.000, 350.000, "Vehicle Information");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][39], 0.150, 0.898);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][39], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][39], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][39], 1);

	HandphoneMenuVehicle[playerid][40] = CreatePlayerTextDraw(playerid, 534.000, 236.000, "Vehicle:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][40], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][40], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][40], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][40], 1);

	HandphoneMenuVehicle[playerid][41] = CreatePlayerTextDraw(playerid, 534.000, 280.000, "Vehicle:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][41], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][41], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][41], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][41], 1);

	HandphoneMenuVehicle[playerid][42] = CreatePlayerTextDraw(playerid, 534.000, 321.000, "Vehicle:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][42], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][42], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][42], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][42], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][42], 1);

	HandphoneMenuVehicle[playerid][43] = CreatePlayerTextDraw(playerid, 534.000, 363.000, "Vehicle:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][43], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][43], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][43], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][43], 1);

	HandphoneMenuVehicle[playerid][44] = CreatePlayerTextDraw(playerid, 559.000, 236.000, "Sanchez");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][44], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][44], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][44], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][44], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][44], 1);

	HandphoneMenuVehicle[playerid][45] = CreatePlayerTextDraw(playerid, 559.000, 280.000, "Sanchez");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][45], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][45], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][45], 1);

	HandphoneMenuVehicle[playerid][46] = CreatePlayerTextDraw(playerid, 559.000, 321.000, "Sanchez");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][46], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][46], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][46], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][46], 1);

	HandphoneMenuVehicle[playerid][47] = CreatePlayerTextDraw(playerid, 559.000, 363.000, "Sanchez");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][47], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][47], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][47], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][47], 1);

	HandphoneMenuVehicle[playerid][48] = CreatePlayerTextDraw(playerid, 534.000, 244.000, "MD 0377 PD");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][48], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][48], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][48], 1);

	HandphoneMenuVehicle[playerid][49] = CreatePlayerTextDraw(playerid, 534.000, 287.000, "MD 0377 PD");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][49], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][49], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][49], 1);

	HandphoneMenuVehicle[playerid][50] = CreatePlayerTextDraw(playerid, 534.000, 328.000, "MD 0377 PD");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][50], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][50], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][50], 1);

	HandphoneMenuVehicle[playerid][51] = CreatePlayerTextDraw(playerid, 534.000, 370.000, "MD 0377 PD");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][51], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][51], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][51], 1);

	HandphoneMenuVehicle[playerid][52] = CreatePlayerTextDraw(playerid, 534.000, 251.000, "Status:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][52], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][52], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][52], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][52], 1);

	HandphoneMenuVehicle[playerid][53] = CreatePlayerTextDraw(playerid, 534.000, 294.000, "Status:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][53], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][53], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][53], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][53], 1);

	HandphoneMenuVehicle[playerid][54] = CreatePlayerTextDraw(playerid, 534.000, 335.000, "Status:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][54], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][54], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][54], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][54], 1);

	HandphoneMenuVehicle[playerid][55] = CreatePlayerTextDraw(playerid, 534.000, 377.000, "Status:");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][55], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][55], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][55], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][55], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][55], 1);

	HandphoneMenuVehicle[playerid][56] = CreatePlayerTextDraw(playerid, 549.000, 251.000, "Insurance");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][56], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][56], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][56], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][56], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][56], 1);

	HandphoneMenuVehicle[playerid][57] = CreatePlayerTextDraw(playerid, 549.000, 294.000, "Insurance");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][57], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][57], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][57], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][57], 1);

	HandphoneMenuVehicle[playerid][58] = CreatePlayerTextDraw(playerid, 549.000, 335.000, "Insurance");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][58], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][58], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][58], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][58], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][58], 1);

	HandphoneMenuVehicle[playerid][59] = CreatePlayerTextDraw(playerid, 549.000, 377.000, "Insurance");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][59], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][59], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][59], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][59], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][59], 1);

	HandphoneMenuVehicle[playerid][60] = CreatePlayerTextDraw(playerid, 607.000, 226.000, "V");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][60], 0.150, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][60], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][60], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][60], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][60], 1);

	HandphoneMenuVehicle[playerid][61] = CreatePlayerTextDraw(playerid, 607.000, 270.000, "V");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][61], 0.150, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][61], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][61], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][61], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][61], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][61], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][61], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][61], 1);

	HandphoneMenuVehicle[playerid][62] = CreatePlayerTextDraw(playerid, 607.000, 311.000, "V");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][62], 0.150, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][62], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][62], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][62], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][62], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][62], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][62], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][62], 1);

	HandphoneMenuVehicle[playerid][63] = CreatePlayerTextDraw(playerid, 607.000, 352.000, "V");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuVehicle[playerid][63], 0.150, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneMenuVehicle[playerid][63], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuVehicle[playerid][63], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuVehicle[playerid][63], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuVehicle[playerid][63], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuVehicle[playerid][63], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuVehicle[playerid][63], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuVehicle[playerid][63], 1);
	//mbanking
	HandphoneMbanking[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][0], 1);

	HandphoneMbanking[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][1], 1);

	HandphoneMbanking[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][2], 1);

	HandphoneMbanking[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][3], 1);

	HandphoneMbanking[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][4], 1);

	HandphoneMbanking[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][5], 1);

	HandphoneMbanking[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][6], 1);

	HandphoneMbanking[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][7], 1);

	HandphoneMbanking[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][8], 1);

	HandphoneMbanking[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][9], 1);

	HandphoneMbanking[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][10], 1);

	HandphoneMbanking[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][11], 1);

	HandphoneMbanking[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][12], 1);

	HandphoneMbanking[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMbanking[playerid][13], 1);

	HandphoneMbanking[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][14], 1);

	HandphoneMbanking[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][15], 1);

	HandphoneMbanking[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][16], 1);

	HandphoneMbanking[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][17], 1);

	HandphoneMbanking[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][18], 1);

	HandphoneMbanking[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][19], 1);

	HandphoneMbanking[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][20], 1);

	HandphoneMbanking[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][21], 1);

	HandphoneMbanking[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][22], 1);

	HandphoneMbanking[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][23], 1);

	HandphoneMbanking[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][24], 1);

	HandphoneMbanking[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][25], 1);

	HandphoneMbanking[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][26], 1);

	HandphoneMbanking[playerid][27] = CreatePlayerTextDraw(playerid, 534.000, 213.000, "Fl");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][27], 0.240, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][27], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][27], 1);

	HandphoneMbanking[playerid][28] = CreatePlayerTextDraw(playerid, 541.000, 213.000, "ee");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][28], 0.240, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][28], 2096890111);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][28], 1);

	HandphoneMbanking[playerid][29] = CreatePlayerTextDraw(playerid, 550.000, 213.000, "ca");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][29], 0.240, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][29], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][29], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][29], 1);

	HandphoneMbanking[playerid][30] = CreatePlayerTextDraw(playerid, 560.000, 213.000, "Bank");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][30], 0.220, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][30], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][30], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][30], 1);

	HandphoneMbanking[playerid][31] = CreatePlayerTextDraw(playerid, 535.000, 227.000, "Transfer your money with fleeca");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][31], 0.090, 0.599);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][31], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][31], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][31], 1);

	HandphoneMbanking[playerid][32] = CreatePlayerTextDraw(playerid, 536.000, 247.000, "My Total Balance");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][32], 0.140, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][32], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][32], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][32], 1);

	HandphoneMbanking[playerid][33] = CreatePlayerTextDraw(playerid, 537.000, 256.000, "$300.00");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][33], 0.129, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][33], 2096890111);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][33], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][33], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][33], 1);

	HandphoneMbanking[playerid][34] = CreatePlayerTextDraw(playerid, 535.000, 272.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][34], 13.000, 17.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][34], 579543807);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][34], 1);

	HandphoneMbanking[playerid][35] = CreatePlayerTextDraw(playerid, 598.000, 272.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][35], 13.000, 17.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][35], 579543807);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][35], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][35], 1);

	HandphoneMbanking[playerid][36] = CreatePlayerTextDraw(playerid, 542.000, 275.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][36], 62.000, 11.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][36], 579543807);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][36], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][36], 1);

	HandphoneMbanking[playerid][37] = CreatePlayerTextDraw(playerid, 537.000, 281.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][37], 72.000, 15.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][37], 579543807);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][37], 1);

	HandphoneMbanking[playerid][38] = CreatePlayerTextDraw(playerid, 537.000, 296.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][38], 72.000, 16.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][38], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][38], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][38], 1);

	HandphoneMbanking[playerid][39] = CreatePlayerTextDraw(playerid, 537.000, 313.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][39], 72.000, 16.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][39], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][39], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][39], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][39], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMbanking[playerid][39], 1);

	HandphoneMbanking[playerid][40] = CreatePlayerTextDraw(playerid, 537.000, 330.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][40], 72.000, 16.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][40], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][40], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][40], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][40], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMbanking[playerid][40], 1);

	HandphoneMbanking[playerid][41] = CreatePlayerTextDraw(playerid, 535.000, 349.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][41], 13.000, 17.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][41], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][41], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][41], 1);

	HandphoneMbanking[playerid][42] = CreatePlayerTextDraw(playerid, 598.000, 349.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][42], 13.000, 17.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][42], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][42], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][42], 1);

	HandphoneMbanking[playerid][43] = CreatePlayerTextDraw(playerid, 542.000, 352.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][43], 62.000, 11.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][43], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][43], 1);

	HandphoneMbanking[playerid][44] = CreatePlayerTextDraw(playerid, 537.000, 347.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMbanking[playerid][44], 72.000, 11.000);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][44], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][44], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMbanking[playerid][44], 1);

	HandphoneMbanking[playerid][45] = CreatePlayerTextDraw(playerid, 555.000, 276.000, "Select Bank Option");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][45], 0.140, 0.799);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][45], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][45], 1);

	HandphoneMbanking[playerid][46] = CreatePlayerTextDraw(playerid, 542.000, 283.000, "Please select the option that");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][46], 0.119, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][46], -167773441);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][46], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][46], 1);

	HandphoneMbanking[playerid][47] = CreatePlayerTextDraw(playerid, 543.000, 288.000, "you will choose");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][47], 0.119, 0.597);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][47], -167773441);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][47], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][47], 1);

	HandphoneMbanking[playerid][48] = CreatePlayerTextDraw(playerid, 572.000, 299.000, "Account Number");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][48], 0.170, 0.997);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][48], 2);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][48], -167773441);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][48], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][48], 1);

	HandphoneMbanking[playerid][49] = CreatePlayerTextDraw(playerid, 572.000, 316.000, "Transfer");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][49], 0.170, 0.997);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][49], 2);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][49], -167773441);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][49], 1);

	HandphoneMbanking[playerid][50] = CreatePlayerTextDraw(playerid, 572.000, 333.000, "Delays");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][50], 0.170, 0.997);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][50], 2);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][50], -167773441);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][50], 1);

	HandphoneMbanking[playerid][51] = CreatePlayerTextDraw(playerid, 572.000, 350.000, "Invoice");
	PlayerTextDrawLetterSize(playerid, HandphoneMbanking[playerid][51], 0.170, 0.997);
	PlayerTextDrawAlignment(playerid, HandphoneMbanking[playerid][51], 2);
	PlayerTextDrawColor(playerid, HandphoneMbanking[playerid][51], -167773441);
	PlayerTextDrawSetShadow(playerid, HandphoneMbanking[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMbanking[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMbanking[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneMbanking[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMbanking[playerid][51], 1);
	//spotify
	HandphoneSpotify[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][0], 1);

	HandphoneSpotify[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][1], 1);

	HandphoneSpotify[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][2], 1);

	HandphoneSpotify[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][3], 1);

	HandphoneSpotify[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][4], 1);

	HandphoneSpotify[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][5], 1);

	HandphoneSpotify[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][6], 1);

	HandphoneSpotify[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][7], 1);

	HandphoneSpotify[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][8], 1);

	HandphoneSpotify[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][9], 1);

	HandphoneSpotify[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][10], 1);

	HandphoneSpotify[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][11], 1);

	HandphoneSpotify[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][12], 1);

	HandphoneSpotify[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSpotify[playerid][13], 1);

	HandphoneSpotify[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][14], 1);

	HandphoneSpotify[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][15], 1);

	HandphoneSpotify[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][16], 1);

	HandphoneSpotify[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][17], 1);

	HandphoneSpotify[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][18], 1);

	HandphoneSpotify[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][19], 1);

	HandphoneSpotify[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][20], 1);

	HandphoneSpotify[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][21], 1);

	HandphoneSpotify[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][22], 1);

	HandphoneSpotify[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][23], 1);

	HandphoneSpotify[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][24], 1);

	HandphoneSpotify[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][25], 1);

	HandphoneSpotify[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][26], 1);

	HandphoneSpotify[playerid][27] = CreatePlayerTextDraw(playerid, 536.000, 229.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][27], 76.000, 61.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][27], 1);

	HandphoneSpotify[playerid][28] = CreatePlayerTextDraw(playerid, 541.000, 237.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][28], 66.000, 45.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][28], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][28], 1);

	HandphoneSpotify[playerid][29] = CreatePlayerTextDraw(playerid, 536.000, 322.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][29], 76.000, 3.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][29], -1448498689);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][29], 1);

	HandphoneSpotify[playerid][30] = CreatePlayerTextDraw(playerid, 536.000, 322.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][30], 54.000, 3.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][30], 1);

	HandphoneSpotify[playerid][31] = CreatePlayerTextDraw(playerid, 536.000, 311.000, "Dan.. Sheila On 7");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][31], 0.119, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][31], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][31], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][31], 1);

	HandphoneSpotify[playerid][32] = CreatePlayerTextDraw(playerid, 562.000, 333.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][32], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][32], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSpotify[playerid][32], 1);

	HandphoneSpotify[playerid][33] = CreatePlayerTextDraw(playerid, 570.000, 339.000, "I I");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][33], 0.170, 1.199);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][33], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][33], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][33], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][33], 1);

	HandphoneSpotify[playerid][34] = CreatePlayerTextDraw(playerid, 547.000, 339.000, "<");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][34], 0.170, 1.199);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][34], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][34], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][34], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][34], 1);

	HandphoneSpotify[playerid][35] = CreatePlayerTextDraw(playerid, 596.000, 339.000, ">");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][35], 0.170, 1.199);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][35], 1);

	HandphoneSpotify[playerid][36] = CreatePlayerTextDraw(playerid, 536.000, 362.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][36], 35.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][36], 1097458175);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][36], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][36], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSpotify[playerid][36], 1);

	HandphoneSpotify[playerid][37] = CreatePlayerTextDraw(playerid, 577.000, 362.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSpotify[playerid][37], 35.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][37], 1097458175);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][37], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSpotify[playerid][37], 1);

	HandphoneSpotify[playerid][38] = CreatePlayerTextDraw(playerid, 544.000, 363.000, "Boombox");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][38], 0.119, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][38], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][38], 1);

	HandphoneSpotify[playerid][39] = CreatePlayerTextDraw(playerid, 587.000, 363.000, "Earphone");
	PlayerTextDrawLetterSize(playerid, HandphoneSpotify[playerid][39], 0.119, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSpotify[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneSpotify[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSpotify[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSpotify[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSpotify[playerid][39], 150);
	PlayerTextDrawFont(playerid, HandphoneSpotify[playerid][39], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSpotify[playerid][39], 1);
	//setting
	HandphoneSetting[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][0], 1);

	HandphoneSetting[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][1], 1);

	HandphoneSetting[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][2], 1);

	HandphoneSetting[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][3], 1);

	HandphoneSetting[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][4], 1);

	HandphoneSetting[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][5], 1);

	HandphoneSetting[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][6], 1);

	HandphoneSetting[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][7], 1);

	HandphoneSetting[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][8], 1);

	HandphoneSetting[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][9], 1);

	HandphoneSetting[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][10], 1);

	HandphoneSetting[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][11], 1);

	HandphoneSetting[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][12], 1);

	HandphoneSetting[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSetting[playerid][13], 1);

	HandphoneSetting[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][14], 1);

	HandphoneSetting[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][15], 1);

	HandphoneSetting[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][16], 1);

	HandphoneSetting[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][17], 1);

	HandphoneSetting[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][18], 1);

	HandphoneSetting[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][19], 1);

	HandphoneSetting[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][20], 1);

	HandphoneSetting[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][21], 1);

	HandphoneSetting[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][22], 1);

	HandphoneSetting[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][23], 1);

	HandphoneSetting[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][24], 1);

	HandphoneSetting[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][25], 1);

	HandphoneSetting[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][26], 1);

	HandphoneSetting[playerid][27] = CreatePlayerTextDraw(playerid, 534.000, 240.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][27], 78.000, 15.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][27], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSetting[playerid][27], 1);

	HandphoneSetting[playerid][28] = CreatePlayerTextDraw(playerid, 534.000, 261.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][28], 78.000, 15.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][28], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSetting[playerid][28], 1);

	HandphoneSetting[playerid][29] = CreatePlayerTextDraw(playerid, 534.000, 282.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][29], 78.000, 15.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSetting[playerid][29], 1);

	HandphoneSetting[playerid][30] = CreatePlayerTextDraw(playerid, 534.000, 303.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][30], 78.000, 15.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][30], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][30], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][30], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneSetting[playerid][30], 1);

	HandphoneSetting[playerid][31] = CreatePlayerTextDraw(playerid, 553.000, 240.000, "About Phone");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][31], 0.170, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][31], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][31], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][31], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][31], 1);

	HandphoneSetting[playerid][32] = CreatePlayerTextDraw(playerid, 550.000, 262.000, "Change ringtone");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][32], 0.170, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][32], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][32], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][32], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][32], 1);

	HandphoneSetting[playerid][33] = CreatePlayerTextDraw(playerid, 549.000, 282.000, "Delete ringtone");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][33], 0.170, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][33], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][33], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][33], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][33], 1);

	HandphoneSetting[playerid][34] = CreatePlayerTextDraw(playerid, 554.000, 303.000, "Airplane Mode");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][34], 0.170, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][34], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][34], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][34], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][34], 1);

	HandphoneSetting[playerid][35] = CreatePlayerTextDraw(playerid, 533.000, 219.000, "Phone Settings");
	PlayerTextDrawLetterSize(playerid, HandphoneSetting[playerid][35], 0.170, 1.299);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][35], 1);

	HandphoneSetting[playerid][36] = CreatePlayerTextDraw(playerid, 534.000, 232.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][36], 78.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][36], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][36], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][36], 1);

	HandphoneSetting[playerid][37] = CreatePlayerTextDraw(playerid, 534.000, 327.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneSetting[playerid][37], 78.000, 1.000);
	PlayerTextDrawAlignment(playerid, HandphoneSetting[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneSetting[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneSetting[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneSetting[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneSetting[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneSetting[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneSetting[playerid][37], 1);
	//menu

	HandphoneMenuApk[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][0], 1);

	HandphoneMenuApk[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][1], 1);

	HandphoneMenuApk[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][2], 1);

	HandphoneMenuApk[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][3], 1);

	HandphoneMenuApk[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][4], 1);

	HandphoneMenuApk[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][5], 1);

	HandphoneMenuApk[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][6], 1);

	HandphoneMenuApk[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][7], 1);

	HandphoneMenuApk[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][8], 1);

	HandphoneMenuApk[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][9], 1);

	HandphoneMenuApk[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][10], 1);

	HandphoneMenuApk[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][11], 1);

	HandphoneMenuApk[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][12], 1);

	HandphoneMenuApk[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][13], 1);

	HandphoneMenuApk[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][14], 1);

	HandphoneMenuApk[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][15], 1);

	HandphoneMenuApk[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][16], 1);

	HandphoneMenuApk[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][17], 1);

	HandphoneMenuApk[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][18], 1);

	HandphoneMenuApk[playerid][19] = CreatePlayerTextDraw(playerid, 531.000, 204.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][19], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][19], 1182971135);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][19], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][19], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][19], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][19], 1);

	HandphoneMenuApk[playerid][20] = CreatePlayerTextDraw(playerid, 553.000, 204.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][20], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][20], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][20], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][20], 1);

	HandphoneMenuApk[playerid][21] = CreatePlayerTextDraw(playerid, 575.000, 204.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][21], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][21], 2214625791);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][21], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][21], 1);

	HandphoneMenuApk[playerid][22] = CreatePlayerTextDraw(playerid, 597.000, 204.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][22], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][22], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][22], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][22], 1);

	HandphoneMenuApk[playerid][23] = CreatePlayerTextDraw(playerid, 531.000, 244.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][23], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][23], -1883467777);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][23], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][23], 1);

	HandphoneMenuApk[playerid][24] = CreatePlayerTextDraw(playerid, 553.000, 244.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][24], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][24], -7601921);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][24], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][24], 1);

	HandphoneMenuApk[playerid][25] = CreatePlayerTextDraw(playerid, 575.000, 244.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][25], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][25], -1378294017);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][25], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][25], 1);

	HandphoneMenuApk[playerid][26] = CreatePlayerTextDraw(playerid, 597.000, 244.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][26], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][26], 6553855);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][26], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][26], 1);

	HandphoneMenuApk[playerid][27] = CreatePlayerTextDraw(playerid, 539.000, 372.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][27], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][27], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][27], 852308735);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][27], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][27], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][27], 1);

	HandphoneMenuApk[playerid][28] = CreatePlayerTextDraw(playerid, 564.000, 372.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][28], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][28], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][28], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][28], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][28], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][28], 1);

	HandphoneMenuApk[playerid][29] = CreatePlayerTextDraw(playerid, 589.000, 372.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][29], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][29], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][29], -12254977);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][29], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][29], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][29], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][29], 1);

	HandphoneMenuApk[playerid][30] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][30], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][30], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][30], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][30], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][30], 1);

	HandphoneMenuApk[playerid][31] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][31], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][31], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][31], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][31], 1);

	HandphoneMenuApk[playerid][32] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][32], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][32], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][32], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][32], 1);

	HandphoneMenuApk[playerid][33] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][33], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][33], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][33], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][33], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][33], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][33], 1);

	HandphoneMenuApk[playerid][34] = CreatePlayerTextDraw(playerid, 540.000, 375.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][34], 17.000, 14.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][34], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][34], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][34], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][34], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][34], 1);

	HandphoneMenuApk[playerid][35] = CreatePlayerTextDraw(playerid, 545.000, 379.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][35], 0.409, 0.999);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][35], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][35], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][35], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][35], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][35], 1);

	HandphoneMenuApk[playerid][36] = CreatePlayerTextDraw(playerid, 564.000, 372.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][36], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][36], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][36], 512819199);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][36], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][36], 1);

	HandphoneMenuApk[playerid][37] = CreatePlayerTextDraw(playerid, 565.000, 373.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][37], 17.000, 20.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][37], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][37], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][37], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][37], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][37], 1);

	HandphoneMenuApk[playerid][38] = CreatePlayerTextDraw(playerid, 566.000, 374.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][38], 15.000, 18.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][38], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][38], 512819199);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][38], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][38], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][38], 1);

	HandphoneMenuApk[playerid][39] = CreatePlayerTextDraw(playerid, 571.000, 377.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][39], 0.409, 0.999);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][39], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][39], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][39], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][39], 1);

	HandphoneMenuApk[playerid][40] = CreatePlayerTextDraw(playerid, 572.000, 378.000, "/");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][40], 0.300, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][40], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][40], -16776961);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][40], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][40], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][40], 1);

	HandphoneMenuApk[playerid][41] = CreatePlayerTextDraw(playerid, 595.000, 376.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][41], 7.000, 8.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][41], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][41], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][41], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][41], 1);

	HandphoneMenuApk[playerid][42] = CreatePlayerTextDraw(playerid, 596.000, 377.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][42], 5.000, 6.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][42], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][42], -12254977);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][42], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][42], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][42], 1);

	HandphoneMenuApk[playerid][43] = CreatePlayerTextDraw(playerid, 592.000, 382.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][43], 13.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][43], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][43], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][43], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][43], 1);

	HandphoneMenuApk[playerid][44] = CreatePlayerTextDraw(playerid, 593.000, 383.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][44], 11.000, 7.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][44], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][44], -12254977);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][44], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][44], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][44], 1);

	HandphoneMenuApk[playerid][45] = CreatePlayerTextDraw(playerid, 537.000, 207.000, "i");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][45], 0.527, 1.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][45], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][45], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][45], 0);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][45], 1);

	HandphoneMenuApk[playerid][46] = CreatePlayerTextDraw(playerid, 556.000, 210.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][46], 13.000, 10.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][46], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][46], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][46], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][46], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][46], 1);

	HandphoneMenuApk[playerid][47] = CreatePlayerTextDraw(playerid, 558.000, 212.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][47], 11.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][47], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][47], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][47], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][47], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][47], 1);

	HandphoneMenuApk[playerid][48] = CreatePlayerTextDraw(playerid, 564.000, 215.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][48], 3.000, 3.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][48], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][48], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][48], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][48], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][48], 1);

	HandphoneMenuApk[playerid][49] = CreatePlayerTextDraw(playerid, 580.000, 201.000, "o");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][49], 0.609, 2.398);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][49], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][49], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][49], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][49], 0);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][49], 1);

	HandphoneMenuApk[playerid][50] = CreatePlayerTextDraw(playerid, 603.000, 204.000, "x");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][50], 0.388, 1.998);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][50], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][50], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][50], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][50], 1);

	HandphoneMenuApk[playerid][51] = CreatePlayerTextDraw(playerid, 533.000, 247.000, "Ads");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][51], 0.270, 1.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][51], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][51], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][51], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][51], 0);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][51], 1);

	HandphoneMenuApk[playerid][52] = CreatePlayerTextDraw(playerid, 556.000, 254.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][52], 12.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][52], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][52], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][52], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][52], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][52], 1);

	HandphoneMenuApk[playerid][53] = CreatePlayerTextDraw(playerid, 558.000, 250.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][53], 8.000, 3.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][53], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][53], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][53], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][53], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][53], 1);

	HandphoneMenuApk[playerid][54] = CreatePlayerTextDraw(playerid, 555.000, 256.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][54], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][54], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][54], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][54], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][54], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][54], 1);

	HandphoneMenuApk[playerid][55] = CreatePlayerTextDraw(playerid, 565.000, 256.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][55], 4.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][55], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][55], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][55], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][55], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][55], 1);

	HandphoneMenuApk[playerid][56] = CreatePlayerTextDraw(playerid, 575.000, 244.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][56], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][56], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][56], 1182971135);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][56], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][56], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][56], 1);

	HandphoneMenuApk[playerid][57] = CreatePlayerTextDraw(playerid, 576.000, 245.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][57], 17.000, 20.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][57], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][57], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][57], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][57], 1);

	HandphoneMenuApk[playerid][58] = CreatePlayerTextDraw(playerid, 577.000, 246.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][58], 15.000, 18.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][58], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][58], 1182971135);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][58], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][58], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][58], 1);

	HandphoneMenuApk[playerid][59] = CreatePlayerTextDraw(playerid, 581.000, 245.000, "a");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][59], 0.458, 1.498);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][59], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][59], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][59], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][59], 0);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][59], 1);

	HandphoneMenuApk[playerid][60] = CreatePlayerTextDraw(playerid, 602.000, 272.000, "c");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][60], 0.629, -2.799);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][60], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][60], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][60], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][60], 0);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][60], 1);

	HandphoneMenuApk[playerid][61] = CreatePlayerTextDraw(playerid, 534.000, 228.000, "Settings");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][61], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][61], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][61], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][61], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][61], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][61], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][61], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][61], 1);

	HandphoneMenuApk[playerid][62] = CreatePlayerTextDraw(playerid, 556.000, 228.000, "Mbank");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][62], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][62], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][62], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][62], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][62], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][62], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][62], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][62], 1);

	HandphoneMenuApk[playerid][63] = CreatePlayerTextDraw(playerid, 579.000, 228.000, "Music");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][63], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][63], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][63], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][63], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][63], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][63], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][63], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][63], 1);

	HandphoneMenuApk[playerid][64] = CreatePlayerTextDraw(playerid, 605.000, 228.000, "X");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][64], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][64], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][64], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][64], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][64], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][64], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][64], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][64], 1);

	HandphoneMenuApk[playerid][65] = CreatePlayerTextDraw(playerid, 536.000, 268.000, "Ads");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][65], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][65], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][65], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][65], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][65], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][65], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][65], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][65], 1);

	HandphoneMenuApk[playerid][66] = CreatePlayerTextDraw(playerid, 557.000, 268.000, "Trans");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][66], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][66], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][66], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][66], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][66], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][66], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][66], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][66], 1);

	HandphoneMenuApk[playerid][67] = CreatePlayerTextDraw(playerid, 577.000, 268.000, "Airdrop"); //"Airdrop"
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][67], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][67], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][67], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][67], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][67], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][67], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][67], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][67], 1);

	HandphoneMenuApk[playerid][68] = CreatePlayerTextDraw(playerid, 599.000, 268.000, "Phone");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][68], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][68], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][68], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][68], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][68], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][68], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][68], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][68], 1);

	HandphoneMenuApk[playerid][69] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][69], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][69], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][69], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][69], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][69], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][69], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][69], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][69], 1);

	HandphoneMenuApk[playerid][70] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][70], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][70], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][70], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][70], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][70], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][70], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][70], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][70], 1);

	HandphoneMenuApk[playerid][71] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][71], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][71], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][71], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][71], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][71], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][71], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][71], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][71], 1);

	HandphoneMenuApk[playerid][72] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][72], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][72], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][72], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][72], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][72], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][72], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][72], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][72], 1);

	HandphoneMenuApk[playerid][73] = CreatePlayerTextDraw(playerid, 531.000, 283.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][73], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][73], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][73], 8421631);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][73], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][73], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][73], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][73], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][73], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][73], 1);

	HandphoneMenuApk[playerid][74] = CreatePlayerTextDraw(playerid, 535.000, 292.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][74], 10.000, 6.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][74], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][74], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][74], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][74], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][74], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][74], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][74], 1);

	HandphoneMenuApk[playerid][75] = CreatePlayerTextDraw(playerid, 536.000, 296.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][75], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][75], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][75], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][75], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][75], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][75], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][75], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][75], 1);

	HandphoneMenuApk[playerid][76] = CreatePlayerTextDraw(playerid, 541.000, 296.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][76], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][76], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][76], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][76], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][76], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][76], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][76], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][76], 1);

	HandphoneMenuApk[playerid][77] = CreatePlayerTextDraw(playerid, 535.000, 287.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][77], 12.000, 10.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][77], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][77], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][77], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][77], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][77], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][77], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][77], 1);

	HandphoneMenuApk[playerid][78] = CreatePlayerTextDraw(playerid, 531.000, 307.000, "Vehicles");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][78], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][78], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][78], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][78], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][78], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][78], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][78], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][78], 1);

	HandphoneMenuApk[playerid][79] = CreatePlayerTextDraw(playerid, 553.000, 283.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneMenuApk[playerid][79], 19.000, 22.000);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][79], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][79], -846905345);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][79], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][79], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][79], 255);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][79], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][79], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneMenuApk[playerid][79], 1);

	HandphoneMenuApk[playerid][80] = CreatePlayerTextDraw(playerid, 554.000, 307.000, "Games");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][80], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][80], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][80], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][80], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][80], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][80], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][80], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][80], 1);

	HandphoneMenuApk[playerid][81] = CreatePlayerTextDraw(playerid, 555.000, 285.000, "-");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][81], 0.399, 0.999);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][81], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][81], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][81], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][81], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][81], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][81], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][81], 1);

	HandphoneMenuApk[playerid][82] = CreatePlayerTextDraw(playerid, 563.000, 285.000, "-");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][82], 0.399, 0.999);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][82], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][82], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][82], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][82], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][82], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][82], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][82], 1);

	HandphoneMenuApk[playerid][83] = CreatePlayerTextDraw(playerid, 559.000, 292.000, "-");
	PlayerTextDrawLetterSize(playerid, HandphoneMenuApk[playerid][83], 0.399, 0.999);
	PlayerTextDrawAlignment(playerid, HandphoneMenuApk[playerid][83], 1);
	PlayerTextDrawColor(playerid, HandphoneMenuApk[playerid][83], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneMenuApk[playerid][83], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneMenuApk[playerid][83], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneMenuApk[playerid][83], 150);
	PlayerTextDrawFont(playerid, HandphoneMenuApk[playerid][83], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneMenuApk[playerid][83], 1);
	//lock screen
	HandphoneLockScreen[playerid][0] = CreatePlayerTextDraw(playerid, 523.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][0], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][0], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][0], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][0], 1);

	HandphoneLockScreen[playerid][1] = CreatePlayerTextDraw(playerid, 602.000, 173.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][1], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][1], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][1], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][1], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][1], 1);

	HandphoneLockScreen[playerid][2] = CreatePlayerTextDraw(playerid, 602.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][2], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][2], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][2], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][2], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][2], 1);

	HandphoneLockScreen[playerid][3] = CreatePlayerTextDraw(playerid, 523.000, 399.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][3], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][3], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][3], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][3], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][3], 1);

	HandphoneLockScreen[playerid][4] = CreatePlayerTextDraw(playerid, 535.000, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][4], 78.000, 243.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][4], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][4], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][4], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][4], 1);

	HandphoneLockScreen[playerid][5] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][5], 93.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][5], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][5], -2139062017);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][5], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][5], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][5], 1);

	HandphoneLockScreen[playerid][6] = CreatePlayerTextDraw(playerid, 528.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][6], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][6], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][6], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][6], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][6], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][6], 1);

	HandphoneLockScreen[playerid][7] = CreatePlayerTextDraw(playerid, 603.000, 189.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][7], 16.000, 219.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][7], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][7], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][7], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][7], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][7], 1);

	HandphoneLockScreen[playerid][8] = CreatePlayerTextDraw(playerid, 524.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][8], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][8], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][8], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][8], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][8], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][8], 1);

	HandphoneLockScreen[playerid][9] = CreatePlayerTextDraw(playerid, 601.000, 174.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][9], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][9], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][9], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][9], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][9], 1);

	HandphoneLockScreen[playerid][10] = CreatePlayerTextDraw(playerid, 601.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][10], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][10], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][10], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][10], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][10], 1);

	HandphoneLockScreen[playerid][11] = CreatePlayerTextDraw(playerid, 524.000, 398.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][11], 22.000, 25.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][11], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][11], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][11], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][11], 1);

	HandphoneLockScreen[playerid][12] = CreatePlayerTextDraw(playerid, 535.000, 178.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][12], 78.000, 240.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][12], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][12], 572732671);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][12], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][12], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][12], 1);

	HandphoneLockScreen[playerid][13] = CreatePlayerTextDraw(playerid, 553.000, 407.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][13], 42.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][13], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][13], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][13], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][13], 1);
	PlayerTextDrawSetSelectable(playerid, HandphoneLockScreen[playerid][13], 1);

	HandphoneLockScreen[playerid][14] = CreatePlayerTextDraw(playerid, 569.000, 180.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][14], 8.000, 9.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][14], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][14], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][14], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][14], 1);

	HandphoneLockScreen[playerid][15] = CreatePlayerTextDraw(playerid, 606.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][15], 6.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][15], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][15], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][15], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][15], 1);

	HandphoneLockScreen[playerid][16] = CreatePlayerTextDraw(playerid, 603.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][16], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][16], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][16], 1018393087);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][16], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][16], 1);

	HandphoneLockScreen[playerid][17] = CreatePlayerTextDraw(playerid, 605.000, 183.000, "92");
	PlayerTextDrawLetterSize(playerid, HandphoneLockScreen[playerid][17], 0.128, 0.499);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][17], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][17], 150);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][17], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][17], 1);

	HandphoneLockScreen[playerid][18] = CreatePlayerTextDraw(playerid, 535.000, 182.000, "23.00");
	PlayerTextDrawLetterSize(playerid, HandphoneLockScreen[playerid][18], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][18], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][18], 150);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][18], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][18], 1);

	HandphoneLockScreen[playerid][19] = CreatePlayerTextDraw(playerid, 596.000, 182.000, "5G");
	PlayerTextDrawLetterSize(playerid, HandphoneLockScreen[playerid][19], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][19], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][19], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][19], 150);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][19], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][19], 1);

	HandphoneLockScreen[playerid][20] = CreatePlayerTextDraw(playerid, 594.000, 183.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][20], 1.000, 5.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][20], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][20], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][20], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][20], 1);

	HandphoneLockScreen[playerid][21] = CreatePlayerTextDraw(playerid, 592.000, 184.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][21], 1.000, 4.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][21], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][21], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][21], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][21], 1);

	HandphoneLockScreen[playerid][22] = CreatePlayerTextDraw(playerid, 590.000, 186.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][22], 1.000, 2.000);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][22], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][22], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][22], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][22], 1);

	HandphoneLockScreen[playerid][23] = CreatePlayerTextDraw(playerid, 526.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][23], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][23], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][23], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][23], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][23], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][23], 1);

	HandphoneLockScreen[playerid][24] = CreatePlayerTextDraw(playerid, 619.500, 185.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][24], 0.800, 227.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][24], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][24], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][24], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][24], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][24], 1);

	HandphoneLockScreen[playerid][25] = CreatePlayerTextDraw(playerid, 535.500, 176.300, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][25], 76.800, 1.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][25], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][25], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][25], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][25], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][25], 1);

	HandphoneLockScreen[playerid][26] = CreatePlayerTextDraw(playerid, 535.500, 419.299, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, HandphoneLockScreen[playerid][26], 76.800, 0.500);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][26], 1);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][26], 1768516095);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][26], 255);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][26], 1);

	HandphoneLockScreen[playerid][27] = CreatePlayerTextDraw(playerid, 575.000, 215.000, "23:00");
	PlayerTextDrawLetterSize(playerid, HandphoneLockScreen[playerid][27], 0.480, 2.698);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][27], 2);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][27], 150);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][27], 2);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][27], 1);

	HandphoneLockScreen[playerid][28] = CreatePlayerTextDraw(playerid, 575.000, 240.000, "26 May 2025"); //"26 May 2025"
	PlayerTextDrawLetterSize(playerid, HandphoneLockScreen[playerid][28], 0.140, 0.698);
	PlayerTextDrawAlignment(playerid, HandphoneLockScreen[playerid][28], 2);
	PlayerTextDrawColor(playerid, HandphoneLockScreen[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, HandphoneLockScreen[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, HandphoneLockScreen[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, HandphoneLockScreen[playerid][28], 150);
	PlayerTextDrawFont(playerid, HandphoneLockScreen[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, HandphoneLockScreen[playerid][28], 1);
	return 1;
}

NXRPhoneUnload(playerid)
{
    for(new i; i < 79; i++) PlayerTextDrawDestroy(playerid, HandphoneMenuApk[playerid][i]);
    for(new i; i < 29; i++) PlayerTextDrawDestroy(playerid, HandphoneTelpon[playerid][i]);
    PlayerTextDrawDestroy(playerid, ContactNameTD[playerid]);
    PlayerTextDrawDestroy(playerid, StatusDialingTD[playerid]);
    PlayerTextDrawDestroy(playerid, RedButtonoutComingCall[playerid]);
    PlayerTextDrawDestroy(playerid, RedButtonincomingCall[playerid]);
    PlayerTextDrawDestroy(playerid, GreenButtonincomingCall[playerid]);
    PlayerTextDrawDestroy(playerid, RedCButtonoutComingCall[playerid]);
    PlayerTextDrawDestroy(playerid, RedCButtonincomingCall[playerid]);
    PlayerTextDrawDestroy(playerid, GreenCButtonincomingCall[playerid]);
    return 1;
}
NXRPhoneCallUnload(playerid)
{
    for(new i; i < 15; i++) PlayerTextDrawDestroy(playerid, HandphoneTelpon[playerid][i]);
    PlayerTextDrawDestroy(playerid, ContactNameTD[playerid]);
    PlayerTextDrawDestroy(playerid, StatusDialingTD[playerid]);
    PlayerTextDrawDestroy(playerid, RedButtonoutComingCall[playerid]);
    PlayerTextDrawDestroy(playerid, RedButtonincomingCall[playerid]);
    PlayerTextDrawDestroy(playerid, GreenButtonincomingCall[playerid]);
    PlayerTextDrawDestroy(playerid, RedCButtonoutComingCall[playerid]);
    PlayerTextDrawDestroy(playerid, RedCButtonincomingCall[playerid]);
    PlayerTextDrawDestroy(playerid, GreenCButtonincomingCall[playerid]);
    return 1;
}

hook OnPlayerConnect(playerid)
{
    if (IsValidDynamicMapIcon(SharelocSender[playerid]))
    {
        DestroyDynamicMapIcon(SharelocSender[playerid]);
        SharelocSender[playerid] = INVALID_STREAMER_ID;
    }

    KCRPPhoneLoad(playerid);
    TweetPage[playerid] = 0;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if (IsValidDynamicMapIcon(SharelocSender[playerid]))
    {
        DestroyDynamicMapIcon(SharelocSender[playerid]);
        SharelocSender[playerid] = INVALID_STREAMER_ID;
        SharelocTimer[playerid] = 0;
    }

    NXRPhoneUnload(playerid);
    NXRPhoneCallUnload(playerid);
    return 1;
}

Toggle_PhoneTD(playerid, bool:toggle, string[] = "lockscreen")
{
    
    for(new i = 0; i < 29; i++) PlayerTextDrawHide(playerid, HandphoneLockScreen[playerid][i]);
    for(new i = 0; i < 84; i++) PlayerTextDrawHide(playerid, HandphoneMenuApk[playerid][i]);
    for(new i = 0; i < 38; i++) PlayerTextDrawHide(playerid, HandphoneSetting[playerid][i]);
    for(new i = 0; i < 40; i++) PlayerTextDrawHide(playerid, HandphoneSpotify[playerid][i]);
    for(new i = 0; i < 90; i++) PlayerTextDrawHide(playerid, HandphoneWhatsapp[playerid][i]);
    for(new i = 0; i < 83; i++) PlayerTextDrawHide(playerid, HandphoneKontak[playerid][i]);
    for(new i = 0; i < 61; i++) PlayerTextDrawHide(playerid, HandphoneTwitter[playerid][i]);
    for(new i = 0; i < 61; i++) PlayerTextDrawHide(playerid, HandphoneAds[playerid][i]);
    for(new i = 0; i < 52; i++) PlayerTextDrawHide(playerid, HandphoneMbanking[playerid][i]);
    for(new i = 0; i < 64; i++) PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i]);
    for(new i = 0; i < 35; i++) PlayerTextDrawHide(playerid, HandphoneTrans[playerid][i]);
    for(new i = 0; i < 35; i++) PlayerTextDrawHide(playerid, HandphoneAirdrop[playerid][i]);
    for(new i = 0; i < 55; i++) PlayerTextDrawHide(playerid, HandphoneTelponAngka[playerid][i]);
    for(new i = 0; i < 61; i++) PlayerTextDrawHide(playerid, HandphoneMenuGame[playerid][i]);
    for(new i = 0; i < 54; i++) PlayerTextDrawHide(playerid, HandphoneGps[playerid][i]);
    DeletePVar(playerid, "ShowWhatsapp");
	format(AccountData[playerid][pEditingStr], 12, "");
    if(toggle)
    {
        if(!strcmp(string, "lockscreen"))
        {
            for(new i = 0; i < 29; i++) PlayerTextDrawShow(playerid, HandphoneLockScreen[playerid][i]);
        }
        else if(!strcmp(string, "App"))
        {
            for(new i = 0; i < 84; i++) PlayerTextDrawShow(playerid, HandphoneMenuApk[playerid][i]);
        }
        else if(!strcmp(string, "info"))
        {
            for(new i = 0; i < 38; i++) PlayerTextDrawShow(playerid, HandphoneSetting[playerid][i]);
        }
        else if(!strcmp(string, "Contact"))
        {
            ShowContactList(playerid); //"Contact"
        }
       	else if(!strcmp(string, "whatsapp"))
        {
            ShowWhatsappList(playerid);
        }
        else if (!strcmp(string, "twitter"))
        {
            AccountData[playerid][CurrentlyReadTwitter] = true;
            ShowPlayerTwitterPage(playerid);
        }
        else if (!strcmp(string, "yellow"))
        {
            ShowPlayerYellowsPage(playerid);
        }
        else if (!strcmp(string, "bank"))
        {
            PlayerTextDrawSetString(playerid, HandphoneMbanking[playerid][48], sprintf("%d", AccountData[playerid][pBankRek])); //"Account Number"
	        PlayerTextDrawSetString(playerid, HandphoneMbanking[playerid][33], sprintf("%s", FormatMoney(AccountData[playerid][pBankMoney])));
	        for(new i; i < 52; i++) PlayerTextDrawShow(playerid, HandphoneMbanking[playerid][i]);
        }
        else if (!strcmp(string, "spotify"))
        {
            for(new i = 0; i < 40; i++) PlayerTextDrawShow(playerid, HandphoneSpotify[playerid][i]);
        }
        else if (!strcmp(string, "airdrop"))
        { //"Allow"
            PlayerTextDrawSetString(playerid, HandphoneAirdrop[playerid][30], sprintf("~w~%s",AccountData[playerid][AirdropPermission] ? "~w~Allowed" : "~w~Not Allowed"));
            for(new i = 0; i < 35; i++) PlayerTextDrawShow(playerid, HandphoneAirdrop[playerid][i]);
        }
        else if (!strcmp(string, "Call"))
        {
            rechiPhoneCall[playerid] = "";
			rrechnungPhoneCall[playerid] = 0;
			zahPhonelCall[playerid] = "";
			azahPhonelCall[playerid] = "";
            PlayerTextDrawSetString(playerid,HandphoneTelponAngka[playerid][41], "");
            for(new i = 0; i < 55; i++) PlayerTextDrawShow(playerid, HandphoneTelponAngka[playerid][i]);
        }
        else if (!strcmp(string, "gps"))
        {
            for(new i = 0; i < 54; i++) PlayerTextDrawShow(playerid, HandphoneGps[playerid][i]);
        }
        else if (!strcmp(string, "Transportation"))
        {
            new counttrans = 0;

		    foreach(new i : Player) if (IsPlayerConnected(i))
		    {
		        if(AccountData[i][pDutyTrans]) counttrans++;
		    }
            PlayerTextDrawSetString(playerid, HandphoneTrans[playerid][32], sprintf("%d", counttrans));
            for(new i = 0; i < 35; i++) PlayerTextDrawShow(playerid, HandphoneTrans[playerid][i]);
        }
        else if (!strcmp(string, "game"))
        {
            for(new i; i < 61; i++) PlayerTextDrawShow(playerid, HandphoneMenuGame[playerid][i]);
        }
        else if (!strcmp(string, "Garage"))
        {
            ShowPlayerVehicles(playerid);
        }
    }
    return 1;
}


ShowPlayerVehicles(playerid)
{
    #define index_kotak_kendaraan 28 //"Vehicle Information"
    #define index_garis_kendaraan 32
    #define index_informasi_kendaraan 36
    #define index_kendaran_kendaraan 40
    #define index_status_kendaraan 52
    #define index_nama_kendaraan 44
    #define index_informasi_status 56
    #define index_model_plate 48
    #define index_v_kendaraan 60

	new count = GetOwnedVeh(playerid);
	static vid;

    for(new i = 0; i < 28; i++) PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][i]);

    for(new i = 0; i < 4; i++)
    {
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_kotak_kendaraan]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_garis_kendaraan]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_informasi_kendaraan]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_kendaran_kendaraan]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_status_kendaraan]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_nama_kendaraan]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_informasi_status]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_model_plate]);
        PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i + index_v_kendaraan]);
    }
	Loop(itt, (count + 1), 1)
	{
		vid = ReturnPlayerVehID(playerid, itt);

        new id = itt - 1;
        PlayerTextDrawSetString(playerid, HandphoneMenuVehicle[playerid][id + index_nama_kendaraan], sprintf("%s", GetVehicleModelName(PlayerVehicle[vid][pVehModelID])));
        PlayerTextDrawSetString(playerid, HandphoneMenuVehicle[playerid][id + index_informasi_status], sprintf("%s", GetMyVehicleStatus(vid, "Spawned")));
        PlayerTextDrawSetString(playerid, HandphoneMenuVehicle[playerid][id + index_model_plate], sprintf("%s", PlayerVehicle[vid][pVehPlate]));

        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_kotak_kendaraan]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_garis_kendaraan]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_informasi_kendaraan]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_kendaran_kendaraan]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_status_kendaraan]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_nama_kendaraan]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_informasi_status]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_model_plate]);
        PlayerTextDrawShow(playerid, HandphoneMenuVehicle[playerid][id + index_v_kendaraan]);
	}

    return 1;
}
Toggle_CallTD(playerid, bool:toggle)
{
    if(!toggle)
    {
        for(new i; i < 29; i++) PlayerTextDrawHide(playerid, HandphoneTelpon[playerid][i]);
        PlayerTextDrawHide(playerid, ContactNameTD[playerid]);
        PlayerTextDrawHide(playerid, StatusDialingTD[playerid]);
    }
    else
    {
        for(new i; i < 29; i++) PlayerTextDrawShow(playerid, HandphoneTelpon[playerid][i]);
        PlayerTextDrawShow(playerid, ContactNameTD[playerid]);
        PlayerTextDrawShow(playerid, StatusDialingTD[playerid]);
    }
    return 1;
}

Toggle_TwitterHome(playerid, bool:toggle)
{
    if(!toggle)
    {
    }
    else
    {
        SendClientMessage(playerid, COLOR_YELLOW, ""); //"Twitter"
    }
    return 1;
}

Toggle_TwitterHomepage(playerid, bool:toggle) 
{  //Arch warning fix{
    if(!toggle)
    {
    }
    else
    {
        SendClientMessage(playerid, COLOR_YELLOW, ""); //"Twitter"
    }
    return 1;
}


HideAllSmartphone(playerid)
{
    DeletePVar(playerid, "ShowWhatsapp");
	format(AccountData[playerid][pEditingStr], 12, "");
    for(new i = 0; i < 29; i++) PlayerTextDrawHide(playerid, HandphoneLockScreen[playerid][i]);
    for(new i = 0; i < 84; i++) PlayerTextDrawHide(playerid, HandphoneMenuApk[playerid][i]);
    for(new i = 0; i < 38; i++) PlayerTextDrawHide(playerid, HandphoneSetting[playerid][i]);
    for(new i = 0; i < 40; i++) PlayerTextDrawHide(playerid, HandphoneSpotify[playerid][i]);
    for(new i = 0; i < 90; i++) PlayerTextDrawHide(playerid, HandphoneWhatsapp[playerid][i]);
    for(new i = 0; i < 83; i++) PlayerTextDrawHide(playerid, HandphoneKontak[playerid][i]);
    for(new i = 0; i < 61; i++) PlayerTextDrawHide(playerid, HandphoneTwitter[playerid][i]);
    for(new i = 0; i < 61; i++) PlayerTextDrawHide(playerid, HandphoneAds[playerid][i]);
    for(new i = 0; i < 52; i++) PlayerTextDrawHide(playerid, HandphoneMbanking[playerid][i]);
    for(new i = 0; i < 64; i++) PlayerTextDrawHide(playerid, HandphoneMenuVehicle[playerid][i]);
    for(new i = 0; i < 35; i++) PlayerTextDrawHide(playerid, HandphoneTrans[playerid][i]);
    for(new i = 0; i < 35; i++) PlayerTextDrawHide(playerid, HandphoneAirdrop[playerid][i]);
    for(new i = 0; i < 55; i++) PlayerTextDrawHide(playerid, HandphoneTelponAngka[playerid][i]);
    for(new i = 0; i < 61; i++) PlayerTextDrawHide(playerid, HandphoneMenuGame[playerid][i]);
    for(new i = 0; i < 54; i++) PlayerTextDrawHide(playerid, HandphoneGps[playerid][i]);
    return 1;
}

ShowingSmartphone(playerid)
{
    if (IsPlayerInWater(playerid))
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot open your Smartphone in water!");
    }

    if(!PlayerHasItem(playerid, "Smartphone"))
    {
        CancelSelectTextDraw(playerid);
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You do not have a Smartphone!");
    }
    
    if(AccountData[playerid][pInjured])   
    {
        CancelSelectTextDraw(playerid); //"You can't do that right now!"
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You can't do that right now!");
    }

    if(!AccountData[playerid][phoneShown])
    {
        SendRPMeAboveHead(playerid, "opens their phone.", X11_PLUM1);
        if(AccountData[playerid][phoneDurringConversation] && AccountData[playerid][phoneCallingWithPlayerID] != INVALID_PLAYER_ID)
        {
            new otherid = AccountData[playerid][phoneCallingWithPlayerID];
            PlayerTextDrawSetString(playerid, ContactNameTD[playerid], sprintf("%s", GetMySavedContactName(playerid, AccountData[otherid][pPhone])));
            Toggle_CallTD(playerid, true);
            PlayerTextDrawShow(playerid, RedButtonoutComingCall[playerid]);
            AccountData[playerid][phoneShown] = true;
            return 1;
        }

        if(!IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ApplyAnimation(playerid, "ped", "Jetpack_Idle", 4.1, 0, 0, 0, 1, 0, 1);
            SetPlayerAttachedObject(playerid, 9, 18870, 5, 0.043000, 0.022999, -0.006000, -112.000022, -34.900020, -8.500002, 1.000000, 1.000000, 1.000000);    
        }
        Toggle_PhoneTD(playerid, true);
        AccountData[playerid][phoneShown] = true;
        SelectTextDraw(playerid, X11_PINK);
    }
    else 
    {
        AccountData[playerid][phoneShown] = false;
        Inventory_Close(playerid);
        CancelSelectTextDraw(playerid);
    }

    return 1;
}

CutCallingLine(playerid)
{
    new inlinewithplayerID = AccountData[playerid][phoneCallingWithPlayerID];
    AccountData[playerid][phoneIncomingCall] = false;
    AccountData[playerid][phoneDurringConversation] = false;
    AccountData[playerid][phoneCallingTime] = 0;

    if(IsPlayerConnected(inlinewithplayerID))
    {
        AccountData[inlinewithplayerID][phoneCallingWithPlayerID] = INVALID_PLAYER_ID;
        AccountData[inlinewithplayerID][phoneIncomingCall] = false;
        AccountData[inlinewithplayerID][phoneDurringConversation] = false;
        AccountData[inlinewithplayerID][phoneCallingTime] = 0;

        SendRPMeAboveHead(inlinewithplayerID, "closes their phone.", X11_PLUM);

        if(!IsPlayerInAnyVehicle(inlinewithplayerID) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            ClearAnimations(inlinewithplayerID, 1);
            StopLoopingAnim(inlinewithplayerID);
            ApplyAnimation(inlinewithplayerID, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        }
        RemovePlayerAttachedObject(inlinewithplayerID, 9);
        HideAllSmartphone(inlinewithplayerID);
        Toggle_CallTD(inlinewithplayerID, false);
        PlayerTextDrawHide(inlinewithplayerID, GreenButtonincomingCall[inlinewithplayerID]);
        PlayerTextDrawHide(inlinewithplayerID, RedButtonincomingCall[inlinewithplayerID]);
        PlayerTextDrawHide(inlinewithplayerID, RedButtonoutComingCall[inlinewithplayerID]);
        PlayerTextDrawHide(inlinewithplayerID, GreenCButtonincomingCall[inlinewithplayerID]);
        PlayerTextDrawHide(inlinewithplayerID, RedCButtonincomingCall[inlinewithplayerID]);
        PlayerTextDrawHide(inlinewithplayerID, RedCButtonoutComingCall[inlinewithplayerID]);
        if(AccountData[inlinewithplayerID][phoneShown])
        {
            AccountData[inlinewithplayerID][phoneShown] = false;
        }
        CallRemoteFunction("DisconnectPlayerCalling", "dd", playerid, inlinewithplayerID);
        Info(inlinewithplayerID, "Call disconnected...");
    }
    return 1;
}

forward OnOutcomingCall(playerid, const targetnumber[]);
public OnOutcomingCall(playerid, const targetnumber[])
{
    HideAllSmartphone(playerid);

    new contnstr[25];
    format(contnstr, sizeof(contnstr), "%s", targetnumber);
    for(new cid; cid < MAX_CONTACTS; ++cid)
    {
        if(ContactData[playerid][cid][contactExists])
        {
            if(!strcmp(ContactData[playerid][cid][contactNumber], targetnumber, false))
            {
                format(contnstr, sizeof(contnstr), "%s", ContactData[playerid][cid][contactName]);
            }
        }
    }
    PlayerTextDrawSetString(playerid, ContactNameTD[playerid], contnstr);
    PlayerTextDrawSetString(playerid, StatusDialingTD[playerid], "Ringing...");

    new targetnumberownerid = GetNumberOwner(targetnumber);
    if(IsPlayerConnected(targetnumberownerid) && targetnumberownerid != INVALID_PLAYER_ID)
    {
        if(AccountData[targetnumberownerid][phoneAirplaneMode])
        {
            PlayerTextDrawSetString(playerid, StatusDialingTD[playerid], "Number is not active...");
            AccountData[playerid][phoneIncomingCall] = true;
        }
        else if(AccountData[targetnumberownerid][phoneIncomingCall] || AccountData[targetnumberownerid][phoneDurringConversation])
        {
            PlayerTextDrawSetString(playerid, StatusDialingTD[playerid], "The line is busy...");
            AccountData[playerid][phoneIncomingCall] = true;
        }
        else
        {
            AccountData[playerid][phoneCallingWithPlayerID] = targetnumberownerid;
            AccountData[playerid][phoneIncomingCall] = false;
            OnIncomingCall(targetnumberownerid, AccountData[playerid][pPhone]);
        }
    }
    ApplyAnimation(playerid, "ped", "phone_talk", 3.1, 0, 1, 0, 1, 1, 1);
    RemovePlayerAttachedObject(playerid, 9);
    SetPlayerAttachedObject(playerid, 9, 18870, 6,  0.099000, 0.009999, 0.000000,  78.200027, 179.000061, -1.500000,  1.000000, 1.000000, 1.000000); // 276
    Toggle_CallTD(playerid, true);
    PlayerTextDrawShow(playerid, RedButtonoutComingCall[playerid]);
    return 1;
}

forward OnIncomingCall(playerid, const fromnumber[]);
public OnIncomingCall(playerid, const fromnumber[])
{
    HideAllSmartphone(playerid);

    new contnstr[25];
    format(contnstr, sizeof(contnstr), "%s", fromnumber);
    for(new cid; cid < MAX_CONTACTS; ++cid)
    {
        if(ContactData[playerid][cid][contactExists])
        {
            if(!strcmp(ContactData[playerid][cid][contactNumber], fromnumber, false))
            {
                format(contnstr, sizeof(contnstr), "%s", ContactData[playerid][cid][contactName]);
            }
        }
    }
    if(!AccountData[playerid][phoneShown])
        AccountData[playerid][phoneShown] = true;

    PlayerTextDrawSetString(playerid, ContactNameTD[playerid], contnstr);
    PlayerTextDrawSetString(playerid, StatusDialingTD[playerid], "Incoming call...");
    PlayAudioStreamForPlayer(playerid, AccountData[playerid][phoneCallRingtone], 0.0, 0.0, 0.0, 30.0, 0); // Starting own ringtone

    for(new i; i < 29; i++) PlayerTextDrawShow(playerid, HandphoneTelpon[playerid][i]);
    PlayerTextDrawShow(playerid, ContactNameTD[playerid]);
    PlayerTextDrawShow(playerid, StatusDialingTD[playerid]);
    PlayerTextDrawShow(playerid, RedButtonincomingCall[playerid]);
    PlayerTextDrawShow(playerid, GreenButtonincomingCall[playerid]);
    PlayerTextDrawShow(playerid, RedCButtonincomingCall[playerid]);
    PlayerTextDrawShow(playerid, GreenCButtonincomingCall[playerid]);
    SelectTextDraw(playerid, 0xFF9999FF);
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_TWITTER_LOGIN:
        {
            if(!response) return 1;
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_LOGIN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Login Twitter",
            "Error: Cannot be empty!\nHi, welcome to Twitter!\nPlease enter your registered Twitter username:", "Input", "Cancel");

            if(strcmp(inputtext, AccountData[playerid][TwitterName])) return ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Twitter account %s not found!", inputtext));

            ShowPlayerDialog(playerid, DIALOG_TWITTER_LOGINPASSWORD, DIALOG_STYLE_PASSWORD, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Login Twitter",
            sprintf("Hi, %s!\nPlease enter your Twitter account password to log in:", inputtext), "Input", "Cancel");
        }
        case DIALOG_TWITTER_LOGINPASSWORD:
        {
            if(!response) return 1;
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_LOGINPASSWORD, DIALOG_STYLE_PASSWORD, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Login Twitter",
            sprintf("Error: You must enter a password!\nHi, %s!\nPlease enter your Twitter account password to log in:", AccountData[playerid][TwitterName]), "Input", "Cancel");

            if(strcmp(inputtext, AccountData[playerid][TwitterPassword])) return ShowPlayerDialog(playerid, DIALOG_TWITTER_LOGINPASSWORD, DIALOG_STYLE_PASSWORD, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Login Twitter",
            sprintf("Error: The password you entered is incorrect!\nHi, %s!\nPlease enter your Twitter account password to log in:", AccountData[playerid][TwitterName]), "Input", "Cancel");

            AccountData[playerid][Twitter] = true;
            Toggle_TwitterHome(playerid, false);
            Toggle_TwitterHomepage(playerid, true);
        }
        case DIALOG_TWITTER_SIGN:
        {
            if(!response) return 1;
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_SIGN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Register Twitter", "Error: Cannot be empty!\nHi, welcome to Twitter!\
            \nPlease enter your Twitter username, this will be displayed on every tweet you post:\
            \nRemember: Username can only contain letters and numbers, no symbols!\
            \nUsername length 7 - 24 characters!", "Set", "Cancel");

            if(strlen(inputtext) < 7 || strlen(inputtext) > 24) return ShowPlayerDialog(playerid, DIALOG_TWITTER_SIGN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Register Twitter", "Error: Name cannot be less than 7 or more than 24 characters!\nHi, welcome to Twitter!\
            \nPlease enter your Twitter username, this will be displayed on every tweet you post:\
            \nRemember: Username can only contain letters and numbers, no symbols!\
            \nUsername length 7 - 24 characters!", "Set", "Cancel");

            format(AccountData[playerid][pTempText], 24, inputtext);
            ShowPlayerDialog(playerid, DIALOG_TWITTER_SIGNPASSWORD, DIALOG_STYLE_PASSWORD, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Register Twitter",
            sprintf("Hi %s!\nPlease enter a password for your Twitter account:\nRemember: Password length 7 - 32 characters!\nThis step cannot be canceled!", inputtext), "Set", "");
        }
        case DIALOG_TWITTER_SIGNPASSWORD:
        {
            if(!response) return 1;
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_SIGNPASSWORD, DIALOG_STYLE_PASSWORD, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Register Twitter",
            sprintf("Error: Cannot be empty!\nHi, %s!\nPlease enter a password for your Twitter account:\nRemember: Password length 7 - 32 characters!\nThis step cannot be canceled!", AccountData[playerid][pTempText]), "Set", "");

            if(strlen(inputtext) < 7 || strlen(inputtext) > 32) return ShowPlayerDialog(playerid, DIALOG_TWITTER_SIGNPASSWORD, DIALOG_STYLE_PASSWORD, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Register Twitter",
            sprintf("Error: Password cannot be less than 7 or more than 32 characters!\nHi, %s!\nPlease enter a password for your Twitter account:\nRemember: Password length 7 - 32 characters!\nThis step cannot be canceled!", AccountData[playerid][pTempText]), "Set", "");

            format(AccountData[playerid][TwitterName], 128, AccountData[playerid][pTempText]);
            format(AccountData[playerid][TwitterPassword], 64, inputtext);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully created Twitter account, please log in!");
        }
        case DialogOpenContact:
        {
            if(!response) return 1;
            switch(listitem)
            {
                case 0: // 
                {
                    ShowPlayerDialog(playerid, DIALOG_ADD_CONTACT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact",
                "Please enter the name of the contact to be saved below:", "Set", "Cancel"); // "Add Contact"
                }
                case 1: //
                {
                    ShowContactList(playerid);
                }
            }
        }
        case DIALOG_AIRDROPDISPLAY:
        {
            if(!response) return 1;
            switch(listitem)
            {
                case 0: // izin airdrop
                {
                    switch(AccountData[playerid][AirdropPermission])
                    {
                        case false: AccountData[playerid][AirdropPermission] = true;
                        case true: AccountData[playerid][AirdropPermission] = false;
                    }

                    new strings[255];
                    format(strings, sizeof(strings), "Status: %s\nShare Contacts", AccountData[playerid][AirdropPermission] ? ""LIGHTGREEN"Share Contact allowed" : ""RED"Share Contact not allowed");
                    
                    ShowPlayerDialog(playerid, DIALOG_AIRDROPDISPLAY, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Airdrop", strings, "Select", "Cancel");
                }
                case 1: // share
                {
                    if(!AccountData[playerid][AirdropPermission]) //"Please allow Share Contact permission first!"
                        return ShowTDN(playerid, NOTIFICATION_WARNING, "Please allow Share Contact permission first!");

                    new frmxt[255], count = 0;

                    foreach(new i : Player) if (i != playerid) if (IsPlayerNearPlayer(playerid, i, 2.0) && AccountData[i][AirdropPermission])
                    {
                        format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
                        NearestPlayer[playerid][count++] = i;
                    }

                    if(count == 0)
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Airdrop",
                        "There are no players near you!", "Close", "");
                    }

                    ShowPlayerDialog(playerid, DIALOG_AIRDROP, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Airdrop", frmxt, "Select", "Cancel");
                }
            }
        }
        case DIALOG_AIRDROP:
        {
            if(!response) return 1;
            new targetid = NearestPlayer[playerid][listitem]; //"That player is not connected to the server!"
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!"); //"That player is not near you!"
            if(!IsPlayerNearPlayer(playerid, targetid, 2.5)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!"); //"You haven't selected a person to share the contact with!"
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't selected a person to share the contact with!");

            SetPVarString(targetid, "NumberPhone", AccountData[playerid][pPhone]);
            strpack(AccountData[targetid][pNamaAirdrop], ReturnName(playerid), MAX_PLAYER_NAME);

            new shstr[522];
            format(shstr, sizeof(shstr), "You received a contact save request from:\nName: %s\nPhone Number: %s\nAre you sure you want to save this contact?", AccountData[playerid][pName], AccountData[playerid][pPhone]);
            ShowPlayerDialog(targetid, DIALOG_AIRDROP_CONF, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Airdrop", shstr, "Yes", "No");
        }
        case DIALOG_AIRDROP_CONF:
        {
            if(!response) return 1;

            new frmtname[64], frmtnumber[64], tss[255];            

            GetPVarString(playerid, "NumberPhone", frmtnumber, sizeof(frmtnumber));
            strunpack(frmtname, AccountData[playerid][pNamaAirdrop]);

            if(IsNumberAlreadySaved(playerid, frmtnumber)) return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("That number is already registered in your contacts as %s", GetMySavedContactName(playerid, frmtnumber)));
            if(CountPlayerContact(playerid) >= MAX_CONTACTS) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your contact storage is full!");

            for(new cid = 0; cid < MAX_CONTACTS; cid ++)
            {
                if(!ContactData[playerid][cid][contactExists])
                {
                    ContactData[playerid][cid][contactExists] = true;
                    ContactData[playerid][cid][contactOwnerID] = GetUCPSQLID(playerid);
                    format(ContactData[playerid][cid][contactNumber], sizeof(frmtnumber), "%s", frmtnumber);
                    format(ContactData[playerid][cid][contactName], sizeof(frmtname), "%s", frmtname);

                    mysql_format(g_SQL, tss, sizeof(tss), "INSERT INTO `contacts` SET `ID`=%d, `contactName`='%s', `contactNumber`='%s', `contactOwner`=%d, `contactUnread`=0", GetUCPSQLID(playerid), ContactData[playerid][cid][contactName], ContactData[playerid][cid][contactNumber], ContactData[playerid][cid][contactOwnerID]);
                    mysql_tquery(g_SQL, tss, "OnContactAdded", "dd", playerid, cid);
                    return 1;
                }
            }
        }
        case DANN_BOOMBOX:
        {
            if(!response)
            {
                SendClientMessageEx(playerid, COLOR_WHITE, ""VERONADOT"You have canceled the music.");
                return 1; //"You have turned off the Boombox."
            }
            switch(listitem)
            {
                case 0:
                {
                    if(GetPVarType(playerid, "BBArea")) //"stops the music"
                    {
                        SendRPMeAboveHead(playerid, "stops the music", X11_PLUM1);
                        foreach(new i : Player)
                        {
                            if(IsPlayerInDynamicArea(i, GetPVarInt(playerid, "BBArea")))
                            {
                                StopStream(i);
                            }
                        }
                        DeletePVar(playerid, "BBStation");
                    }
                    SendClientMessageEx(playerid, COLOR_WHITE, "{00ff00}[!]{ffffff}: You have turned off the Boombox."); //"You have turned off the Boombox."
                }
                case 1:
                {
                    static jskc[512];
                    format(jskc, sizeof(jskc), ""VERONA_ARWIN"Boombox Music - Brighten your life as bright as the morning sun\n\n"VERONA_ARWIN"We recommend you to upload the mp3 file to Discord first.\n"RED_E"Note: This feature does not support direct YouTube links!\n\n"YELLOW"(If the mp3 file has been uploaded to Discord, please copy the link and paste it below):");
                    ShowPlayerDialog(playerid, DANN_BOOMBOX1, DIALOG_STYLE_INPUT, "Boombox Play Music", jskc, "Play", "Cancel");
                }
            }
        }
        case DANN_BOOMBOX1:
        {
            if(response == 1)
            {
                if(isnull(inputtext))
                {
                    ShowTDN(playerid, NOTIFICATION_WARNING, "You haven't entered a URL!");
                    return 1;
                }
                if(strlen(inputtext))
                {
                    if(GetPVarType(playerid, "PlacedBB"))
                    {
                        foreach(new i : Player)
                        {
                            if(IsPlayerInDynamicArea(i, GetPVarInt(playerid, "BBArea")))
                            {
                                PlayStream(i, inputtext, GetPVarFloat(playerid, "BBX"), GetPVarFloat(playerid, "BBY"), GetPVarFloat(playerid, "BBZ"), 30.0, 1);
                            }
                        }
                        SetPVarString(playerid, "BBStation", inputtext);
                    }
                }
            }
        }
        case DIALOG_ADD_CONTACT:
        {
            if(!response) return 1;

            if(isnull(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_ADD_CONTACT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact", //"Add Contact"
                "Error: Cannot be empty!\nPlease enter the name of the contact to be saved below:", "Set", "Cancel");
                return 1;
            }

            if(strlen(inputtext) < 1 || strlen(inputtext) > 64)
            {
                ShowPlayerDialog(playerid, DIALOG_ADD_CONTACT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact", //"Add Contact"
                "Error: Cannot be less than 1 or more than 64 characters!\nPlease enter the name of the contact to be saved below:", "Set", "Cancel");
                return 1;
            }
            
            strpack(AccountData[playerid][pTempText], inputtext, 64);
            ShowPlayerDialog(playerid, DIALOG_ADD_CONTACTNUMB, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact", //"Add Contact"
            sprintf("Please enter the phone number of %s:", inputtext), "Input", "Back");
        }
        case DIALOG_ADD_CONTACTNUMB:
        {
            if(!response)
            {
                ShowPlayerDialog(playerid, DIALOG_ADD_CONTACT, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact", //"Add Contact"
                "Please enter the name of the contact to be saved below:", "Set", "Cancel");
                return 1;
            }

            if(isnull(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_ADD_CONTACTNUMB, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact", //"Add Contact"
                "Error: Cannot be empty!\nPlease enter the contact's phone number to be saved below:", "Input", "Back");
                return 1;
            }

            if(!IsNumeric(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_ADD_CONTACTNUMB, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Contact", //"Add Contact"
                "Error: Enter the contact's phone number with numbers only!\nPlease enter the contact's phone number to be saved below:", "Input", "Back");
                return 1;
            }

            if(IsNumberAlreadySaved(playerid, inputtext)) return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("That number is already registered in your contacts as %s", GetMySavedContactName(playerid, inputtext)));
            if(CountPlayerContact(playerid) >= MAX_CONTACTS) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your contact storage is full!");

            new tss[255], frmtname[64];

            strunpack(frmtname, AccountData[playerid][pTempText]);
            for(new cid = 0; cid < MAX_CONTACTS; cid++)
            {
                if(!ContactData[playerid][cid][contactExists])
                {
                    ContactData[playerid][cid][contactExists] = true;
                    ContactData[playerid][cid][contactOwnerID] = GetUCPSQLID(playerid);
                    format(ContactData[playerid][cid][contactNumber], 64, inputtext);
                    format(ContactData[playerid][cid][contactName], 64, frmtname);
                
                    mysql_format(g_SQL, tss, sizeof(tss), "INSERT INTO `contacts` SET `ID`=%d, `contactName`='%s', `contactNumber`='%s', `contactOwner`=%d, `contactUnread`=0", GetUCPSQLID(playerid), ContactData[playerid][cid][contactName], ContactData[playerid][cid][contactNumber], ContactData[playerid][cid][contactOwnerID]);
                    mysql_tquery(g_SQL, tss, "OnContactAdded", "dd", playerid, cid);    
                    return 1;
                }
            }
        }
        case DialogTelepon:
        {
            if(!response) return 1;

            if(AccountData[playerid][phoneAirplaneMode])
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Smartphone is in Airplane Mode!");

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DialogTelepon, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Phone", //"Phone"
            "Error: Cannot be empty!\nPlease enter the phone number you want to call:", "Input", "Cancel");
               
            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DialogTelepon, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Phone", //"Phone"
            "Error: Can only be filled with numbers!\nPlease enter the phone number you want to call:", "Input", "Cancel");

            if(!strcmp(inputtext, "110", true)) // Police
            {
                Dialog_Show(playerid, CALLCENTER_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Emergency Call", //"Police Emergency Call"
                "Enter your problem that you want to report to the police below\
                \nExplain the details and problems you are experiencing and want to report to the police:", "Send", "Cancel");
            }
            else if(!strcmp(inputtext, "118", true)) // Ems
            {
                Dialog_Show(playerid, CALLCENTER_EMS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Hospital Emergency Call", //"Hospital Emergency Call"
                "Enter your problem that you want to report to the Hospital below\
                \nExplain the details and problems you are experiencing and want to report to the Hospital:", "Send", "Cancel");
            }
            else if(!strcmp(inputtext, "117", true)) // Government
            {
                Dialog_Show(playerid, CALLCENTER_PEMDA, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Government Call Center", //"Government Call Center"
                "Enter your problem that you want to report to the Government below\
                \nExplain the details and problems you are experiencing and want to report to the Government:", "Send", "Cancel");
            }
            else
            {
                new targetnumberownerid = GetNumberOwner(inputtext);
                if(!IsPlayerConnected(targetnumberownerid) || targetnumberownerid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that number is currently inactive!");
                if(!strcmp(AccountData[playerid][pPhone], inputtext, false)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot call yourself!");
                OnOutcomingCall(playerid, inputtext);
            }

    
        }
        case DialogContact:
        {
            new index = ListedContacts[playerid][listitem];

            if(!response)
            {
                ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");

                PlayerContactPage[playerid] = 0;
                return true;
            }

            if(strfind(inputtext, "<< Previous Page") != -1)
            {
                PlayerContactPage[playerid] --;
                ShowContactList(playerid);
                return true;
            }

            if(strfind(inputtext, ">> Next Page") != -1)
            {
                new next_page = PlayerContactPage[playerid] + 1;
                new start_index = next_page * 15;
                if(ContactData[playerid][start_index][contactExists])
                {
                    PlayerContactPage[playerid] ++;
                    ShowContactList(playerid);
                }
                else
                {
                    PlayerContactPage[playerid] = PlayerContactPage[playerid];
                    ShowContactList(playerid);
                    Error(playerid, "You have no more contacts on the next page!");
                }
                return true;
            }

            /*if(!strcmp(inputtext, ">> Next Page", true))
            {
                mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `contacts` WHERE `ID` = %d ORDER BY ID ASC LIMIT %d, 15", AccountData[playerid][pID], (PlayerContactPage[playerid] + 1) * 15);
                result = mysql_query(g_SQL, query, true);
                if(cache_num_rows())
                {
                    cache_delete(result);
                    PlayerContactPage[playerid] ++;
                    ShowContactList(playerid);
                }
                else
                {
                    cache_delete(result);
                    PlayerContactPage[playerid] = PlayerContactPage[playerid];
                    ShowContactList(playerid);
                }
                return true;
            }*/

            if(ContactData[playerid][index][contactExists])
            {
                AccountData[playerid][pContact] = index;
                
                ShowPlayerDialog(playerid, DialogContactMenus, DIALOG_STYLE_LIST, sprintf(""KCRP"KRYPTON CITY ROLEPLAY"WHITE" - %s", ContactData[playerid][AccountData[playerid][pContact]][contactName]),
                "Call\
                \n"GRAY"Whatsapp\
                \nShare Location\
                \n"GRAY"Edit Contact Name\
                \nEdit Contact Number\
                \n"GRAY"Block/Unblock Contact\
                \nDelete Contact", "Select", "Cancel");
            }
            
            for(new i = 0; i < MAX_CONTACTS; i++) {
                ListedContacts[playerid][i] = -1;
            }
        }
        case DIALOG_YELLOW_PAGE_EMPTY:
        {
            if(!response)
            {
                return AccountData[playerid][CurrentlyReadYellow] = false;
            }

            ShowPlayerDialog(playerid, DIALOG_YELLOW_PAGE_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Create Ad", "Enter the ad you want to create below:", "Send", "Back");
        }
        case DIALOG_YELLOW_PAGE:
        {
            if(!response)
            {
                return AccountData[playerid][CurrentlyReadYellow] = false;
            }
            
            new cQuery[333];
            mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `yellowpages` WHERE ID=1");
            mysql_query(g_SQL, cQuery);
            if(cache_num_rows())
            {
                new YellowSender[64], YellowNumber[64], YellowMessage[128], frmxt[598];
                if(listitem >= 0 && listitem < cache_num_rows())
                {
                    cache_get_value_name(listitem, "YellowFrom", YellowSender);
                    cache_get_value_name(listitem, "YellowPhone", YellowNumber);
                    cache_get_value_name(listitem, "YellowText", YellowMessage);
                
                    SetPVarString(playerid, "YellowNumber", YellowNumber);
                    format(frmxt, sizeof(frmxt), ""WHITE"Sender: "YELLOW"%s\n"BLUEJEGE"%s", YellowSender, YellowMessage);
                    ShowPlayerDialog(playerid, DIALOG_YELLOW_CALL, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Iklan",
                    frmxt, "Call", "Cancel");
                }
            }
        }
        case DIALOG_YELLOW_PAGE_MENU:
        {
            if(!response)
            {
                AccountData[playerid][CurrentlyReadYellow] = false;
                return 1;
            }
            
            switch(listitem)
            {
                case 0: // Lihat Iklan
                {
                    ShowPlayerYellowsPage(playerid);
                }
                case 1: //Create Ad
                {
                    ShowPlayerDialog(playerid, DIALOG_YELLOW_PAGE_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Create Ad",
                    "Enter the ad you want to create below:", "Send", "Back");
                }
            }
        }
        case DIALOG_YELLOW_CALL:
        {
            if(!response)
            {
                SetPVarString(playerid, "YellowNumber", "");
                ShowPlayerYellowsPage(playerid);
                return 1;
            }

            new YellowPhoneNumber[64];
            GetPVarString(playerid, "YellowNumber", YellowPhoneNumber, sizeof(YellowPhoneNumber));
            
            new ownernumberID = GetNumberOwner(YellowPhoneNumber);
            if(!strcmp(YellowPhoneNumber, AccountData[playerid][pPhone], false)) 
            {
                AccountData[playerid][CurrentlyReadYellow] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That number is busy!");
            }

            if(!IsPlayerConnected(ownernumberID)) 
            {
                AccountData[playerid][CurrentlyReadYellow] = false;
                return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
            }

            OnOutcomingCall(playerid, sprintf("%s", YellowPhoneNumber));
            AccountData[playerid][CurrentlyReadYellow] = false;
        }
        case DIALOG_YELLOW_PAGE_SEND:
        {
            if(!response) 
            {
                AccountData[playerid][CurrentlyReadYellow] = false;
                return 1;
            }

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_YELLOW_PAGE_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Buat Iklan",
                "Error: Ad cannot be empty!\nEnter the ad you want to create below:", "Send", "Back");
            
            if(strlen(inputtext) < 1 || strlen(inputtext) > 128) return ShowPlayerDialog(playerid, DIALOG_YELLOW_PAGE_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Buat Iklan",
                "Error: Ad cannot be less than 1 or more than 128 characters!\nEnter the ad you want to create below:", "Send", "Back");
            
            if(!IsValidFormatText(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet",
                "Error: Using the '\'' sign or anything like it is prohibited!\nEnter the Tweet you want to create below:", "Send", "Back");

            new frmttime[255], query[600];
            new hours, minutes, seconds, years, months, days;
            gettime(hours, minutes, seconds);
            getdate(years, months, days);
            format(frmttime, sizeof(frmttime), "%02d/%02d/%02d %02d:%02d:%02d", years, months, days, hours, minutes, seconds);

            mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `yellowpages` (`ID`, `YellowFrom`, `YellowPhone`, `YellowDate`, `YellowText`) VALUES ('1', '%s', '%s', '%s', '%s')", ReturnName(playerid), AccountData[playerid][pPhone], frmttime, inputtext);
            mysql_tquery(g_SQL, query, "OnPlayerAdvert", "d", playerid);
            foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][IsLoggedIn]) if (i != playerid)
            {
                if(AccountData[i][CurrentlyReadYellow]) return ShowPlayerYellowsPage(i);
            }
        }
        case DIALOG_WHATSAPP_CHAT:
        {
            new cidt = AccountData[playerid][pContact];
            if(!response) 
            {
                ShowWhatsappList(playerid);
                AccountData[playerid][CurrentlyReadWA] = false;
            }
            else
            {
                new title[100];
                format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][cidt][contactName]); //"Enter the WhatsApp message you want to send below:"
                ShowPlayerDialog(playerid, DIALOG_WHATSAPP_SEND, DIALOG_STYLE_INPUT, title, "Enter the WhatsApp message you want to send below:", "Send", "Back");
            }
            return 1;
        }
        case DIALOG_WHATSAPP_CHAT_EMPTY:
        {
            new cidt = AccountData[playerid][pContact];
            if(!response) 
            {
                ShowWhatsappList(playerid);
                AccountData[playerid][CurrentlyReadWA] = false;
            }
            else
            {
                new title[100];
                format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][cidt][contactName]); //"Enter the WhatsApp message you want to send below:"
                ShowPlayerDialog(playerid, DIALOG_WHATSAPP_SEND, DIALOG_STYLE_INPUT, title, "Enter the WhatsApp message you want to send below:", "Send", "Back");
            }
            return 1;
        }
        case DIALOG_WHATSAPP_SEND:
        {
            if(!response) 
            {
                AccountData[playerid][CurrentlyReadWA] = false;
                return 1;
            }
            
            new cidt = AccountData[playerid][pContact];
            new targetid = GetNumberOwner(ContactData[playerid][cidt][contactNumber]);
            if(targetid == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that phone number is currently inactive!");
            new ChatID = (AccountData[playerid][pMaskID]+AccountData[targetid][pMaskID]);

            new title[100];
            format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][cidt][contactName]);

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_WHATSAPP_SEND, DIALOG_STYLE_INPUT, title, 
            "Error: Message cannot be empty!\nEnter the WhatsApp message you want to send below:", "Send", "Back");

            if(strlen(inputtext) < 1 || strlen(inputtext) > 128) return ShowPlayerDialog(playerid, DIALOG_WHATSAPP_SEND, DIALOG_STYLE_INPUT, title, 
            "Error: Message cannot be less than 1 or more than 128 characters!\nEnter the WhatsApp message you want to send below:", "Send", "Back");

            if(!IsValidFormatText(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet",
            "Error: Using the '\'' sign or anything like it is prohibited!\nEnter the Tweet you want to create below:", "Send", "Back");

            if(CheckNumberBlocked(targetid, AccountData[playerid][pPhone])) return ShowTDN(playerid, NOTIFICATION_WARNING, "You cannot send a message, your number is blocked!");

            for(new i; i < MAX_CONTACTS; i ++) {
                if(ContactData[targetid][i][contactExists]) {
                    if(!strcmp(ContactData[targetid][i][contactNumber], AccountData[playerid][pPhone], false)) {
                        ContactData[targetid][i][contactUnread] += 1;
                    }
                }
                new dbstr[151];
                mysql_format(g_SQL, dbstr, sizeof(dbstr), "UPDATE `contacts` SET `contactUnread` = %d WHERE `contactID` = %d", ContactData[targetid][i][contactUnread], ContactData[targetid][i][contactID]);
                mysql_tquery(g_SQL, dbstr);
            }
            new frmttime[255];
            new hours, minutes, seconds, years, months, days;
            gettime(hours, minutes, seconds);
            getdate(years, months, days);
            format(frmttime, sizeof(frmttime), "%02d-%02d-%02d %02d:%02d:%02d", years, months, days, hours, minutes, seconds);

            new query[1048];
            mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `whatsapp_chats` (`ID`, `chatTimestamp`, `chatSender`, `chatMessage`) VALUES ('%d', '%s', '%s', '%s')", ChatID, frmttime, GetMySavedContactName(targetid, AccountData[playerid][pPhone]), inputtext);
            mysql_tquery(g_SQL, query, "OnWhatsappSent", "iiii", playerid, targetid, cidt, (AccountData[playerid][pMaskID]+AccountData[targetid][pMaskID]));
        }
        case DIALOG_TWITTER_POST_EMPTY:
        {
            if(!response)
            {
                AccountData[playerid][CurrentlyReadTwitter] = false;
                return 1;
            }

            ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet", "Enter the Tweet you want to create below:", "Send", "Back");
        }
        case DIALOG_TWITTER_POST:
        {
            if(!response)
            {
                AccountData[playerid][CurrentlyReadTwitter] = false;
                return 1;
            }

            ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet", "Enter the Tweet you want to create below:", "Send", "Back");
        }
        case DIALOG_TWITTER_POST_SEND:
        {
            if(!response) 
            {
                AccountData[playerid][CurrentlyReadTwitter] = false;
                return 1;
            }

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet",
                "Error: Tweet cannot be empty!\nEnter the Tweet you want to create below:", "Send", "Back");
            
            if(strlen(inputtext) < 1 || strlen(inputtext) > 128) return ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet",
                "Error: Tweet cannot be less than 1 or more than 128 characters!\nEnter the Tweet you want to create below:", "Send", "Back");

            if(!IsValidFormatText(inputtext)) return ShowPlayerDialog(playerid, DIALOG_TWITTER_POST_SEND, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "GRAY"- Send Tweet",
            "Error: Using the '\'' sign or anything like it is prohibited!\nEnter the Tweet you want to create below:", "Send", "Back");

            new frmttime[255], query[522];
            new hours, minutes, seconds, years, months, days;
            gettime(hours, minutes, seconds);
            getdate(years, months, days);
            format(frmttime, sizeof(frmttime), "%02d/%02d/%02d %02d:%02d:%02d", years, months, days, hours, minutes, seconds);

            mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`) VALUES ('1', '%s', '%s', '%s')", ReturnPlayerName(playerid), frmttime, inputtext);
            mysql_tquery(g_SQL, query, "OnPlayerTweet", "d", playerid);
            AddTweetLog(AccountData[playerid][pName], AccountData[playerid][pUCP], inputtext);

            foreach(new i : Player) if (AccountData[i][pSpawned] && AccountData[i][CurrentlyReadTwitter]) {
                ShowPlayerTwitterPage(i);
            }
        }
        case DialogContactMenus:
        {
            if(!response)
            {
                ShowContactList(playerid);
                return 1;
            }

            new cidt = AccountData[playerid][pContact];
            new ownernumber = GetNumberOwner(ContactData[playerid][cidt][contactNumber]);
            switch(listitem)
            {
                case 0:// Panggil
                {
                    if(AccountData[playerid][phoneAirplaneMode]) //"Smartphone is in Airplane Mode!"
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "Smartphone is in Airplane Mode!");
                        
                    new targetnumber[25];
                    format(targetnumber, sizeof(targetnumber), "%s", ContactData[playerid][cidt][contactNumber]);
                    if(!strcmp(AccountData[playerid][pPhone], targetnumber, false)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot call yourself!");
                    if(!IsPlayerConnected(ownernumber)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that number is currently inactive!");
                    if(CheckNumberBlocked(playerid, AccountData[ownernumber][pPhone])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have blocked that number, unblock it first!");
                    if(CheckNumberBlocked(ownernumber, AccountData[playerid][pPhone])) return ShowTDN(playerid, NOTIFICATION_WARNING, "Cannot make this call, your number is blocked!");
                    OnOutcomingCall(playerid, targetnumber);
                }
                case 1:// Whatsapp
                {
                    if(AccountData[playerid][phoneAirplaneMode]) //"Smartphone is in Airplane Mode!"
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "Smartphone is in Airplane Mode!");

                    if(!IsPlayerConnected(ownernumber)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that number is not active in the city!");
                    if(CheckNumberBlocked(playerid, AccountData[ownernumber][pPhone])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have blocked that number, unblock it first!");

                    new query[525], harlem[128];
                    mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `whatsapp_chats` WHERE `ID`=%d ORDER BY `chatTimestamp` ASC LIMIT 30", AccountData[playerid][pMaskID]+AccountData[ownernumber][pMaskID]);
                    mysql_query(g_SQL, query);
                    if(cache_num_rows())
                    {
                        if(cache_num_rows() >= 30)
                        {
                            mysql_format(g_SQL, harlem, sizeof(harlem), "DELETE FROM `whatsapp_chats` WHERE `ID`=%d", AccountData[playerid][pMaskID]+AccountData[ownernumber][pMaskID]);
                            mysql_tquery(g_SQL, harlem);
                        }

                        new list[2500], date[64], issuer[24], watext[128];

                        ContactData[playerid][cidt][contactUnread] = 0;
                        mysql_format(g_SQL, query, sizeof(query), "UPDATE `contacts` SET `contactUnread`= 0 WHERE `contactID`=%d", ContactData[playerid][cidt][contactID]);
                        mysql_tquery(g_SQL, query);

                        format(list, sizeof(list), "Date\tSender\tMessage\n");
                        for(new i; i < cache_num_rows(); ++i)
                        {
                            cache_get_value_name(i, "chatTimestamp", date);
                            cache_get_value_name(i, "chatSender", issuer);
                            cache_get_value_name(i, "chatMessage", watext);
                        
                            format(list, sizeof(list), "%s%s\t%s\t%s\n", list, date, issuer, watext);
                        }
                        new title[100];
                        format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][cidt][contactName]);
                        ShowPlayerDialog(playerid, DIALOG_WHATSAPP_CHAT, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Send", "Back");
                    }
                    else 
                    {
                        new list[208], title[102];
                        format(list, sizeof(list), "Date\tSender\tMessage\n");
                        format(list, sizeof(list), "%sMessages and calls are end-to-end encrypted.", list);
                        format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][cidt][contactName]);
                        ShowPlayerDialog(playerid, DIALOG_WHATSAPP_CHAT_EMPTY, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Send", "Back");
                    }
                    AccountData[playerid][CurrentlyReadWA] = true;
                }
                case 2:// Shareloc
                {
                    if(AccountData[playerid][phoneAirplaneMode]) //"Smartphone is in Airplane Mode!"
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "Smartphone is in Airplane Mode!");

                    if(!IsPlayerConnected(ownernumber)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that number is not active in the city!");
                    if(CheckNumberBlocked(playerid, AccountData[ownernumber][pPhone])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have blocked that number, unblock it first!");
                    if(CheckNumberBlocked(ownernumber, AccountData[playerid][pPhone])) return ShowTDN(playerid, NOTIFICATION_WARNING, "You cannot send shareloc, your number is blocked!");

                    static Float:x, Float:y, Float:z;
                    GetPlayerPos(playerid, x, y, z);

                    if (SharelocSender[ownernumber] != INVALID_STREAMER_ID) 
                        DestroyDynamicMapIcon(SharelocSender[ownernumber]);

                    SharelocSender[ownernumber] = CreateDynamicMapIcon(x, y, z, 0, COLOR_CLIENT, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), ownernumber, 5000.0, MAPICON_GLOBAL, -1, 0); //"Successfully sent location to %s"
                    SharelocTimer[ownernumber] = 120;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully sent location to %s", ReturnName(ownernumber))); //"%s sent you a shareloc"
                    Syntax(ownernumber, "%s sent you a shareloc", GetMySavedContactName(ownernumber, AccountData[playerid][pPhone]));
                }
                case 3: // Edit Name Contact
                {
                    ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Name", //"Edit Contact Name"
                    sprintf("Please enter a new name to apply to the contact %s", ContactData[playerid][cidt][contactName]), "Save", "Cancel");
                }
                case 4: // Edit Number
                {
                    ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNUMBER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Number", //"Edit Contact Number"
                    sprintf("Please enter a new number to apply to the contact %s", ContactData[playerid][cidt][contactName]), "Save", "Cancel");
                }
                case 5: // Block Contact
                {
                    switch(ContactData[playerid][cidt][contactBlocked])
                    {
                        case 0:
                        {
                            ContactData[playerid][cidt][contactBlocked] = 1;
                            mysql_query(g_SQL, sprintf("UPDATE `contacts` SET `contactBlocked` = %d WHERE `ID` = '%d' AND `contactID` = '%d'", ContactData[playerid][cidt][contactBlocked], AccountData[playerid][pID], ContactData[playerid][cidt][contactID]), false);
                            ShowContactList(playerid);
                            
                            Info(playerid, "You blocked contact %s (%s)", ContactData[playerid][cidt][contactName], ContactData[playerid][cidt][contactNumber]); //"You blocked contact %s (%s)"
                        }
                        case 1:
                        {
                            ContactData[playerid][cidt][contactBlocked] = 0;
                            mysql_query(g_SQL, sprintf("UPDATE `contacts` SET `contactBlocked` = %d WHERE `ID` = '%d' AND `contactID` = '%d'", ContactData[playerid][cidt][contactBlocked], AccountData[playerid][pID], ContactData[playerid][cidt][contactID]), false);
                            ShowContactList(playerid);
                            
                            Info(playerid, "You unblocked contact %s (%s)", ContactData[playerid][cidt][contactName], ContactData[playerid][cidt][contactNumber]); //"You unblocked contact %s (%s)"
                        }
                    }
                }
                case 6:// Delete Contact
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have deleted %s from your contact list!", ContactData[playerid][cidt][contactName]));
                    
                    static frmtx[188];
                    mysql_format(g_SQL, frmtx, sizeof(frmtx), "DELETE FROM `contacts` WHERE `ID` = '%d' AND `contactID` = '%d'", AccountData[playerid][pID], ContactData[playerid][cidt][contactID]);
                    mysql_query(g_SQL, frmtx);
                    
                    ContactData[playerid][cidt][contactExists] = false;
                    ContactData[playerid][cidt][contactNumber] = 0;
                    ContactData[playerid][cidt][contactID] = 0;
                    PlayerContactPage[playerid] = 0;
                    
                    for (new i = 0; i < MAX_CONTACTS; i ++) {
                        ContactData[playerid][i][contactExists] = false;
                    }
                    
                    static cQuery[200];
                    mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `contacts` WHERE `ID`=%d AND `contactOwner`=%d", AccountData[playerid][pID], AccountData[playerid][pID]);
	                mysql_tquery(g_SQL, cQuery, "LoadPlayerContact", "d", playerid);
                    // ShowContactList(playerid);
                }
            }
        }
        case DialogContactMenu:
        {
            if(!response)
            {
                ShowContactList(playerid);
                return 1;
            }

            new cidt = AccountData[playerid][pContact];
            new ownernumber = GetNumberOwner(ContactData[playerid][cidt][contactNumber]);
            switch(listitem)
            {
                case 0:// Panggil
                {
                    if(AccountData[playerid][phoneAirplaneMode]) //"Smartphone is in Airplane Mode!"
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "Smartphone is in Airplane Mode!");

                    new targetnumber[25];
                    format(targetnumber, sizeof(targetnumber), "%s", ContactData[playerid][cidt][contactNumber]);
                    if(!strcmp(AccountData[playerid][pPhone], targetnumber, false)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot call yourself!");
                    if(!IsPlayerConnected(ownernumber)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that number is currently inactive!");
                    if(CheckNumberBlocked(playerid, AccountData[ownernumber][pPhone])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have blocked that number, unblock it first!");
                    if(CheckNumberBlocked(ownernumber, AccountData[playerid][pPhone])) return ShowTDN(playerid, NOTIFICATION_WARNING, "Cannot make this call, your number is blocked!");
                    OnOutcomingCall(playerid, targetnumber);
                }
                case 1:// Shareloc
                {
                    if(AccountData[playerid][phoneAirplaneMode]) //"Smartphone is in Airplane Mode!"
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "Smartphone is in Airplane Mode!");

                    if(!IsPlayerConnected(ownernumber)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Sorry, that number is not active in the city!");
                    if(CheckNumberBlocked(playerid, AccountData[ownernumber][pPhone])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have blocked that number, unblock it first!");
                    if(CheckNumberBlocked(ownernumber, AccountData[playerid][pPhone])) return ShowTDN(playerid, NOTIFICATION_WARNING, "You cannot send shareloc, your number is blocked!");

                    static Float:x, Float:y, Float:z;
                    GetPlayerPos(playerid, x, y, z);

                    if (SharelocSender[ownernumber] != INVALID_STREAMER_ID)
                        DestroyDynamicMapIcon(SharelocSender[ownernumber]);

                    SharelocSender[ownernumber] = CreateDynamicMapIcon(x, y, z, 0, COLOR_CLIENT, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), ownernumber, 5000.0, MAPICON_GLOBAL, -1, 0); //"Successfully sent location to %s"
                    SharelocTimer[ownernumber] = 120;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully sent location to %s", ReturnName(ownernumber))); //"%s sent you a shareloc"
                    Syntax(ownernumber, "%s sent you a shareloc", GetMySavedContactName(ownernumber, AccountData[playerid][pPhone]));
                }
                case 2: // Edit Name Contact
                {
                    ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Name", //"Edit Contact Name"
                    sprintf("Please enter a new name to apply to the contact %s", ContactData[playerid][cidt][contactName]), "Save", "Cancel");
                }
                case 3: // Edit Number
                {
                    ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNUMBER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Number", //"Edit Contact Number"
                    sprintf("Please enter a new number to apply to the contact %s", ContactData[playerid][cidt][contactName]), "Save", "Cancel");
                }
                case 4: // Block Contact
                {
                    switch(ContactData[playerid][cidt][contactBlocked])
                    {
                        case 0:
                        {
                            ContactData[playerid][cidt][contactBlocked] = 1;
                            mysql_query(g_SQL, sprintf("UPDATE `contacts` SET `contactBlocked` = %d WHERE `ID` = '%d' AND `contactID` = '%d'", ContactData[playerid][cidt][contactBlocked], AccountData[playerid][pID], ContactData[playerid][cidt][contactID]), false);
                            ShowContactList(playerid);

                            Info(playerid, "You blocked contact %s (%s)", ContactData[playerid][cidt][contactName], ContactData[playerid][cidt][contactNumber]); //"You blocked contact %s (%s)"
                        }
                        case 1:
                        {
                            ContactData[playerid][cidt][contactBlocked] = 0;
                            mysql_query(g_SQL, sprintf("UPDATE `contacts` SET `contactBlocked` = %d WHERE `ID` = '%d' AND `contactID` = '%d'", ContactData[playerid][cidt][contactBlocked], AccountData[playerid][pID], ContactData[playerid][cidt][contactID]), false);
                            ShowContactList(playerid);

                            Info(playerid, "You unblocked contact %s (%s)", ContactData[playerid][cidt][contactName], ContactData[playerid][cidt][contactNumber]); //"You unblocked contact %s (%s)"
                        }
                    }
                }
                case 5:// Delete Contact
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have deleted %s from your contact list!", ContactData[playerid][cidt][contactName]));

                    static frmtx[188];
                    mysql_format(g_SQL, frmtx, sizeof(frmtx), "DELETE FROM `contacts` WHERE `ID` = '%d' AND `contactID` = '%d'", AccountData[playerid][pID], ContactData[playerid][cidt][contactID]);
                    mysql_query(g_SQL, frmtx);

                    ContactData[playerid][cidt][contactExists] = false;
                    ContactData[playerid][cidt][contactNumber] = 0;
                    ContactData[playerid][cidt][contactID] = 0;
                    PlayerContactPage[playerid] = 0;

                    for (new i = 0; i < MAX_CONTACTS; i ++) {
                        ContactData[playerid][i][contactExists] = false;
                    }

                    static cQuery[200];
                    mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `contacts` WHERE `ID`=%d AND `contactOwner`=%d", AccountData[playerid][pID], AccountData[playerid][pID]);
	                mysql_tquery(g_SQL, cQuery, "LoadPlayerContact", "d", playerid);
                    // ShowContactList(playerid);
                }
            }
        }
        case DIALOG_EDIT_CONTACTNUMBER:
        {
            if(response)
            {
                if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNUMBER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Number", //"Edit Contact Number"
                sprintf("Error: Cannot be empty!\nPlease enter a new number to apply to the contact %s", ContactData[playerid][AccountData[playerid][pContact]][contactName]), "Save", "Cancel");

                if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNUMBER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Number", //"Edit Contact Number"
                sprintf("Error: Can only be filled with numbers!\nPlease enter a new number to apply to the contact %s", ContactData[playerid][AccountData[playerid][pContact]][contactName]), "Save", "Cancel");

                CallLocalFunction("OnContactEditNumber", "dds", playerid, AccountData[playerid][pContact], inputtext);
            }
            else ShowContactList(playerid);
        }
        case DIALOG_EDIT_CONTACTNAME:
        {
            if(response)
            {
                if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Name", //"Edit Contact Name"
                sprintf("Error: Cannot be empty!\nPlease enter a new name to apply to the contact %s", ContactData[playerid][AccountData[playerid][pContact]][contactName]), "Save", "Cancel");

                if(IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Name", //"Edit Contact Name"
                sprintf("Error: Cannot enter all numbers!\nPlease enter a new name to apply to the contact %s", ContactData[playerid][AccountData[playerid][pContact]][contactName]), "Save", "Cancel");

                if(strlen(inputtext) < 1 || strlen(inputtext) > 32) return ShowPlayerDialog(playerid, DIALOG_EDIT_CONTACTNAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Edit Contact Name", //"Edit Contact Name"
                sprintf("Error: Name cannot be less than 1 or more than 32 characters!\nPlease enter a new name to apply to the contact %s", ContactData[playerid][AccountData[playerid][pContact]][contactName]), "Save", "Cancel");

                CallLocalFunction("OnContactEditName", "dds", playerid, AccountData[playerid][pContact], inputtext);
            }
            else ShowContactList(playerid);
        }
        case DialogTransfer:
        {
            if(!response) return false;
            
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DialogTransfer, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
            "Error: Must be filled, cannot be empty!\nPlease enter the account number you want to transfer to:", "Submit", "Cancel");

            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DialogTransfer, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
            "Error: Can only be filled with numbers!\nPlease enter the account number you want to transfer to:", "Submit", "Cancel");

            if(strval(inputtext) == AccountData[playerid][pBankRek]) return ShowPlayerDialog(playerid, DialogTransfer, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
            "Error: Cannot send to your own account!\nPlease enter the account number you want to transfer to:", "Submit", "Cancel");

            new query[128];
            mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `player_characters` WHERE `Char_BankRek`=%d", strval(inputtext));
            mysql_tquery(g_SQL, query, "SearchBankRek", "dd", playerid, strval(inputtext));
        }
        case DialogTransfer1:
        {
            if(!response) return 1;

            new targetid = GetRekeningOwner(AccountData[playerid][pTransferRek]);

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DialogTransfer1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
            "Error: Must be filled, cannot be empty!\nPlease enter the amount you want to send to that account:", "Send", "Cancel"); 
        
            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DialogTransfer1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
            "Error: Can only be filled with numbers!\nPlease enter the amount you want to send to that account:", "Send", "Cancel");
        
            if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pBankMoney]) return ShowPlayerDialog(playerid, DialogTransfer1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
            "Error: Invalid amount!\nPlease enter the amount you want to send to that account:", "Send", "Cancel");
        
            if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "The account owner is not connected to the server!");
            AccountData[targetid][pBankMoney] += strval(inputtext);
            AccountData[playerid][pBankMoney] -= strval(inputtext);
            SendClientMessageEx(targetid, -1, "[i] You received a transfer from // Account Name: %s // Transfer Amount: "GREEN"%s", AccountData[playerid][pName], FormatMoney(strval(inputtext)));
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully sent %s to account %d", FormatMoney(strval(inputtext)), AccountData[playerid][pTransferRek]));
            
            foreach(new i : Player) if (AccountData[i][pAdmin] >= 1 && IsPlayerConnected(i))
			{
				SendClientMessageEx(i, -1, ""YELLOW"[Transfer Logs]: %s(%d) transferred %s to %s(%d)", AccountData[playerid][pName], playerid, FormatMoney(strval(inputtext)), AccountData[targetid][pName], targetid);
			}
            new frmxt[255]; //"Transferred money to account %d for $%d"
			format(frmxt, sizeof(frmxt), "Transferred money to account %d for $%d", AccountData[playerid][pTransferRek], strval(inputtext));
			AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], frmxt, strval(inputtext));
            AccountData[playerid][pTransferRek] = 0;
        }
        case DialogSpotify:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the music");
            if(response)
            {
                switch(listitem)
                {
                    case 0:
                    {
                        SendRPMeAboveHead(playerid, "turns off the music on their Spotify", X11_PLUM1);
                        StopStream(playerid);
                    }
                    case 1:
                    {
                        static jskc[512];
                        format(jskc, sizeof(jskc), ""VERONA_ARWIN"Spotify Music - Brighten your life as bright as the morning sun\n\n"VERONA_ARWIN"We recommend you to upload the mp3 file to Discord first.\n"RED_E"Note: This feature does not support direct YouTube links!\n\n"YELLOW"(If the mp3 file has been uploaded to Discord, please copy the link and paste it below):");
                        ShowPlayerDialog(playerid, DialogSpotify1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Spotify", jskc, "Input", "Cancel"); //"Spotify"
                    }
                }
            }
        }
        case DialogSpotify1:
        {
            if(response == 1)
            {
                if(isnull(inputtext))
                {
                    ShowTDN(playerid, NOTIFICATION_WARNING, "You haven't entered a music URL!");
                    return 1;
                }
                if(strlen(inputtext))
                {
                    PlayStream(playerid, inputtext, 0.0, 0.0, 0.0, 1, 0);
                }
            }
        }
        case LokasiGps:
        {
            if(!response) return 1;
            if(!PlayerHasItem(playerid, "Smartphone")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a smartphone!");

            switch(listitem)
            {
                case 0:
                {
                    new minsty[4096];
                    format(minsty, sizeof(minsty), "Name\tLocation\tDistance\
                    \nKCRP City Hall\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"KCRP Police Headquarters\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nPillbox Hospital\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"KCRP City Workshop\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nKCRP Lounge\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"KCRP Wedding\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nKCRP Marketplace\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"KCRP Dealer\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nKCRP Carnival\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Warehouse 1\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nWarehouse 2\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Warehouse 3\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nSports Store\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"KCRP Motel\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nKCRP Insurance LS\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"KCRP Insurance LV\t"GRAY"%s\t"YELLOW"%.2f m\
                    \n"GRAY"Island\t"GRAY"%s\t"YELLOW"%.2f m\
                    \n"GRAY"Drag Race\t"GRAY"%s\t"YELLOW"%.2f m\
                    ",
                    GetLocation(1480.7584, -1738.7942, 13.5469), GetPlayerDistanceFromPoint(playerid, 1480.7584, -1738.7942, 13.5469), //BalaiKota
                    GetLocation(1808.0857, -1772.9553, 13.5990), GetPlayerDistanceFromPoint(playerid, 1808.0857, -1772.9553, 13.5990), //Kanpol
                    GetLocation(1309.9310,-1380.4731,13.6265), GetPlayerDistanceFromPoint(playerid, 1309.9310,-1380.4731,13.6265), //EMS
                    GetLocation(1339.3677, 725.6096, 10.8203), GetPlayerDistanceFromPoint(playerid, 1339.3677, 725.6096, 10.8203), //Workshop
                    GetLocation(543.9780, -1794.9819, 6.0188), GetPlayerDistanceFromPoint(playerid, 543.9780, -1794.9819, 6.0188), //Merchant
                    GetLocation(-2536.2944, -281.2034, 37.4442), GetPlayerDistanceFromPoint(playerid, -2536.2944, -281.2034, 37.4442), //Wedding
                    GetLocation(2698.7671, -2451.8760, 13.6643), GetPlayerDistanceFromPoint(playerid, 2698.7671, -2451.8760, 13.6643), //market
                    GetLocation(1052.7136, -937.0538, 42.7113), GetPlayerDistanceFromPoint(playerid, 371.4002,-1338.3128,14.3725), //Dealer
                    GetLocation(370.1793, -2035.8577, 7.6719), GetPlayerDistanceFromPoint(playerid, 370.1793, -2035.8577, 7.6719), //carnaval
                    GetLocation(-65.5184,-1120.9523,1.0781), GetPlayerDistanceFromPoint(playerid, -65.5184,-1120.9523,1.0781), //warehouse 1
                    GetLocation(-135.2708, 1116.9998, 20.1966), GetPlayerDistanceFromPoint(playerid, -135.2708, 1116.9998, 20.1966), //warehouse 2
                    GetLocation(1865.5657, -1792.6924, 13.5469), GetPlayerDistanceFromPoint(playerid, 1865.5657, -1792.6924, 13.5469), //warehouse 3
                    GetLocation(1386.1796, 292.9582, 19.5469), GetPlayerDistanceFromPoint(playerid, 1386.1796, 292.9582, 19.5469), //TokoOlahraga
                    GetLocation(944.1133, -1708.3372, 13.5546), GetPlayerDistanceFromPoint(playerid, 944.1133, -1708.3372, 13.5546), //MOtel
                    GetLocation(1838.2612, -1398.4840, 13.5625), GetPlayerDistanceFromPoint(playerid, 1838.2612, -1398.4840, 13.5625), //AsuransiLS
                    GetLocation(40.9869, 1211.4176, 19.0493), GetPlayerDistanceFromPoint(playerid, 40.9869, 1211.4176, 19.0493), //AsuransiLV
                    GetLocation(-2608.0696, -2323.1155, 11.2235), GetPlayerDistanceFromPoint(playerid, -2608.0696, -2323.1155, 11.2235), //Pulau
                    GetLocation(2832.8967, 1903.7570, 10.8203), GetPlayerDistanceFromPoint(playerid, 2832.8967, 1903.7570, 10.8203)); //drag race
                    ShowPlayerDialog(playerid, LokasiUmum, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- GPS", minsty, "Select", "Cancel");
                }
                case 1:
                {
                    new minsty[4012];
                    format(minsty, sizeof(minsty), "Job\tName\tLocation\tDistance\
                    \n"GRAY"Electrician Job\t"GRAY"( Multiplayer Job )\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nBus Driver\tKCRP Terminal\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Chicken Farmer #1\t"GRAY"KCRP Chicken Coop\t%s\t"YELLOW"%.2f m\
                    \nChicken Farmer #2\tKCRP Chicken Office\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Farmer #1\t"GRAY"Seed Purchase\t%s\t"YELLOW"%.2f m\
                    \nFarmer #2\tPlantation Field\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Farmer #3\t"GRAY"Plant Processing\t%s\t"YELLOW"%.2f m\
                    \nLumberjack\tWood Forest\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Cargo\t"GRAY"Cargo Truck Pickup\t%s\t"YELLOW"%.2f m\
                    \nCow Milker\tMilking Location\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Miner #1\t"GRAY"KCRP Mining\t%s\t"YELLOW"%.2f m\
                    \nMiner #2\tStone Washing\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Miner #3\t"GRAY"Stone Smelting\t%s\t"YELLOW"%.2f m\
                    \nTailor #1\tTailor Office\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Tailor #2\t"GRAY"Clothing Sale\t%s\t"YELLOW"%.2f m\
                    \nRecycler #1\tSorting Place\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Recycler #2\t"GRAY"Recycling Place\t%s\t"YELLOW"%.2f m\
                    \nOil Worker #1\tGet Oil\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Oil Worker #2\t"GRAY"Refined Oil\t%s\t"YELLOW"%.2f m\
                    \nOil Worker #3\tMixing Oil\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Oil Worker #4\t"GRAY"Gas Sale\t%s\t"YELLOW"%.2f m\
                    \nFisherman #1\tBoat Rental\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Fisherman #2\t"GRAY"Fishing Spot\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nMixer Driver\t"GRAY"Start Working\t"GRAY"%s\t"YELLOW"%.2f m\
                    \nTrashmaster (CLOSED)\tSidejob\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Mower\t"GRAY"Sidejob\t%s\t"YELLOW"%.2f m\
                    \nSweeper\tSidejob\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Delivery\t"GRAY"Sidejob\t%s\t"YELLOW"%.2f m\
                    \nForklift\tSidejob\t%s\t"YELLOW"%.2f m\
                    ",
                    GetLocation(-2521.1821, -621.8853, 132.7418), GetPlayerDistanceFromPoint(playerid, -2521.1821, -621.8853, 132.7418),
                    GetLocation(96.0680,-272.6256,1.5781), GetPlayerDistanceFromPoint(playerid, 96.0680,-272.6256,1.5781),
                    GetLocation(1546.5872,28.7098,24.1406), GetPlayerDistanceFromPoint(playerid, 1546.5872,28.7098,24.1406),
                    GetLocation(167.7695 ,-52.3998, 1.5869), GetPlayerDistanceFromPoint(playerid, 167.7695 ,-52.3998, 1.5869),
                    GetLocation(-547.7806, -185.1288, 78.4063), GetPlayerDistanceFromPoint(playerid, -547.7806, -185.1288, 78.4063),
                    GetLocation(-376.1269, -1439.9231, 25.7266), GetPlayerDistanceFromPoint(playerid, -376.1269, -1439.9231, 25.7266),
                    GetLocation(3.9224, 66.8390, 3.1172), GetPlayerDistanceFromPoint(playerid, 3.9224, 66.8390, 3.1172),
                    GetLocation(-1989.8452, -2436.0818, 30.6250), GetPlayerDistanceFromPoint(playerid, -1989.8452, -2436.0818, 30.6250),
                    GetLocation(-1704.2260, 49.6503, 3.5495), GetPlayerDistanceFromPoint(playerid, 1000.6763,-1440.7540,13.5468),//1000.6763,-1440.7540,13.5468
                    GetLocation(306.8608,1141.2626,8.5859), GetPlayerDistanceFromPoint(playerid, 306.8608,1141.2626,8.5859),
                    GetLocation(686.9853,895.7302,-39.5328), GetPlayerDistanceFromPoint(playerid, 686.9853,895.7302,-39.5328),
                    GetLocation(1392.2047, -317.5911, 3.1937), GetPlayerDistanceFromPoint(playerid, 1392.2047, -317.5911, 3.1937),
                    GetLocation(1030.5327, -335.3852, 73.9922), GetPlayerDistanceFromPoint(playerid, 1030.5327, -335.3852, 73.9922),
                    GetLocation(1760.1749, -1583.7728, 13.5363), GetPlayerDistanceFromPoint(playerid, 1760.1749, -1583.7728, 13.5363),
                    GetLocation(2724.0186, -2439.6694, 17.1501), GetPlayerDistanceFromPoint(playerid, 2724.0186, -2439.6694, 17.1501),
                    GetLocation(2297.9268, 2764.1992, 10.8203), GetPlayerDistanceFromPoint(playerid, 2297.9268, 2764.1992, 10.8203),
                    GetLocation(-31.6359, 1386.9554, 9.1719), GetPlayerDistanceFromPoint(playerid, -31.6359, 1386.9554, 9.1719),
                    GetLocation(471.9127, 1299.1512, 9.7176), GetPlayerDistanceFromPoint(playerid, 471.9127, 1299.1512, 9.7176),
                    GetLocation(497.5595, 1518.7350, 1.0000), GetPlayerDistanceFromPoint(playerid, 497.5595, 1518.7350, 1.0000),
                    GetLocation(652.9443, 1232.3210, 11.5778), GetPlayerDistanceFromPoint(playerid, 652.9443, 1232.3210, 11.5778),
                    GetLocation(2721.5564, -2452.1064 ,17.1401), GetPlayerDistanceFromPoint(playerid, 2721.5564, -2452.1064 ,17.1401),
                    GetLocation(111.3999, -1895.6553, 2.9408), GetPlayerDistanceFromPoint(playerid, 111.3999, -1895.6553, 2.9408),
                    GetLocation(352.4596, -2669.7722, -0.0401), GetPlayerDistanceFromPoint(playerid, 352.4596, -2669.7722, -0.0401),
                    GetLocation(641.2187,1238.3390,11.6796), GetPlayerDistanceFromPoint(playerid, 641.2187,1238.3390,11.6796),
                    GetLocation(1037.3827, -305.1682, 74.0922), GetPlayerDistanceFromPoint(playerid, 1037.3827, -305.1682, 74.0922),
                    GetLocation(2118.1814, -1188.9286, 23.9358), GetPlayerDistanceFromPoint(playerid, 2118.1814, -1188.9286, 23.9358),
                    GetLocation(604.9979, -1508.6365, 14.9549), GetPlayerDistanceFromPoint(playerid, 604.9979, -1508.6365, 14.9549),
                    GetLocation(1001.3441, -1445.8391, 13.5469), GetPlayerDistanceFromPoint(playerid, 1001.3441, -1445.8391, 13.5469),
                    GetLocation(-1723.7289, -63.5671, 3.5547), GetPlayerDistanceFromPoint(playerid, -1723.7289, -63.5671, 3.5547));
                    ShowPlayerDialog(playerid, LokasiPeWorkan, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- GPS", minsty, "Select", "Cancel");
                }
                case 2:
                {
                    new minsty[1218];
                    format(minsty, sizeof(minsty), "Hobby\tName\tLocation\tDistance\
                    \nFishing #1\tFishing Spot\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Fishing #2\t"GRAY"Fish Sale\t%s\t"YELLOW"%.2f m\
                    \nHunting #1\tHunting Spot\t%s\t"YELLOW"%.2f m\
                    \n"GRAY"Hunting #2\t"GRAY"Hunting Results Sale\t%s\t"YELLOW"%.2f m\
                    ",
                    GetLocation(383.1566,-2075.2007,7.8359), GetPlayerDistanceFromPoint(playerid, 383.1566,-2075.2007,7.8359),
                    GetLocation(1052.0156,-345.4073,73.9922), GetPlayerDistanceFromPoint(playerid, 1052.0156,-345.4073,73.9922),
                    GetLocation(-387.3126,-2259.8279,45.5646), GetPlayerDistanceFromPoint(playerid, -387.3126,-2259.8279,45.5646),
                    GetLocation(-1693.3431,-88.9088,3.5654), GetPlayerDistanceFromPoint(playerid, -1693.3431,-88.9088,3.5654)); //"Hobby\tName\tLocation\tDistance", "Fishing #1", "Fishing Spot", "Fishing #2", "Fish Sale", "Hunting #1", "Hunting Spot", "Hunting #2", "Hunting Results Sale"
                    ShowPlayerDialog(playerid, LokasiHobi, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- GPS", minsty, "Select", "Cancel");
                }
                case 3:
                {
                    ShowPlayerDialog(playerid, LokasiPertokoan, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- GPS",
                    "Nearest Clothing Store\
                    \n"GRAY"Nearest Electronics Store", "Select", "Cancel");
                }
                case 4:
                {
                    new id = NearestAtm(playerid);
                    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no ATM near your position!");
                    
                    SetPlayerRaceCheckpoint(playerid, 1, AtmData[id][atmX], AtmData[id][atmY], AtmData[id][atmZ], AtmData[id][atmX], AtmData[id][atmY], AtmData[id][atmZ], 5.0);
                    pMapCP[playerid] = true;
                    Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                }
                case 5:
                {
                    new id = GarkotNearby(playerid);
                    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Public Garage near your position!");

                    SetPlayerRaceCheckpoint(playerid, 1, PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2], PublicGarage[id][pgPOS][0], PublicGarage[id][pgPOS][1], PublicGarage[id][pgPOS][2], 5.0);
                    pMapCP[playerid] = true;
                    Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                }
                case 6:
                {
                    new id = NearbyTrash(playerid);
                    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Trash Bin near your position!");
                    
                    SetPlayerRaceCheckpoint(playerid, 1, TrashData[id][trashPos][0], TrashData[id][trashPos][1], TrashData[id][trashPos][2], 0.0, 0.0, 0.0 ,5.0);
                    pMapCP[playerid] = true;
                    Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                }
                case 7:
                {
                    new id = WarungNearby(playerid);
                    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Stall near your position!");

                    SetPlayerRaceCheckpoint(playerid, 1, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], 5.0);
                    pMapCP[playerid] = true;
                    Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                }
                case 8: // Pom bensin
                {
                    new id = GasFuelNearby(playerid);
                    if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Gas Station near your position!");
                    
                    SetPlayerRaceCheckpoint(playerid, 1, PomNearest[id][0], PomNearest[id][1], PomNearest[id][2], PomNearest[id][0], PomNearest[id][1], PomNearest[id][2], 5.0);
                    pMapCP[playerid] = true;
                    Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                }
                case 9: // Workshop Modshop
                {
                    SetPlayerRaceCheckpoint(playerid, 1, 1101.4049, -1233.4498, 15.8203, 1101.4049, -1233.4498, 15.8203, 5.0);
                    pMapCP[playerid] = true;
                    Info(playerid, "Please follow the blip marked on your map");
                }
                case 10:// Rumah saya
                {
                    new bool: found = false;
                    foreach(new id : House)
                    {
                        if(House_HaveAccess(playerid, id))
                        {
                            AccountData[playerid][pTrackHoused] = true;
                            SetPlayerRaceCheckpoint(playerid, 1, HouseData[id][hsExtPos][0], HouseData[id][hsExtPos][1], HouseData[id][hsExtPos][2], HouseData[id][hsExtPos][0], HouseData[id][hsExtPos][1], HouseData[id][hsExtPos][2], 4.0);
                            ShowTDN(playerid, NOTIFICATION_INFO, "Location has been marked on the map!");
                            found = true;
                        }
                    }
                    if(!found) ShowTDN(playerid, NOTIFICATION_ERROR, "You do not own/hold the key to a house!");
                }
                case 11:
                {
                    DisablePlayerRaceCheckpoint(playerid); //"Successfully removed Checkpoint"
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully removed Checkpoint");
                    pMapCP[playerid] = false;
                }
                case 12:
                {
                    if(!IsValidDynamicMapIcon(SharelocSender[playerid]))
                    {
                        return ShowTDN(playerid, NOTIFICATION_ERROR, "No one has sent you a share location!");
                    }
                    else
                    {
                        ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully removed Shareloc!");

                        DestroyDynamicMapIcon(SharelocSender[playerid]);
                        SharelocSender[playerid] = INVALID_STREAMER_ID;
                        SharelocTimer[playerid] = 0;
                    }
                }
            }
        }
        case LokasiPertokoan:
        {
            if(response)
            {
                switch(listitem)
                {
                    case 0: // Cloth
                    {
                        new id = ClothesStoreNearby(playerid);
                        if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Clothing Store near your position!");

                        SetPlayerRaceCheckpoint(playerid, 1, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], 5.0);
                        pMapCP[playerid] = true;
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                    }
                    case 1: // elektronik
                    {
                        new id = ElectronicStoreNearby(playerid);
                        if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no Electronics Store near your position!");

                        SetPlayerRaceCheckpoint(playerid, 1, WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], WarungData[id][warungPOS][0], WarungData[id][warungPOS][1], WarungData[id][warungPOS][2], 5.0);
                        pMapCP[playerid] = true;
                        Info(playerid, "Please follow the blip marked on your map");
                    }
                }
            }
        }
        case LokasiPeWorkan:
        {
            if(response)
            {
                switch(listitem)
                {
                    case 0:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -2521.1821, -621.8853, 132.7418, -2521.1821, -621.8853, 132.7418, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 1:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 96.0680,-272.6256,1.5781, 96.0680,-272.6256,1.5781, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 2:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1546.5872,28.7098,24.1406, 1546.5872,28.7098,24.1406, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 3:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 167.7695 ,-52.3998, 1.5869, 167.7695 ,-52.3998, 1.5869, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 4:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -547.7806, -185.1288, 78.4063, -547.7806, -185.1288, 78.4063, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 5:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -376.1269, -1439.9231, 25.7266, -376.1269, -1439.9231, 25.7266, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 6:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 3.9224, 66.8390, 3.1172, 3.9224, 66.8390, 3.1172, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 7:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -1989.8452, -2436.0818, 30.6250, -1989.8452, -2436.0818, 30.6250, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 8:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1000.6763,-1440.7540,13.5468, 1000.6763,-1440.7540,13.5468, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 9:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 306.8608,1141.2626,8.5859, 306.8608,1141.2626,8.5859, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 10:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 686.9853,895.7302,-39.5328, 686.9853,895.7302,-39.5328, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 11:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1392.2047, -317.5911, 3.1937, 1392.2047, -317.5911, 3.1937, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 12:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1030.5327, -335.3852, 73.9922, 1030.5327, -335.3852, 73.9922, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 13:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1760.1749, -1583.7728, 13.5363, 1760.1749, -1583.7728, 13.5363, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 14:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2724.0186, -2439.6694, 17.1501, 2724.0186, -2439.6694, 17.1501, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 15:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2297.9268, 2764.1992, 10.8203, 2297.9268, 2764.1992, 10.8203, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 16:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -31.6359, 1386.9554, 9.1719, -31.6359, 1386.9554, 9.1719, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 17:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 471.9127, 1299.1512, 9.7176, 471.9127, 1299.1512, 9.7176, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 18:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 497.5595, 1518.7350, 1.0000, 497.5595, 1518.7350, 1.0000, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 19:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 652.9443, 1232.3210, 11.5778, 652.9443, 1232.3210, 11.5778, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 20:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2721.5564, -2452.1064 ,17.1401, 2721.5564, -2452.1064 ,17.1401, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 21:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 111.3999, -1895.6553, 2.9408, 111.3999, -1895.6553, 2.9408, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 22:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 352.4596, -2669.7722, -0.0401, 352.4596, -2669.7722, -0.0401, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 23:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 641.2187,1238.3390,11.6796, 641.2187,1238.3390,11.6796, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 24:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1037.3827, -305.1682, 74.0922, 1037.3827, -305.1682, 74.0922, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 25:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2118.1814, -1188.9286, 23.9358, 2118.1814, -1188.9286, 23.9358, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 26:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 604.9979, -1508.6365, 14.9549, 604.9979, -1508.6365, 14.9549, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 27:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1001.3441, -1445.8391, 13.5469, 1001.3441, -1445.8391,13.5469, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 28:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -1723.7289, -63.5671, 3.5547, -1723.7289, -63.5671,3.5547, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 29:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2386.5820,563.6393,10.3691, 2386.5820,563.6393,10.3691, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                }
            }
        }
        case LokasiUmum:
        {
            if(response)
            {
                switch(listitem)
                {
                    case 0:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1480.7584, -1738.7942, 13.5469, 1480.7584, -1738.7942, 13.5469, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 1:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1808.0857, -1772.9553, 13.5990, 1808.0857, -1772.9553, 13.5990, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 2:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1309.9310, -1380.4731, 13.6265, 1309.9310, -1380.4731, 13.6265, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 3:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1339.3677, 725.6096, 10.8203, 1339.3677, 725.6096, 10.8203, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 4:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 543.9780, -1794.9819, 6.0188 , 543.9780, -1794.9819, 6.0188, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 5:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -2536.2944, -281.2034, 37.4442, -2536.2944, -281.2034, 37.4442, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 6:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2698.7671, -2451.8760, 13.6643, 2698.7671, -2451.8760, 13.6643, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 7:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 371.4002,-1338.3128,14.3725, 371.4002,-1338.3128,14.3725, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 8:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 370.1793, -2035.8577, 7.6719, 370.1793,-2035.8577, 7.6719, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 9:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -65.5184,-1120.9523,1.0781, -65.5184,-1120.9523,1.0781, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 10:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -135.2708, 1116.9998, 20.1966, -135.2708, 1116.9998, 20.1966, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 11:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1865.5657, -1792.6924, 13.5469, 1865.5657, -1792.6924, 13.5469, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 12:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1386.1796, 292.9582, 19.5469, 1386.1796, 292.9582, 19.5469, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 13:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 944.1133, -1708.3372, 13.5546, 944.1133, -1708.3372, 13.5546, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 14:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 1838.2612, -1398.4840, 13.5625, 1838.2612, -1398.4840, 13.5625, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 15:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 40.9869, 1211.4176, 19.0493, 40.9869, 1211.4176, 19.0493, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 16:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -2608.0696, -2323.1155, 11.2235, -2608.0696, -2323.1155, 11.2235, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                   	case 17:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 2832.8967, 1903.7570, 10.8203, 2832.8967, 1903.7570, 10.8203, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                }
            }
        }
        case LokasiHobi:
        {
            if(response)
            {
                switch(listitem)
                {
                    case 0:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, 383.1566,-2075.2007,7.8359, 383.1566,-2075.2007,7.8359, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 1:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -2057.3674, -2464.5283, 31.1797, -2057.3674, -2464.5283, 31.1797, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 2:
                    {
                        SetPlayerRaceCheckpoint(playerid, 1, -387.3126,-2259.8279,45.5646, -387.3126,-2259.8279,45.5646, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                    case 3:
                    {   
                        SetPlayerRaceCheckpoint(playerid, 1, -1693.3431,-88.9088,3.5654, -1693.3431,-88.9088,3.5654, 5.0);
                        Info(playerid, "Please follow the blip marked on your map"); //"Please follow the blip marked on your map"
                        pMapCP[playerid] = true;
                    }
                }
            }
        }
    }
    return 1;
}

ShowPlayerTwitterPage(playerid, bool:post = false) //"Twitter"
{
    if(post)
    {
        TweetPage[playerid] = 0;
    }
    new page = TweetPage[playerid];
    new offset = page * 5;

    mysql_tquery(g_SQL, sprintf(
        "SELECT * FROM `tweets` ORDER BY `TwitterDate` DESC LIMIT %d, 6", offset
    ), "ShowTweetTD", "dd", playerid, page);
	return 1;
}

FUNC::ShowTweetTD(playerid, page) //"Twitter"
{
    #define index_tweet_kotak_kecil 37
    #define index_tweet_kotak_besar 42
    #define index_tweet_owner 47
    #define index_tweet_message 52

    new tempTweetFrom[24], tempTweetDate[64], tempTweetText[128];

    for(new i = 0; i < 36; i++)
    {
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][i]);
    }
    for(new i = 0; i < cache_num_rows() && i < 5; i++)
    {
        cache_get_value_name(i, "TwitterFrom", tempTweetFrom);
        cache_get_value_name(i, "TwitterDate", tempTweetDate);
        cache_get_value_name(i, "TwitterText", tempTweetText);
        PlayerTextDrawSetString(playerid, HandphoneTwitter[playerid][index_tweet_owner + (i)], sprintf("%s", tempTweetFrom));
        PlayerTextDrawSetString(playerid, HandphoneTwitter[playerid][index_tweet_message + (i)], sprintf("%s", tempTweetText));
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][index_tweet_kotak_kecil + (i)]);
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][index_tweet_kotak_besar + (i)]);
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][index_tweet_owner + (i)]);
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][index_tweet_message + (i)]);
    }

    if(page != 0)
    {
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][60]);
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][58]);
    }
    else
    {
        PlayerTextDrawHide(playerid, HandphoneTwitter[playerid][60]);
        PlayerTextDrawHide(playerid, HandphoneTwitter[playerid][58]);
    }

    if(cache_num_rows() >= 5)
    {
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][59]);
        PlayerTextDrawShow(playerid, HandphoneTwitter[playerid][57]);
    }
    else
    {
        PlayerTextDrawHide(playerid, HandphoneTwitter[playerid][59]);
        PlayerTextDrawHide(playerid, HandphoneTwitter[playerid][57]);
    }
    return 1;
}

ShowPlayerYellowsPage(playerid, bool:reset = false) //"Yellow Pages"
{
    if(reset)
    {
        YellowPage[playerid] = 0;
    }
    new page = YellowPage[playerid];
    new offset = page * 5;

    mysql_tquery(g_SQL, sprintf(
        "SELECT * FROM `yellowpages` ORDER BY `YellowDate` DESC LIMIT %d, 6", offset
    ), "ShowYellowTD", "dd", playerid, page);
    return 1;
}

FUNC::ShowYellowTD(playerid, page) //"Yellow Pages"
{
    #define index_yellow_kotak_kecil 37
    #define index_yellow_kotak_besar 42
    #define index_yellow_owner 47
    #define index_yellow_text 52

    new tempYellowFrom[24], tempYellowDate[64], tempYellowText[128], tempYellowPhone[24];

    for(new i = 0; i < 36; i++)
    {
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][i]);
    }
    for(new i = 0; i < cache_num_rows() && i < 5; i++)
    {
        cache_get_value_name(i, "YellowFrom", tempYellowFrom);
        cache_get_value_name(i, "YellowPhone", tempYellowPhone);
        cache_get_value_name(i, "YellowDate", tempYellowDate);
        cache_get_value_name(i, "YellowText", tempYellowText);

        new owner[64];
        format(owner, sizeof(owner), "%s - %s", tempYellowFrom, tempYellowPhone);

        PlayerTextDrawSetString(playerid, HandphoneAds[playerid][index_yellow_owner + i], owner);
        PlayerTextDrawSetString(playerid, HandphoneAds[playerid][index_yellow_text + i], tempYellowText);
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][index_yellow_kotak_kecil + (i)]);
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][index_yellow_kotak_besar + (i)]);
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][index_yellow_owner + i]);
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][index_yellow_text + i]);
    }
    if(page != 0)
    {
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][60]);
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][58]);
    }
    else
    {
        PlayerTextDrawHide(playerid, HandphoneAds[playerid][60]);
        PlayerTextDrawHide(playerid, HandphoneAds[playerid][58]);
    }

    if(cache_num_rows() >= 5)
    {
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][57]);
        PlayerTextDrawShow(playerid, HandphoneAds[playerid][59]);
    }
    else
    {
        PlayerTextDrawHide(playerid, HandphoneAds[playerid][57]);
        PlayerTextDrawHide(playerid, HandphoneAds[playerid][59]);
    }

    return 1;
}


forward SearchBankRek(playerid, norekening);
public SearchBankRek(playerid, norekening)
{
    if(!cache_num_rows())
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Account number not registered!");
        return 1;
    }
    else 
    {
        new ownerRek = GetRekeningOwner(norekening); //"That player is not connected to the server!"
        if(!IsPlayerConnected(ownerRek)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        AccountData[playerid][pTransferRek] = norekening;
        ShowPlayerDialog(playerid, DialogTransfer1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Transfer",
        "Please enter the amount you want to send to that account:", "Send", "Cancel");
    }
    return 1;
}

Dialog:SettingPhone(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0: //ttg ponsel
            { //"About Phone"
                static minsty[200];
                format(minsty, sizeof(minsty), "Aevhone X25 Owner: %s\
                \nPhone Number: %s\
                \nSeries Model Name: X25\
                \nSerial Number: VR81AXS23S33\nIMEI (slot 1): 7182991211\nIMEI (slot 2): 9928192882", ReturnName(playerid), AccountData[playerid][pPhone]);
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- About Phone", minsty, "Close", "");
            }
            case 1: // Change Ringtone
            {
                Dialog_Show(playerid, PhoneRingtone, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Change Ringtone", //"Change Ringtone"
                "Please enter the mp3 link that you have uploaded anywhere to be used as a ringtone for incoming calls\
                \nNOTE: You cannot enter a direct link from YouTube!", "Submit", "Cancel");
            }
            case 2: // Delete Nada Dering
            {
                AccountData[playerid][phoneCallRingtone][0] = EOS;
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully deleted ringtone!");
            }
            case 3: // Mode Pesawat
            {
                switch(AccountData[playerid][phoneAirplaneMode])
                {
                    case false:
                    {
                        AccountData[playerid][phoneAirplaneMode] = true;
                        ShowTDN(playerid, NOTIFICATION_INFO, "You have activated Airplane Mode");
                    }
                    case true:
                    {
                        AccountData[playerid][phoneAirplaneMode] = false;
                        ShowTDN(playerid, NOTIFICATION_INFO, "You have deactivated Airplane Mode");
                    }
                }
            }
        }
    }
    else ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!"); //"You have canceled the selection!"
    return 1;
}

Dialog:PhoneRingtone(playerid, response, listitem, inputtext[])
{
    if(!response) 
    {
        return Dialog_Show(playerid, SettingPhone, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Settings", //"Settings"
        "About Phone\
        \nChange Phone Ringtone", "Select", "Cancel");
    }

    if(isnull(inputtext)) return Dialog_Show(playerid, PhoneRingtone, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Change Ringtone", //"Change Ringtone"
    "Error: Cannot be empty!\nPlease enter the mp3 link that you have uploaded anywhere to be used as a ringtone for incoming calls\
    \nNOTE: You cannot enter a direct link from YouTube!", "Submit", "Cancel");
    
    if(IsNumeric(inputtext)) return Dialog_Show(playerid, PhoneRingtone, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Change Ringtone",
    "Error: Numbers are not allowed!\nPlease enter an MP3 link that you have uploaded anywhere. This will be used as your ringtone for incoming calls\
    \nNOTE: You cannot enter a direct link from YouTube!", "Submit", "Cancel");

    format(AccountData[playerid][phoneCallRingtone], 128, inputtext);
    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully changed call ringtone!");
    return 1;
}

Dialog:GpsMenu(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0: //Lokasi GPS
            {
                ShowPlayerDialog(playerid, LokasiGps, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Location",
                "Public Locations\
                \n"GRAY"Job Locations\
                \nHobby Locations\
                \n"GRAY"Store Locations\
                \nNearest ATM\
                \n"GRAY"Nearest Public Garage\
                \nNearest Trash Bin\
                \n"GRAY"Nearest Stall\
                \nNearest Gas Station\
                \n"GRAY"Modshop\
                \nMy House\
                \n"RED"(Disable Checkpoint)\
                \n"RED"(Disable Shareloc)", "Select", "Cancel");
            }
            case 1: // Emergency Signal
            {
                if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP EMS!");
                if(!AccountData[playerid][pDutyEms]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not on EMS duty!");

                new list[525], count = 0;
                format(list, sizeof(list), "#No\tVictim\tLocation\n");
                foreach(new i : Player) if (AccountData[i][pSpawned] && SignalExists[i])
                {
                    format(list, sizeof(list), "%s%d\t%s(%d)\t%s\n", list, count, ReturnName(i), i, GetLocation(SignalPos[i][0], SignalPos[i][1], SignalPos[i][2]));
                    ListSignal[playerid][count ++] = i;
                }

                if(count == 0)
                {
                    return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Emergency Signal",
                    "No one has sent an Emergency Signal!", "Close", "");
                }

                Dialog_Show(playerid, EmergencySignal, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Emergency Signal", list, "Select", "Cancel");
            }
        }
    }
    return 1;
}

Dialog:EmergencySignal(playerid, response, listitem, inputtext[])
{
    if(response)
    {   
        if(AccountData[playerid][pFaction] != FACTION_EMS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of KCRP EMS!");
        if(!AccountData[playerid][pDutyEms]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not on EMS duty!");

        new id = ListSignal[playerid][listitem];
        if(!IsPlayerConnected(id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        if(!SignalExists[id]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Emergency signal is no longer available/handled by another member!"); 
        // if(!AccountData[id][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Orang yang mengirim signal sudah terbangun dari pingsannya!");
        
        SetPlayerRaceCheckpoint(playerid, 1, SignalPos[id][0], SignalPos[id][1], SignalPos[id][2], 0.0, 0.0, 0.0, 4.0);
        Info(playerid, "You have received an emergency signal in the "YELLOW"%s"WHITE" area", GetLocation(SignalPos[id][0], SignalPos[id][1], SignalPos[id][2]));
        Info(id, "An EMS member has responded to the emergency signal you sent. Please wait at the location until the officer arrives!");
        SignalExists[id] = false;
        SignalPos[id][0] = SignalPos[id][1] = SignalPos[id][2] = 0.0;
        pMapCP[playerid] = true;
    }
    else ShowTDN(playerid, NOTIFICATION_ERROR, "You have canceled the selection!");
    return 1;
}

Dialog:CALLCENTER_POLISI(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    new Float:X, Float:Y, Float:Z;
    GetPlayerPos(playerid, X, Y, Z);

    if(isnull(inputtext)) return Dialog_Show(playerid, CALLCENTER_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Emergency Call",
    "Error: Cannot be empty!\nEnter your problem that you want to report to the police below\
    \nExplain the details and problems you are experiencing and want to report to the police:", "Send", "Cancel");

    if(IsNumeric(inputtext)) return Dialog_Show(playerid, CALLCENTER_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Emergency Call",
    "Error: Cannot be filled with numbers!\nEnter your problem that you want to report to the police below\
    \nExplain the details and problems you are experiencing and want to report to the police:", "Send", "Cancel");
    
    if(strlen(inputtext) > 128) return Dialog_Show(playerid, CALLCENTER_POLISI, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Police Emergency Call",
    "Error: Cannot be more than 128 characters!\nEnter your problem that you want to report to the police below\
    \nExplain the details and problems you are experiencing and want to report to the police:", "Send", "Cancel");
    
    if(AccountData[playerid][pHotlineTime] >= gettime()){
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Please wait %d seconds to send a hotline to factions again", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}
	foreach(new i : Player) {
		if(AccountData[i][pFaction] == 1 && AccountData[i][pDutyPD]) {
			SendClientMessageEx(i, -1, ""GRAY"[Emergency Message] "WHITE"Report From %s (%d) // Location: %s // Phone No: %s", GetRPName(playerid), playerid, GetLocation(X, Y, Z), AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", inputtext);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""GRAY"[Emergency Message] "WHITE"Report From %s (%d) // Location: %s // Phone No: %s", GetRPName(playerid), playerid, GetLocation(X, Y, Z), AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", inputtext);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully sent emergency message to the police!");
    return 1;
}

Dialog:CALLCENTER_EMS(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    new Float:X, Float:Y, Float:Z;
    GetPlayerPos(playerid, X, Y, Z);

    if(isnull(inputtext)) return Dialog_Show(playerid, CALLCENTER_EMS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Hospital Emergency Call",
    "Error: Cannot be empty!\nEnter your problem that you want to report to the Hospital below\
    \nExplain the details and problems you are experiencing and want to report to the Hospital:", "Send", "Cancel");

    if(IsNumeric(inputtext)) return Dialog_Show(playerid, CALLCENTER_EMS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Hospital Emergency Call",
    "Error: Cannot be filled with numbers!\nEnter your problem that you want to report to the Hospital below\
    \nExplain the details and problems you are experiencing and want to report to the Hospital:", "Send", "Cancel");
    
    if(strlen(inputtext) > 128) return Dialog_Show(playerid, CALLCENTER_EMS, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Hospital Emergency Call",
    "Error: Cannot be more than 128 characters!\nEnter your problem that you want to report to the Hospital below\
    \nExplain the details and problems you are experiencing and want to report to the Hospital:", "Send", "Cancel");
    
    if(AccountData[playerid][pHotlineTime] >= gettime())
	{
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Please wait %d seconds to send a hotline to factions again!", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}

	foreach(new i : Player) {
		if(AccountData[i][pFaction] == 3 && AccountData[i][pDutyEms]) {
			SendClientMessageEx(i, -1, ""C_DOKTER"[EMS CALL CENTER]"WHITE" Report From %s (%d) // Location: %s // Phone No: %s", GetRPName(playerid), playerid, GetLocation(X, Y, Z), AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", inputtext);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""C_DOKTER"[EMS CALL CENTER]"WHITE" Report From %s (%d) // Location: %s // Phone No: %s", GetRPName(playerid), playerid, GetLocation(X, Y, Z), AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", inputtext);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully sent emergency message to the Hospital!");
    return 1;
}

Dialog:CALLCENTER_PEMDA(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    new Float:X, Float:Y, Float:Z;
    GetPlayerPos(playerid, X, Y, Z);

    if(isnull(inputtext)) return Dialog_Show(playerid, CALLCENTER_PEMDA, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Government Call Center",
    "Error: Cannot be empty!\nEnter your problem that you want to report to the Government below\
    \nExplain the details and problems you are experiencing and want to report to the Government:", "Send", "Cancel");

    if(IsNumeric(inputtext)) return Dialog_Show(playerid, CALLCENTER_PEMDA, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Government Call Center",
    "Error: Cannot be filled with numbers!\nEnter your problem that you want to report to the Government below\
    \nExplain the details and problems you are experiencing and want to report to the Government:", "Send", "Cancel");
    
    if(strlen(inputtext) > 128) return Dialog_Show(playerid, CALLCENTER_PEMDA, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Government Call Center",
    "Error: Cannot be more than 128 characters!\nEnter your problem that you want to report to the Government below\
    \nExplain the details and problems you are experiencing and want to report to the Government:", "Send", "Cancel");
    
    if(AccountData[playerid][pHotlineTime] >= gettime())
	{
		ShowTDN(playerid, NOTIFICATION_WARNING, sprintf("Please wait %d seconds before sending another hotline message to factions!", AccountData[playerid][pHotlineTime] - gettime()));
		return 1;
	}

	foreach(new i : Player) {
		if(AccountData[i][pFaction] == FACTION_GOVERNMENT && AccountData[i][pDutyPemerintah]) { //"Report From %s (%d) // Location: %s // Phone No: %s"
			SendClientMessageEx(i, -1, ""SKYBLUE"[GOV CALL CENTER]"WHITE" Report From %s (%d) // Location: %s // Phone No: %s", GetRPName(playerid), playerid, GetLocation(X, Y, Z), AccountData[playerid][pPhone]);
			SendClientMessageEx(i, -1, ""WHITE"-> %s", inputtext);
		}
	}
	AccountData[playerid][pHotlineTime] = gettime() + 180;
	SendClientMessageEx(playerid, -1, ""SKYBLUE"[GOV CALL CENTER]"WHITE" Report From %s (%d) // Location: %s // Phone No: %s", GetRPName(playerid), playerid, GetLocation(X, Y, Z), AccountData[playerid][pPhone]);
	SendClientMessageEx(playerid, -1, ""WHITE"-> %s", inputtext);
	ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully sent message to the Government Call Center!");
    return 1;
}

// ------------------------------------------------------------------------------- //
ptask CallTimer_Update[1000](playerid)
{
    if(AccountData[playerid][phoneDurringConversation] && AccountData[playerid][phoneCallingWithPlayerID] != INVALID_PLAYER_ID)
    {
        new times[3];
        GetElapsedTime(AccountData[playerid][phoneCallingTime]++, times[0], times[1], times[2]);
        PlayerTextDrawSetString(playerid, StatusDialingTD[playerid], sprintf("%02d:%02d:%02d", times[0], times[1], times[2]));
        PlayerTextDrawShow(playerid, StatusDialingTD[playerid]);
        if(!AccountData[playerid][phoneShown]){
            PlayerTextDrawHide(playerid, StatusDialingTD[playerid]);
        }
    }
    return 1;
}

ptask SharelocRemove[1000](playerid)
{
    if(SharelocTimer[playerid] > 0)
    {
        SharelocTimer[playerid] --;
        if(!SharelocTimer[playerid])
        {
            if(SharelocSender[playerid] != INVALID_STREAMER_ID)
                DestroyDynamicMapIcon(SharelocSender[playerid]), SharelocSender[playerid] = INVALID_STREAMER_ID;
            
            SharelocTimer[playerid] = 0;
        }
    }
    return 1;
}

ptask PhoneClockTD[1000](playerid)
{
/*    new datestring[64];
    new hours,
    minutes,
    seconds,
    days,
    months,
    years;
    new MonthName[12][] =
    {
        "January", "February", "March", "April", "May", "June",
        "July",	"August", "September", "October", "November", "December"
    };
    getdate(years, months, days);
    gettime(hours, minutes, seconds);
    format(datestring, sizeof datestring, "%s%d_%s_%s%d", ((days < 10) ? ("0") : ("")), days, MonthName[months-1], (years < 10) ? ("0") : (""), years);
    PlayerTextDrawSetString(playerid, NXRP_Phone[playerid][81], datestring);
    PlayerTextDrawSetString(playerid, NXRP_Phone[playerid][80], sprintf("%02d:%02d", up_minutes, up_seconds));*/
    new hour, minute, _string[128];
	gettime(hour, minute);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneLockScreen[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneMenuApk[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneSetting[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneSpotify[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneMbanking[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneWhatsapp[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneKontak[playerid][18], _string);
	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneAds[playerid][18], _string);
    format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneTwitter[playerid][18], _string);

	format(_string, sizeof(_string), "%02d:%02d", hour, minute);
	PlayerTextDrawSetString(playerid,HandphoneLockScreen[playerid][27], _string);
    return 1;
}
