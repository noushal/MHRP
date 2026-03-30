#include <YSI\y_hooks>

#define MAX_TURFS 100

#define TURF_DIALOG_MENU (32700)
#define TURF_DIALOG_TEAM_TYPE (32701)
#define TURF_DIALOG_GANG_LIST (32702)
#define TURF_DIALOG_TURF_LIST (32703)
#define TURF_DIALOG_ALL_TURFS (32704)

#define TURF_ADMIN_LEVEL 4

#define TURF_TEAM_NONE (0)
#define TURF_TEAM_POLICE (1)
#define TURF_TEAM_GANG (2)

#define TURF_WAR_NONE (0)
#define TURF_WAR_COUNTDOWN (1)
#define TURF_WAR_START_FLASH (2)
#define TURF_WAR_RUNNING (3)
#define TURF_WAR_PAUSED (4)

enum e_turfdata
{
    bool:tExists,
    tSQLID,
    tName[64],
    Float:tMinX,
    Float:tMinY,
    Float:tMaxX,
    Float:tMaxY,
    tOwnerType,
    tOwnerID,
    STREAMER_TAG_AREA:tArea,
    tGangZone
};
new TurfData[MAX_TURFS][e_turfdata];

new TurfPendingTeamType[MAX_PLAYERS][2];
new TurfPendingTeamID[MAX_PLAYERS][2];
new TurfPendingTurfID[MAX_PLAYERS];
new TurfPendingEditSlot[MAX_PLAYERS] = {-1, ...};
new TurfPendingGangList[MAX_PLAYERS][MAX_FAMILIES];
new TurfPendingTurfList[MAX_PLAYERS][MAX_TURFS];

new bool:TurfMarkSet[MAX_PLAYERS][2];
new Float:TurfMarkPos[MAX_PLAYERS][2][2];
new TurfPreviewZone[MAX_PLAYERS] = {INVALID_GANG_ZONE, ...};

new gTurfConfigured = 0;
new gTurfConfigTurfID = -1;
new gTurfConfigTeamType[2];
new gTurfConfigTeamID[2] = {-1, -1};

new gTurfWarState = TURF_WAR_NONE;
new gTurfWarTurfID = -1;
new gTurfWarTeamType[2];
new gTurfWarTeamID[2] = {-1, -1};
new gTurfWarCountdown = 0;
new gTurfWarRemaining = 0;
new gTurfWarInfluence = 0;
new gTurfWarTimer = -1;

new Text:TurfCountdownTD = Text:INVALID_TEXT_DRAW;
new Text:TurfInfoTD = Text:INVALID_TEXT_DRAW;

forward Turf_Load();
forward Turf_OnCreated(slot);
forward Turf_Process();

static stock Turf_GetFreeSlot()
{
    for(new i = 0; i < MAX_TURFS; i++)
    {
        if(!TurfData[i][tExists])
        {
            return i;
        }
    }
    return -1;
}

static stock Turf_NormalizeBounds(&Float:minx, &Float:miny, &Float:maxx, &Float:maxy)
{
    new Float:swap;

    if(minx > maxx)
    {
        swap = minx;
        minx = maxx;
        maxx = swap;
    }

    if(miny > maxy)
    {
        swap = miny;
        miny = maxy;
        maxy = swap;
    }
    return 1;
}

static stock Turf_ResetPending(playerid)
{
    TurfPendingTeamType[playerid][0] = TURF_TEAM_NONE;
    TurfPendingTeamType[playerid][1] = TURF_TEAM_NONE;
    TurfPendingTeamID[playerid][0] = -1;
    TurfPendingTeamID[playerid][1] = -1;
    TurfPendingTurfID[playerid] = -1;
    TurfPendingEditSlot[playerid] = -1;
    return 1;
}

static stock Turf_FormatTeamName(teamType, teamID, output[], outputSize)
{
    switch(teamType)
    {
        case TURF_TEAM_POLICE: format(output, outputSize, "Police Department");
        case TURF_TEAM_GANG:
        {
            if(teamID >= 0 && teamID < MAX_FAMILIES)
            {
                format(output, outputSize, "%s", FamData[teamID][famName]);
            }
            else
            {
                format(output, outputSize, "Unknown Gang");
            }
        }
        default: format(output, outputSize, "Not Selected");
    }
    return 1;
}

static stock Turf_FormatOwnerName(turfid, output[], outputSize)
{
    if(!TurfData[turfid][tExists])
    {
        format(output, outputSize, "Unknown");
        return 1;
    }

    switch(TurfData[turfid][tOwnerType])
    {
        case TURF_TEAM_POLICE: format(output, outputSize, "Police Department");
        case TURF_TEAM_GANG:
        {
            if(TurfData[turfid][tOwnerID] >= 0 && TurfData[turfid][tOwnerID] < MAX_FAMILIES)
            {
                format(output, outputSize, "%s", FamData[TurfData[turfid][tOwnerID]][famName]);
            }
            else
            {
                format(output, outputSize, "Unknown Gang");
            }
        }
        default: format(output, outputSize, "Unowned");
    }
    return 1;
}

static stock Turf_GetZoneColorByOwner(turfid)
{
    switch(TurfData[turfid][tOwnerType])
    {
        case TURF_TEAM_POLICE: return 0x3D7DFFFF;
        case TURF_TEAM_GANG: return 0xE74C3C99;
    }
    return 0xB0B0B099;
}

static stock Turf_GetActiveControlSlot()
{
    if(gTurfWarInfluence > 0) return 0;
    if(gTurfWarInfluence < 0) return 1;
    return -1;
}

static stock Turf_GetControlColor()
{
    new slot = Turf_GetActiveControlSlot();
    if(slot == -1)
    {
        return 0xB0B0B099;
    }

    switch(gTurfWarTeamType[slot])
    {
        case TURF_TEAM_POLICE: return 0x3D7DFFFF;
        case TURF_TEAM_GANG: return 0xE74C3C99;
    }
    return 0xB0B0B099;
}

static stock Turf_GetDisplayColor(turfid)
{
    if(gTurfWarState != TURF_WAR_NONE && gTurfWarTurfID == turfid)
    {
        return Turf_GetControlColor();
    }
    return Turf_GetZoneColorByOwner(turfid);
}

static stock Turf_RefreshZoneForPlayer(playerid, turfid)
{
    if(!TurfData[turfid][tExists])
    {
        return 0;
    }

    GangZoneHideForPlayer(playerid, TurfData[turfid][tGangZone]);
    GangZoneShowForPlayer(playerid, TurfData[turfid][tGangZone], Turf_GetDisplayColor(turfid));
    return 1;
}

stock Turf_ShowZonesForPlayer(playerid)
{
    for(new i = 0; i < MAX_TURFS; i++)
    {
        if(TurfData[i][tExists])
        {
            Turf_RefreshZoneForPlayer(playerid, i);
        }
    }
    return 1;
}

static stock Turf_RefreshZoneForAll(turfid)
{
    if(!TurfData[turfid][tExists])
    {
        return 0;
    }

    GangZoneShowForAll(TurfData[turfid][tGangZone], Turf_GetDisplayColor(turfid));

    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i))
        {
            Turf_RefreshZoneForPlayer(i, turfid);
        }
    }
    return 1;
}

static stock Turf_ClearPreview(playerid)
{
    if(TurfPreviewZone[playerid] != INVALID_GANG_ZONE)
    {
        GangZoneHideForPlayer(playerid, TurfPreviewZone[playerid]);
        GangZoneDestroy(TurfPreviewZone[playerid]);
        TurfPreviewZone[playerid] = INVALID_GANG_ZONE;
    }
    return 1;
}

static stock Turf_UpdatePreview(playerid)
{
    new Float:minx, Float:miny, Float:maxx, Float:maxy;

    Turf_ClearPreview(playerid);

    if(!TurfMarkSet[playerid][0] || !TurfMarkSet[playerid][1])
    {
        return 0;
    }

    minx = TurfMarkPos[playerid][0][0];
    miny = TurfMarkPos[playerid][0][1];
    maxx = TurfMarkPos[playerid][1][0];
    maxy = TurfMarkPos[playerid][1][1];
    Turf_NormalizeBounds(minx, miny, maxx, maxy);

    TurfPreviewZone[playerid] = GangZoneCreate(minx, miny, maxx, maxy);
    GangZoneShowForPlayer(playerid, TurfPreviewZone[playerid], 0xF1C40F99);
    return 1;
}

static stock Turf_CreateVisuals(turfid)
{
    if(TurfData[turfid][tArea] != STREAMER_TAG_AREA:INVALID_STREAMER_ID)
    {
        DestroyDynamicArea(TurfData[turfid][tArea]);
        TurfData[turfid][tArea] = STREAMER_TAG_AREA:INVALID_STREAMER_ID;
    }

    if(TurfData[turfid][tGangZone] != INVALID_GANG_ZONE)
    {
        GangZoneDestroy(TurfData[turfid][tGangZone]);
        TurfData[turfid][tGangZone] = INVALID_GANG_ZONE;
    }

    TurfData[turfid][tArea] = CreateDynamicRectangle(
        TurfData[turfid][tMinX],
        TurfData[turfid][tMinY],
        TurfData[turfid][tMaxX],
        TurfData[turfid][tMaxY]
    );

    TurfData[turfid][tGangZone] = GangZoneCreate(
        TurfData[turfid][tMinX],
        TurfData[turfid][tMinY],
        TurfData[turfid][tMaxX],
        TurfData[turfid][tMaxY]
    );

    Turf_RefreshZoneForAll(turfid);
    return 1;
}

static stock Turf_SaveOwner(turfid)
{
    new query[256];

    if(!TurfData[turfid][tExists] || TurfData[turfid][tSQLID] <= 0)
    {
        return 0;
    }

    mysql_format(g_SQL, query, sizeof(query),
        "UPDATE `turfs` SET `owner_type`=%d, `owner_id`=%d WHERE `id`=%d",
        TurfData[turfid][tOwnerType],
        TurfData[turfid][tOwnerID],
        TurfData[turfid][tSQLID]
    );
    mysql_tquery(g_SQL, query);
    return 1;
}

static stock Turf_CreateTextdraws()
{
    TurfCountdownTD = TextDrawCreate(320.0, 118.0, " ");
    TextDrawAlignment(TurfCountdownTD, 2);
    TextDrawBackgroundColor(TurfCountdownTD, 255);
    TextDrawFont(TurfCountdownTD, 3);
    TextDrawLetterSize(TurfCountdownTD, 0.65, 2.8);
    TextDrawColor(TurfCountdownTD, -1);
    TextDrawSetOutline(TurfCountdownTD, 1);
    TextDrawSetProportional(TurfCountdownTD, 1);

    TurfInfoTD = TextDrawCreate(24.0, 182.0, "Influence: None~n~Percentage: 0%%~n~Time: 30:00");
    TextDrawAlignment(TurfInfoTD, 1);
    TextDrawBackgroundColor(TurfInfoTD, 255);
    TextDrawFont(TurfInfoTD, 1);
    TextDrawLetterSize(TurfInfoTD, 0.24, 1.2);
    TextDrawColor(TurfInfoTD, -1);
    TextDrawSetOutline(TurfInfoTD, 1);
    TextDrawSetProportional(TurfInfoTD, 1);
    return 1;
}

stock Turf_IsTurfPlayer(playerid)
{
    if(AccountData[playerid][pAdmin] > 0) return 1;
    if(gTurfWarTeamType[0] != TURF_TEAM_NONE && Turf_IsPlayerInTeam(playerid, gTurfWarTeamType[0], gTurfWarTeamID[0])) return 1;
    if(gTurfWarTeamType[1] != TURF_TEAM_NONE && Turf_IsPlayerInTeam(playerid, gTurfWarTeamType[1], gTurfWarTeamID[1])) return 1;
    return 0;
}

static stock Turf_ShowCountdownForAll()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && Turf_IsTurfPlayer(i))
        {
            TextDrawShowForPlayer(i, TurfCountdownTD);
        }
    }
    return 1;
}

static stock Turf_HideCountdownForAll()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i))
        {
            TextDrawHideForPlayer(i, TurfCountdownTD);
        }
    }
    return 1;
}

static stock Turf_ShowInfoForAll()
{
    if(gTurfWarTurfID == -1 || !TurfData[gTurfWarTurfID][tExists]) return 1;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && Turf_IsTurfPlayer(i) && IsPlayerInDynamicArea(i, TurfData[gTurfWarTurfID][tArea]))
        {
            TextDrawShowForPlayer(i, TurfInfoTD);
        }
    }
    return 1;
}

static stock Turf_HideInfoForAll()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i))
        {
            TextDrawHideForPlayer(i, TurfInfoTD);
        }
    }
    return 1;
}

static stock Turf_UpdateCountdownText(text[])
{
    TextDrawSetString(TurfCountdownTD, text);
    return 1;
}

static stock Turf_UpdateInfoText()
{
    new string[144];
    new controllerName[64];
    new minutes, seconds;
    new percent = gTurfWarInfluence;

    if(percent < 0)
    {
        percent = -percent;
    }
    if(percent > 100)
    {
        percent = 100;
    }

    new slot = Turf_GetActiveControlSlot();
    if(slot == -1)
    {
        format(controllerName, sizeof(controllerName), "None");
    }
    else
    {
        Turf_FormatTeamName(gTurfWarTeamType[slot], gTurfWarTeamID[slot], controllerName, sizeof(controllerName));
    }

    minutes = gTurfWarRemaining / 60;
    seconds = gTurfWarRemaining % 60;

    format(string, sizeof(string), "Influence: %s~n~Percentage: %d%%~n~Time: %02d:%02d", controllerName, percent, minutes, seconds);
    TextDrawSetString(TurfInfoTD, string);
    return 1;
}

static stock Turf_IsPlayerInTeam(playerid, teamType, teamID)
{
    switch(teamType)
    {
        case TURF_TEAM_POLICE: return (AccountData[playerid][pFaction] == FACTION_POLICE);
        case TURF_TEAM_GANG: return (AccountData[playerid][pFamily] == teamID);
    }
    return 0;
}

static stock Turf_CountTeamPlayersInArea(teamSlot)
{
    new count;

    if(gTurfWarTurfID == -1 || !TurfData[gTurfWarTurfID][tExists])
    {
        return 0;
    }

    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i))
        {
            continue;
        }
        if(!Turf_IsPlayerInTeam(i, gTurfWarTeamType[teamSlot], gTurfWarTeamID[teamSlot]))
        {
            continue;
        }
        if(!IsPlayerInDynamicArea(i, TurfData[gTurfWarTurfID][tArea]))
        {
            continue;
        }
        count++;
    }
    return count;
}

static stock Turf_RecalculateInfluence()
{
    new team1Count = Turf_CountTeamPlayersInArea(0);
    new team2Count = Turf_CountTeamPlayersInArea(1);
    new difference = team1Count - team2Count;

    gTurfWarInfluence += difference;

    if(gTurfWarInfluence > 100)
    {
        gTurfWarInfluence = 100;
    }
    else if(gTurfWarInfluence < -100)
    {
        gTurfWarInfluence = -100;
    }
    return 1;
}

static stock Turf_StopTimer()
{
    if(gTurfWarTimer != -1)
    {
        KillTimer(gTurfWarTimer);
        gTurfWarTimer = -1;
    }
    return 1;
}

static stock Turf_EndWar()
{
    new winnerSlot = Turf_GetActiveControlSlot();
    new winnerName[64];
    new announce[192];
    new turfName[64];

    if(gTurfWarTurfID != -1 && TurfData[gTurfWarTurfID][tExists])
    {
        format(turfName, sizeof(turfName), "%s", TurfData[gTurfWarTurfID][tName]);
    }
    else
    {
        format(turfName, sizeof(turfName), "Unknown Turf");
    }

    if(winnerSlot != -1)
    {
        Turf_FormatTeamName(gTurfWarTeamType[winnerSlot], gTurfWarTeamID[winnerSlot], winnerName, sizeof(winnerName));
        if(gTurfWarTeamType[winnerSlot] == TURF_TEAM_GANG)
        {
            TurfData[gTurfWarTurfID][tOwnerType] = TURF_TEAM_GANG;
            TurfData[gTurfWarTurfID][tOwnerID] = gTurfWarTeamID[winnerSlot];
            Turf_SaveOwner(gTurfWarTurfID);
        }
        format(announce, sizeof(announce), "[TURF] %s has won the turf %s.", winnerName, turfName);
    }
    else
    {
        format(announce, sizeof(announce), "[TURF] Turf %s ended in a draw.", turfName);
    }

    SendClientMessageToAll(-1, announce);

    if(gTurfWarTurfID != -1)
    {
        Turf_RefreshZoneForAll(gTurfWarTurfID);
    }

    Turf_HideCountdownForAll();
    Turf_HideInfoForAll();
    Turf_StopTimer();

    gTurfWarState = TURF_WAR_NONE;
    gTurfWarTurfID = -1;
    gTurfWarCountdown = 0;
    gTurfWarRemaining = 0;
    gTurfWarInfluence = 0;
    gTurfWarTeamType[0] = TURF_TEAM_NONE;
    gTurfWarTeamType[1] = TURF_TEAM_NONE;
    gTurfWarTeamID[0] = -1;
    gTurfWarTeamID[1] = -1;
    return 1;
}

stock Turf_Init()
{
    new query[512];

    print("[TURF-DEBUG] Turf_Init() called - system loading...");
    Turf_CreateTextdraws();

    mysql_format(g_SQL, query, sizeof(query),
        "CREATE TABLE IF NOT EXISTS `turfs` (`id` INT NOT NULL AUTO_INCREMENT, `name` VARCHAR(64) NOT NULL, `minx` FLOAT NOT NULL, `miny` FLOAT NOT NULL, `maxx` FLOAT NOT NULL, `maxy` FLOAT NOT NULL, `owner_type` INT NOT NULL DEFAULT 0, `owner_id` INT NOT NULL DEFAULT -1, PRIMARY KEY (`id`))"
    );
    mysql_tquery(g_SQL, query);
    mysql_tquery(g_SQL, "SELECT * FROM `turfs` ORDER BY `id` ASC", "Turf_Load");
    return 1;
}

public Turf_Load()
{
    new rows;
    cache_get_row_count(rows);

    if(!rows)
    {
        print("[Turf]: No turfs loaded.");
        return 1;
    }

    for(new i = 0; i < rows; i++)
    {
        new slot = Turf_GetFreeSlot();
        if(slot == -1)
        {
            break;
        }

        TurfData[slot][tExists] = true;
        cache_get_value_name_int(i, "id", TurfData[slot][tSQLID]);
        cache_get_value_name(i, "name", TurfData[slot][tName]);
        cache_get_value_name_float(i, "minx", TurfData[slot][tMinX]);
        cache_get_value_name_float(i, "miny", TurfData[slot][tMinY]);
        cache_get_value_name_float(i, "maxx", TurfData[slot][tMaxX]);
        cache_get_value_name_float(i, "maxy", TurfData[slot][tMaxY]);
        cache_get_value_name_int(i, "owner_type", TurfData[slot][tOwnerType]);
        cache_get_value_name_int(i, "owner_id", TurfData[slot][tOwnerID]);
        Turf_CreateVisuals(slot);
    }

    printf("[Turf]: Total number of turfs loaded: %d", rows);
    return 1;
}

public Turf_OnCreated(slot)
{
    TurfData[slot][tSQLID] = cache_insert_id();
    Turf_CreateVisuals(slot);
    return 1;
}

public Turf_Process()
{
    new countdownText[16];

    switch(gTurfWarState)
    {
        case TURF_WAR_COUNTDOWN:
        {
            gTurfWarCountdown--;

            if(gTurfWarCountdown >= 0)
            {
                format(countdownText, sizeof(countdownText), "%d", gTurfWarCountdown);
                Turf_UpdateCountdownText(countdownText);
            }
            else
            {
                Turf_UpdateCountdownText("START");
                gTurfWarState = TURF_WAR_START_FLASH;
                Turf_ShowInfoForAll();
                Turf_UpdateInfoText();
                Turf_RefreshZoneForAll(gTurfWarTurfID);
            }
        }
        case TURF_WAR_START_FLASH:
        {
            Turf_HideCountdownForAll();
            gTurfWarState = TURF_WAR_RUNNING;
            Turf_UpdateInfoText();
        }
        case TURF_WAR_RUNNING:
        {
            gTurfWarRemaining--;
            Turf_RecalculateInfluence();
            Turf_UpdateInfoText();
            Turf_RefreshZoneForAll(gTurfWarTurfID);

            if(gTurfWarRemaining <= 0)
            {
                Turf_EndWar();
            }
        }
    }
    return 1;
}

stock Turf_ShowSetupMenu(playerid)
{
    new team1Name[64], team2Name[64], turfName[64], dialogStr[320];

    Turf_FormatTeamName(TurfPendingTeamType[playerid][0], TurfPendingTeamID[playerid][0], team1Name, sizeof(team1Name));
    Turf_FormatTeamName(TurfPendingTeamType[playerid][1], TurfPendingTeamID[playerid][1], team2Name, sizeof(team2Name));

    if(TurfPendingTurfID[playerid] != -1 && TurfData[TurfPendingTurfID[playerid]][tExists])
    {
        format(turfName, sizeof(turfName), "%s", TurfData[TurfPendingTurfID[playerid]][tName]);
    }
    else
    {
        format(turfName, sizeof(turfName), "Not Selected");
    }

    format(dialogStr, sizeof(dialogStr),
        "Setting\tValue\nTeam 1\t%s\nTeam 2\t%s\nTurf\t%s\nConfirm Setup\tReady",
        team1Name,
        team2Name,
        turfName
    );

    ShowPlayerDialog(playerid, TURF_DIALOG_MENU, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Turf Setup", dialogStr, "Select", "Close");
    return 1;
}

static stock Turf_ShowGangList(playerid)
{
    new dialogStr[768], line[96];
    new count;

    dialogStr[0] = EOS;

    foreach(new famid : Gangs)
    {
        if(!strlen(FamData[famid][famName]))
        {
            continue;
        }

        format(line, sizeof(line), "%s\n", FamData[famid][famName]);
        strcat(dialogStr, line);
        TurfPendingGangList[playerid][count++] = famid;
    }

    if(!count)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No gangs are available.");
    }

    ShowPlayerDialog(playerid, TURF_DIALOG_GANG_LIST, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Select Gang", dialogStr, "Select", "Back");
    return 1;
}

static stock Turf_ShowTurfList(playerid)
{
    new dialogStr[1536], line[128];
    new count;

    dialogStr[0] = EOS;

    for(new i = 0; i < MAX_TURFS; i++)
    {
        if(!TurfData[i][tExists])
        {
            continue;
        }

        format(line, sizeof(line), "%d. %s\n", TurfData[i][tSQLID], TurfData[i][tName]);
        strcat(dialogStr, line);
        TurfPendingTurfList[playerid][count++] = i;
    }

    if(!count)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No turfs have been created yet.");
    }

    ShowPlayerDialog(playerid, TURF_DIALOG_TURF_LIST, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Select Turf", dialogStr, "Select", "Back");
    return 1;
}

stock Turf_ShowAllTurfsDialog(playerid)
{
    new dialogStr[4096], line[192];
    new ownerName[64];
    new count;

    format(dialogStr, sizeof(dialogStr), "ID\tTurf\tOwner\n");

    for(new i = 0; i < MAX_TURFS; i++)
    {
        if(!TurfData[i][tExists])
        {
            continue;
        }

        Turf_FormatOwnerName(i, ownerName, sizeof(ownerName));
        format(line, sizeof(line), "%d\t%s\t%s\n", TurfData[i][tSQLID], TurfData[i][tName], ownerName);
        strcat(dialogStr, line);
        count++;
    }

    if(!count)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No turfs are available.");
    }

    ShowPlayerDialog(playerid, TURF_DIALOG_ALL_TURFS, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Turf Ownership", dialogStr, "Close", "");
    return 1;
}

CMD:turfpos1(playerid, params[])
{
    new Float:x, Float:y, Float:z;

    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL)
    {
        return PermissionError(playerid);
    }

    GetPlayerPos(playerid, x, y, z);
    TurfMarkPos[playerid][0][0] = x;
    TurfMarkPos[playerid][0][1] = y;
    TurfMarkSet[playerid][0] = true;
    Turf_UpdatePreview(playerid);
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Turf border point 1 saved at %.2f, %.2f.", x, y));
    return 1;
}

CMD:turfpos2(playerid, params[])
{
    new Float:x, Float:y, Float:z;

    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL)
    {
        return PermissionError(playerid);
    }

    GetPlayerPos(playerid, x, y, z);
    TurfMarkPos[playerid][1][0] = x;
    TurfMarkPos[playerid][1][1] = y;
    TurfMarkSet[playerid][1] = true;
    Turf_UpdatePreview(playerid);
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Turf border point 2 saved at %.2f, %.2f.", x, y));
    return 1;
}

CMD:createturf(playerid, params[])
{
    new slot;
    new query[512];
    new name[64];
    new Float:minx, Float:miny, Float:maxx, Float:maxy;

    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL)
    {
        return PermissionError(playerid);
    }

    if(isnull(params))
    {
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/createturf [name]");
    }

    if(!TurfMarkSet[playerid][0] || !TurfMarkSet[playerid][1])
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Set both borders first with /turfpos1 and /turfpos2.");
    }

    slot = Turf_GetFreeSlot();
    if(slot == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Maximum number of turfs reached.");
    }

    format(name, sizeof(name), "%s", params);

    minx = TurfMarkPos[playerid][0][0];
    miny = TurfMarkPos[playerid][0][1];
    maxx = TurfMarkPos[playerid][1][0];
    maxy = TurfMarkPos[playerid][1][1];
    Turf_NormalizeBounds(minx, miny, maxx, maxy);

    TurfData[slot][tExists] = true;
    format(TurfData[slot][tName], 64, "%s", name);
    TurfData[slot][tMinX] = minx;
    TurfData[slot][tMinY] = miny;
    TurfData[slot][tMaxX] = maxx;
    TurfData[slot][tMaxY] = maxy;
    TurfData[slot][tOwnerType] = TURF_TEAM_NONE;
    TurfData[slot][tOwnerID] = -1;

    mysql_format(g_SQL, query, sizeof(query),
        "INSERT INTO `turfs` (`name`, `minx`, `miny`, `maxx`, `maxy`, `owner_type`, `owner_id`) VALUES ('%e', %f, %f, %f, %f, 0, -1)",
        TurfData[slot][tName],
        TurfData[slot][tMinX],
        TurfData[slot][tMinY],
        TurfData[slot][tMaxX],
        TurfData[slot][tMaxY]
    );
    mysql_tquery(g_SQL, query, "Turf_OnCreated", "d", slot);

    TurfMarkSet[playerid][0] = false;
    TurfMarkSet[playerid][1] = false;
    Turf_ClearPreview(playerid);

    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Turf %s created successfully.", TurfData[slot][tName]));
    return 1;
}

CMD:tstart(playerid, params[])
{
    new string[192];
    new team1Name[64], team2Name[64];

    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL)
    {
        return PermissionError(playerid);
    }

    if(gTurfWarState != TURF_WAR_NONE)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "A turf war is already running.");
    }

    if(!gTurfConfigured || gTurfConfigTurfID == -1 || !TurfData[gTurfConfigTurfID][tExists])
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Configure a turf first with /turf.");
    }

    gTurfWarState = TURF_WAR_COUNTDOWN;
    gTurfWarTurfID = gTurfConfigTurfID;
    gTurfWarTeamType[0] = gTurfConfigTeamType[0];
    gTurfWarTeamType[1] = gTurfConfigTeamType[1];
    gTurfWarTeamID[0] = gTurfConfigTeamID[0];
    gTurfWarTeamID[1] = gTurfConfigTeamID[1];
    gTurfWarCountdown = 10;
    gTurfWarRemaining = 30 * 60;
    gTurfWarInfluence = 10;

    Turf_UpdateCountdownText("10");
    Turf_ShowCountdownForAll();
    Turf_RefreshZoneForAll(gTurfWarTurfID);

    Turf_StopTimer();
    gTurfWarTimer = SetTimer("Turf_Process", 1000, true);

    Turf_FormatTeamName(gTurfWarTeamType[0], gTurfWarTeamID[0], team1Name, sizeof(team1Name));
    Turf_FormatTeamName(gTurfWarTeamType[1], gTurfWarTeamID[1], team2Name, sizeof(team2Name));

    format(string, sizeof(string), "[TURF] %s vs %s has been scheduled at %s.", team1Name, team2Name, TurfData[gTurfWarTurfID][tName]);
    SendClientMessageToAll(-1, string);
    return 1;
}



hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == TURF_DIALOG_MENU)
    {
        if(!response)
        {
            return 1;
        }

        switch(listitem)
        {
            case 0, 1:
            {
                TurfPendingEditSlot[playerid] = listitem;
                ShowPlayerDialog(playerid, TURF_DIALOG_TEAM_TYPE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Select Team Type", "Police Department\nGang", "Select", "Back");
            }
            case 2: Turf_ShowTurfList(playerid);
            case 3:
            {
                if(TurfPendingTeamType[playerid][0] == TURF_TEAM_NONE || TurfPendingTeamType[playerid][1] == TURF_TEAM_NONE)
                {
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "Select both teams first.");
                }
                if(TurfPendingTurfID[playerid] == -1 || !TurfData[TurfPendingTurfID[playerid]][tExists])
                {
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "Select a turf first.");
                }
                if(TurfPendingTeamType[playerid][0] == TurfPendingTeamType[playerid][1] && TurfPendingTeamID[playerid][0] == TurfPendingTeamID[playerid][1])
                {
                    return ShowTDN(playerid, NOTIFICATION_ERROR, "Team 1 and Team 2 must be different.");
                }

                gTurfConfigured = 1;
                gTurfConfigTurfID = TurfPendingTurfID[playerid];
                gTurfConfigTeamType[0] = TurfPendingTeamType[playerid][0];
                gTurfConfigTeamType[1] = TurfPendingTeamType[playerid][1];
                gTurfConfigTeamID[0] = TurfPendingTeamID[playerid][0];
                gTurfConfigTeamID[1] = TurfPendingTeamID[playerid][1];

                ShowTDN(playerid, NOTIFICATION_SUKSES, "Turf configuration saved. Use /tstart to begin the countdown.");
            }
        }
        return 1;
    }

    if(dialogid == TURF_DIALOG_TEAM_TYPE)
    {
        if(!response)
        {
            Turf_ShowSetupMenu(playerid);
            return 1;
        }

        switch(listitem)
        {
            case 0:
            {
                TurfPendingTeamType[playerid][TurfPendingEditSlot[playerid]] = TURF_TEAM_POLICE;
                TurfPendingTeamID[playerid][TurfPendingEditSlot[playerid]] = 0;
                Turf_ShowSetupMenu(playerid);
            }
            case 1: Turf_ShowGangList(playerid);
        }
        return 1;
    }

    if(dialogid == TURF_DIALOG_GANG_LIST)
    {
        if(!response)
        {
            Turf_ShowSetupMenu(playerid);
            return 1;
        }

        TurfPendingTeamType[playerid][TurfPendingEditSlot[playerid]] = TURF_TEAM_GANG;
        TurfPendingTeamID[playerid][TurfPendingEditSlot[playerid]] = TurfPendingGangList[playerid][listitem];
        Turf_ShowSetupMenu(playerid);
        return 1;
    }

    if(dialogid == TURF_DIALOG_TURF_LIST)
    {
        if(!response)
        {
            Turf_ShowSetupMenu(playerid);
            return 1;
        }

        TurfPendingTurfID[playerid] = TurfPendingTurfList[playerid][listitem];
        Turf_ShowSetupMenu(playerid);
        return 1;
    }
    return 1;
}

hook OnPlayerConnect(playerid)
{
    Turf_ResetPending(playerid);
    TurfMarkSet[playerid][0] = false;
    TurfMarkSet[playerid][1] = false;
    TurfPreviewZone[playerid] = INVALID_GANG_ZONE;
    Turf_ShowZonesForPlayer(playerid);

    if(gTurfWarState == TURF_WAR_COUNTDOWN || gTurfWarState == TURF_WAR_START_FLASH)
    {
        TextDrawShowForPlayer(playerid, TurfCountdownTD);
    }

    if(gTurfWarState == TURF_WAR_RUNNING || gTurfWarState == TURF_WAR_START_FLASH)
    {
        TextDrawShowForPlayer(playerid, TurfInfoTD);
    }
    return 1;
}


hook OnPlayerSpawn(playerid)
{
    Turf_ShowZonesForPlayer(playerid);
    return 1;
}







CMD:tpause(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL) return PermissionError(playerid);

    if(gTurfWarState == TURF_WAR_RUNNING)
    {
        Turf_StopTimer();
        gTurfWarState = TURF_WAR_PAUSED;
        SendClientMessageToAll(-1, "[TURF] The turf war has been paused by an administrator.");
        SendStaffMessage(X11_YELLOW, "[TURF] %s has paused the turf war.", AccountData[playerid][pAdminname]);
    }
    else if(gTurfWarState == TURF_WAR_PAUSED)
    {
        gTurfWarState = TURF_WAR_RUNNING;
        gTurfWarTimer = SetTimer("Turf_Process", 1000, true);
        SendClientMessageToAll(-1, "[TURF] The turf war has been resumed by an administrator.");
        SendStaffMessage(X11_YELLOW, "[TURF] %s has resumed the turf war.", AccountData[playerid][pAdminname]);
    }
    else
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "The turf war is not in a pausable state.");
    }
    return 1;
}

CMD:tend(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < TURF_ADMIN_LEVEL) return PermissionError(playerid);
    if(gTurfWarState == TURF_WAR_NONE) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no active turf war to end.");

    SendClientMessageToAll(-1, "[TURF] The turf war has been forcefully ended by an administrator.");
    SendStaffMessage(X11_YELLOW, "[TURF] %s has forcefully ended the turf war.", AccountData[playerid][pAdminname]);
    Turf_EndWar();
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    Turf_ClearPreview(playerid);
    TurfMarkSet[playerid][0] = false;
    TurfMarkSet[playerid][1] = false;
    return 1;
}
