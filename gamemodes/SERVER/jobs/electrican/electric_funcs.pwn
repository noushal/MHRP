#include <YSI\y_hooks>

static Float:ElectricanPoint[][] = 
{
    {-2190.3354, -2276.8242, 30.6250},
    {-2184.3342, -2298.7539, 30.6250},
    {-2148.5894, -2327.5417, 30.6250},
    {-2130.4409, -2277.1179, 30.6250},
    {-2106.5620, -2271.4280, 30.6250},
    {-2178.1440, -2415.1418, 35.2969},
    {-2192.4419, -2426.2112, 35.5162},
    {-2180.6367, -2431.6433, 35.5234},
    {-2220.6235, -2475.2468, 30.6139},
    {-2131.6074, -2430.3279, 30.6250},
    
    {223.9914, -246.5235, 1.5781},
    {225.8676, -196.4063, 1.5781},
    {262.3879, -183.6392, 8.5786},
    {258.5279, -198.7893, 7.0613},
    {247.5627, -169.3586, 10.0963},
    {242.2371, -107.5575, 1.5781},
    {223.4564, -86.1347, 1.5781},
    {241.8296, -61.7668, 1.5781},
    {253.1825, -54.7106, 5.8828},
    {192.8220, -30.9871, 1.5781},

    {-54.3380, 1034.7932, 19.7422},
    {-48.2281, 987.8119, 19.8003},
    {-46.5270, 1178.8593, 19.3911},
    {-166.9717, 1107.2544, 19.7422},
    {-168.7734, 1078.3673, 19.7422},
    {-2311.8408, -79.2167, 35.3203},
    {-2362.5996, -79.4669, 35.3203},
    {-2506.7708, -60.5819, 25.6172},
    {-2012.4132, 158.1430, 27.6875},
    {-1999.7120, -104.7226, 35.8594}
};

#define IsElectricanWorking(%0)         PlayerElectricJob[%0][DurringElectricJob]
#define SetElectricanWorking(%0,%1)     PlayerElectricJob[%0][DurringElectricJob] = %1

new ToggleElectric = 0;

enum e_electricjob {
    ElectricGroup[128],
    ElectricGroupID,
    ElectricWithPlayerID,
    ElectricVehicle,
    bool: ElectricLocked,
    ElectricFixCount,
    ElectricLeader,

    bool:DurringElectricJob
};
new PlayerElectricJob[MAX_PLAYERS][e_electricjob];

new
    STREAMER_TAG_CP:ElectricCheckpoint[MAX_PLAYERS][30],
    STREAMER_TAG_MAP_ICON:ElectricMapIcon[MAX_PLAYERS][30],
    STREAMER_TAG_RACE_CP:ElectricFinishPoint[MAX_PLAYERS];

CMD:toggleelectric(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 4) 
        return PermissionError(playerid);

    new reason[64];
    if(sscanf(params, "s[64]", reason))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/toggleelectric [reason (why it's closed/opened)]");
    
    if(strlen(reason) < 5)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Reason must be at least 5 characters long!");
    
    if(!ToggleElectric)
    {
        ToggleElectric = 1;
        SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has closed the electrician job. Reason: "RED"%s", AccountData[playerid][pAdminname], reason);
    }
    else
    {
        ToggleElectric = 0;
        SendClientMessageToAllEx(X11_YELLOW, "[AdmCmd]"RED" %s"ARWIN1" has opened the electrician job. Reason: "RED"%s", AccountData[playerid][pAdminname], reason);
    }
    return 1;
}

ResetVariableElectric(playerid)
{
    SetElectricanWorking(playerid, false);
    PlayerElectricJob[playerid][ElectricGroup][0] = EOS;
    PlayerElectricJob[playerid][ElectricGroupID] = -1;
    PlayerElectricJob[playerid][ElectricLeader] = INVALID_PLAYER_ID;
    PlayerElectricJob[playerid][ElectricWithPlayerID] = INVALID_PLAYER_ID;
    PlayerElectricJob[playerid][ElectricVehicle] = INVALID_VEHICLE_ID;
    PlayerElectricJob[playerid][ElectricLocked] = false;
    PlayerElectricJob[playerid][ElectricFixCount] = 0;
    for(new i = 0; i < 30; i ++)
    {
        if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
            ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
            ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
    }
    if(DestroyDynamicRaceCP(ElectricFinishPoint[playerid]))
        ElectricFinishPoint[playerid] = STREAMER_TAG_RACE_CP: INVALID_STREAMER_ID;
    return 1;
}

SetElectricanSkin(playerid, gender)
{
    switch(gender)
    {
        case 1: // Laki
        {
            SetPlayerSkin(playerid, 16);
        }
        case 2: // Cew
        {
            SetPlayerSkin(playerid, 157);
        }
    }
    return 1;
}

hook OnGameModeInitEx()
{
    ToggleElectric = 0;
    //CreateDynamicPickup(1210, 23, -2520.9807, -624.4470, 132.7828, 0, 0, -1, 50.0, -1, 0); // This is a comment, not user-facing text.
    CreateDynamic3DTextLabel(""LIGHTGREY"[Electric Job]\n"GREEN"[Y]"WHITE" to access electrician job", -1, -2524.6223,-621.2274,132.7295 + 0.5, 50.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, -1, 50.0, -1, 0);
    return 1;
}

hook OnPlayerConnect(playerid)
{
    ResetVariableElectric(playerid);
    return 1;
}

hook OnVehicleSpawn(vehicleid)
{
    foreach(new playerid : Player) if (IsPlayerConnected(playerid))
    {
        if(PlayerElectricJob[playerid][ElectricVehicle] == vehicleid)
        {
            if(PlayerElectricJob[playerid][ElectricVehicle] != INVALID_VEHICLE_ID)
                DestroyVehicle(PlayerElectricJob[playerid][ElectricVehicle]);
                

            PlayerElectricJob[playerid][ElectricVehicle] = INVALID_VEHICLE_ID;
            PlayerElectricJob[playerid][ElectricLocked] = false;
        }
    }
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(IsElectricanWorking(playerid))
    {
        SetElectricanWorking(playerid, false);

        for(new i = 0; i < 30; i ++) {
            if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
            
            if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            
        }
        if(DestroyDynamicRaceCP(ElectricFinishPoint[playerid]))
            ElectricFinishPoint[playerid] = STREAMER_TAG_RACE_CP: INVALID_STREAMER_ID;
        
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] != INVALID_PLAYER_ID && PlayerElectricJob[playerid][ElectricLeader] == playerid)
        {
            new TeamID = PlayerElectricJob[playerid][ElectricWithPlayerID];
            PlayerElectricJob[TeamID][ElectricVehicle] = PlayerElectricJob[playerid][ElectricVehicle];
            PlayerElectricJob[TeamID][ElectricLocked] = PlayerElectricJob[playerid][ElectricLocked];
            PlayerElectricJob[playerid][ElectricVehicle] = INVALID_VEHICLE_ID;
            PlayerElectricJob[playerid][ElectricLocked] = false;
            Info(TeamID, "The leader of your Electrician job has disconnected from the server. The vehicle has been transferred to you!");
        }
        else if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID && PlayerElectricJob[playerid][ElectricLeader] == playerid)
        {
            if(IsValidVehicle(PlayerElectricJob[playerid][ElectricVehicle]))
            {
                DestroyVehicle(PlayerElectricJob[playerid][ElectricVehicle]);
                PlayerElectricJob[playerid][ElectricVehicle] = INVALID_PLAYER_ID;
                PlayerElectricJob[playerid][ElectricLocked] = false;
            }
        }
    }
    ResetVariableElectric(playerid);
    return 1;
}
 
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInRangeOfPoint(playerid, 3.5, -2524.6223,-621.2274,132.7295)) // This is a comment, not user-facing text.
        {
            if(ToggleElectric == 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "The Electrician job is currently disabled for certain reasons.");
            
            ShowElectricianJobTD(playerid);
            /*Dialog_Show(playerid, ElectricanMenu, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Electrican Job", // This is a comment, not user-facing text.
            "Create new group\
            \nInvite to group\
            \nKick from group\
            \nJoin Group\
            \nStart Job\
            \nStop Job", "Select", "Cancel");*/
        }
    }
    return 1;
}

hook OnPlayerEnterDynRaceCP(playerid, STREAMER_TAG_RACE_CP:checkpointid)
{
    if(IsElectricanWorking(playerid))
    {
        if(checkpointid == ElectricFinishPoint[playerid])
        {
            if(PlayerElectricJob[playerid][ElectricLeader] == playerid)
            {
                DestroyVehicle(PlayerElectricJob[playerid][ElectricVehicle]);
                PlayerElectricJob[playerid][ElectricVehicle] = INVALID_VEHICLE_ID;
                PlayerElectricJob[playerid][ElectricLocked] = false;
            }

            SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
            ResetVariableElectric(playerid);
        }
    }
    return 1;
}

hook OnPlayerEnterDynamicCP(playerid, STREAMER_TAG_CP:checkpointid)
{
    if(IsElectricanWorking(playerid) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT && GetPVarInt(playerid, "IsPlayerHaveKit") == 1)
    {
        if(checkpointid == ElectricCheckpoint[playerid][0])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "GREEN"[BLUE]" ""WHITE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][1])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric2, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"GREEN"[RED] "YELLOW"[GREEN]" ""RED"[PURPLE]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][2])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric3, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"PURPLE"[GRAY] "RED"[YELLOW]" ""YELLOW"[PURPLE]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][3])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric4, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[GREEN] "YELLOW"[PURPLE]" ""GREEN"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][4])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric5, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"YELLOW"[YELLOW] "PURPLE"[PURPLE]" ""RED"[YELLOW]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][5])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric6, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"PURPLE"[YELLOW] "PURPLE"[BLUE]" ""RED"[GREEN]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][6])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric7, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "BLACK"[BLUE]" ""GREEN"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][7])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric8, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"BLUE"[GREEN] "PURPLE"[YELLOW]" ""GREEN"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][8])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric9, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"BLUE"[YELLOW] "RED"[PURPLE]" ""GREEN"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }

        if(checkpointid == ElectricCheckpoint[playerid][9])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric10, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "GREEN"[BLUE]" ""PURPLE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][10])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric11, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"YELLOW"[PURPLE] "YELLOW"[BLUE]" ""RED"[ORANGE]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][11])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric12, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"LIGHTGREY"[GRAY] "GREEN"[BLUE]" ""RED"[YELLOW]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][12])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric13, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"ORANGE"[RED] "GREEN"[ORANGE]" ""PURPLE"[GRAY]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][13])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric14, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"WHITE"[YELLOW] "BLUE"[GREEN]" ""YELLOW"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][14])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric15, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"ORANGE"[ORANGE] "RED"[BLUE]" ""YELLOW"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][15])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric16, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "BLUE"[GREEN]" ""GREEN"[ORANGE]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][16])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric17, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "LIGHTGREY"[PURPLE]" ""PURPLE"[GREEN]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][17])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric18, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"BLUE"[ORANGE] "RED"[BLUE]" ""YELLOW"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][18])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric19, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"PURPLE"[GREEN] "RED"[YELLOW]" ""PURPLE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][19])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric20, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "RED"[BLUE]" ""PURPLE"[ORANGE]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][20])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric21, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"YELLOW"[PURPLE] "RED"[ORANGE]" ""ORANGE"[BLACK]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][21])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric22, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"GREEN"[WHITE] "GREEN"[PURPLE]" ""ORANGE"[ORANGE]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][22])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric23, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"WHITE"[WHITE] "YELLOW"[BLUE]" ""RED"[YELLOW]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][23])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric24, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"ORANGE"[ORANGE] "RED"[RED]" ""GREEN"[YELLOW]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][24])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric25, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"BLUE"[YELLOW] "ORANGE"[BLUE]" ""PURPLE"[BLACK]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][25])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric26, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"YELLOW"[YELLOW] "PURPLE"[RED]" ""LIGHTGREY"[GRAY]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][26])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric27, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"RED"[YELLOW] "GREEN"[BLUE]" ""PURPLE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][27])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric28, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"PURPLE"[YELLOW] "YELLOW"[BLUE]" ""BLUE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][28])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric29, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"GREEN"[YELLOW] "WHITE"[BLUE]" ""ORANGE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
        
        if(checkpointid == ElectricCheckpoint[playerid][29])
        { // This is a comment, not user-facing text.
            Dialog_Show(playerid, FixElectric30, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
            "Please provide the color name in Indonesian that corresponds to the color around the text below\
            \n\n"YELLOW"[YELLOW] "YELLOW"[BLUE]" ""PURPLE"[RED]\
            \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
        }
    }
    return 1;
}

Dialog:ElectricanMenu(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");
        switch(listitem)
        {
            case 0: // Create New Group
            {
                Dialog_Show(playerid, ElectricanInputGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
                "Please enter your group name below:", "Input", "Cancel");
            }
            case 1: // Invite person
            {
                Dialog_Show(playerid, ElectricInvite, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
                "Please enter the player ID you want to invite to the group:", "Invite", "Cancel");
            }
            case 2: // Kick Group Member
            {
                Dialog_Show(playerid, ElectricKick, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
                "Please enter the player ID you want to kick from your group:", "Invite", "Cancel");
            }
            case 3: // Join Group Member
            {
                Dialog_Show(playerid, ElectricJoinGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
                "Please enter the job group ID you want to join:", "Invite", "Cancel");
            }
            case 4: // Start Job
            {
                if(PlayerElectricJob[playerid][ElectricGroup][0] == EOS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't created a group yet!");
                if(IsElectricanWorking(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already started this job!");
                if(PlayerElectricJob[playerid][ElectricWithPlayerID] != INVALID_PLAYER_ID) // if 2
                { // This is a comment, not user-facing text.
                    new TeamID = PlayerElectricJob[playerid][ElectricWithPlayerID];
                    SetElectricanWorking(TeamID, true); // Vars Team
                    SetElectricanWorking(playerid, true);
                    SetElectricanSkin(playerid, AccountData[playerid][pGender]);
                    SetElectricanSkin(TeamID, AccountData[TeamID][pGender]); // Vars Team
                    
                    PlayerElectricJob[playerid][ElectricVehicle] = CreateVehicle(552, -2532.0229, -601.6449, 132.2643, 177.5118, 1, 1, 60000);
                    PlayerElectricJob[playerid][ElectricLocked] = false;
                    VehicleCore[PlayerElectricJob[playerid][ElectricVehicle]][vCoreFuel] = MAX_FUEL_FULL;
                    SetValidVehicleHealth(PlayerElectricJob[playerid][ElectricVehicle], 2000.0);
                    SwitchVehicleEngine(PlayerElectricJob[playerid][ElectricVehicle], true);
                    SwitchVehicleLight(PlayerElectricJob[playerid][ElectricVehicle], true); // This is a function call, not user-facing text.

                    PutPlayerInVehicle(playerid, PlayerElectricJob[playerid][ElectricVehicle], 0); // Leader as Driver
                    PutPlayerInVehicle(TeamID, PlayerElectricJob[playerid][ElectricVehicle], 1); // Team as passenger

                    PlayerElectricJob[TeamID][ElectricVehicle] = PlayerElectricJob[playerid][ElectricVehicle];

                    PlayerElectricJob[playerid][ElectricGroupID] = -1;
                    PlayerElectricJob[TeamID][ElectricGroupID] = -1;
                    for(new i = 0; i < 30; i ++)
                    {
                        ElectricCheckpoint[playerid][i] = CreateDynamicCP(ElectricanPoint[i][0], ElectricanPoint[i][1], ElectricanPoint[i][2], 2.0, 0, 0, playerid, 25.0);
                        ElectricMapIcon[playerid][i] = CreateDynamicMapIcon(ElectricanPoint[i][0], ElectricanPoint[i][1], ElectricanPoint[i][2], 0, X11_RED, 0, 0, playerid, 5000.0, MAPICON_GLOBAL);
                        
                        ElectricCheckpoint[TeamID][i] = CreateDynamicCP(ElectricanPoint[i][0], ElectricanPoint[i][1], ElectricanPoint[i][2], 2.0, 0, 0, TeamID, 25.0);
                        ElectricMapIcon[TeamID][i] = CreateDynamicMapIcon(ElectricanPoint[i][0], ElectricanPoint[i][1], ElectricanPoint[i][2], 0, X11_RED, 0, 0, TeamID, 5000.0, MAPICON_GLOBAL);
                    }
                }
                else
                {
                    SetElectricanWorking(playerid, true);
                    SetElectricanSkin(playerid, AccountData[playerid][pGender]);
                    
                    PlayerElectricJob[playerid][ElectricVehicle] = CreateVehicle(552, -2532.0229, -601.6449, 132.2643, 177.5118, 1, 1, 60000);
                    PlayerElectricJob[playerid][ElectricLocked] = false;
                    VehicleCore[PlayerElectricJob[playerid][ElectricVehicle]][vCoreFuel] = MAX_FUEL_FULL;
                    SetValidVehicleHealth(PlayerElectricJob[playerid][ElectricVehicle], 2000.0);
                    SwitchVehicleEngine(PlayerElectricJob[playerid][ElectricVehicle], true);
                    SwitchVehicleLight(PlayerElectricJob[playerid][ElectricVehicle], true);

                    PutPlayerInVehicle(playerid, PlayerElectricJob[playerid][ElectricVehicle], 0); // Leader as Driver
                    
                    PlayerElectricJob[playerid][ElectricGroupID] = -1;
                    for(new i = 0; i < 30; i ++)
                    {
                        ElectricCheckpoint[playerid][i] = CreateDynamicCP(ElectricanPoint[i][0], ElectricanPoint[i][1], ElectricanPoint[i][2], 2.0, 0, 0, playerid, 25.0);
                        ElectricMapIcon[playerid][i] = CreateDynamicMapIcon(ElectricanPoint[i][0], ElectricanPoint[i][1], ElectricanPoint[i][2], 0, X11_RED, 0, 0, playerid, 5000.0, MAPICON_GLOBAL);
                    }
                }
            }
            case 5: // Stop job
            {
                if(!IsElectricanWorking(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You haven't started this job before!");

                for(new i = 0; i < 30; i ++)
                {
                    if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                        ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                    
                    if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                        ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
                }
                if(DestroyDynamicRaceCP(ElectricFinishPoint[playerid]))
                    ElectricFinishPoint[playerid] = STREAMER_TAG_RACE_CP: INVALID_STREAMER_ID;
                
                if(PlayerElectricJob[playerid][ElectricWithPlayerID] != INVALID_PLAYER_ID && PlayerElectricJob[playerid][ElectricLeader] == playerid)
                {
                    new TeamID = PlayerElectricJob[playerid][ElectricWithPlayerID];
                    PlayerElectricJob[TeamID][ElectricVehicle] = PlayerElectricJob[playerid][ElectricVehicle];
                    PlayerElectricJob[TeamID][ElectricLocked] = PlayerElectricJob[playerid][ElectricLocked];

                    PlayerElectricJob[playerid][ElectricVehicle] = INVALID_VEHICLE_ID;
                    PlayerElectricJob[playerid][ElectricLocked] = false;
                }
                else
                {
                    if(IsValidVehicle(PlayerElectricJob[playerid][ElectricVehicle]))
                    {
                        DestroyVehicle(PlayerElectricJob[playerid][ElectricVehicle]);  
                        PlayerElectricJob[playerid][ElectricVehicle] = INVALID_VEHICLE_ID;
                        PlayerElectricJob[playerid][ElectricLocked] = false;
                    }
                }
                SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
                ResetVariableElectric(playerid);
            }
        }
    }
    else Info(playerid, "You have canceled the selection!");
    return 1;
}

Dialog:ElectricJoinGroup(playerid, response, listitem, inputtext[])
{
    if(!response) return Info(playerid, "You have canceled the selection!");
    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");
    if(PlayerElectricJob[playerid][ElectricWithPlayerID] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already in a group!");
    
    if(isnull(inputtext)) return Dialog_Show(playerid, ElectricJoinGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Cannot be empty!\nPlease enter the job group ID you want to join:", "Invite", "Cancel");

    if(!IsNumeric(inputtext)) return Dialog_Show(playerid, ElectricJoinGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Only numbers can be entered!\nPlease enter the job group ID you want to join:", "Invite", "Cancel");
    
    new bool: found = false;
    foreach(new i : Player) if (IsPlayerConnected(i))
    {
        if(PlayerElectricJob[i][ElectricGroupID] == strval(inputtext))
        {
            if(PlayerElectricJob[i][ElectricWithPlayerID] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player already has a team!");

            Info(i, ""YELLOW"%s(%d)"WHITE" has joined your group", ReturnName(playerid), playerid);
            Info(playerid, "You have successfully joined the group, "YELLOW"%s [Group ID: %d]", PlayerElectricJob[i][ElectricGroup], PlayerElectricJob[i][ElectricGroupID]);
            PlayerElectricJob[i][ElectricWithPlayerID] = playerid;
            PlayerElectricJob[playerid][ElectricWithPlayerID] = i;
            format(PlayerElectricJob[playerid][ElectricGroup], 128, "%s", PlayerElectricJob[i][ElectricGroup]);
            PlayerElectricJob[i][ElectricGroupID] = -1;
            found = true;
        }
    }

    if(!found) return ShowTDN(playerid, NOTIFICATION_ERROR, "Group ID does not exist!");
    return 1;
}

Dialog:ElectricKick(playerid, response, listitem, inputtext[])
{
    if(!response) return Info(playerid, "You have canceled the selection!");
    if(PlayerElectricJob[playerid][ElectricGroup][0] == EOS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a group in this job!");

    if(isnull(inputtext)) return Dialog_Show(playerid, ElectricKick, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Cannot be empty!\nPlease enter the player ID you want to kick from your group:", "Invite", "Cancel");

    if(!IsNumeric(inputtext)) return Dialog_Show(playerid, ElectricKick, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Only numbers can be entered!\nPlease enter the player ID you want to kick from your group:", "Invite", "Cancel");    

    new otherid = strval(inputtext);

    if(PlayerElectricJob[otherid][ElectricWithPlayerID] != playerid) return Dialog_Show(playerid, ElectricKick, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: That player is not in your group!\nPlease enter the player ID you want to kick from your group:", "Invite", "Cancel");

    PlayerElectricJob[playerid][ElectricWithPlayerID] = INVALID_PLAYER_ID;
    PlayerElectricJob[otherid][ElectricWithPlayerID] = INVALID_PLAYER_ID;
    Info(playerid, "You have successfully removed "YELLOW"%s(%d)"WHITE" from your group", ReturnName(otherid), otherid);
    Warning(otherid, ""YELLOW"%s(%d)"WHITE" has removed you from the electrician job group", ReturnName(playerid), playerid);
    return 1;
}

Dialog:ElectricanInputGroup(playerid, response, listitem, inputtext[])
{
    if(!response) return Info(playerid, "You have canceled the selection!");
    if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are injured!");

    if(isnull(inputtext)) return Dialog_Show(playerid, ElectricanInputGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Cannot be empty!\nPlease enter your group name below:", "Input", "Cancel");

    if(IsNumeric(inputtext)) return Dialog_Show(playerid, ElectricanInputGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Cannot be numbers!\nPlease enter your group name below:", "Input", "Cancel");

    if(strlen(inputtext) < 7) return Dialog_Show(playerid, ElectricanInputGroup, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Create Group",
    "Error: Group name must be at least 7 characters long!\nPlease enter your group name below:", "Input", "Cancel");

    PlayerElectricJob[playerid][ElectricLeader] = playerid;
    PlayerElectricJob[playerid][ElectricGroupID] = Random(1, 100);
    format(PlayerElectricJob[playerid][ElectricGroup], 128, "%s", inputtext);
    Info(playerid, "You have successfully created a new group, "YELLOW"%s [Group ID: %d]", inputtext, PlayerElectricJob[playerid][ElectricGroupID]);
    return 1;
}

Dialog:ElectricInvite(playerid, response, listitem, inputtext[])
{
    if(!response) return Info(playerid, "You have canceled the selection!");
    if(PlayerElectricJob[playerid][ElectricGroup][0] == EOS) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must create a group first!");

    if(isnull(inputtext)) return Dialog_Show(playerid, ElectricInvite, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Group",
    "Error: Cannot be empty!\nPlease enter the player ID you want to invite to the group:", "Input", "Cancel");

    if(!IsNumeric(inputtext)) return Dialog_Show(playerid, ElectricInvite, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Group",
    "Error: Only numbers can be entered!\nPlease enter the player ID you want to invite to the group:", "Input", "Cancel");

    if(strval(inputtext) == INVALID_PLAYER_ID || !IsPlayerConnected(strval(inputtext))) return Dialog_Show(playerid, ElectricInvite, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Group",
    "Error: The player you invited is not on the server!\nPlease enter the player ID you want to invite to the group:", "Input", "Cancel");

    new otherid = strval(inputtext);

    if(!IsPlayerNearPlayer(playerid, otherid, 5.0)) return Dialog_Show(playerid, ElectricInvite, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invite Group",
    "Error: That player must be near you!\nPlease enter the player ID you want to invite to the group:", "Input", "Cancel");

    Info(playerid, "You invited "YELLOW"%s(%d)"WHITE" to the group. Please wait for their response", ReturnName(otherid), otherid);
    Warning(otherid, ""YELLOW"%s(%d)"WHITE" has invited you to join the group", ReturnName(playerid), playerid);
    SendClientMessage(otherid, -1, "Use "YELLOW"'/group accept'"WHITE" to accept");
    SetPVarInt(otherid, "ElectricInviteID", PlayerElectricJob[playerid][ElectricGroupID]);
    return 1;
}

CMD:takekit(playerid, params[])
{
    if(!IsElectricanWorking(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not working as an electrician!");
    
    static Float:x, Float:y, Float:z;
    GetVehiclePos(PlayerElectricJob[playerid][ElectricVehicle], x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 3.0, x, y, z)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be in your job vehicle!");

    SetPlayerAttachedObject(playerid, JOB_SLOT, 19921, 6,  0.000000, 0.000000, 0.000000,  87.199996, -0.099994, -86.900009,  1.000000, 1.000000, 1.000000); // 
    SetPVarInt(playerid, "IsPlayerHaveKit", 1);    
    return 1;
}

CMD:group(playerid, params[])
{
    static
        type[24],
        nextParams[128]; // This is a comment, not user-facing text.
    
    if(sscanf(params, "s[24]S()[128]", type, nextParams))
    {
        Syntax(playerid, "/group (accept | decline)");
        return 1;
    } // This is a comment, not user-facing text.
    if(!strcmp(type, "accept", true))
    {
        new groupid = GetPVarInt(playerid, "ElectricInviteID");
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already joined another personâ€™s group!");
        
        foreach(new i : Player) if (IsPlayerConnected(i)) 
        {
            if(PlayerElectricJob[i][ElectricGroupID] == groupid)
            {
                new LeaderID = i; // This is a comment, not user-facing text.
                Info(playerid, "You have successfully joined the group, "YELLOW"%s [Group ID: %d]", PlayerElectricJob[i][ElectricGroup], PlayerElectricJob[i][ElectricGroupID]);
                Info(LeaderID, ""YELLOW"%s(%d)"WHITE" has accepted your electrician job group invitation", ReturnName(playerid), playerid);
                PlayerElectricJob[LeaderID][ElectricWithPlayerID] = playerid;
                PlayerElectricJob[playerid][ElectricWithPlayerID] = LeaderID;

                format(PlayerElectricJob[playerid][ElectricGroup], 128, "%s", PlayerElectricJob[LeaderID][ElectricGroup]);
            }
        }
    }
    else Syntax(playerid, "/group (accept | decline)");
    return 1;
}

Dialog:FixElectric1(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "GREEN"; // This is a comment, not user-facing text.
    new truecolor3[] = "WHITE";

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric1, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "GREEN"[BLUE]", ""WHITE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][0]))
            ElectricCheckpoint[playerid][0] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][0]))
            ElectricMapIcon[playerid][0] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric2(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "GREEN";
    new truecolor2[] = "YELLOW";
    new truecolor3[] = "RED"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric2, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"GREEN"[RED] "YELLOW"[GREEN]" ""RED"[PURPLE]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][1]))
            ElectricCheckpoint[playerid][1] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][1]))
            ElectricMapIcon[playerid][1] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric3(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "PURPLE";
    new truecolor2[] = "RED";
    new truecolor3[] = "YELLOW"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric3, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"PURPLE"[GRAY] "RED"[YELLOW]" ""YELLOW"[PURPLE]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][2]))
            ElectricCheckpoint[playerid][2] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][2]))
            ElectricMapIcon[playerid][2] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric4(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "YELLOW";
    new truecolor3[] = "GREEN"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric4, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[GREEN] "YELLOW"[PURPLE]" ""GREEN"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][3]))
            ElectricCheckpoint[playerid][3] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][3]))
            ElectricMapIcon[playerid][3] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric5(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "YELLOW";
    new truecolor2[] = "PURPLE";
    new truecolor3[] = "RED"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric5, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"YELLOW"[YELLOW] "PURPLE"[PURPLE]" ""RED"[YELLOW]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][4]))
            ElectricCheckpoint[playerid][4] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][4]))
            ElectricMapIcon[playerid][4] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric6(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "PURPLE";
    new truecolor2[] = "PURPLE";
    new truecolor3[] = "RED"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric6, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"PURPLE"[YELLOW] "PURPLE"[BLUE]" ""RED"[GREEN]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][5]))
            ElectricCheckpoint[playerid][5] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][5]))
            ElectricMapIcon[playerid][5] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric7(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "BLACK";
    new truecolor3[] = "GREEN"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric7, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "BLACK"[BLUE]" ""GREEN"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][6]))
            ElectricCheckpoint[playerid][6] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][6]))
            ElectricMapIcon[playerid][6] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric8(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "BLUE";
    new truecolor2[] = "PURPLE";
    new truecolor3[] = "GREEN"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric8, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"BLUE"[GREEN] "PURPLE"[YELLOW]" ""GREEN"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][7]))
            ElectricCheckpoint[playerid][7] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][7]))
            ElectricMapIcon[playerid][7] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric9(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "BLUE";
    new truecolor2[] = "RED";
    new truecolor3[] = "GREEN"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric9, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"BLUE"[YELLOW] "RED"[PURPLE]" ""GREEN"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][8]))
            ElectricCheckpoint[playerid][8] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][8]))
            ElectricMapIcon[playerid][8] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric10(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "GREEN";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric10, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "GREEN"[BLUE]" ""PURPLE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][9]))
            ElectricCheckpoint[playerid][9] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][9]))
            ElectricMapIcon[playerid][9] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric11(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "YELLOW";
    new truecolor2[] = "YELLOW";
    new truecolor3[] = "RED"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric11, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"YELLOW"[PURPLE] "YELLOW"[BLUE]" ""RED"[ORANGE]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][10]))
            ElectricCheckpoint[playerid][10] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][10]))
            ElectricMapIcon[playerid][10] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric12(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "GRAY";
    new truecolor2[] = "GREEN";
    new truecolor3[] = "RED"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric12, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"LIGHTGREY"[GRAY] "GREEN"[BLUE]" ""RED"[YELLOW]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][11]))
            ElectricCheckpoint[playerid][11] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][11]))
            ElectricMapIcon[playerid][11] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric13(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "ORANGE";
    new truecolor2[] = "GREEN";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric13, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"ORANGE"[RED] "GREEN"[ORANGE]" ""PURPLE"[GRAY]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][12]))
            ElectricCheckpoint[playerid][12] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][12]))
            ElectricMapIcon[playerid][12] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric14(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "WHITE";
    new truecolor2[] = "BLUE";
    new truecolor3[] = "YELLOW"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric14, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"WHITE"[YELLOW] "BLUE"[GREEN]" ""YELLOW"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][13]))
            ElectricCheckpoint[playerid][13] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][13]))
            ElectricMapIcon[playerid][13] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric15(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "ORANGE";
    new truecolor2[] = "RED";
    new truecolor3[] = "YELLOW"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric15, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"ORANGE"[ORANGE] "RED"[BLUE]" ""YELLOW"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][14]))
            ElectricCheckpoint[playerid][14] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][14]))
            ElectricMapIcon[playerid][14] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric16(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "BLUE";
    new truecolor3[] = "GREEN"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric16, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "BLUE"[GREEN]" ""GREEN"[ORANGE]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][15]))
            ElectricCheckpoint[playerid][15] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][15]))
            ElectricMapIcon[playerid][15] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric17(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "GRAY";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric17, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "LIGHTGREY"[PURPLE]" ""PURPLE"[GREEN]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][16]))
            ElectricCheckpoint[playerid][16] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][16]))
            ElectricMapIcon[playerid][16] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric18(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "BLUE";
    new truecolor2[] = "RED";
    new truecolor3[] = "YELLOW"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric18, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"BLUE"[ORANGE] "RED"[BLUE]" ""YELLOW"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][17]))
            ElectricCheckpoint[playerid][17] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][17]))
            ElectricMapIcon[playerid][17] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric19(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "PURPLE";
    new truecolor2[] = "RED";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric19, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"PURPLE"[GREEN] "RED"[YELLOW]" ""PURPLE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][18]))
            ElectricCheckpoint[playerid][18] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][18]))
            ElectricMapIcon[playerid][18] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric20(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "RED";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric20, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "RED"[BLUE]" ""PURPLE"[ORANGE]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][19]))
            ElectricCheckpoint[playerid][19] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][19]))
            ElectricMapIcon[playerid][19] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric21(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "YELLOW";
    new truecolor2[] = "RED";
    new truecolor3[] = "ORANGE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric21, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"YELLOW"[PURPLE] "RED"[ORANGE]" ""ORANGE"[BLACK]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][20]))
            ElectricCheckpoint[playerid][20] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][20]))
            ElectricMapIcon[playerid][20] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric22(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "GREEN";
    new truecolor2[] = "GREEN";
    new truecolor3[] = "ORANGE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric22, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"GREEN"[WHITE] "GREEN"[PURPLE]" ""ORANGE"[ORANGE]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][21]))
            ElectricCheckpoint[playerid][21] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][21]))
            ElectricMapIcon[playerid][21] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric23(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "WHITE";
    new truecolor2[] = "YELLOW";
    new truecolor3[] = "RED"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric23, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"WHITE"[WHITE] "YELLOW"[BLUE]" ""RED"[YELLOW]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][22]))
            ElectricCheckpoint[playerid][22] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][22]))
            ElectricMapIcon[playerid][22] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric24(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "ORANGE";
    new truecolor2[] = "RED";
    new truecolor3[] = "GREEN"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric24, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"ORANGE"[ORANGE] "RED"[RED]" ""GREEN"[YELLOW]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][23]))
            ElectricCheckpoint[playerid][23] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][23]))
            ElectricMapIcon[playerid][23] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric25(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "BLUE";
    new truecolor2[] = "ORANGE";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric25, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"BLUE"[YELLOW] "ORANGE"[BLUE]" ""PURPLE"[BLACK]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][24]))
            ElectricCheckpoint[playerid][24] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][24]))
            ElectricMapIcon[playerid][24] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric26(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "YELLOW";
    new truecolor2[] = "PURPLE";
    new truecolor3[] = "GRAY"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric26, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"YELLOW"[YELLOW] "PURPLE"[RED]" ""LIGHTGREY"[GRAY]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][25]))
            ElectricCheckpoint[playerid][25] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][25]))
            ElectricMapIcon[playerid][25] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric27(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "RED";
    new truecolor2[] = "GREEN";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric27, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"RED"[YELLOW] "GREEN"[BLUE]" ""PURPLE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][26]))
            ElectricCheckpoint[playerid][26] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][26]))
            ElectricMapIcon[playerid][26] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric28(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "PURPLE";
    new truecolor2[] = "YELLOW";
    new truecolor3[] = "BLUE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric28, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"PURPLE"[YELLOW] "YELLOW"[BLUE]" ""BLUE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][27]))
            ElectricCheckpoint[playerid][27] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][27]))
            ElectricMapIcon[playerid][27] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric29(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "GREEN";
    new truecolor2[] = "WHITE";
    new truecolor3[] = "ORANGE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric29, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"GREEN"[YELLOW] "WHITE"[BLUE]" ""ORANGE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][28]))
            ElectricCheckpoint[playerid][28] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][28]))
            ElectricMapIcon[playerid][28] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

Dialog:FixElectric30(playerid, response, listitem, inputtext[])
{
    if(!response) return 0;

    if(!IsElectricanWorking(playerid)) return 0; // This is a comment, not user-facing text.

    new truecolor1[] = "YELLOW";
    new truecolor2[] = "YELLOW";
    new truecolor3[] = "PURPLE"; // This is a comment, not user-facing text.

    new color1[64], color2[64], color3[64];
    if(sscanf(inputtext, "s[64]s[64]s[64]", color1, color2, color3))
    {
        return Dialog_Show(playerid, FixElectric30, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Fix Electrical system",
        "Please provide the color name in Indonesian that corresponds to the color around the text below\
        \n\n"YELLOW"[YELLOW] "YELLOW"[BLUE]" ""PURPLE"[RED]\
        \n"RED"(Please provide only the color name based on the text color above without '[' or ']')", "Input", "Cancel");
    }

    if(!strcmp(color1, truecolor1, true) && !strcmp(color2, truecolor2, true) && !strcmp(color3, truecolor3, true))
    {
        if(PlayerElectricJob[playerid][ElectricWithPlayerID] == INVALID_PLAYER_ID)
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 63);
            ShowItemBox(playerid, "Received $63", "Money", 1212);
        }
        else 
        {
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 5000, 1);
            PlayerPlayNearbySound(playerid, 32000);
            GivePlayerMoneyEx(playerid, 83);
            ShowItemBox(playerid, "Received $83", "Money", 1212);
        }
        PlayerElectricJob[playerid][ElectricFixCount] ++;

        if(DestroyDynamicCP(ElectricCheckpoint[playerid][29]))
            ElectricCheckpoint[playerid][29] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
        
        if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][29]))
            ElectricMapIcon[playerid][29] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
        
        RemovePlayerAttachedObject(playerid, JOB_SLOT);
        DeletePVar(playerid, "IsPlayerHaveKit");

        if(PlayerElectricJob[playerid][ElectricFixCount] >= 30)
        {
            for(new i = 0; i < 30; i++) {
                if(DestroyDynamicCP(ElectricCheckpoint[playerid][i]))
                    ElectricCheckpoint[playerid][i] = STREAMER_TAG_CP: INVALID_STREAMER_ID;
                
                if(DestroyDynamicMapIcon(ElectricMapIcon[playerid][i]))
                    ElectricMapIcon[playerid][i] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
            }
            
            ElectricFinishPoint[playerid] = CreateDynamicRaceCP(1, -2532.7063, -612.3835, 132.5625, 0.0, 0.0, 0.0, 4.0, 0, 0, playerid, 1000.0, -1, 0);
            Info(playerid, "You have fixed all the electrical problems. Please return to the starting point to complete the job!");
        }
    }
    else
    {
        ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 1, 1);
        SetTimerEx("WakeUpElectric", 3000, false, "d", playerid);
        PlayerPlayNearbySound(playerid, 6003);
    }
    return 1;
}

FUNC::WakeUpElectric(playerid)
{
    ClearAnimations(playerid, 1);
    ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
    return 1;
}


// Function to show electrician job TextDraws
ShowElectricianJobTD(playerid)
{
    // Get player's current position for smooth camera transition
    new Float:playerX, Float:playerY, Float:playerZ, Float:playerAngle;
    GetPlayerPos(playerid, playerX, playerY, playerZ);
    GetPlayerFacingAngle(playerid, playerAngle);

    // Store player's position and state
    SetPVarFloat(playerid, "ElectricLastX", playerX);
    SetPVarFloat(playerid, "ElectricLastY", playerY);
    SetPVarFloat(playerid, "ElectricLastZ", playerZ);
    SetPVarFloat(playerid, "ElectricLastAngle", playerAngle);
    SetPVarInt(playerid, "ElectricSpectating", 1);

    // Enable spectating first
    TogglePlayerSpectating(playerid, true);

    // Start from player's view and smoothly move to NPC
    SetPlayerCameraPos(playerid, playerX, playerY, playerZ + 1.0);
    SetPlayerCameraLookAt(playerid, playerX + (5.0 * floatsin(-playerAngle, degrees)),
                                   playerY + (5.0 * floatcos(-playerAngle, degrees)),
                                   playerZ);

    // Smooth transition to NPC view
    InterpolateCameraPos(playerid,
        playerX, playerY, playerZ + 1.0, // Start from player's position
        -2527.4172, -624.2214, 134.7295, // Move to behind NPC
        2000, // 2 seconds transition
        CAMERA_MOVE
    );

    InterpolateCameraLookAt(playerid,
        playerX + (5.0 * floatsin(-playerAngle, degrees)),
        playerY + (5.0 * floatcos(-playerAngle, degrees)),
        playerZ, // Start looking where player was looking
        -2524.6223, -621.2274, 132.7295, // End looking at NPC
        2000, // 2 seconds transition
        CAMERA_MOVE
    );

    // First show all non-button TextDraws
    for(new i = 1; i <= 22; i++)
    {
        PlayerTextDrawShow(playerid, WorkInfo[playerid][i]); // This is a function call, not user-facing text.
    }

    // Then show and make buttons selectable
    PlayerTextDrawSetSelectable(playerid, WorkInfo[playerid][23], true);
    PlayerTextDrawSetSelectable(playerid, WorkInfo[playerid][24], true);
    PlayerTextDrawShow(playerid, WorkInfo[playerid][23]);
    PlayerTextDrawShow(playerid, WorkInfo[playerid][24]);

    // Show remaining TextDraws
    for(new i = 25; i <= 30; i++)
    {
        PlayerTextDrawShow(playerid, WorkInfo[playerid][i]); // This is a function call, not user-facing text.
    }

    // Enable TextDraw selection mode last
    SelectTextDraw(playerid, 0x3b4c595e);

    // Move to side view after initial transition
    SetTimerEx("MoveCameraToSide", 2100, false, "i", playerid);
}

// Function to move camera to side view
forward MoveCameraToSide(playerid);
public MoveCameraToSide(playerid)
{
    if(!GetPVarInt(playerid, "ElectricSpectating")) return 0;

    InterpolateCameraPos(playerid,
        -2527.4172, -624.2214, 134.7295, // From behind NPC
        -2524.6223, -618.2274, 133.7295, // To front-right of NPC's face (moved more right)
        1500,
        CAMERA_MOVE
    );

    InterpolateCameraLookAt(playerid,
        -2524.6223, -621.2274, 132.7295, // From looking at NPC
        -2524.6223, -621.2274, 133.1295, // To looking at NPC's face
        1500,
        CAMERA_MOVE
    );
    return 1;
}

// Function to hide electrician job TextDraws
HideElectricianJobTD(playerid)
{
    // Safety check
    if(!GetPVarInt(playerid, "ElectricSpectating")) return 0;

    // Get player's last position
    new Float:lastX = GetPVarFloat(playerid, "ElectricLastX");
    new Float:lastY = GetPVarFloat(playerid, "ElectricLastY");
    new Float:lastZ = GetPVarFloat(playerid, "ElectricLastZ");
    new Float:lastAngle = GetPVarFloat(playerid, "ElectricLastAngle");

    // Disable spectating immediately
    TogglePlayerSpectating(playerid, false);

    // Reset player position
    SetPlayerPos(playerid, lastX, lastY, lastZ);
    SetPlayerFacingAngle(playerid, lastAngle);
    SetCameraBehindPlayer(playerid);

    // Clear spectating state
    DeletePVar(playerid, "ElectricSpectating");
    DeletePVar(playerid, "ElectricLastX");
    DeletePVar(playerid, "ElectricLastY");
    DeletePVar(playerid, "ElectricLastZ");
    DeletePVar(playerid, "ElectricLastAngle");

    // Hide all TextDraws
    CancelSelectTextDraw(playerid);
    for(new i = 1; i <= 30; i++)
    {
        PlayerTextDrawHide(playerid, WorkInfo[playerid][i]);
    }
    return 1;
}
