#include <YSI_Coding\y_hooks>
#define MAX_NOTES 3
#define Note:: note_

enum Note::GlobalStuff {
	Note::ID,
    Note::From[50],
    Note::Text[100],
    Float:Note::Pos[3],
    bool:Note::Exists,
    Note::Int,
    Note::World,
    Note::Object,
    Note::Time,
    STREAMER_TAG_3D_TEXT_LABEL:Note::TextLabel
};

//new NoteData[MAX_NOTES][Note::GlobalStuff];

enum Note::PlayerStuff {
    bool:Note::Created,
    Note::Text[100],
    Note::Exists,
    PlayerText:Note::p_td[114],
    bool:Note::ReadMode
}
new scmiw_notes[MAX_PLAYERS][Note::PlayerStuff];
new notesbook[MAX_PLAYERS][Note::PlayerStuff];
hook OnPlayerConnect(playerid) {

    scmiw_notes[playerid][Note::p_td][0] = CreatePlayerTextDraw(playerid, 270.000, 501.000, "New textdraw");
    PlayerTextDrawLetterSize(playerid, scmiw_notes[playerid][Note::p_td][0], 0.300, 1.500);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][0], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][0], -1);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][0], 1);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][0], 1);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][0], 150);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][0], 1);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][0], 1);

    scmiw_notes[playerid][Note::p_td][1] = CreatePlayerTextDraw(playerid, 233.000, 115.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][1], 165.000, 237.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][1], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][1], -119);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][1], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][1], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][1], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][1], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][1], 1);

    scmiw_notes[playerid][Note::p_td][2] = CreatePlayerTextDraw(playerid, 234.000, 116.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][2], 163.000, 235.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][2], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][2], 229);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][2], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][2], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][2], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][2], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][2], 1);

    scmiw_notes[playerid][Note::p_td][3] = CreatePlayerTextDraw(playerid, 233.000, 114.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][3], 26.000, 238.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][3], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][3], -1199174663);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][3], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][3], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][3], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][3], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][3], 1);

    scmiw_notes[playerid][Note::p_td][4] = CreatePlayerTextDraw(playerid, 286.000, 146.000, "MY");
    PlayerTextDrawLetterSize(playerid, scmiw_notes[playerid][Note::p_td][4], 0.310, 1.799);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][4], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][4], -1);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][4], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][4], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][4], 150);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][4], 1);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][4], 1);

    scmiw_notes[playerid][Note::p_td][5] = CreatePlayerTextDraw(playerid, 303.000, 146.000, "NOTEBOOK");
    PlayerTextDrawLetterSize(playerid, scmiw_notes[playerid][Note::p_td][5], 0.280, 1.799);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][5], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][5], -1);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][5], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][5], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][5], 150);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][5], 1);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][5], 1);

    scmiw_notes[playerid][Note::p_td][6] = CreatePlayerTextDraw(playerid, 301.000, 164.000, "Description");
    PlayerTextDrawLetterSize(playerid, scmiw_notes[playerid][Note::p_td][6], 0.219, 0.999);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][6], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][6], -73);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][6], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][6], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][6], 150);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][6], 1);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][6], 1);

    scmiw_notes[playerid][Note::p_td][7] = CreatePlayerTextDraw(playerid, 292.000, 305.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][7], 61.000, 15.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][7], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][7], 16423533);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][7], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][7], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][7], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][7], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][7], 1);
    PlayerTextDrawSetSelectable(playerid, scmiw_notes[playerid][Note::p_td][7], 1);

    scmiw_notes[playerid][Note::p_td][8] = CreatePlayerTextDraw(playerid, 314.000, 308.000, "Open");
    PlayerTextDrawLetterSize(playerid, scmiw_notes[playerid][Note::p_td][8], 0.180, 0.999);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][8], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][8], -1);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][8], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][8], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][8], 150);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][8], 1);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][8], 1);

    scmiw_notes[playerid][Note::p_td][9] = CreatePlayerTextDraw(playerid, 265.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][9], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][9], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][9], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][9], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][9], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][9], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][9], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][9], 1);

    scmiw_notes[playerid][Note::p_td][10] = CreatePlayerTextDraw(playerid, 272.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][10], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][10], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][10], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][10], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][10], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][10], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][10], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][10], 1);

    scmiw_notes[playerid][Note::p_td][11] = CreatePlayerTextDraw(playerid, 280.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][11], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][11], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][11], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][11], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][11], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][11], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][11], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][11], 1);

    scmiw_notes[playerid][Note::p_td][12] = CreatePlayerTextDraw(playerid, 289.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][12], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][12], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][12], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][12], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][12], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][12], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][12], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][12], 1);

    scmiw_notes[playerid][Note::p_td][13] = CreatePlayerTextDraw(playerid, 298.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][13], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][13], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][13], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][13], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][13], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][13], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][13], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][13], 1);

    scmiw_notes[playerid][Note::p_td][14] = CreatePlayerTextDraw(playerid, 307.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][14], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][14], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][14], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][14], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][14], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][14], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][14], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][14], 1);

    scmiw_notes[playerid][Note::p_td][15] = CreatePlayerTextDraw(playerid, 315.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][15], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][15], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][15], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][15], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][15], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][15], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][15], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][15], 1);

    scmiw_notes[playerid][Note::p_td][16] = CreatePlayerTextDraw(playerid, 323.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][16], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][16], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][16], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][16], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][16], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][16], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][16], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][16], 1);

    scmiw_notes[playerid][Note::p_td][17] = CreatePlayerTextDraw(playerid, 331.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][17], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][17], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][17], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][17], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][17], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][17], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][17], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][17], 1);

    scmiw_notes[playerid][Note::p_td][18] = CreatePlayerTextDraw(playerid, 340.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][18], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][18], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][18], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][18], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][18], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][18], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][18], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][18], 1);

    scmiw_notes[playerid][Note::p_td][19] = CreatePlayerTextDraw(playerid, 348.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][19], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][19], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][19], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][19], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][19], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][19], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][19], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][19], 1);

    scmiw_notes[playerid][Note::p_td][20] = CreatePlayerTextDraw(playerid, 357.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][20], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][20], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][20], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][20], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][20], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][20], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][20], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][20], 1);

    scmiw_notes[playerid][Note::p_td][21] = CreatePlayerTextDraw(playerid, 366.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][21], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][21], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][21], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][21], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][21], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][21], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][21], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][21], 1);

    scmiw_notes[playerid][Note::p_td][22] = CreatePlayerTextDraw(playerid, 375.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][22], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][22], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][22], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][22], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][22], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][22], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][22], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][22], 1);

    scmiw_notes[playerid][Note::p_td][23] = CreatePlayerTextDraw(playerid, 384.000, 127.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][23], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][23], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][23], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][23], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][23], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][23], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][23], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][23], 1);

    scmiw_notes[playerid][Note::p_td][24] = CreatePlayerTextDraw(playerid, 389.000, 126.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][24], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][24], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][24], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][24], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][24], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][24], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][24], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][24], 1);

    scmiw_notes[playerid][Note::p_td][25] = CreatePlayerTextDraw(playerid, 389.000, 135.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][25], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][25], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][25], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][25], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][25], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][25], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][25], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][25], 1);

    scmiw_notes[playerid][Note::p_td][26] = CreatePlayerTextDraw(playerid, 389.000, 145.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][26], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][26], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][26], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][26], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][26], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][26], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][26], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][26], 1);

    scmiw_notes[playerid][Note::p_td][27] = CreatePlayerTextDraw(playerid, 389.000, 156.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][27], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][27], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][27], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][27], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][27], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][27], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][27], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][27], 1);

    scmiw_notes[playerid][Note::p_td][28] = CreatePlayerTextDraw(playerid, 389.000, 166.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][28], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][28], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][28], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][28], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][28], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][28], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][28], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][28], 1);

    scmiw_notes[playerid][Note::p_td][29] = CreatePlayerTextDraw(playerid, 389.000, 178.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][29], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][29], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][29], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][29], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][29], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][29], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][29], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][29], 1);

    scmiw_notes[playerid][Note::p_td][30] = CreatePlayerTextDraw(playerid, 389.000, 189.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][30], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][30], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][30], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][30], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][30], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][30], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][30], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][30], 1);

    scmiw_notes[playerid][Note::p_td][31] = CreatePlayerTextDraw(playerid, 389.000, 201.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][31], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][31], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][31], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][31], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][31], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][31], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][31], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][31], 1);

    scmiw_notes[playerid][Note::p_td][32] = CreatePlayerTextDraw(playerid, 389.000, 212.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][32], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][32], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][32], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][32], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][32], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][32], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][32], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][32], 1);

    scmiw_notes[playerid][Note::p_td][33] = CreatePlayerTextDraw(playerid, 389.000, 224.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][33], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][33], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][33], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][33], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][33], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][33], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][33], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][33], 1);

    scmiw_notes[playerid][Note::p_td][34] = CreatePlayerTextDraw(playerid, 389.000, 235.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][34], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][34], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][34], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][34], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][34], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][34], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][34], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][34], 1);

    scmiw_notes[playerid][Note::p_td][35] = CreatePlayerTextDraw(playerid, 389.000, 247.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][35], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][35], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][35], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][35], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][35], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][35], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][35], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][35], 1);

    scmiw_notes[playerid][Note::p_td][36] = CreatePlayerTextDraw(playerid, 389.000, 258.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][36], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][36], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][36], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][36], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][36], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][36], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][36], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][36], 1);

    scmiw_notes[playerid][Note::p_td][37] = CreatePlayerTextDraw(playerid, 389.000, 269.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][37], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][37], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][37], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][37], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][37], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][37], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][37], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][37], 1);

    scmiw_notes[playerid][Note::p_td][38] = CreatePlayerTextDraw(playerid, 389.000, 280.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][38], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][38], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][38], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][38], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][38], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][38], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][38], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][38], 1);

    scmiw_notes[playerid][Note::p_td][39] = CreatePlayerTextDraw(playerid, 389.000, 290.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][39], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][39], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][39], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][39], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][39], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][39], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][39], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][39], 1);

    scmiw_notes[playerid][Note::p_td][40] = CreatePlayerTextDraw(playerid, 389.000, 301.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][40], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][40], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][40], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][40], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][40], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][40], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][40], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][40], 1);

    scmiw_notes[playerid][Note::p_td][41] = CreatePlayerTextDraw(playerid, 389.000, 312.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][41], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][41], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][41], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][41], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][41], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][41], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][41], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][41], 1);

    scmiw_notes[playerid][Note::p_td][42] = CreatePlayerTextDraw(playerid, 389.000, 323.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][42], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][42], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][42], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][42], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][42], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][42], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][42], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][42], 1);

    scmiw_notes[playerid][Note::p_td][43] = CreatePlayerTextDraw(playerid, 389.000, 333.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][43], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][43], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][43], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][43], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][43], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][43], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][43], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][43], 1);

    scmiw_notes[playerid][Note::p_td][44] = CreatePlayerTextDraw(playerid, 384.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][44], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][44], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][44], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][44], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][44], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][44], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][44], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][44], 1);

    scmiw_notes[playerid][Note::p_td][45] = CreatePlayerTextDraw(playerid, 377.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][45], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][45], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][45], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][45], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][45], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][45], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][45], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][45], 1);

    scmiw_notes[playerid][Note::p_td][46] = CreatePlayerTextDraw(playerid, 366.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][46], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][46], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][46], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][46], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][46], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][46], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][46], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][46], 1);

    scmiw_notes[playerid][Note::p_td][47] = CreatePlayerTextDraw(playerid, 357.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][47], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][47], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][47], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][47], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][47], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][47], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][47], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][47], 1);

    scmiw_notes[playerid][Note::p_td][48] = CreatePlayerTextDraw(playerid, 347.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][48], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][48], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][48], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][48], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][48], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][48], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][48], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][48], 1);

    scmiw_notes[playerid][Note::p_td][49] = CreatePlayerTextDraw(playerid, 338.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][49], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][49], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][49], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][49], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][49], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][49], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][49], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][49], 1);

    scmiw_notes[playerid][Note::p_td][50] = CreatePlayerTextDraw(playerid, 329.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][50], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][50], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][50], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][50], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][50], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][50], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][50], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][50], 1);

    scmiw_notes[playerid][Note::p_td][51] = CreatePlayerTextDraw(playerid, 320.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][51], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][51], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][51], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][51], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][51], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][51], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][51], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][51], 1);

    scmiw_notes[playerid][Note::p_td][52] = CreatePlayerTextDraw(playerid, 312.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][52], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][52], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][52], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][52], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][52], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][52], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][52], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][52], 1);

    scmiw_notes[playerid][Note::p_td][53] = CreatePlayerTextDraw(playerid, 303.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][53], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][53], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][53], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][53], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][53], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][53], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][53], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][53], 1);

    scmiw_notes[playerid][Note::p_td][54] = CreatePlayerTextDraw(playerid, 295.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][54], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][54], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][54], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][54], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][54], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][54], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][54], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][54], 1);

    scmiw_notes[playerid][Note::p_td][55] = CreatePlayerTextDraw(playerid, 286.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][55], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][55], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][55], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][55], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][55], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][55], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][55], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][55], 1);

    scmiw_notes[playerid][Note::p_td][56] = CreatePlayerTextDraw(playerid, 278.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][56], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][56], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][56], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][56], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][56], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][56], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][56], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][56], 1);

    scmiw_notes[playerid][Note::p_td][57] = CreatePlayerTextDraw(playerid, 270.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][57], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][57], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][57], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][57], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][57], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][57], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][57], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][57], 1);

    scmiw_notes[playerid][Note::p_td][58] = CreatePlayerTextDraw(playerid, 262.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][58], 5.000, -1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][58], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][58], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][58], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][58], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][58], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][58], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][58], 1);

    scmiw_notes[playerid][Note::p_td][59] = CreatePlayerTextDraw(playerid, 259.000, 117.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][59], 139.000, 1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][59], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][59], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][59], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][59], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][59], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][59], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][59], 1);

    scmiw_notes[playerid][Note::p_td][60] = CreatePlayerTextDraw(playerid, 396.000, 116.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][60], 1.000, 234.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][60], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][60], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][60], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][60], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][60], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][60], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][60], 1);

    scmiw_notes[playerid][Note::p_td][61] = CreatePlayerTextDraw(playerid, 259.000, 350.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, scmiw_notes[playerid][Note::p_td][61], 139.000, 1.000);
    PlayerTextDrawAlignment(playerid, scmiw_notes[playerid][Note::p_td][61], 1);
    PlayerTextDrawColor(playerid, scmiw_notes[playerid][Note::p_td][61], -118);
    PlayerTextDrawSetShadow(playerid, scmiw_notes[playerid][Note::p_td][61], 0);
    PlayerTextDrawSetOutline(playerid, scmiw_notes[playerid][Note::p_td][61], 0);
    PlayerTextDrawBackgroundColor(playerid, scmiw_notes[playerid][Note::p_td][61], 255);
    PlayerTextDrawFont(playerid, scmiw_notes[playerid][Note::p_td][61], 4);
    PlayerTextDrawSetProportional(playerid, scmiw_notes[playerid][Note::p_td][61], 1);


    notesbook[playerid][Note::p_td][0] = CreatePlayerTextDraw(playerid, 270.000, 510.000, "New textdraw");
    PlayerTextDrawLetterSize(playerid, notesbook[playerid][Note::p_td][0], 0.300, 1.500);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][0], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][0], -1);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][0], 1);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][0], 1);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][0], 150);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][0], 1);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][0], 1);

    notesbook[playerid][Note::p_td][1] = CreatePlayerTextDraw(playerid, 171.000, 128.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][1], 289.000, 220.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][1], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][1], -2139062017);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][1], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][1], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][1], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][1], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][1], 1);

    notesbook[playerid][Note::p_td][2] = CreatePlayerTextDraw(playerid, 172.000, 129.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][2], 287.000, 218.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][2], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][2], 214);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][2], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][2], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][2], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][2], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][2], 1);

    notesbook[playerid][Note::p_td][3] = CreatePlayerTextDraw(playerid, 180.000, 136.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][3], 267.000, 203.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][3], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][3], -1);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][3], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][3], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][3], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][3], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][3], 1);

    notesbook[playerid][Note::p_td][4] = CreatePlayerTextDraw(playerid, 306.000, 136.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][4], 3.000, 203.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][4], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][4], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][4], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][4], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][4], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][4], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][4], 1);

    notesbook[playerid][Note::p_td][5] = CreatePlayerTextDraw(playerid, 295.000, 136.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][5], 24.000, 203.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][5], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][5], 53);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][5], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][5], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][5], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][5], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][5], 1);

    notesbook[playerid][Note::p_td][6] = CreatePlayerTextDraw(playerid, 181.000, 140.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][6], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][6], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][6], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][6], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][6], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][6], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][6], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][6], 1);

    notesbook[playerid][Note::p_td][7] = CreatePlayerTextDraw(playerid, 181.000, 150.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][7], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][7], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][7], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][7], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][7], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][7], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][7], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][7], 1);

    notesbook[playerid][Note::p_td][8] = CreatePlayerTextDraw(playerid, 181.000, 160.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][8], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][8], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][8], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][8], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][8], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][8], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][8], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][8], 1);

    notesbook[playerid][Note::p_td][9] = CreatePlayerTextDraw(playerid, 181.000, 170.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][9], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][9], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][9], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][9], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][9], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][9], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][9], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][9], 1);

    notesbook[playerid][Note::p_td][10] = CreatePlayerTextDraw(playerid, 181.000, 184.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][10], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][10], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][10], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][10], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][10], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][10], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][10], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][10], 1);

    notesbook[playerid][Note::p_td][11] = CreatePlayerTextDraw(playerid, 181.000, 197.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][11], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][11], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][11], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][11], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][11], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][11], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][11], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][11], 1);

    notesbook[playerid][Note::p_td][12] = CreatePlayerTextDraw(playerid, 181.000, 208.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][12], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][12], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][12], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][12], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][12], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][12], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][12], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][12], 1);

    notesbook[playerid][Note::p_td][13] = CreatePlayerTextDraw(playerid, 181.000, 219.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][13], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][13], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][13], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][13], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][13], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][13], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][13], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][13], 1);

    notesbook[playerid][Note::p_td][14] = CreatePlayerTextDraw(playerid, 181.000, 232.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][14], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][14], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][14], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][14], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][14], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][14], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][14], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][14], 1);

    notesbook[playerid][Note::p_td][15] = CreatePlayerTextDraw(playerid, 181.000, 244.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][15], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][15], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][15], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][15], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][15], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][15], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][15], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][15], 1);

    notesbook[playerid][Note::p_td][16] = CreatePlayerTextDraw(playerid, 181.000, 257.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][16], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][16], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][16], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][16], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][16], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][16], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][16], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][16], 1);

    notesbook[playerid][Note::p_td][17] = CreatePlayerTextDraw(playerid, 181.000, 270.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][17], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][17], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][17], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][17], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][17], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][17], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][17], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][17], 1);

    notesbook[playerid][Note::p_td][18] = CreatePlayerTextDraw(playerid, 181.000, 285.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][18], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][18], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][18], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][18], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][18], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][18], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][18], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][18], 1);

    notesbook[playerid][Note::p_td][19] = CreatePlayerTextDraw(playerid, 181.000, 298.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][19], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][19], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][19], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][19], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][19], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][19], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][19], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][19], 1);

    notesbook[playerid][Note::p_td][20] = CreatePlayerTextDraw(playerid, 181.000, 309.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][20], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][20], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][20], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][20], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][20], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][20], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][20], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][20], 1);

    notesbook[playerid][Note::p_td][21] = CreatePlayerTextDraw(playerid, 181.000, 321.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][21], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][21], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][21], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][21], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][21], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][21], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][21], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][21], 1);

    notesbook[playerid][Note::p_td][22] = CreatePlayerTextDraw(playerid, 181.000, 331.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][22], 114.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][22], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][22], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][22], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][22], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][22], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][22], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][22], 1);

    notesbook[playerid][Note::p_td][23] = CreatePlayerTextDraw(playerid, 319.000, 140.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][23], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][23], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][23], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][23], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][23], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][23], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][23], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][23], 1);

    notesbook[playerid][Note::p_td][24] = CreatePlayerTextDraw(playerid, 319.000, 149.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][24], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][24], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][24], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][24], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][24], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][24], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][24], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][24], 1);

    notesbook[playerid][Note::p_td][25] = CreatePlayerTextDraw(playerid, 319.000, 160.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][25], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][25], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][25], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][25], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][25], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][25], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][25], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][25], 1);

    notesbook[playerid][Note::p_td][26] = CreatePlayerTextDraw(playerid, 319.000, 170.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][26], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][26], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][26], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][26], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][26], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][26], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][26], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][26], 1);

    notesbook[playerid][Note::p_td][27] = CreatePlayerTextDraw(playerid, 319.000, 183.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][27], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][27], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][27], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][27], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][27], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][27], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][27], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][27], 1);

    notesbook[playerid][Note::p_td][28] = CreatePlayerTextDraw(playerid, 319.000, 196.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][28], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][28], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][28], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][28], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][28], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][28], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][28], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][28], 1);

    notesbook[playerid][Note::p_td][29] = CreatePlayerTextDraw(playerid, 319.000, 208.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][29], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][29], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][29], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][29], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][29], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][29], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][29], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][29], 1);

    notesbook[playerid][Note::p_td][30] = CreatePlayerTextDraw(playerid, 319.000, 219.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][30], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][30], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][30], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][30], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][30], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][30], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][30], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][30], 1);

    notesbook[playerid][Note::p_td][31] = CreatePlayerTextDraw(playerid, 319.000, 231.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][31], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][31], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][31], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][31], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][31], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][31], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][31], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][31], 1);

    notesbook[playerid][Note::p_td][32] = CreatePlayerTextDraw(playerid, 319.000, 243.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][32], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][32], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][32], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][32], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][32], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][32], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][32], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][32], 1);

    notesbook[playerid][Note::p_td][33] = CreatePlayerTextDraw(playerid, 319.000, 256.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][33], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][33], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][33], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][33], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][33], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][33], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][33], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][33], 1);

    notesbook[playerid][Note::p_td][34] = CreatePlayerTextDraw(playerid, 319.000, 270.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][34], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][34], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][34], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][34], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][34], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][34], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][34], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][34], 1);

    notesbook[playerid][Note::p_td][35] = CreatePlayerTextDraw(playerid, 319.000, 284.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][35], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][35], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][35], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][35], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][35], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][35], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][35], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][35], 1);

    notesbook[playerid][Note::p_td][36] = CreatePlayerTextDraw(playerid, 319.000, 297.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][36], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][36], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][36], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][36], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][36], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][36], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][36], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][36], 1);

    notesbook[playerid][Note::p_td][37] = CreatePlayerTextDraw(playerid, 319.000, 308.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][37], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][37], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][37], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][37], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][37], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][37], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][37], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][37], 1);

    notesbook[playerid][Note::p_td][38] = CreatePlayerTextDraw(playerid, 319.000, 319.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][38], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][38], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][38], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][38], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][38], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][38], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][38], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][38], 1);

    notesbook[playerid][Note::p_td][39] = CreatePlayerTextDraw(playerid, 319.000, 329.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][39], 128.000, 1.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][39], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][39], 44);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][39], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][39], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][39], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][39], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][39], 1);

    notesbook[playerid][Note::p_td][40] = CreatePlayerTextDraw(playerid, 176.000, 184.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][40], 7.000, 24.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][40], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][40], -1375784961);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][40], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][40], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][40], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][40], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][40], 1);

    notesbook[playerid][Note::p_td][41] = CreatePlayerTextDraw(playerid, 175.000, 301.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][41], 7.000, 24.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][41], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][41], -92245249);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][41], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][41], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][41], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][41], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][41], 1);

    notesbook[playerid][Note::p_td][42] = CreatePlayerTextDraw(playerid, 306.000, 129.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][42], 3.000, 8.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][42], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][42], -175);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][42], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][42], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][42], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][42], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][42], 1);

    notesbook[playerid][Note::p_td][43] = CreatePlayerTextDraw(playerid, 306.000, 339.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][43], 3.000, 8.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][43], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][43], -175);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][43], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][43], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][43], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][43], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][43], 1);

    notesbook[playerid][Note::p_td][44] = CreatePlayerTextDraw(playerid, 446.000, 240.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][44], 6.000, 24.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][44], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][44], -602653441);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][44], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][44], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][44], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][44], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][44], 1);

    notesbook[playerid][Note::p_td][45] = CreatePlayerTextDraw(playerid, 446.000, 267.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][45], 6.000, 24.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][45], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][45], 2214625791);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][45], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][45], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][45], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][45], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][45], 1);

    notesbook[playerid][Note::p_td][46] = CreatePlayerTextDraw(playerid, 446.000, 294.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][46], 6.000, 24.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][46], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][46], 2214625791);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][46], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][46], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][46], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][46], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][46], 1);
    PlayerTextDrawSetSelectable(playerid, notesbook[playerid][Note::p_td][46], 1);

    notesbook[playerid][Note::p_td][47] = CreatePlayerTextDraw(playerid, 181.000, 140.000, "YOUR NOTES BOOK");
    PlayerTextDrawLetterSize(playerid, notesbook[playerid][Note::p_td][47], 0.159, 1.098);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][47], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][47], 35757);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][47], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][47], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][47], 150);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][47], 1);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][47], 1);

    notesbook[playerid][Note::p_td][48] = CreatePlayerTextDraw(playerid, 172.000, 129.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][48], 1.000, 218.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][48], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][48], -206);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][48], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][48], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][48], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][48], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][48], 1);

    notesbook[playerid][Note::p_td][49] = CreatePlayerTextDraw(playerid, 458.000, 129.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][49], 1.000, 218.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][49], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][49], -206);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][49], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][49], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][49], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][49], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][49], 1);

    notesbook[playerid][Note::p_td][50] = CreatePlayerTextDraw(playerid, 181.000, 160.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, notesbook[playerid][Note::p_td][50], 114.000, 10.000);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][50], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][50], 0);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][50], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][50], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][50], 255);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][50], 4);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][50], 1);
    PlayerTextDrawSetSelectable(playerid, notesbook[playerid][Note::p_td][50], 1);

    notesbook[playerid][Note::p_td][51] = CreatePlayerTextDraw(playerid, 183.000, 161.000, "This is the content for text input");
    PlayerTextDrawLetterSize(playerid, notesbook[playerid][Note::p_td][51], 0.129, 0.799);
    PlayerTextDrawAlignment(playerid, notesbook[playerid][Note::p_td][51], 1);
    PlayerTextDrawColor(playerid, notesbook[playerid][Note::p_td][51], 52735);
    PlayerTextDrawSetShadow(playerid, notesbook[playerid][Note::p_td][51], 0);
    PlayerTextDrawSetOutline(playerid, notesbook[playerid][Note::p_td][51], 0);
    PlayerTextDrawBackgroundColor(playerid, notesbook[playerid][Note::p_td][51], 150);
    PlayerTextDrawFont(playerid, notesbook[playerid][Note::p_td][51], 1);
    PlayerTextDrawSetProportional(playerid, notesbook[playerid][Note::p_td][51], 1);
    return 1;
}

shownotesmenu(playerid, bool:type) {
    if(type) {
        forex(i, 62) {
            PlayerTextDrawShow(playerid, scmiw_notes[playerid][Note::p_td][i]);
        }
        scmiw_notes[playerid][Note::Exists] = true;
    } else {
        forex(i, 62) {
            PlayerTextDrawHide(playerid, scmiw_notes[playerid][Note::p_td][i]);
        }
        scmiw_notes[playerid][Note::Exists] = false;
        SelectTextDraw(playerid, 1);
        CancelSelectTextDraw(playerid);
    }
    return 1;
}


ShowPlayerNote(playerid, bool:type)
{
    if(type)
	{
        forex(i, 52)
		{
            PlayerTextDrawShow(playerid, notesbook[playerid][Note::p_td][i]);
        }
        notesbook[playerid][Note::Exists] = true;
    }
	else
	{
        forex(i, 52)
		{
            PlayerTextDrawHide(playerid, notesbook[playerid][Note::p_td][i]);
        }
        PlayerTextDrawSetString(playerid, notesbook[playerid][Note::p_td][51], "Notes");
        PlayerTextDrawSetSelectable(playerid, notesbook[playerid][Note::p_td][50], 1);
        notesbook[playerid][Note::Exists] = false;
        SelectTextDraw(playerid, 1);
        CancelSelectTextDraw(playerid);
    }
    return 1;
}

CMD:notes(playerid, params[])
{
    if(scmiw_notes[playerid][Note::Exists])
	{
        shownotesmenu(playerid, false);
    }
	else
	{
        shownotesmenu(playerid, true);
    }
    SelectTextDraw(playerid, 1);
  	return 1;
}

Dialog:DialogNoteCreate(playerid, response, listitem, inputtext[]) {
    if(response) {
        new inputLength = strlen(inputtext);
        if(inputLength >= 1 && inputLength <= 100) {
            notesbook[playerid][Note::Created] = true;
            strcpy(notesbook[playerid][Note::Text], inputtext);
            // Success(playerid, "Your note has been created successfully.");
            PlayerTextDrawSetString(playerid, notesbook[playerid][Note::p_td][51], inputtext); // "Your note has been created successfully."
        } else {
           ShowTDN(playerid, NOTIFICATION_INFO, "You are doing something, wait until the progress is complete!");
        }
    }
    return 1;
}
