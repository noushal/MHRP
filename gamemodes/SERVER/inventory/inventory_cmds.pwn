#include <YSI\y_hooks>
#define box_index  99
#define amount_index  39
#define prev_index  79
#define nama_index  59
// ini yang baru
new PlayerText: Inv_Textdraw[MAX_PLAYERS][161];

CreateInventoryTextdraw(playerid)
{
	Inv_Textdraw[playerid][0] = CreatePlayerTextDraw(playerid, 237.000, 446.000, "New textdraw");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][0], 0.300, 1.500);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][0], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][0], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][0], 1);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][0], 1);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][0], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][0], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][0], 1);

	Inv_Textdraw[playerid][1] = CreatePlayerTextDraw(playerid, 149.000, 148.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][1], 5.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][1], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][1], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][1], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][1], 1);

	Inv_Textdraw[playerid][2] = CreatePlayerTextDraw(playerid, 185.000, 148.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][2], 4.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][2], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][2], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][2], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][2], 1);

	Inv_Textdraw[playerid][3] = CreatePlayerTextDraw(playerid, 221.000, 148.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][3], 4.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][3], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][3], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][3], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][3], 1);

	Inv_Textdraw[playerid][4] = CreatePlayerTextDraw(playerid, 257.000, 148.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][4], 4.000, 6.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][4], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][4], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][4], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][4], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][4], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][4], 1);

	Inv_Textdraw[playerid][5] = CreatePlayerTextDraw(playerid, 150.000, 147.000, "1");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][5], 0.150, 0.699);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][5], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][5], 1018393087);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][5], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][5], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][5], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][5], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][5], 1);

	Inv_Textdraw[playerid][6] = CreatePlayerTextDraw(playerid, 185.000, 147.000, "2");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][6], 0.150, 0.699);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][6], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][6], 1018393087);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][6], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][6], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][6], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][6], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][6], 1);

	Inv_Textdraw[playerid][7] = CreatePlayerTextDraw(playerid, 221.000, 148.000, "3");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][7], 0.150, 0.597);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][7], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][7], 1018393087);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][7], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][7], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][7], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][7], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][7], 1);

	Inv_Textdraw[playerid][8] = CreatePlayerTextDraw(playerid, 258.000, 148.000, "4");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][8], 0.108, 0.597);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][8], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][8], 1018393087);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][8], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][8], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][8], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][8], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][8], 1);

	Inv_Textdraw[playerid][9] = CreatePlayerTextDraw(playerid, 264.000, 128.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][9], 26.000, 12.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][9], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][9], 76);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][9], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][9], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][9], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][9], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][9], 1);

	Inv_Textdraw[playerid][10] = CreatePlayerTextDraw(playerid, 266.000, 130.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][10], 5.000, 6.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][10], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][10], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][10], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][10], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][10], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][10], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][10], 1);

	Inv_Textdraw[playerid][11] = CreatePlayerTextDraw(playerid, 267.000, 131.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][11], 3.000, 4.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][11], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][11], 255);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][11], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][11], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][11], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][11], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][11], 1);

	Inv_Textdraw[playerid][12] = CreatePlayerTextDraw(playerid, 269.000, 139.000, "/");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][12], 0.128, -0.699);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][12], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][12], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][12], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][12], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][12], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][12], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][12], 1);

	Inv_Textdraw[playerid][13] = CreatePlayerTextDraw(playerid, 273.000, 131.000, "Seardh");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][13], 0.100, 0.699);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][13], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][13], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][13], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][13], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][13], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][13], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][13], 1);

	Inv_Textdraw[playerid][14] = CreatePlayerTextDraw(playerid, 291.000, 150.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][14], 6.000, 218.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][14], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][14], 67);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][14], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][14], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][14], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][14], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][14], 1);

	Inv_Textdraw[playerid][15] = CreatePlayerTextDraw(playerid, 291.000, 150.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][15], 6.000, 107.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][15], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][15], 67);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][15], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][15], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][15], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][15], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][15], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][15], 1);

	Inv_Textdraw[playerid][16] = CreatePlayerTextDraw(playerid, 299.000, 176.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][16], 52.000, 128.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][16], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][16], 67);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][16], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][16], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][16], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][16], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][16], 1);

	Inv_Textdraw[playerid][17] = CreatePlayerTextDraw(playerid, 304.000, 181.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][17], 41.000, 16.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][17], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][17], 22);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][17], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][17], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][17], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][17], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][17], 1);

	Inv_Textdraw[playerid][18] = CreatePlayerTextDraw(playerid, 304.000, 247.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][18], 41.000, 16.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][18], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][18], 22);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][18], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][18], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][18], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][18], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][18], 1);

	Inv_Textdraw[playerid][19] = CreatePlayerTextDraw(playerid, 304.000, 266.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][19], 41.000, 16.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][19], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][19], 22);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][19], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][19], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][19], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][19], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][19], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][19], 1);

	Inv_Textdraw[playerid][20] = CreatePlayerTextDraw(playerid, 304.000, 285.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][20], 41.000, 16.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][20], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][20], 22);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][20], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][20], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][20], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][20], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][20], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][20], 1);

	Inv_Textdraw[playerid][21] = CreatePlayerTextDraw(playerid, 304.000, 200.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][21], 41.000, 45.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][21], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][21], 13);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][21], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][21], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][21], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][21], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][21], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][21], 1);

	Inv_Textdraw[playerid][22] = CreatePlayerTextDraw(playerid, 313.000, 184.000, "Ammount");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][22], 0.128, 0.999);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][22], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][22], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][22], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][22], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][22], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][22], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][22], 1);

	Inv_Textdraw[playerid][23] = CreatePlayerTextDraw(playerid, 317.000, 249.000, "Give");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][23], 0.128, 0.999);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][23], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][23], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][23], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][23], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][23], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][23], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][23], 1);

	Inv_Textdraw[playerid][24] = CreatePlayerTextDraw(playerid, 317.000, 269.000, "Drop");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][24], 0.128, 0.999);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][24], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][24], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][24], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][24], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][24], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][24], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][24], 1);

	Inv_Textdraw[playerid][25] = CreatePlayerTextDraw(playerid, 317.000, 288.000, "Close");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][25], 0.128, 0.999);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][25], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][25], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][25], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][25], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][25], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][25], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][25], 1);

	Inv_Textdraw[playerid][26] = CreatePlayerTextDraw(playerid, 314.000, 229.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][26], 16.000, 4.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][26], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][26], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][26], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][26], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][26], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][26], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][26], 1);

	Inv_Textdraw[playerid][27] = CreatePlayerTextDraw(playerid, 316.000, 227.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][27], 8.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][27], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][27], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][27], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][27], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][27], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][27], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][27], 1);

	Inv_Textdraw[playerid][28] = CreatePlayerTextDraw(playerid, 327.000, 225.000, "/");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][28], 0.537, 0.799);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][28], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][28], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][28], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][28], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][28], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][28], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][28], 1);

	Inv_Textdraw[playerid][29] = CreatePlayerTextDraw(playerid, 327.000, 224.000, "/");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][29], 0.537, 0.799);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][29], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][29], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][29], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][29], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][29], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][29], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][29], 1);

	Inv_Textdraw[playerid][30] = CreatePlayerTextDraw(playerid, 316.000, 223.000, "/");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][30], 0.250, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][30], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][30], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][30], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][30], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][30], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][30], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][30], 1);

	Inv_Textdraw[playerid][31] = CreatePlayerTextDraw(playerid, 318.000, 224.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][31], 8.000, 3.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][31], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][31], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][31], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][31], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][31], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][31], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][31], 1);

	Inv_Textdraw[playerid][32] = CreatePlayerTextDraw(playerid, 323.000, 223.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][32], 5.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][32], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][32], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][32], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][32], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][32], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][32], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][32], 1);

	Inv_Textdraw[playerid][33] = CreatePlayerTextDraw(playerid, 142.000, 114.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][33], 18.000, 28.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][33], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][33], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][33], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][33], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][33], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][33], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][33], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][33], 2751);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][33], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][33], 0, 0);

	Inv_Textdraw[playerid][34] = CreatePlayerTextDraw(playerid, 143.000, 116.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][34], 16.000, 25.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][34], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][34], 16423517);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][34], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][34], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][34], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][34], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][34], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][34], 2751);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][34], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][34], 0, 0);

	Inv_Textdraw[playerid][35] = CreatePlayerTextDraw(playerid, 149.000, 126.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][35], 4.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][35], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][35], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][35], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][35], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][35], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][35], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][35], 1);

	Inv_Textdraw[playerid][36] = CreatePlayerTextDraw(playerid, 148.000, 130.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][36], 6.000, 4.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][36], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][36], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][36], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][36], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][36], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][36], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][36], 1);

	Inv_Textdraw[playerid][37] = CreatePlayerTextDraw(playerid, 158.000, 126.000, "Player");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][37], 0.140, 0.699);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][37], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][37], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][37], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][37], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][37], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][37], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][37], 1);

	Inv_Textdraw[playerid][38] = CreatePlayerTextDraw(playerid, 157.000, 135.000, "0.00 / 50.00");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][38], 0.090, 0.597);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][38], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][38], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][38], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][38], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][38], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][38], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][38], 1);

	Inv_Textdraw[playerid][39] = CreatePlayerTextDraw(playerid, 166.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][39], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][39], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][39], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][39], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][39], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][39], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][39], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][39], 1);

	Inv_Textdraw[playerid][40] = CreatePlayerTextDraw(playerid, 203.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][40], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][40], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][40], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][40], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][40], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][40], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][40], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][40], 1);

	Inv_Textdraw[playerid][41] = CreatePlayerTextDraw(playerid, 238.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][41], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][41], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][41], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][41], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][41], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][41], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][41], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][41], 1);

	Inv_Textdraw[playerid][42] = CreatePlayerTextDraw(playerid, 274.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][42], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][42], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][42], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][42], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][42], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][42], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][42], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][42], 1);

	Inv_Textdraw[playerid][43] = CreatePlayerTextDraw(playerid, 166.000, 193.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][43], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][43], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][43], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][43], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][43], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][43], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][43], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][43], 1);

	Inv_Textdraw[playerid][44] = CreatePlayerTextDraw(playerid, 202.000, 193.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][44], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][44], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][44], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][44], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][44], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][44], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][44], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][44], 1);

	Inv_Textdraw[playerid][45] = CreatePlayerTextDraw(playerid, 238.000, 193.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][45], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][45], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][45], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][45], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][45], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][45], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][45], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][45], 1);

	Inv_Textdraw[playerid][46] = CreatePlayerTextDraw(playerid, 274.000, 193.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][46], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][46], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][46], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][46], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][46], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][46], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][46], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][46], 1);

	Inv_Textdraw[playerid][47] = CreatePlayerTextDraw(playerid, 166.000, 238.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][47], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][47], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][47], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][47], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][47], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][47], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][47], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][47], 1);

	Inv_Textdraw[playerid][48] = CreatePlayerTextDraw(playerid, 202.000, 238.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][48], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][48], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][48], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][48], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][48], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][48], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][48], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][48], 1);

	Inv_Textdraw[playerid][49] = CreatePlayerTextDraw(playerid, 238.000, 238.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][49], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][49], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][49], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][49], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][49], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][49], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][49], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][49], 1);

	Inv_Textdraw[playerid][50] = CreatePlayerTextDraw(playerid, 274.000, 238.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][50], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][50], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][50], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][50], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][50], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][50], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][50], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][50], 1);

	Inv_Textdraw[playerid][51] = CreatePlayerTextDraw(playerid, 166.000, 282.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][51], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][51], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][51], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][51], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][51], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][51], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][51], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][51], 1);

	Inv_Textdraw[playerid][52] = CreatePlayerTextDraw(playerid, 202.000, 283.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][52], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][52], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][52], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][52], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][52], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][52], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][52], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][52], 1);

	Inv_Textdraw[playerid][53] = CreatePlayerTextDraw(playerid, 238.000, 283.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][53], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][53], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][53], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][53], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][53], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][53], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][53], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][53], 1);

	Inv_Textdraw[playerid][54] = CreatePlayerTextDraw(playerid, 273.000, 283.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][54], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][54], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][54], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][54], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][54], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][54], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][54], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][54], 1);

	Inv_Textdraw[playerid][55] = CreatePlayerTextDraw(playerid, 166.000, 327.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][55], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][55], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][55], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][55], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][55], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][55], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][55], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][55], 1);

	Inv_Textdraw[playerid][56] = CreatePlayerTextDraw(playerid, 202.000, 327.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][56], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][56], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][56], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][56], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][56], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][56], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][56], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][56], 1);

	Inv_Textdraw[playerid][57] = CreatePlayerTextDraw(playerid, 238.000, 327.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][57], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][57], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][57], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][57], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][57], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][57], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][57], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][57], 1);

	Inv_Textdraw[playerid][58] = CreatePlayerTextDraw(playerid, 274.000, 327.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][58], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][58], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][58], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][58], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][58], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][58], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][58], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][58], 1);

	Inv_Textdraw[playerid][59] = CreatePlayerTextDraw(playerid, 157.000, 183.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][59], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][59], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][59], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][59], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][59], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][59], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][59], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][59], 1);

	Inv_Textdraw[playerid][60] = CreatePlayerTextDraw(playerid, 193.000, 183.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][60], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][60], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][60], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][60], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][60], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][60], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][60], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][60], 1);

	Inv_Textdraw[playerid][61] = CreatePlayerTextDraw(playerid, 229.000, 183.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][61], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][61], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][61], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][61], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][61], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][61], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][61], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][61], 1);

	Inv_Textdraw[playerid][62] = CreatePlayerTextDraw(playerid, 265.000, 183.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][62], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][62], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][62], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][62], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][62], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][62], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][62], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][62], 1);

	Inv_Textdraw[playerid][63] = CreatePlayerTextDraw(playerid, 157.000, 228.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][63], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][63], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][63], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][63], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][63], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][63], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][63], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][63], 1);

	Inv_Textdraw[playerid][64] = CreatePlayerTextDraw(playerid, 193.000, 228.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][64], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][64], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][64], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][64], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][64], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][64], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][64], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][64], 1);

	Inv_Textdraw[playerid][65] = CreatePlayerTextDraw(playerid, 228.000, 228.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][65], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][65], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][65], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][65], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][65], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][65], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][65], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][65], 1);

	Inv_Textdraw[playerid][66] = CreatePlayerTextDraw(playerid, 265.000, 228.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][66], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][66], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][66], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][66], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][66], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][66], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][66], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][66], 1);

	Inv_Textdraw[playerid][67] = CreatePlayerTextDraw(playerid, 158.000, 273.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][67], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][67], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][67], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][67], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][67], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][67], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][67], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][67], 1);

	Inv_Textdraw[playerid][68] = CreatePlayerTextDraw(playerid, 192.000, 273.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][68], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][68], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][68], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][68], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][68], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][68], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][68], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][68], 1);

	Inv_Textdraw[playerid][69] = CreatePlayerTextDraw(playerid, 229.000, 273.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][69], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][69], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][69], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][69], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][69], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][69], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][69], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][69], 1);

	Inv_Textdraw[playerid][70] = CreatePlayerTextDraw(playerid, 265.000, 273.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][70], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][70], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][70], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][70], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][70], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][70], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][70], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][70], 1);

	Inv_Textdraw[playerid][71] = CreatePlayerTextDraw(playerid, 158.000, 318.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][71], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][71], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][71], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][71], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][71], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][71], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][71], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][71], 1);

	Inv_Textdraw[playerid][72] = CreatePlayerTextDraw(playerid, 193.000, 318.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][72], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][72], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][72], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][72], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][72], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][72], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][72], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][72], 1);

	Inv_Textdraw[playerid][73] = CreatePlayerTextDraw(playerid, 229.000, 318.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][73], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][73], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][73], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][73], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][73], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][73], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][73], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][73], 1);

	Inv_Textdraw[playerid][74] = CreatePlayerTextDraw(playerid, 266.000, 318.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][74], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][74], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][74], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][74], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][74], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][74], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][74], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][74], 1);

	Inv_Textdraw[playerid][75] = CreatePlayerTextDraw(playerid, 157.000, 363.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][75], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][75], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][75], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][75], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][75], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][75], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][75], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][75], 1);

	Inv_Textdraw[playerid][76] = CreatePlayerTextDraw(playerid, 193.000, 363.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][76], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][76], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][76], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][76], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][76], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][76], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][76], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][76], 1);

	Inv_Textdraw[playerid][77] = CreatePlayerTextDraw(playerid, 230.000, 363.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][77], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][77], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][77], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][77], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][77], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][77], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][77], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][77], 1);

	Inv_Textdraw[playerid][78] = CreatePlayerTextDraw(playerid, 266.000, 363.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][78], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][78], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][78], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][78], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][78], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][78], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][78], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][78], 1);

	Inv_Textdraw[playerid][79] = CreatePlayerTextDraw(playerid, 152.000, 150.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][79], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][79], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][79], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][79], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][79], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][79], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][79], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][79], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][79], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][79], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][79], 0, 0);

	Inv_Textdraw[playerid][80] = CreatePlayerTextDraw(playerid, 188.000, 150.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][80], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][80], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][80], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][80], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][80], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][80], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][80], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][80], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][80], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][80], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][80], 0, 0);

	Inv_Textdraw[playerid][81] = CreatePlayerTextDraw(playerid, 223.000, 150.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][81], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][81], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][81], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][81], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][81], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][81], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][81], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][81], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][81], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][81], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][81], 0, 0);

	Inv_Textdraw[playerid][82] = CreatePlayerTextDraw(playerid, 259.000, 150.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][82], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][82], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][82], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][82], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][82], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][82], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][82], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][82], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][82], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][82], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][82], 0, 0);

	Inv_Textdraw[playerid][83] = CreatePlayerTextDraw(playerid, 152.000, 195.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][83], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][83], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][83], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][83], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][83], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][83], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][83], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][83], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][83], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][83], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][83], 0, 0);

	Inv_Textdraw[playerid][84] = CreatePlayerTextDraw(playerid, 187.000, 195.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][84], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][84], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][84], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][84], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][84], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][84], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][84], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][84], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][84], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][84], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][84], 0, 0);

	Inv_Textdraw[playerid][85] = CreatePlayerTextDraw(playerid, 223.000, 195.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][85], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][85], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][85], -12);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][85], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][85], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][85], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][85], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][85], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][85], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][85], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][85], 0, 0);

	Inv_Textdraw[playerid][86] = CreatePlayerTextDraw(playerid, 260.000, 195.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][86], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][86], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][86], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][86], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][86], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][86], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][86], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][86], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][86], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][86], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][86], 0, 0);

	Inv_Textdraw[playerid][87] = CreatePlayerTextDraw(playerid, 152.000, 240.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][87], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][87], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][87], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][87], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][87], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][87], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][87], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][87], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][87], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][87], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][87], 0, 0);

	Inv_Textdraw[playerid][88] = CreatePlayerTextDraw(playerid, 187.000, 240.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][88], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][88], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][88], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][88], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][88], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][88], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][88], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][88], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][88], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][88], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][88], 0, 0);

	Inv_Textdraw[playerid][89] = CreatePlayerTextDraw(playerid, 224.000, 240.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][89], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][89], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][89], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][89], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][89], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][89], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][89], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][89], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][89], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][89], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][89], 0, 0);

	Inv_Textdraw[playerid][90] = CreatePlayerTextDraw(playerid, 260.000, 240.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][90], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][90], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][90], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][90], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][90], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][90], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][90], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][90], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][90], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][90], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][90], 0, 0);

	Inv_Textdraw[playerid][91] = CreatePlayerTextDraw(playerid, 152.000, 285.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][91], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][91], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][91], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][91], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][91], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][91], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][91], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][91], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][91], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][91], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][91], 0, 0);

	Inv_Textdraw[playerid][92] = CreatePlayerTextDraw(playerid, 187.000, 285.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][92], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][92], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][92], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][92], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][92], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][92], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][92], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][92], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][92], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][92], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][92], 0, 0);

	Inv_Textdraw[playerid][93] = CreatePlayerTextDraw(playerid, 224.000, 285.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][93], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][93], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][93], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][93], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][93], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][93], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][93], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][93], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][93], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][93], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][93], 0, 0);

	Inv_Textdraw[playerid][94] = CreatePlayerTextDraw(playerid, 260.000, 285.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][94], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][94], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][94], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][94], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][94], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][94], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][94], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][94], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][94], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][94], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][94], 0, 0);

	Inv_Textdraw[playerid][95] = CreatePlayerTextDraw(playerid, 151.000, 330.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][95], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][95], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][95], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][95], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][95], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][95], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][95], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][95], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][95], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][95], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][95], 0, 0);

	Inv_Textdraw[playerid][96] = CreatePlayerTextDraw(playerid, 187.000, 330.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][96], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][96], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][96], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][96], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][96], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][96], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][96], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][96], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][96], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][96], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][96], 0, 0);

	Inv_Textdraw[playerid][97] = CreatePlayerTextDraw(playerid, 224.000, 330.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][97], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][97], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][97], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][97], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][97], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][97], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][97], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][97], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][97], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][97], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][97], 0, 0);

	Inv_Textdraw[playerid][98] = CreatePlayerTextDraw(playerid, 259.000, 330.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][98], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][98], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][98], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][98], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][98], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][98], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][98], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][98], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][98], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][98], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][98], 0, 0);

	Inv_Textdraw[playerid][99] = CreatePlayerTextDraw(playerid, 148.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][99], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][99], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][99], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][99], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][99], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][99], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][99], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][99], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][99], 1);

	Inv_Textdraw[playerid][100] = CreatePlayerTextDraw(playerid, 184.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][100], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][100], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][100], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][100], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][100], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][100], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][100], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][100], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][100], 1);

	Inv_Textdraw[playerid][101] = CreatePlayerTextDraw(playerid, 220.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][101], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][101], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][101], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][101], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][101], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][101], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][101], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][101], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][101], 1);

	Inv_Textdraw[playerid][102] = CreatePlayerTextDraw(playerid, 256.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][102], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][102], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][102], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][102], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][102], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][102], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][102], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][102], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][102], 1);

	Inv_Textdraw[playerid][103] = CreatePlayerTextDraw(playerid, 148.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][103], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][103], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][103], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][103], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][103], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][103], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][103], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][103], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][103], 1);

	Inv_Textdraw[playerid][104] = CreatePlayerTextDraw(playerid, 184.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][104], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][104], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][104], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][104], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][104], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][104], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][104], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][104], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][104], 1);

	Inv_Textdraw[playerid][105] = CreatePlayerTextDraw(playerid, 220.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][105], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][105], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][105], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][105], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][105], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][105], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][105], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][105], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][105], 1);

	Inv_Textdraw[playerid][106] = CreatePlayerTextDraw(playerid, 256.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][106], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][106], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][106], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][106], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][106], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][106], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][106], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][106], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][106], 1);

	Inv_Textdraw[playerid][107] = CreatePlayerTextDraw(playerid, 148.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][107], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][107], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][107], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][107], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][107], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][107], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][107], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][107], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][107], 1);

	Inv_Textdraw[playerid][108] = CreatePlayerTextDraw(playerid, 184.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][108], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][108], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][108], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][108], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][108], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][108], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][108], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][108], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][108], 1);

	Inv_Textdraw[playerid][109] = CreatePlayerTextDraw(playerid, 220.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][109], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][109], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][109], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][109], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][109], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][109], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][109], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][109], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][109], 1);

	Inv_Textdraw[playerid][110] = CreatePlayerTextDraw(playerid, 256.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][110], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][110], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][110], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][110], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][110], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][110], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][110], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][110], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][110], 1);

	Inv_Textdraw[playerid][111] = CreatePlayerTextDraw(playerid, 148.000, 281.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][111], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][111], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][111], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][111], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][111], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][111], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][111], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][111], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][111], 1);

	Inv_Textdraw[playerid][112] = CreatePlayerTextDraw(playerid, 184.000, 281.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][112], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][112], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][112], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][112], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][112], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][112], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][112], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][112], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][112], 1);

	Inv_Textdraw[playerid][113] = CreatePlayerTextDraw(playerid, 220.000, 281.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][113], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][113], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][113], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][113], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][113], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][113], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][113], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][113], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][113], 1);

	Inv_Textdraw[playerid][114] = CreatePlayerTextDraw(playerid, 256.000, 281.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][114], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][114], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][114], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][114], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][114], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][114], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][114], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][114], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][114], 1);

	Inv_Textdraw[playerid][115] = CreatePlayerTextDraw(playerid, 148.000, 326.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][115], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][115], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][115], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][115], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][115], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][115], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][115], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][115], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][115], 1);

	Inv_Textdraw[playerid][116] = CreatePlayerTextDraw(playerid, 184.000, 326.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][116], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][116], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][116], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][116], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][116], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][116], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][116], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][116], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][116], 1);

	Inv_Textdraw[playerid][117] = CreatePlayerTextDraw(playerid, 220.000, 326.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][117], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][117], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][117], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][117], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][117], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][117], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][117], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][117], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][117], 1);

	Inv_Textdraw[playerid][118] = CreatePlayerTextDraw(playerid, 256.000, 326.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][118], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][118], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][118], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][118], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][118], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][118], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][118], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][118], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][118], 1);

	Inv_Textdraw[playerid][119] = CreatePlayerTextDraw(playerid, 359.000, 119.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][119], 18.000, 28.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][119], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][119], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][119], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][119], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][119], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][119], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][119], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][119], 2751);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][119], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][119], 0, 0);

	Inv_Textdraw[playerid][120] = CreatePlayerTextDraw(playerid, 237.000, 446.000, "New textdraw");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][120], 0.300, 1.500);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][120], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][120], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][120], 1);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][120], 1);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][120], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][120], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][120], 1);

	Inv_Textdraw[playerid][121] = CreatePlayerTextDraw(playerid, 360.000, 120.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][121], 16.000, 25.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][121], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][121], 16423517);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][121], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][121], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][121], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][121], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][121], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][121], 2751);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][121], 263.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][121], 0, 0);

	Inv_Textdraw[playerid][122] = CreatePlayerTextDraw(playerid, 366.000, 130.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][122], 4.000, 5.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][122], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][122], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][122], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][122], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][122], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][122], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][122], 1);

	Inv_Textdraw[playerid][123] = CreatePlayerTextDraw(playerid, 365.000, 134.000, "LD_BEAT:chit");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][123], 6.000, 4.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][123], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][123], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][123], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][123], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][123], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][123], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][123], 1);

	Inv_Textdraw[playerid][124] = CreatePlayerTextDraw(playerid, 375.000, 131.000, "Grounds");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][124], 0.128, 0.799);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][124], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][124], 2214625791);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][124], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][124], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][124], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][124], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][124], 1);

	Inv_Textdraw[playerid][125] = CreatePlayerTextDraw(playerid, 364.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][125], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][125], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][125], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][125], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][125], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][125], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][125], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][125], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][125], 1);

	Inv_Textdraw[playerid][126] = CreatePlayerTextDraw(playerid, 400.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][126], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][126], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][126], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][126], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][126], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][126], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][126], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][126], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][126], 1);

	Inv_Textdraw[playerid][127] = CreatePlayerTextDraw(playerid, 436.000, 147.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][127], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][127], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][127], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][127], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][127], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][127], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][127], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][127], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][127], 1);

	Inv_Textdraw[playerid][128] = CreatePlayerTextDraw(playerid, 364.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][128], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][128], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][128], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][128], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][128], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][128], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][128], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][128], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][128], 1);

	Inv_Textdraw[playerid][129] = CreatePlayerTextDraw(playerid, 400.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][129], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][129], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][129], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][129], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][129], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][129], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][129], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][129], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][129], 1);

	Inv_Textdraw[playerid][130] = CreatePlayerTextDraw(playerid, 436.000, 191.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][130], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][130], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][130], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][130], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][130], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][130], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][130], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][130], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][130], 1);

	Inv_Textdraw[playerid][131] = CreatePlayerTextDraw(playerid, 364.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][131], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][131], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][131], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][131], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][131], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][131], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][131], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][131], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][131], 1);

	Inv_Textdraw[playerid][132] = CreatePlayerTextDraw(playerid, 400.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][132], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][132], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][132], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][132], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][132], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][132], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][132], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][132], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][132], 1);

	Inv_Textdraw[playerid][133] = CreatePlayerTextDraw(playerid, 436.000, 236.000, "LD_SPAC:white");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][133], 34.000, 42.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][133], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][133], 49);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][133], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][133], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][133], 255);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][133], 4);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][133], 1);
	PlayerTextDrawSetSelectable(playerid, Inv_Textdraw[playerid][133], 1);

	Inv_Textdraw[playerid][134] = CreatePlayerTextDraw(playerid, 382.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][134], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][134], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][134], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][134], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][134], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][134], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][134], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][134], 1);

	Inv_Textdraw[playerid][135] = CreatePlayerTextDraw(playerid, 418.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][135], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][135], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][135], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][135], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][135], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][135], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][135], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][135], 1);

	Inv_Textdraw[playerid][136] = CreatePlayerTextDraw(playerid, 454.000, 148.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][136], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][136], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][136], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][136], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][136], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][136], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][136], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][136], 1);

	Inv_Textdraw[playerid][137] = CreatePlayerTextDraw(playerid, 382.000, 192.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][137], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][137], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][137], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][137], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][137], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][137], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][137], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][137], 1);

	Inv_Textdraw[playerid][138] = CreatePlayerTextDraw(playerid, 418.000, 192.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][138], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][138], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][138], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][138], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][138], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][138], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][138], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][138], 1);

	Inv_Textdraw[playerid][139] = CreatePlayerTextDraw(playerid, 454.000, 192.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][139], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][139], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][139], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][139], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][139], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][139], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][139], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][139], 1);

	Inv_Textdraw[playerid][140] = CreatePlayerTextDraw(playerid, 382.000, 237.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][140], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][140], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][140], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][140], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][140], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][140], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][140], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][140], 1);

	Inv_Textdraw[playerid][141] = CreatePlayerTextDraw(playerid, 418.000, 237.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][141], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][141], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][141], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][141], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][141], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][141], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][141], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][141], 1);

	Inv_Textdraw[playerid][142] = CreatePlayerTextDraw(playerid, 454.000, 237.000, "1 (120.0)");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][142], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][142], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][142], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][142], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][142], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][142], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][142], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][142], 1);

	Inv_Textdraw[playerid][143] = CreatePlayerTextDraw(playerid, 368.000, 153.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][143], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][143], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][143], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][143], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][143], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][143], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][143], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][143], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][143], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][143], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][143], 0, 0);

	Inv_Textdraw[playerid][144] = CreatePlayerTextDraw(playerid, 404.000, 153.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][144], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][144], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][144], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][144], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][144], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][144], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][144], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][144], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][144], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][144], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][144], 0, 0);

	Inv_Textdraw[playerid][145] = CreatePlayerTextDraw(playerid, 439.000, 153.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][145], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][145], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][145], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][145], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][145], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][145], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][145], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][145], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][145], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][145], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][145], 0, 0);

	Inv_Textdraw[playerid][146] = CreatePlayerTextDraw(playerid, 367.000, 198.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][146], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][146], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][146], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][146], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][146], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][146], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][146], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][146], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][146], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][146], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][146], 0, 0);

	Inv_Textdraw[playerid][147] = CreatePlayerTextDraw(playerid, 405.000, 198.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][147], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][147], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][147], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][147], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][147], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][147], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][147], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][147], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][147], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][147], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][147], 0, 0);

	Inv_Textdraw[playerid][148] = CreatePlayerTextDraw(playerid, 440.000, 198.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][148], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][148], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][148], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][148], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][148], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][148], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][148], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][148], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][148], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][148], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][148], 0, 0);

	Inv_Textdraw[playerid][149] = CreatePlayerTextDraw(playerid, 368.000, 242.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][149], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][149], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][149], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][149], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][149], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][149], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][149], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][149], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][149], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][149], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][149], 0, 0);

	Inv_Textdraw[playerid][150] = CreatePlayerTextDraw(playerid, 405.000, 242.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][150], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][150], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][150], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][150], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][150], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][150], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][150], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][150], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][150], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][150], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][150], 0, 0);

	Inv_Textdraw[playerid][151] = CreatePlayerTextDraw(playerid, 440.000, 242.000, "_");
	PlayerTextDrawTextSize(playerid, Inv_Textdraw[playerid][151], 27.000, 34.000);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][151], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][151], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][151], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][151], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][151], 0);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][151], 5);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][151], 0);
	PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][151], 1287);
	PlayerTextDrawSetPreviewRot(playerid, Inv_Textdraw[playerid][151], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Inv_Textdraw[playerid][151], 0, 0);

	Inv_Textdraw[playerid][152] = CreatePlayerTextDraw(playerid, 374.000, 185.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][152], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][152], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][152], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][152], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][152], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][152], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][152], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][152], 1);

	Inv_Textdraw[playerid][153] = CreatePlayerTextDraw(playerid, 409.000, 185.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][153], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][153], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][153], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][153], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][153], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][153], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][153], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][153], 1);

	Inv_Textdraw[playerid][154] = CreatePlayerTextDraw(playerid, 445.000, 185.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][154], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][154], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][154], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][154], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][154], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][154], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][154], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][154], 1);

	Inv_Textdraw[playerid][155] = CreatePlayerTextDraw(playerid, 372.000, 229.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][155], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][155], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][155], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][155], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][155], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][155], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][155], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][155], 1);

	Inv_Textdraw[playerid][156] = CreatePlayerTextDraw(playerid, 411.000, 229.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][156], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][156], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][156], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][156], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][156], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][156], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][156], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][156], 1);

	Inv_Textdraw[playerid][157] = CreatePlayerTextDraw(playerid, 445.000, 229.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][157], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][157], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][157], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][157], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][157], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][157], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][157], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][157], 1);

	Inv_Textdraw[playerid][158] = CreatePlayerTextDraw(playerid, 373.000, 274.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][158], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][158], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][158], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][158], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][158], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][158], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][158], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][158], 1);

	Inv_Textdraw[playerid][159] = CreatePlayerTextDraw(playerid, 411.000, 274.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][159], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][159], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][159], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][159], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][159], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][159], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][159], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][159], 1);

	Inv_Textdraw[playerid][160] = CreatePlayerTextDraw(playerid, 446.000, 274.000, "mie Ayam");
	PlayerTextDrawLetterSize(playerid, Inv_Textdraw[playerid][160], 0.100, 0.499);
	PlayerTextDrawAlignment(playerid, Inv_Textdraw[playerid][160], 1);
	PlayerTextDrawColor(playerid, Inv_Textdraw[playerid][160], -1);
	PlayerTextDrawSetShadow(playerid, Inv_Textdraw[playerid][160], 0);
	PlayerTextDrawSetOutline(playerid, Inv_Textdraw[playerid][160], 0);
	PlayerTextDrawBackgroundColor(playerid, Inv_Textdraw[playerid][160], 150);
	PlayerTextDrawFont(playerid, Inv_Textdraw[playerid][160], 1);
	PlayerTextDrawSetProportional(playerid, Inv_Textdraw[playerid][160], 1);
}

hook OnPlayerConnect(playerid)
{
    CreateInventoryTextdraw(playerid);
    return 1;
}

// stock ShowInventory(playerid)
// {
// 	if(!IsPlayerConnected(playerid))
// 		return 0;

// 	new str[256], str2[256], string[256], quantitybar;
//     AccountData[playerid][pAmountInv] = 0;

//     for (new i = 0; i < 28; i++) 
// 	{
//         PlayerTextDrawShow(playerid, InventoryTD[playerid][i]);
//     }
//     for (new i = 0; i < 20; i++)
// 	{
//         PlayerTextDrawShow(playerid, BOXINV[playerid][i]);
//     }
//     for (new i = 0; i < 20; i++)
// 	{
//         PlayerTextDrawShow(playerid, BARBOX[playerid][i]);
//     }	
//     SelectTextDraw(playerid, COLOR_GREY);
	
// 	for(new i = 0; i < MAX_INVENTORY; i++)
// 	{
// 		format(str2, sizeof(str2), "Weight: %.3f / 150.00", AccountData[playerid][pBeratItem]);
//         PlayerTextDrawSetString(playerid, InventoryTD[playerid][6], str2);
//         PlayerTextDrawShow(playerid, InventoryTD[playerid][6]);
// 		quantitybar = floatround(AccountData[playerid][pBeratItem]) * 190/100;
//         PlayerTextDrawTextSize(playerid, InventoryTD[playerid][5], quantitybar, 11.0);
//         PlayerTextDrawShow(playerid, InventoryTD[playerid][5]);
//         PlayerTextDrawShow(playerid, AMOUNTD[playerid][i]);
// 		if(InventoryData[playerid][i][invExists])
// 		{
// 			PlayerTextDrawShow(playerid, INV2NAMETD[playerid][i]);
//             PlayerTextDrawSetPreviewModel(playerid, INV2MODELTD[playerid][i], InventoryData[playerid][i][invModel]);

//             PlayerTextDrawShow(playerid, INV2MODELTD[playerid][i]);
//             strunpack(string, InventoryData[playerid][i][invItem]);
//             format(str, sizeof(str), "%s", string);
//             PlayerTextDrawSetString(playerid, INV2NAMETD[playerid][i], str);
//             format(str, sizeof(str), "%d", InventoryData[playerid][i][invQuantity]);
//             PlayerTextDrawSetString(playerid, AMOUNTD[playerid][i], str);
// 		}
// 		else
// 		{
// 			PlayerTextDrawHide(playerid, AMOUNTD[playerid][i]);
// 		}
// 	}
// 	return 1;
// }

stock ShowInventory(playerid)
{
	if(!IsPlayerConnected(playerid))
		return 0;

	new str[256], str2[256], string[256];//, quantitybar;  Arch warning fix
    AccountData[playerid][pAmountInv] = 0;
    for(new i = 0; i < 3; i++)
    {
    	PlayerTextDrawHide(playerid, KCRPTD[playerid][i]);
    }
    tHBEDITZY(playerid, false);
    //forex(i, 45) PlayerTextDrawHide(playerid, HbeStuffs[playerid][i]);
    for(new txd = 0; txd < 119; txd++)
    {
        PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][txd]);
    }
    SelectTextDraw(playerid, COLOR_GREY);

    format(str2, sizeof(str2), "%.1f / 150.0", AccountData[playerid][pBeratItem]);
    PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][38], str2);

    PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][37], sprintf("%s", ReturnPlayerName(playerid)));

	for(new i = 0; i < MAX_INVENTORY; i++)
	{
		if(InventoryData[playerid][i][invExists])
		{
            PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][i + prev_index], InventoryData[playerid][i][invModel]); // model
            PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][i + prev_index]); // model
            strunpack(string, InventoryData[playerid][i][invItem]);
            format(str, sizeof(str), "%s", string);
            PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][i + nama_index], str);
            PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][i + nama_index]); // Name barang
            format(str, sizeof(str), "%d", InventoryData[playerid][i][invQuantity]);
            PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][i + amount_index], str);
            PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][i + amount_index]);
		}
		else
		{
			PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][i + amount_index]);
            PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][i + prev_index]);
            PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][i + nama_index]);
		}
	}
	return 1;
}

stock Inventory_Update(playerid)
{
	if(!IsPlayerConnected(playerid))
		return 0;

	new str[256], str2[200], string[256];
	format(str2, sizeof(str2), "%.1f / 150.0", AccountData[playerid][pBeratItem]);
 	PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][38], str2);

    PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][37], sprintf("%s", ReturnPlayerName(playerid)));

	for(new i = 0; i < MAX_INVENTORY; i++)
	{
		if(InventoryData[playerid][i][invExists])
		{

            PlayerTextDrawSetPreviewModel(playerid, Inv_Textdraw[playerid][i + prev_index], InventoryData[playerid][i][invModel]); // model
            PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][i + prev_index]); // model
            strunpack(string, InventoryData[playerid][i][invItem]);
            format(str, sizeof(str), "%s", string);
            PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][i + nama_index], str);
            PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][i + nama_index]);
            format(str, sizeof(str), "%d", InventoryData[playerid][i][invQuantity]);
            PlayerTextDrawSetString(playerid, Inv_Textdraw[playerid][i + amount_index], str);
            PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][i + amount_index]);
		}
		else
		{
            PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][i + amount_index]);
            PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][i + prev_index]);
            PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][i + nama_index]);
		}
	}
	return 1;
}


stock Inventory_Close(playerid)
{
    for(new txd = 0; txd < 161; txd++)
    {
        PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][txd]);
    }
    for(new txd = 0; txd < 51; txd++)
    {
        PlayerTextDrawHide(playerid, WarungBiasaTD[playerid][txd]);
    }
    for(new txd = 0; txd < 23; txd++)
    {
        PlayerTextDrawHide(playerid, ElektronikTD[playerid][txd]);
    }
    AccountData[playerid][pBukaWarung] = 0;
    AccountData[playerid][pBukaElektronik] = 0;
    for(new i = 0; i < 3; i++)
    {
    	PlayerTextDrawShow(playerid, KCRPTD[playerid][i]);
    }
    tHBEDITZY(playerid, true);
    //forex(i, 45) PlayerTextDrawShow(playerid, HbeStuffs[playerid][i]);
    CancelSelectTextDraw(playerid);
    AccountData[playerid][pSelectItem] = -1;
    return 1;
}

// stock ShowLooting(playerid, userid)
// {
// 	if(!IsPlayerConnected(playerid))
// 		return 0;

// 	new str[256], str2[256], string[256], quantitybar;
//     for (new i = 0; i < 28; i++) 
// 	{
//         PlayerTextDrawShow(playerid, InventoryTD[playerid][i]);
//     }
//     for (new i = 0; i < 20; i++)
// 	{
//         PlayerTextDrawShow(playerid, BOXINV[playerid][i]);
//     }
//     for (new i = 0; i < 20; i++)
// 	{
//         PlayerTextDrawShow(playerid, BARBOX[playerid][i]);
//     }	
//     SelectTextDraw(playerid, COLOR_GREY);
// 	for(new i = 0; i < MAX_INVENTORY; i++)
// 	{
// 		format(str2, sizeof(str2), "Weight: %.3f / 150.00", AccountData[playerid][pBeratItem]);
//         PlayerTextDrawSetString(playerid, InventoryTD[playerid][6], str2);
//         PlayerTextDrawShow(playerid, InventoryTD[playerid][6]);
// 		quantitybar = floatround(AccountData[playerid][pBeratItem]) * 190/100;
//         PlayerTextDrawTextSize(playerid, InventoryTD[playerid][5], quantitybar, 11.0);
//         PlayerTextDrawShow(playerid, InventoryTD[playerid][5]);
//         PlayerTextDrawShow(playerid, AMOUNTD[playerid][i]);
// 		if(InventoryData[playerid][i][invExists])
// 		{
// 			PlayerTextDrawShow(playerid, INV2NAMETD[playerid][i]);
//             PlayerTextDrawSetPreviewModel(playerid, INV2MODELTD[playerid][i], InventoryData[playerid][i][invModel]);

//             PlayerTextDrawShow(playerid, INV2MODELTD[playerid][i]);
//             strunpack(string, InventoryData[playerid][i][invItem]);
//             format(str, sizeof(str), "%s", string);
//             PlayerTextDrawSetString(playerid, INV2NAMETD[playerid][i], str);
//             format(str, sizeof(str), "%d", InventoryData[playerid][i][invQuantity]);
//             PlayerTextDrawSetString(playerid, AMOUNTD[playerid][i], str);
// 		}
// 		else
// 		{
// 			PlayerTextDrawHide(playerid, AMOUNTD[playerid][i]);
// 		}
// 	}

//     //LootingOpen[playerid] = 1;
    
//     for (new i = 0; i < 2; i++) 
// 	{
//         PlayerTextDrawShow(playerid, InventoryTD2[playerid][i]);
//     }
//     for (new i = 0; i < 10; i++)
// 	{
//         PlayerTextDrawShow(playerid, BOXINV2[playerid][i]);
//     }
//     for (new i = 0; i < 10; i++)
// 	{
//         PlayerTextDrawShow(playerid, BARBOX2[playerid][i]);
//     }    
//     for(new i = 0; i < MAX_INVENTORY; i++)
//     {
//         PlayerTextDrawShow(playerid, AMOUNTD2[playerid][i]);
//         if(InventoryData[userid][i][invExists])
//         {
//             PlayerTextDrawSetString(playerid, InventoryTD2[playerid][1], sprintf("%s Items", GetName(userid)));
//             PlayerTextDrawShow(playerid, InventoryTD2[playerid][1]);            
//             PlayerTextDrawShow(playerid, INV2NAMETD2[userid][i]);
//             PlayerTextDrawSetPreviewModel(playerid, INV2MODELTD2[userid][i], InventoryData[userid][i][invModel]);

//             PlayerTextDrawShow(playerid, INV2MODELTD2[userid][i]);
//             strunpack(string, InventoryData[userid][i][invItem]);
//             format(str, sizeof(str), "%s", string);
//             PlayerTextDrawSetString(playerid, INV2NAMETD2[userid][i], str);
//             format(str, sizeof(str), "%d", InventoryData[userid][i][invQuantity]);
//             PlayerTextDrawSetString(playerid, AMOUNTD2[userid][i], str);            
//         }
// 		else
// 		{
// 			PlayerTextDrawHide(playerid, AMOUNTD2[playerid][i]);
// 		}        
//     }
// 	return 1;
// }

// CMD:i(playerid, params[])
// {
//     if(AccountData[playerid][ActivityTime] != 0)
//         return ShowTDN(playerid, NOTIFICATION_ERROR, "Selama activity progress masih berjalan, anda No dapat menggunakan CMD!");

//     if(AccountData[playerid][pLoadingBar] > 1)
// 		return ShowTDN(playerid, NOTIFICATION_ERROR, "Selama activity progress masih berjalan, anda No dapat menggunakan CMD!");
    
// 	Inventory_Show(playerid);
//     PlayerPlaySound(playerid, 1039, 0.0, 0.0, 0.0);
// 	return 1;
// }

CMD:showinv(playerid, params[])
{
    new id = -1;

    if(sscanf(params, "d", id))
        return SendClientMessage(playerid, -1, "/showinv [index]");

    for(new index = 0; index < 143; index++)
    {
        PlayerTextDrawHide(playerid, Inv_Textdraw[playerid][index]);
    }
    if(id != -1 && id < 143)
    {
        PlayerTextDrawShow(playerid, Inv_Textdraw[playerid][id]);
    }
    return 1;
}
