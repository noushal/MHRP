#include <YSI\y_hooks>

#define MAX_CROOMS          10
#define CROOM_BASE_VW       7700
#define CROOM_WEAPON_AMMO   600
#define CROOM_NEXT_ROUND_MS 5000

#define CROOM_MAP_TDM       0
#define CROOM_MAP_DEAGLE    1
#define CROOM_MAP_SNIPER    2
#define CROOM_MAP_FFA       3

static const Float:g_CR_TDM_A[1][4]  = {{1303.8156,   1.8952, 1001.0244, 146.4729}};
static const Float:g_CR_TDM_B[1][4]  = {{1260.6339, -66.3295, 1002.4949, 318.4712}};

static const Float:g_CR_DGL_A[5][4] = {
    {1299.0728, 2103.4670, 11.0234,  10.4824},
    {1397.0685, 2101.0967, 11.0234, 260.1884},
    {1411.0127, 2107.6167, 12.0156, 172.0940},
    {1399.2078, 2206.6550, 12.0156, 213.8402},
    {1301.0807, 2212.7083, 12.0156,  92.1932}
};
static const Float:g_CR_DGL_B[4][4] = {
    {1298.5331, 2196.3188, 11.0234,   2.9623},
    {1315.7385, 2206.4363, 16.8045, 205.3078},
    {1388.1871, 2206.5242, 16.7969, 267.3483},
    {1407.4728, 2140.1846, 17.6797, 195.9077}
};

static const Float:g_CR_SNP_A[2][4] = {
    {-2233.8169, -1743.4373, 480.8561,  37.9961},
    {-2351.9800, -1714.6760, 479.6617,  27.9689}
};
static const Float:g_CR_SNP_B[2][4] = {
    {-2344.3889, -1703.7188, 483.6255, 326.3146},
    {-2425.2998, -1623.8129, 524.8774, 212.5245}
};

static const Float:g_CR_FFA_A[3][4] = {
    {1291.2968,  -0.1334, 1001.0228, 180.0000},
    {1304.6259, -28.7442, 1001.0326,  90.0000},
    {1260.6687,  -0.6802, 1001.0234, 180.0000}
};
static const Float:g_CR_FFA_B[4][4] = {
    {1251.9862, -26.3548, 1001.0340, 270.0000},
    {1278.8584, -44.1545, 1001.0236,   0.0000},
    {1256.5944, -61.9047, 1002.4999,   0.0000},
    {1297.3204, -61.4144, 1002.4980,   0.0000}
};

static const g_CR_WeaponIDs[] = {24, 25, 27, 28, 29, 30, 31, 33, 34};

enum E_CROOM
{
    crCode,
    crOwner,
    crRounds,
    crCurrentRound,
    crScoreA,
    crScoreB,
    crFormat,
    crMap,
    bool:crArmour,
    crWeapon,
    bool:crOpen,
    bool:crStarted,
    bool:crInRound
};

new CRoomData[MAX_CROOMS][E_CROOM];
new bool:CRoomActive[MAX_CROOMS];

new CRoomID[MAX_PLAYERS];
new CRoomTeam[MAX_PLAYERS];
new bool:CRoomJoined[MAX_PLAYERS];
new bool:CRoomAlive[MAX_PLAYERS];
new CRoomSpawnIdx[MAX_PLAYERS];
new CRoomSpectateTarget[MAX_PLAYERS];

new Float:CR_SavedHP[MAX_PLAYERS];
new Float:CR_SavedAR[MAX_PLAYERS];
new CR_SavedGuns[MAX_PLAYERS][13];
new CR_SavedAmmo[MAX_PLAYERS][13];
new Float:CR_SavedPos[MAX_PLAYERS][4];
new CR_SavedInt[MAX_PLAYERS];
new CR_SavedVW[MAX_PLAYERS];

new STREAMER_TAG_ACTOR:g_CRoomActor = STREAMER_TAG_ACTOR:INVALID_STREAMER_ID;
new STREAMER_TAG_3D_TEXT_LABEL:g_CRoomLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
new Float:g_CRoomActorPos[4];

forward LoadCustomRoomActor();

hook OnGameModeInitEx()
{
    mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS `customroom_actor` (`x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `a` FLOAT NOT NULL,`vw` INT NOT NULL DEFAULT 0, `interior` INT NOT NULL DEFAULT 0)", "", "");
    mysql_tquery(g_SQL, "SELECT `x`,`y`,`z`,`a`,`vw`,`interior` FROM `customroom_actor` LIMIT 1", "LoadCustomRoomActor");
    return 1;
}

public LoadCustomRoomActor()
{
    if(!cache_num_rows()) return;
    new Float:x, Float:y, Float:z, Float:a, vw, interior;
    cache_get_value_name_float(0, "x", x);
    cache_get_value_name_float(0, "y", y);
    cache_get_value_name_float(0, "z", z);
    cache_get_value_name_float(0, "a", a);
    cache_get_value_name_int(0, "vw", vw);
    cache_get_value_name_int(0, "interior", interior);

    g_CRoomActorPos[0] = x; g_CRoomActorPos[1] = y;
    g_CRoomActorPos[2] = z; g_CRoomActorPos[3] = a;

    g_CRoomActor = CreateDynamicActor(61, x, y, z, a, true, 100.0, vw, interior, -1, 30.0, -1, 0);
    g_CRoomLabel = CreateDynamic3DTextLabel(
        ""YELLOW"[ Custom Room ]\n"WHITE"Press "YELLOW"Y"WHITE" or "YELLOW"/room"WHITE" to create or join",
        -1, x, y, z + 1.2, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    ApplyDynamicActorAnimation(g_CRoomActor, "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 1, 0);
}

forward CR_HandleDeath(playerid);
forward CR_StartNextRoundEx(roomid);
bool:CR_IsNearActor(playerid);

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(PRESSED(KEY_YES) && CR_IsNearActor(playerid))
    {
        if(!AccountData[playerid][IsLoggedIn]) return 1;
        if(AccountData[playerid][pInjured])    return 1;
        if(IsPlayerInEvent(playerid))          return 1;
        if(CRoomJoined[playerid])
        {
            CR_ShowLobby(playerid);
            return 1;
        }
        new freeSlots = 0;
        for(new r = 0; r < MAX_CROOMS; r++) if(!CRoomActive[r]) freeSlots++;
        new list[128];
        if(freeSlots > 0) format(list, sizeof(list), "Create Room\nJoin Room (Enter Code)");
        else              format(list, sizeof(list), ""GRAY"Create Room (No slots available)\nJoin Room (Enter Code)");
        Dialog_Show(playerid, crMainMenu, DIALOG_STYLE_LIST,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room",
            list, "Select", "Cancel");
    }
    return 1;
}

stock CR_FindFreeRoom()
{
    for(new i = 0; i < MAX_CROOMS; i++)
        if(!CRoomActive[i]) return i;
    return -1;
}

stock CR_FindRoomByCode(code)
{
    for(new i = 0; i < MAX_CROOMS; i++)
        if(CRoomActive[i] && CRoomData[i][crCode] == code) return i;
    return -1;
}

stock CR_IsCodeUnique(code)
{
    return (CR_FindRoomByCode(code) == -1);
}

stock CR_GetMapInterior(map)
{
    return (map == CROOM_MAP_TDM || map == CROOM_MAP_FFA) ? 18 : 0;
}

stock CR_TeamCount(roomid, team)
{
    new count = 0;
    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid && CRoomTeam[i] == team) count++;
    return count;
}

stock CR_AliveCount(roomid, team)
{
    new count = 0;
    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid && CRoomTeam[i] == team && CRoomAlive[i]) count++;
    return count;
}

stock CR_RoomPlayerCount(roomid)
{
    new count = 0;
    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid) count++;
    return count;
}

stock CR_GetRoomVW(roomid)
{
    return CROOM_BASE_VW + roomid;
}

stock CR_GetSpawn(map, team, idx, &Float:x, &Float:y, &Float:z, &Float:a)
{
    switch(map)
    {
        case CROOM_MAP_TDM:
        {
            if(team == TEAM_A) { x = g_CR_TDM_A[0][0]; y = g_CR_TDM_A[0][1]; z = g_CR_TDM_A[0][2]; a = g_CR_TDM_A[0][3]; }
            else               { x = g_CR_TDM_B[0][0]; y = g_CR_TDM_B[0][1]; z = g_CR_TDM_B[0][2]; a = g_CR_TDM_B[0][3]; }
        }
        case CROOM_MAP_DEAGLE:
        {
            if(team == TEAM_A) { new i = idx % 5; x = g_CR_DGL_A[i][0]; y = g_CR_DGL_A[i][1]; z = g_CR_DGL_A[i][2]; a = g_CR_DGL_A[i][3]; }
            else               { new i = idx % 4; x = g_CR_DGL_B[i][0]; y = g_CR_DGL_B[i][1]; z = g_CR_DGL_B[i][2]; a = g_CR_DGL_B[i][3]; }
        }
        case CROOM_MAP_SNIPER:
        {
            new i = idx % 2;
            if(team == TEAM_A) { x = g_CR_SNP_A[i][0]; y = g_CR_SNP_A[i][1]; z = g_CR_SNP_A[i][2]; a = g_CR_SNP_A[i][3]; }
            else               { x = g_CR_SNP_B[i][0]; y = g_CR_SNP_B[i][1]; z = g_CR_SNP_B[i][2]; a = g_CR_SNP_B[i][3]; }
        }
        case CROOM_MAP_FFA:
        {
            if(team == TEAM_A) { new i = idx % 3; x = g_CR_FFA_A[i][0]; y = g_CR_FFA_A[i][1]; z = g_CR_FFA_A[i][2]; a = g_CR_FFA_A[i][3]; }
            else               { new i = idx % 4; x = g_CR_FFA_B[i][0]; y = g_CR_FFA_B[i][1]; z = g_CR_FFA_B[i][2]; a = g_CR_FFA_B[i][3]; }
        }
    }
}

stock bool:CR_IsNearActor(playerid)
{
    if(!IsValidDynamicActor(g_CRoomActor)) return false;
    return bool:IsPlayerInRangeOfPoint(playerid, 4.0, g_CRoomActorPos[0], g_CRoomActorPos[1], g_CRoomActorPos[2]);
}

stock CR_SaveToDB(playerid)
{
    new query[512], tmp[32];
    mysql_format(g_SQL, query, sizeof(query),
        "REPLACE INTO `arena_restore` SET `name`='%e',`px`=%f,`py`=%f,`pz`=%f,`pa`=%f,`interior`=%d,`vw`=%d,`health`=%f,`armour`=%f,`isInRoom`=1",
        AccountData[playerid][pName],
        CR_SavedPos[playerid][0], CR_SavedPos[playerid][1],
        CR_SavedPos[playerid][2], CR_SavedPos[playerid][3],
        CR_SavedInt[playerid], CR_SavedVW[playerid],
        CR_SavedHP[playerid], CR_SavedAR[playerid]);
    for(new s = 0; s < 13; s++)
    {
        format(tmp, sizeof(tmp), ",`w%d`=%d,`a%d`=%d", s, CR_SavedGuns[playerid][s], s, CR_SavedAmmo[playerid][s]);
        strcat(query, tmp, sizeof(query));
    }
    mysql_tquery(g_SQL, query);
}

stock CR_SavePlayer(playerid)
{
    GetPlayerHealth(playerid, CR_SavedHP[playerid]);
    GetPlayerArmour(playerid, CR_SavedAR[playerid]);
    GetPlayerPos(playerid, CR_SavedPos[playerid][0], CR_SavedPos[playerid][1], CR_SavedPos[playerid][2]);
    GetPlayerFacingAngle(playerid, CR_SavedPos[playerid][3]);
    CR_SavedInt[playerid] = GetPlayerInterior(playerid);
    CR_SavedVW[playerid]  = GetPlayerVirtualWorld(playerid);
    for(new s = 0; s < 13; s++)
        GetPlayerWeaponData(playerid, s, CR_SavedGuns[playerid][s], CR_SavedAmmo[playerid][s]);

    new Float:dx = CR_SavedPos[playerid][0] - g_CRoomActorPos[0];
    new Float:dy = CR_SavedPos[playerid][1] - g_CRoomActorPos[1];
    new Float:dist = floatsqroot(dx * dx + dy * dy);
    if(dist < 3.0 && dist > 0.01)
    {
        CR_SavedPos[playerid][0] = g_CRoomActorPos[0] + (dx / dist) * 3.0;
        CR_SavedPos[playerid][1] = g_CRoomActorPos[1] + (dy / dist) * 3.0;
    }

    CR_SaveToDB(playerid);
}

stock CR_RestorePlayer(playerid)
{
    ResetPlayerWeapons(playerid);
    AccountData[playerid][pACTime] = gettime() + 3;
    for(new s = 0; s < 13; s++)
    {
        AccountData[playerid][pGuns][s] = CR_SavedGuns[playerid][s];
        AccountData[playerid][pAmmo][s] = CR_SavedAmmo[playerid][s];
    }
    SetPlayerTeam(playerid, NO_TEAM);
    SetPlayerColor(playerid, COLOR_WHITE);
    ArenaRestore_Clear(playerid);

    new Float:px = CR_SavedPos[playerid][0];
    new Float:py = CR_SavedPos[playerid][1];
    new Float:pz = CR_SavedPos[playerid][2];
    new Float:pa = CR_SavedPos[playerid][3];

    if(AccountData[playerid][pFreeze])
    {
        KillTimer(AccountData[playerid][pFreezeTimer]);
        AccountData[playerid][pFreeze] = 0;
        TogglePlayerControllable(playerid, true);
    }

    if(GetPlayerState(playerid) == PLAYER_STATE_WASTED)
    {
        AccountData[playerid][pPosX]  = px;
        AccountData[playerid][pPosY]  = py;
        AccountData[playerid][pPosZ]  = pz;
        AccountData[playerid][pPosA]  = pa;
        AccountData[playerid][pInt]   = CR_SavedInt[playerid];
        AccountData[playerid][pWorld] = CR_SavedVW[playerid];
        SetPlayerHealth(playerid, CR_SavedHP[playerid]);
        SetPlayerArmour(playerid, CR_SavedAR[playerid]);
        SetSpawnInfo(playerid, NO_TEAM, AccountData[playerid][pSkin],
            px, py, pz, pa, 0, 0, 0, 0, 0, 0);
        SpawnPlayer(playerid);
    }
    else
    {
        SetPlayerInterior(playerid, CR_SavedInt[playerid]);
        SetPlayerVirtualWorld(playerid, CR_SavedVW[playerid]);
        SetPlayerHealth(playerid, CR_SavedHP[playerid]);
        SetPlayerArmour(playerid, CR_SavedAR[playerid]);
        for(new s = 0; s < 13; s++)
            if(CR_SavedGuns[playerid][s] > 0)
                GivePlayerWeaponEx(playerid, CR_SavedGuns[playerid][s], CR_SavedAmmo[playerid][s]);
        SetPlayerPositionEx(playerid, px, py, pz, pa, 3000);
    }
}

stock CR_DoSpawnSetup(playerid)
{
    new roomid = CRoomID[playerid];
    if(roomid < 0 || roomid >= MAX_CROOMS) return;
    new Float:x, Float:y, Float:z, Float:a;
    CR_GetSpawn(CRoomData[roomid][crMap], CRoomTeam[playerid], CRoomSpawnIdx[playerid], x, y, z, a);
    ResetPlayerWeapons(playerid);
    AccountData[playerid][pACTime] = gettime() + 3;
    SetPlayerInterior(playerid, CR_GetMapInterior(CRoomData[roomid][crMap]));
    SetPlayerVirtualWorld(playerid, CR_GetRoomVW(roomid));
    SetPlayerPos(playerid, x, y, z);
    SetPlayerFacingAngle(playerid, a);
    SetCameraBehindPlayer(playerid);
    SetPlayerHealth(playerid, 100.0);
    SetPlayerArmour(playerid, CRoomData[roomid][crArmour] ? 100.0 : 0.0);
    GivePlayerWeaponEx(playerid, CRoomData[roomid][crWeapon], CROOM_WEAPON_AMMO);
    if(CRoomTeam[playerid] == TEAM_A) SetPlayerColor(playerid, RemoveAlpha(X11_RED));
    else                               SetPlayerColor(playerid, RemoveAlpha(COLOR_BLUE));
    SetPlayerTeam(playerid, CRoomTeam[playerid]);
}

stock CR_SpawnPlayer(playerid)
{
    new roomid = CRoomID[playerid];
    if(roomid < 0 || roomid >= MAX_CROOMS) return;

    new Float:x, Float:y, Float:z, Float:a;
    CR_GetSpawn(CRoomData[roomid][crMap], CRoomTeam[playerid], CRoomSpawnIdx[playerid], x, y, z, a);

    CRoomAlive[playerid]          = true;
    CRoomSpectateTarget[playerid] = -1;
    SetSpawnInfo(playerid, CRoomTeam[playerid], AccountData[playerid][pSkin], x, y, z, a, 0, 0, 0, 0, 0, 0);

    if(GetPlayerState(playerid) == PLAYER_STATE_WASTED)
        SpawnPlayer(playerid);
    else
        CR_DoSpawnSetup(playerid);
}

stock CR_BroadcastRoom(roomid, color, const msg[])
{
    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid)
            SendClientMessage(i, color, msg);
}

stock CR_CheckRoundEnd(roomid)
{
    if(roomid < 0 || !CRoomActive[roomid] || !CRoomData[roomid][crInRound]) return;
    new aliveA = CR_AliveCount(roomid, TEAM_A);
    new aliveB = CR_AliveCount(roomid, TEAM_B);
    if(aliveA > 0 && aliveB > 0) return;
    if(aliveA == 0 && aliveB == 0) CR_EndRound(roomid, -1);
    else if(aliveA == 0)           CR_EndRound(roomid, TEAM_B);
    else                           CR_EndRound(roomid, TEAM_A);
}

stock CR_EndRound(roomid, winner)
{
    if(roomid < 0 || !CRoomActive[roomid] || !CRoomData[roomid][crInRound]) return;
    CRoomData[roomid][crInRound]       = false;
    CRoomData[roomid][crCurrentRound]++;

    new msg[128];
    if(winner == TEAM_A)
    {
        CRoomData[roomid][crScoreA]++;
        format(msg, sizeof(msg), ""RED"Team A"WHITE" wins Round %d!  Score: ["RED"A:%d"WHITE" | "BLUE"B:%d"WHITE"]",
            CRoomData[roomid][crCurrentRound], CRoomData[roomid][crScoreA], CRoomData[roomid][crScoreB]);
    }
    else if(winner == TEAM_B)
    {
        CRoomData[roomid][crScoreB]++;
        format(msg, sizeof(msg), ""BLUE"Team B"WHITE" wins Round %d!  Score: ["RED"A:%d"WHITE" | "BLUE"B:%d"WHITE"]",
            CRoomData[roomid][crCurrentRound], CRoomData[roomid][crScoreA], CRoomData[roomid][crScoreB]);
    }
    else
    {
        format(msg, sizeof(msg), "Round %d ended in a draw.  Score: ["RED"A:%d"WHITE" | "BLUE"B:%d"WHITE"]",
            CRoomData[roomid][crCurrentRound], CRoomData[roomid][crScoreA], CRoomData[roomid][crScoreB]);
    }
    CR_BroadcastRoom(roomid, -1, sprintf(""YELLOW"[Room] "WHITE"%s", msg));

    new needed = (CRoomData[roomid][crRounds] / 2) + 1;
    if(CRoomData[roomid][crScoreA] >= needed || CRoomData[roomid][crScoreB] >= needed ||
       CRoomData[roomid][crCurrentRound] >= CRoomData[roomid][crRounds])
    {
        CR_EndRoom(roomid);
        return;
    }

    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid)
            GameTextForPlayer(i, "~n~~n~~n~~n~~n~~y~Next round in 5 seconds...", CROOM_NEXT_ROUND_MS, 3);

    SetTimerEx("CR_StartNextRoundEx", CROOM_NEXT_ROUND_MS, false, "d", roomid);
}

public CR_StartNextRoundEx(roomid)
{
    if(roomid < 0 || !CRoomActive[roomid] || !CRoomData[roomid][crStarted]) return;

    new aIdx = 0, bIdx = 0;
    foreach(new i : Player)
    {
        if(!CRoomJoined[i] || CRoomID[i] != roomid) continue;
        if(CRoomTeam[i] == TEAM_A) CRoomSpawnIdx[i] = aIdx++;
        else                        CRoomSpawnIdx[i] = bIdx++;
    }

    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid) CR_SpawnPlayer(i);

    CRoomData[roomid][crInRound] = true;

    new roundMsg[80];
    format(roundMsg, sizeof(roundMsg), ""YELLOW"[Room %d] "WHITE"Round %d / %d - FIGHT!",
        CRoomData[roomid][crCode], CRoomData[roomid][crCurrentRound] + 1, CRoomData[roomid][crRounds]);
    CR_BroadcastRoom(roomid, -1, roundMsg);
    foreach(new i : Player)
        if(CRoomJoined[i] && CRoomID[i] == roomid)
            GameTextForPlayer(i, "~g~FIGHT!", 3000, 6);
}

stock CR_EndRoom(roomid)
{
    if(roomid < 0 || !CRoomActive[roomid]) return;

    new msg[128];
    if(CRoomData[roomid][crScoreA] > CRoomData[roomid][crScoreB])
        format(msg, sizeof(msg), ""RED"Team A"WHITE" wins!  Final Score: ["RED"A:%d"WHITE" | "BLUE"B:%d"WHITE"]",
            CRoomData[roomid][crScoreA], CRoomData[roomid][crScoreB]);
    else if(CRoomData[roomid][crScoreB] > CRoomData[roomid][crScoreA])
        format(msg, sizeof(msg), ""BLUE"Team B"WHITE" wins!  Final Score: ["RED"A:%d"WHITE" | "BLUE"B:%d"WHITE"]",
            CRoomData[roomid][crScoreA], CRoomData[roomid][crScoreB]);
    else
        format(msg, sizeof(msg), "Room ended in a draw!  Final Score: ["RED"A:%d"WHITE" | "BLUE"B:%d"WHITE"]",
            CRoomData[roomid][crScoreA], CRoomData[roomid][crScoreB]);

    foreach(new i : Player)
    {
        if(!CRoomJoined[i] || CRoomID[i] != roomid) continue;
        SendClientMessageEx(i, -1, ""YELLOW"[Room] "WHITE"%s", msg);
        CRoomJoined[i]         = false;
        CRoomID[i]             = -1;
        CRoomTeam[i]           = TEAM_NONE;
        CRoomAlive[i]          = false;
        CRoomSpectateTarget[i] = -1;
        CR_RestorePlayer(i);
    }

    CRoomActive[roomid]              = false;
    static const emptyRoom[E_CROOM];
    CRoomData[roomid]                = emptyRoom;
    CRoomData[roomid][crOwner]       = -1;
}

public CR_HandleDeath(playerid)
{
    if(!CRoomJoined[playerid]) return;
    new roomid = CRoomID[playerid];
    if(roomid < 0 || !CRoomData[roomid][crInRound]) return;
    SendClientMessageEx(playerid, -1, ""YELLOW"[Room] "WHITE"You were eliminated. Press respawn to continue.");
}

hook OnPlayerConnect(playerid)
{
    CRoomJoined[playerid]         = false;
    CRoomID[playerid]             = -1;
    CRoomTeam[playerid]           = TEAM_NONE;
    CRoomAlive[playerid]          = false;
    CRoomSpawnIdx[playerid]       = 0;
    CRoomSpectateTarget[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(!CRoomJoined[playerid]) return 1;
    new roomid = CRoomID[playerid];

    CRoomJoined[playerid] = false;
    CRoomAlive[playerid]  = false;

    if(roomid >= 0 && CRoomActive[roomid])
    {
        if(playerid == CRoomData[roomid][crOwner])
        {
            CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"Owner disconnected. Room dissolved.");
            CR_EndRoom(roomid);
        }
        else
        {
            if(CRoomData[roomid][crStarted])
            {
                new aCount = 0, bCount = 0;
                foreach(new i : Player)
                {
                    if(!CRoomJoined[i] || CRoomID[i] != roomid) continue;
                    if(CRoomTeam[i] == TEAM_A)      aCount++;
                    else if(CRoomTeam[i] == TEAM_B) bCount++;
                }
                if(aCount == 0 || bCount == 0)
                {
                    CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"A player disconnected and a team has no players remaining. Room dissolved.");
                    CR_EndRoom(roomid);
                    CRoomID[playerid]   = -1;
                    CRoomTeam[playerid] = TEAM_NONE;
                    return 1;
                }
            }
            if(CRoomData[roomid][crInRound])
                CR_CheckRoundEnd(roomid);
        }
    }
    CRoomID[playerid]   = -1;
    CRoomTeam[playerid] = TEAM_NONE;
    return 1;
}

hook OnPlayerSpawn(playerid)
{
    if(!CRoomJoined[playerid]) return 1;
    new roomid = CRoomID[playerid];
    if(roomid < 0) return 1;

    if(CRoomAlive[playerid])
    {
        CR_DoSpawnSetup(playerid);
    }
    else if(CRoomData[roomid][crInRound])
    {
        CRoomAlive[playerid] = true;
        CR_DoSpawnSetup(playerid);
    }
    return 1;
}

hook OnPlayerDeath(playerid, killerid, reason)
{
    if(!CRoomJoined[playerid]) return 1;
    new roomid = CRoomID[playerid];
    if(roomid < 0 || !CRoomData[roomid][crInRound]) return 1;

    CRoomAlive[playerid] = false;
    SetTimerEx("CR_HandleDeath", 800, false, "d", playerid);
    CR_CheckRoundEnd(roomid);
    return 1;
}


Dialog:crMainMenu(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    switch(listitem)
    {
        case 0:
        {
            if(CR_FindFreeRoom() == -1)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "All room slots are full. Try again later."), 1;
            Dialog_Show(playerid, crSelectRounds, DIALOG_STYLE_INPUT,
                ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Rounds",
                "Enter the number of rounds (1 - 50):",
                "Next", "Back");
        }
        case 1:
        {
            Dialog_Show(playerid, crJoinCode, DIALOG_STYLE_INPUT,
                ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Join",
                "Enter the 3-digit room code:", "Join", "Cancel");
        }
    }
    return 1;
}

Dialog:crSelectRounds(playerid, response, listitem, inputtext[])
{
    if(!response) { callcmd::room(playerid, ""); return 1; }
    new rounds = strval(inputtext);
    if(rounds < 1 || rounds > 50)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input. Enter a number between 1 and 50.");
        Dialog_Show(playerid, crSelectRounds, DIALOG_STYLE_INPUT,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Rounds",
            "Enter the number of rounds (1 - 50):",
            "Next", "Back");
        return 1;
    }
    SetPVarInt(playerid, "CRRounds", rounds);
    Dialog_Show(playerid, crSelectFormat, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Format",
        "1v1  (2 players)\n2v2  (4 players)\n3v3  (6 players)\n4v4  (8 players)\n5v5  (10 players)",
        "Select", "Back");
    return 1;
}

Dialog:crSelectFormat(playerid, response, listitem, inputtext[])
{
    if(!response)
    {
        Dialog_Show(playerid, crSelectRounds, DIALOG_STYLE_INPUT,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Rounds",
            "Enter the number of rounds (1 - 50):",
            "Next", "Back");
        return 1;
    }
    SetPVarInt(playerid, "CRFormat", listitem + 1);
    Dialog_Show(playerid, crSelectMap, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Map",
        "TDM Indoor\nDeagle Outdoor\nSniper Outdoor\nFFA Indoor",
        "Select", "Back");
    return 1;
}

Dialog:crSelectMap(playerid, response, listitem, inputtext[])
{
    if(!response)
    {
        Dialog_Show(playerid, crSelectFormat, DIALOG_STYLE_LIST,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Format",
            "1v1  (2 players)\n2v2  (4 players)\n3v3  (6 players)\n4v4  (8 players)\n5v5  (10 players)",
            "Select", "Back");
        return 1;
    }
    SetPVarInt(playerid, "CRMap", listitem);
    Dialog_Show(playerid, crSelectArmour, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Armour",
        "With Armour  (100 HP + 100 AR)\nWithout Armour  (100 HP only)",
        "Select", "Back");
    return 1;
}

Dialog:crSelectArmour(playerid, response, listitem, inputtext[])
{
    if(!response)
    {
        Dialog_Show(playerid, crSelectMap, DIALOG_STYLE_LIST,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Map",
            "TDM Indoor\nDeagle Outdoor\nSniper Outdoor\nFFA Indoor",
            "Select", "Back");
        return 1;
    }
    SetPVarInt(playerid, "CRArmour", listitem == 0 ? 1 : 0);
    new wlist[256];
    for(new w = 0; w < sizeof(g_CR_WeaponIDs); w++)
        format(wlist, sizeof(wlist), "%s%s\n", wlist, ReturnWeaponName(g_CR_WeaponIDs[w]));
    Dialog_Show(playerid, crSelectWeapon, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Weapon",
        wlist, "Select", "Back");
    return 1;
}

Dialog:crSelectWeapon(playerid, response, listitem, inputtext[])
{
    if(!response)
    {
        Dialog_Show(playerid, crSelectArmour, DIALOG_STYLE_LIST,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room: Armour",
            "With Armour  (100 HP + 100 AR)\nWithout Armour  (100 HP only)",
            "Select", "Back");
        return 1;
    }
    if(listitem < 0 || listitem >= sizeof(g_CR_WeaponIDs)) return 1;

    new roomid = CR_FindFreeRoom();
    if(roomid == -1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "All room slots are now full. Please try again."), 1;

    new code;
    new attempts = 0;
    do { code = 100 + random(900); attempts++; }
    while(!CR_IsCodeUnique(code) && attempts < 20);

    CRoomActive[roomid]                   = true;
    CRoomData[roomid][crCode]             = code;
    CRoomData[roomid][crOwner]            = playerid;
    CRoomData[roomid][crRounds]           = GetPVarInt(playerid, "CRRounds");
    CRoomData[roomid][crFormat]           = GetPVarInt(playerid, "CRFormat");
    CRoomData[roomid][crMap]              = GetPVarInt(playerid, "CRMap");
    CRoomData[roomid][crArmour]           = bool:GetPVarInt(playerid, "CRArmour");
    CRoomData[roomid][crWeapon]           = g_CR_WeaponIDs[listitem];
    CRoomData[roomid][crOpen]             = true;
    CRoomData[roomid][crStarted]          = false;
    CRoomData[roomid][crInRound]          = false;
    CRoomData[roomid][crCurrentRound]     = 0;
    CRoomData[roomid][crScoreA]           = 0;
    CRoomData[roomid][crScoreB]           = 0;

    DeletePVar(playerid, "CRRounds");
    DeletePVar(playerid, "CRFormat");
    DeletePVar(playerid, "CRMap");
    DeletePVar(playerid, "CRArmour");

    CR_SavePlayer(playerid);
    ResetPlayerWeapons(playerid);
    CRoomJoined[playerid] = true;
    CRoomID[playerid]     = roomid;
    CRoomTeam[playerid]   = TEAM_NONE;

    static const mapNames[4][] = {"TDM Indoor", "Deagle Outdoor", "Sniper Outdoor", "FFA Indoor"};
    SendClientMessageEx(playerid, -1,
        ""YELLOW"[Room] "WHITE"Room created! Code: "YELLOW"%d"WHITE"  Map: %s  Format: %dv%d  Rounds: %d  Armour: %s  Weapon: %s",
        code, mapNames[CRoomData[roomid][crMap]],
        CRoomData[roomid][crFormat], CRoomData[roomid][crFormat],
        CRoomData[roomid][crRounds],
        CRoomData[roomid][crArmour] ? "Yes" : "No",
        ReturnWeaponName(CRoomData[roomid][crWeapon]));
    SendClientMessageEx(playerid, -1,
        ""YELLOW"[Room] "WHITE"Share code "YELLOW"%d"WHITE" with others. They must interact with the actor and enter the code.",
        code);
    return 1;
}

Dialog:crJoinCode(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    new code = strval(inputtext);
    if(code < 100 || code > 999)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid code. Enter a 3-digit number (100-999)."), 1;

    new roomid = CR_FindRoomByCode(code);
    if(roomid == -1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No active room found with that code."), 1;
    if(!CRoomData[roomid][crOpen])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This room is no longer accepting players."), 1;
    if(CRoomData[roomid][crStarted])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This room has already started."), 1;
    if(CRoomJoined[playerid])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already in a room."), 1;
    if(CR_RoomPlayerCount(roomid) >= CRoomData[roomid][crFormat] * 2)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This room is full."), 1;

    CR_SavePlayer(playerid);
    ResetPlayerWeapons(playerid);
    CRoomJoined[playerid] = true;
    CRoomID[playerid]     = roomid;
    CRoomTeam[playerid]   = TEAM_NONE;

    SendClientMessageEx(playerid, -1,
        ""YELLOW"[Room %d] "WHITE"You joined the room! Wait for the owner to assign your team.",
        CRoomData[roomid][crCode]);
    if(IsPlayerConnected(CRoomData[roomid][crOwner]))
        SendClientMessageEx(CRoomData[roomid][crOwner], -1,
            ""YELLOW"[Room] "WHITE"%s joined. (%d/%d players)",
            ReturnName(playerid), CR_RoomPlayerCount(roomid), CRoomData[roomid][crFormat] * 2);
    return 1;
}

CR_ShowLobby(playerid)
{
    if(!CRoomJoined[playerid]) return;
    new roomid = CRoomID[playerid];
    if(roomid < 0 || !CRoomActive[roomid]) return;

    new list[1024];
    format(list, sizeof(list), "Player\tTeam\n");
    foreach(new i : Player)
    {
        if(!CRoomJoined[i] || CRoomID[i] != roomid) continue;
        new teamStr[20];
        if(CRoomTeam[i] == TEAM_A)      teamStr = ""RED"Team A";
        else if(CRoomTeam[i] == TEAM_B) teamStr = ""BLUE"Team B";
        else                            teamStr = ""GRAY"None";
        format(list, sizeof(list), "%s%s\t%s\n", list, ReturnName(i), teamStr);
    }
    if(playerid == CRoomData[roomid][crOwner])
        format(list, sizeof(list), "%s"GREEN"--- Start Room ---\n"RED"--- End Room ---", list);

    Dialog_Show(playerid, crLobby, DIALOG_STYLE_TABLIST_HEADERS,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Room Lobby",
        list, "Select", "Close");
}

Dialog:crLobby(playerid, response, listitem, inputtext[])
{
    if(!response || !CRoomJoined[playerid]) return 1;
    new roomid = CRoomID[playerid];
    if(roomid < 0 || !CRoomActive[roomid]) return 1;

    new total     = CR_RoomPlayerCount(roomid);
    new isOwner   = (playerid == CRoomData[roomid][crOwner]);

    if(isOwner && listitem == total)
    {
        if(CRoomData[roomid][crStarted])
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Room is already started."), 1;

        foreach(new i : Player)
        {
            if(CRoomJoined[i] && CRoomID[i] == roomid && CRoomTeam[i] == TEAM_NONE)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Assign all players to a team before starting."), 1;
        }
        if(CRoomData[roomid][crFormat] == 1 && (CR_TeamCount(roomid, TEAM_A) != 1 || CR_TeamCount(roomid, TEAM_B) != 1))
            return ShowTDN(playerid, NOTIFICATION_ERROR, "1v1 format requires exactly 1 player per team."), 1;
        if(CR_TeamCount(roomid, TEAM_A) == 0 || CR_TeamCount(roomid, TEAM_B) == 0)
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Each team needs at least 1 player."), 1;

        CRoomData[roomid][crOpen]    = false;
        CRoomData[roomid][crStarted] = true;
        CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"Room is starting! Get ready...");
        SetTimerEx("CR_StartNextRoundEx", 2000, false, "d", roomid);
        return 1;
    }

    if(isOwner && listitem == total + 1)
    {
        CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"Room dissolved by the owner.");
        CR_EndRoom(roomid);
        return 1;
    }

    if(!isOwner) return 1;

    new targetid = -1, idx = 0;
    foreach(new i : Player)
    {
        if(!CRoomJoined[i] || CRoomID[i] != roomid) continue;
        if(idx == listitem) { targetid = i; break; }
        idx++;
    }
    if(targetid == -1) return 1;

    SetPVarInt(playerid, "CRAssignTarget", targetid);
    Dialog_Show(playerid, crAssignTeam, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Assign Team",
        sprintf("Assign %s to:\nTeam A (Red)\nTeam B (Blue)\nUnassign", ReturnName(targetid)),
        "Assign", "Back");
    return 1;
}

Dialog:crAssignTeam(playerid, response, listitem, inputtext[])
{
    if(!response) { CR_ShowLobby(playerid); return 1; }
    if(!CRoomJoined[playerid]) return 1;

    new roomid   = CRoomID[playerid];
    new targetid = GetPVarInt(playerid, "CRAssignTarget");
    DeletePVar(playerid, "CRAssignTarget");

    if(!CRoomJoined[targetid] || CRoomID[targetid] != roomid)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is no longer in the room."), 1;

    switch(listitem)
    {
        case 1:
        {
            if(CR_TeamCount(roomid, TEAM_A) >= CRoomData[roomid][crFormat])
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Team A is already full."), 1;
            CRoomTeam[targetid] = TEAM_A;
            SendClientMessageEx(targetid, -1, ""YELLOW"[Room] "WHITE"You have been assigned to "RED"Team A"WHITE".");
        }
        case 2:
        {
            if(CR_TeamCount(roomid, TEAM_B) >= CRoomData[roomid][crFormat])
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Team B is already full."), 1;
            CRoomTeam[targetid] = TEAM_B;
            SendClientMessageEx(targetid, -1, ""YELLOW"[Room] "WHITE"You have been assigned to "BLUE"Team B"WHITE".");
        }
        case 3: CRoomTeam[targetid] = TEAM_NONE;
    }
    CR_ShowLobby(playerid);
    return 1;
}

CMD:room(playerid, params[])
{
    if(!AccountData[playerid][IsLoggedIn])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in.");

    if(AccountData[playerid][pInjured])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this while unconscious.");

    if(IsPlayerInEvent(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in an event.");

    if(CRoomJoined[playerid])
    {
        new roomid = CRoomID[playerid];

        if(!isnull(params) && !strcmp(params, "leave", true))
        {
            if(playerid == CRoomData[roomid][crOwner] && CRoomData[roomid][crStarted])
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Use /room end to dissolve a started room.");
            CR_BroadcastRoom(roomid, -1, sprintf(""YELLOW"[Room] "WHITE"%s left the room.", ReturnName(playerid)));
            CRoomJoined[playerid]         = false;
            CRoomID[playerid]             = -1;
            CRoomTeam[playerid]           = TEAM_NONE;
            CRoomAlive[playerid]          = false;
            CRoomSpectateTarget[playerid] = -1;
            CR_RestorePlayer(playerid);
            if(playerid == CRoomData[roomid][crOwner]) { CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"Owner left. Room dissolved."); CR_EndRoom(roomid); }
            else if(CRoomData[roomid][crInRound])       CR_CheckRoundEnd(roomid);
            return 1;
        }

        if(!isnull(params) && !strcmp(params, "end", true) && playerid == CRoomData[roomid][crOwner])
        {
            CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"Room dissolved by owner.");
            CR_EndRoom(roomid);
            return 1;
        }

        CR_ShowLobby(playerid);
        return 1;
    }

    if(!CR_IsNearActor(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the Custom Room actor.");

    new freeSlots = 0;
    for(new r = 0; r < MAX_CROOMS; r++) if(!CRoomActive[r]) freeSlots++;

    new list[128];
    if(freeSlots > 0) format(list, sizeof(list), "Create Room\nJoin Room (Enter Code)");
    else              format(list, sizeof(list), ""GRAY"Create Room (No slots available)\nJoin Room (Enter Code)");

    Dialog_Show(playerid, crMainMenu, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Custom Room",
        list, "Select", "Cancel");
    return 1;
}

CMD:joinroom(playerid, params[])
{
    if(!AccountData[playerid][IsLoggedIn])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in.");

    if(AccountData[playerid][pInjured])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this while unconscious.");

    if(IsPlayerInEvent(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in an event.");

    if(CRoomJoined[playerid])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are already in a room. Use /room leave to exit.");

    if(!CR_IsNearActor(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the Custom Room actor to join a room.");

    new code;
    if(sscanf(params, "d", code))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/joinroom [3-digit code]");

    if(code < 100 || code > 999)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid room code.");

    new roomid = CR_FindRoomByCode(code);
    if(roomid == -1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No active room found with that code.");
    if(!CRoomData[roomid][crOpen])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This room is not accepting new players.");
    if(CRoomData[roomid][crStarted])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This room has already started.");
    if(CR_RoomPlayerCount(roomid) >= CRoomData[roomid][crFormat] * 2)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This room is full.");

    CR_SavePlayer(playerid);
    ResetPlayerWeapons(playerid);
    CRoomJoined[playerid] = true;
    CRoomID[playerid]     = roomid;
    CRoomTeam[playerid]   = TEAM_NONE;

    SendClientMessageEx(playerid, -1,
        ""YELLOW"[Room %d] "WHITE"You joined the room! The owner will assign your team.",
        CRoomData[roomid][crCode]);
    if(IsPlayerConnected(CRoomData[roomid][crOwner]))
        SendClientMessageEx(CRoomData[roomid][crOwner], -1,
            ""YELLOW"[Room] "WHITE"%s joined. (%d/%d)",
            ReturnName(playerid), CR_RoomPlayerCount(roomid), CRoomData[roomid][crFormat] * 2);
    return 1;
}

CMD:leaveroom(playerid, params[])
{
    if(!AccountData[playerid][IsLoggedIn])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in.");

    if(!CRoomJoined[playerid])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in a custom room.");

    new roomid = CRoomID[playerid];

    if(playerid == CRoomData[roomid][crOwner])
    {
        CR_BroadcastRoom(roomid, -1, ""YELLOW"[Room] "WHITE"Owner left. Room dissolved.");
        CR_EndRoom(roomid);
        return 1;
    }

    CR_BroadcastRoom(roomid, -1, sprintf(""YELLOW"[Room] "WHITE"%s left the room.", ReturnName(playerid)));
    CRoomJoined[playerid]         = false;
    CRoomID[playerid]             = -1;
    CRoomTeam[playerid]           = TEAM_NONE;
    CRoomAlive[playerid]          = false;
    CRoomSpectateTarget[playerid] = -1;
    CR_RestorePlayer(playerid);
    if(CRoomData[roomid][crInRound]) CR_CheckRoundEnd(roomid);
    return 1;
}

CMD:addcustomroom(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    if(IsValidDynamicActor(g_CRoomActor))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "A Custom Room actor already exists. Use /removecustomroom first.");

    new Float:x, Float:y, Float:z, Float:a;
    new vw = GetPlayerVirtualWorld(playerid);
    new interior = GetPlayerInterior(playerid);
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, a);

    g_CRoomActorPos[0] = x; g_CRoomActorPos[1] = y;
    g_CRoomActorPos[2] = z; g_CRoomActorPos[3] = a;

    g_CRoomActor = CreateDynamicActor(61, x, y, z, a, true, 100.0, vw, interior, -1, 30.0, -1, 0);
    g_CRoomLabel = CreateDynamic3DTextLabel(
        ""YELLOW"[ Custom Room ]\n"WHITE"Press "YELLOW"Y"WHITE" or "YELLOW"/room"WHITE" to create or join",
        -1, x, y, z + 1.2, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    ApplyDynamicActorAnimation(g_CRoomActor, "PED", "IDLE_CHAT", 4.1, 1, 0, 0, 1, 0);

    new query[128];
    mysql_format(g_SQL, query, sizeof(query),
        "REPLACE INTO `customroom_actor` SET `x`=%f,`y`=%f,`z`=%f,`a`=%f,`vw`=%d,`interior`=%d",
        x, y, z, a, vw, interior);
    mysql_tquery(g_SQL, query);

    SetPlayerPos(playerid, x + 1.0, y, z);
    SendStaffMessage(X11_YELLOW, ""RED"%s "WHITE"placed a Custom Room actor.", GetAdminName(playerid));
    return 1;
}

CMD:removecustomroom(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    if(!IsValidDynamicActor(g_CRoomActor))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No Custom Room actor exists.");

    for(new r = 0; r < MAX_CROOMS; r++)
    {
        if(CRoomActive[r])
        {
            CR_BroadcastRoom(r, -1, ""YELLOW"[Room] "WHITE"Admin removed the actor. Room dissolved.");
            CR_EndRoom(r);
        }
    }

    DestroyDynamicActor(g_CRoomActor);
    g_CRoomActor = STREAMER_TAG_ACTOR:INVALID_STREAMER_ID;
    if(IsValidDynamic3DTextLabel(g_CRoomLabel))
    {
        DestroyDynamic3DTextLabel(g_CRoomLabel);
        g_CRoomLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    }
    mysql_tquery(g_SQL, "DELETE FROM `customroom_actor`");
    SendStaffMessage(X11_YELLOW, ""RED"%s "WHITE"removed the Custom Room actor.", GetAdminName(playerid));
    return 1;
}
