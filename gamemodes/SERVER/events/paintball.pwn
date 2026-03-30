#include <YSI\y_hooks>

#define PB_MODE_NONE    0
#define PB_MODE_FFA     1
#define PB_MODE_TEAM    2
#define PB_MODE_DEAGLE  3
#define PB_MODE_SNIPER  4

#define PB_ACTOR_SKIN   23

static const Float:g_PB_FFA_Spawns[][4] = {
    {1291.2968,  -0.1334, 1001.0228, 180.0000},
    {1304.6259, -28.7442, 1001.0326,  90.0000},
    {1260.6687,  -0.6802, 1001.0234, 180.0000},
    {1251.9862, -26.3548, 1001.0340, 270.0000},
    {1278.8584, -44.1545, 1001.0236,   0.0000},
    {1256.5944, -61.9047, 1002.4999,   0.0000},
    {1297.3204, -61.4144, 1002.4980,   0.0000}
};

static const Float:g_PB_TDM_Spawns[2][4] = {
    {1303.8156,   1.8952, 1001.0244, 146.4729},
    {1260.6339, -66.3295, 1002.4949, 318.4712}
};

static const Float:g_PB_DGL_Spawns[][4] = {
    {1299.0728, 2103.4670, 11.0234,  10.4824},
    {1298.5331, 2196.3188, 11.0234,   2.9623},
    {1397.0685, 2101.0967, 11.0234, 260.1884},
    {1315.7385, 2206.4363, 16.8045, 205.3078},
    {1388.1871, 2206.5242, 16.7969, 267.3483},
    {1407.4728, 2140.1846, 17.6797, 195.9077},
    {1411.0127, 2107.6167, 12.0156, 172.0940},
    {1399.2078, 2206.6550, 12.0156, 213.8402},
    {1301.0807, 2212.7083, 12.0156,  92.1932}
};

static const Float:g_PB_SNP_Spawns[][4] = {
    {-2233.8169, -1743.4373, 480.8561,  37.9961},
    {-2351.9800, -1714.6760, 479.6617,  27.9689},
    {-2344.3889, -1703.7188, 483.6255, 326.3146},
    {-2425.2998, -1623.8129, 524.8774, 212.5245}
};

new PBMode[MAX_PLAYERS];
new PBTeam[MAX_PLAYERS];
new bool:PBJoined[MAX_PLAYERS];

new Float:PB_SavedHP[MAX_PLAYERS];
new Float:PB_SavedAR[MAX_PLAYERS];
new PB_SavedGuns[MAX_PLAYERS][13];
new PB_SavedAmmo[MAX_PLAYERS][13];
new Float:PB_SavedPos[MAX_PLAYERS][4];
new PB_SavedInt[MAX_PLAYERS];
new PB_SavedVW[MAX_PLAYERS];

new g_PBNextTeam = 0;

new STREAMER_TAG_ACTOR:g_PBActor           = STREAMER_TAG_ACTOR:INVALID_STREAMER_ID;
new STREAMER_TAG_3D_TEXT_LABEL:g_PBLabel   = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
new Float:g_PBActorPos[4];

// ─── DB PERSISTENCE ───────────────────────────────────────────────────────────
forward LoadPaintballActor();
forward PB_RespawnPlayer(playerid);

hook OnGameModeInitEx()
{
    mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS `paintball_actor` (`x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `a` FLOAT NOT NULL,`vw` INT NOT NULL DEFAULT 0, `interior` INT NOT NULL DEFAULT 0)", "", "");
    mysql_tquery(g_SQL, "SELECT `x`,`y`,`z`,`a`,`vw`,`interior` FROM `paintball_actor` LIMIT 1", "LoadPaintballActor");
    return 1;
}

public LoadPaintballActor()
{
    if(!cache_num_rows()) return;
    new Float:x, Float:y, Float:z, Float:a, vw, interior;
    cache_get_value_name_float(0, "x", x);
    cache_get_value_name_float(0, "y", y);
    cache_get_value_name_float(0, "z", z);
    cache_get_value_name_float(0, "a", a);
    cache_get_value_name_int(0, "vw", vw);
    cache_get_value_name_int(0, "interior", interior);

    g_PBActorPos[0] = x; g_PBActorPos[1] = y;
    g_PBActorPos[2] = z; g_PBActorPos[3] = a;

    g_PBActor = CreateDynamicActor(PB_ACTOR_SKIN, x, y, z, a, true, 100.0, vw, interior, -1, 30.0, -1, 0);
    g_PBLabel = CreateDynamic3DTextLabel(
        ""YELLOW"[ Paintball Arena ]\n"WHITE"Press "YELLOW"Y"WHITE" or "YELLOW"/paintball"WHITE" to enter",
        -1, x, y, z + 1.2, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    ApplyDynamicActorAnimation(g_PBActor, "RIFLE", "RIFLE_stand", 4.1, 1, 0, 0, 1, 0);
}

public PB_RespawnPlayer(playerid)
{
    if(IsPlayerConnected(playerid) && PBJoined[playerid])
        SpawnPlayer(playerid);
}

stock bool:PB_IsNearActor(playerid)
{
    if(!IsValidDynamicActor(g_PBActor)) return false;
    return bool:IsPlayerInRangeOfPoint(playerid, 4.0, g_PBActorPos[0], g_PBActorPos[1], g_PBActorPos[2]);
}

stock PB_CountMode(mode)
{
    new count = 0;
    foreach(new i : Player)
        if(PBJoined[i] && PBMode[i] == mode) count++;
    return count;
}

stock PB_BuildModeList(list[], len)
{
    format(list, len,
        "FFA Arena (All weapons, 100HP+100AR)\t[%d]\nTeam Battle (All weapons, 100HP+100AR)\t[%d]\nDeagle Challenge (Desert Eagle only, 25HP)\t[%d]\nSniper Challenge (Sniper only, 38HP)\t[%d]",
        PB_CountMode(PB_MODE_FFA),
        PB_CountMode(PB_MODE_TEAM),
        PB_CountMode(PB_MODE_DEAGLE),
        PB_CountMode(PB_MODE_SNIPER));
}

stock PB_SaveToDB(playerid)
{
    new query[512], tmp[32];
    mysql_format(g_SQL, query, sizeof(query),
        "REPLACE INTO `arena_restore` SET `name`='%e',`px`=%f,`py`=%f,`pz`=%f,`pa`=%f,`interior`=%d,`vw`=%d,`health`=%f,`armour`=%f,`isInRoom`=2",
        AccountData[playerid][pName],
        PB_SavedPos[playerid][0], PB_SavedPos[playerid][1],
        PB_SavedPos[playerid][2], PB_SavedPos[playerid][3],
        PB_SavedInt[playerid], PB_SavedVW[playerid],
        PB_SavedHP[playerid], PB_SavedAR[playerid]);
    for(new s = 0; s < 13; s++)
    {
        format(tmp, sizeof(tmp), ",`w%d`=%d,`a%d`=%d", s, PB_SavedGuns[playerid][s], s, PB_SavedAmmo[playerid][s]);
        strcat(query, tmp, sizeof(query));
    }
    mysql_tquery(g_SQL, query);
}

stock PB_SavePlayer(playerid)
{
    GetPlayerHealth(playerid, PB_SavedHP[playerid]);
    GetPlayerArmour(playerid, PB_SavedAR[playerid]);
    GetPlayerPos(playerid, PB_SavedPos[playerid][0], PB_SavedPos[playerid][1], PB_SavedPos[playerid][2]);
    GetPlayerFacingAngle(playerid, PB_SavedPos[playerid][3]);
    PB_SavedInt[playerid] = GetPlayerInterior(playerid);
    PB_SavedVW[playerid]  = GetPlayerVirtualWorld(playerid);
    for(new s = 0; s < 13; s++)
        GetPlayerWeaponData(playerid, s, PB_SavedGuns[playerid][s], PB_SavedAmmo[playerid][s]);

    // Push saved position away from actor so player doesn't overlap on restore
    new Float:dx = PB_SavedPos[playerid][0] - g_PBActorPos[0];
    new Float:dy = PB_SavedPos[playerid][1] - g_PBActorPos[1];
    new Float:dist = floatsqroot(dx * dx + dy * dy);
    if(dist < 3.0 && dist > 0.01)
    {
        PB_SavedPos[playerid][0] = g_PBActorPos[0] + (dx / dist) * 3.0;
        PB_SavedPos[playerid][1] = g_PBActorPos[1] + (dy / dist) * 3.0;
    }

    PB_SaveToDB(playerid);
}

stock PB_RestorePlayer(playerid)
{
    ResetPlayerWeapons(playerid);
    AccountData[playerid][pACTime] = gettime() + 3;
    for(new s = 0; s < 13; s++)
    {
        AccountData[playerid][pGuns][s] = 0;
        AccountData[playerid][pAmmo][s] = 0;
    }
    SetPlayerInterior(playerid, PB_SavedInt[playerid]);
    SetPlayerVirtualWorld(playerid, PB_SavedVW[playerid]);
    SetPlayerPos(playerid, PB_SavedPos[playerid][0], PB_SavedPos[playerid][1], PB_SavedPos[playerid][2]);
    SetPlayerFacingAngle(playerid, PB_SavedPos[playerid][3]);
    SetCameraBehindPlayer(playerid);
    SetPlayerHealth(playerid, PB_SavedHP[playerid]);
    SetPlayerArmour(playerid, PB_SavedAR[playerid]);
    for(new s = 0; s < 13; s++)
        if(PB_SavedGuns[playerid][s] > 0)
            GivePlayerWeaponEx(playerid, PB_SavedGuns[playerid][s], PB_SavedAmmo[playerid][s]);
    SetPlayerColor(playerid, COLOR_WHITE);
    SetPlayerTeam(playerid, NO_TEAM);
    PBJoined[playerid] = false;
    PBMode[playerid]   = PB_MODE_NONE;
    ArenaRestore_Clear(playerid);
}

stock PB_SpawnPlayer(playerid)
{
    new Float:x, Float:y, Float:z, Float:a;
    new interior, vw;

    ResetPlayerWeapons(playerid);
    AccountData[playerid][pACTime] = gettime() + 3;

    switch(PBMode[playerid])
    {
        case PB_MODE_FFA:
        {
            new idx = random(sizeof(g_PB_FFA_Spawns));
            x = g_PB_FFA_Spawns[idx][0]; y = g_PB_FFA_Spawns[idx][1];
            z = g_PB_FFA_Spawns[idx][2]; a = g_PB_FFA_Spawns[idx][3];
            interior = 18; vw = 1000;
            SetPlayerHealth(playerid, 100.0);
            SetPlayerArmour(playerid, 100.0);
            GivePlayerWeaponEx(playerid, 24, 200);
            GivePlayerWeaponEx(playerid, 27, 200);
            GivePlayerWeaponEx(playerid, 29, 200);
            GivePlayerWeaponEx(playerid, 31, 200);
            GivePlayerWeaponEx(playerid, 34, 30);
            SetPlayerColor(playerid, COLOR_WHITE);
        }
        case PB_MODE_TEAM:
        {
            new t = PBTeam[playerid];
            x = g_PB_TDM_Spawns[t][0]; y = g_PB_TDM_Spawns[t][1];
            z = g_PB_TDM_Spawns[t][2]; a = g_PB_TDM_Spawns[t][3];
            interior = 18; vw = 1001;
            SetPlayerHealth(playerid, 100.0);
            SetPlayerArmour(playerid, 100.0);
            GivePlayerWeaponEx(playerid, 24, 200);
            GivePlayerWeaponEx(playerid, 27, 200);
            GivePlayerWeaponEx(playerid, 29, 200);
            GivePlayerWeaponEx(playerid, 31, 200);
            GivePlayerWeaponEx(playerid, 34, 30);
            if(t == 0) SetPlayerColor(playerid, RemoveAlpha(X11_RED));
            else       SetPlayerColor(playerid, RemoveAlpha(COLOR_BLUE));
            SetPlayerTeam(playerid, t);
        }
        case PB_MODE_DEAGLE:
        {
            new idx = random(sizeof(g_PB_DGL_Spawns));
            x = g_PB_DGL_Spawns[idx][0]; y = g_PB_DGL_Spawns[idx][1];
            z = g_PB_DGL_Spawns[idx][2]; a = g_PB_DGL_Spawns[idx][3];
            interior = 0; vw = 1000;
            SetPlayerHealth(playerid, 25.0);
            SetPlayerArmour(playerid, 0.0);
            GivePlayerWeaponEx(playerid, 24, 200);
            SetPlayerColor(playerid, COLOR_WHITE);
        }
        case PB_MODE_SNIPER:
        {
            new idx = random(sizeof(g_PB_SNP_Spawns));
            x = g_PB_SNP_Spawns[idx][0]; y = g_PB_SNP_Spawns[idx][1];
            z = g_PB_SNP_Spawns[idx][2]; a = g_PB_SNP_Spawns[idx][3];
            interior = 0; vw = 1001;
            SetPlayerHealth(playerid, 38.0);
            SetPlayerArmour(playerid, 0.0);
            GivePlayerWeaponEx(playerid, 34, 30);
            SetPlayerColor(playerid, COLOR_WHITE);
        }
        default: return;
    }

    SetPlayerInterior(playerid, interior);
    SetPlayerVirtualWorld(playerid, vw);
    SetPlayerPos(playerid, x, y, z);
    SetPlayerFacingAngle(playerid, a);
    SetCameraBehindPlayer(playerid);
}

hook OnPlayerConnect(playerid)
{
    PBMode[playerid]   = PB_MODE_NONE;
    PBJoined[playerid] = false;
    PBTeam[playerid]   = 0;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(PBJoined[playerid])
    {
        PBJoined[playerid] = false;
        PBMode[playerid]   = PB_MODE_NONE;
    }
    return 1;
}

hook OnPlayerSpawn(playerid)
{
    if(PBJoined[playerid] && PBMode[playerid] != PB_MODE_NONE)
        PB_SpawnPlayer(playerid);
    return 1;
}

hook OnPlayerDeath(playerid, killerid, reason)
{
    if(PBJoined[playerid])
    {
        SetSpawnInfo(playerid, NO_TEAM, AccountData[playerid][pSkin],
            PB_SavedPos[playerid][0], PB_SavedPos[playerid][1], PB_SavedPos[playerid][2],
            0.0, 0, 0, 0, 0, 0, 0);
        SetTimerEx("PB_RespawnPlayer", 300, false, "d", playerid);
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(PRESSED(KEY_YES) && PB_IsNearActor(playerid))
    {
        if(!AccountData[playerid][IsLoggedIn]) return 1;
        if(AccountData[playerid][pInjured])    return 1;
        if(PBJoined[playerid])                 return 1;
        if(IsPlayerInEvent(playerid))          return 1;
        new pbList[256];
        PB_BuildModeList(pbList, sizeof(pbList));
        Dialog_Show(playerid, PBModeSelect, DIALOG_STYLE_LIST,
            ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Paintball Arena",
            pbList, "Play", "Cancel");
    }
    return 1;
}

CMD:paintball(playerid, params[])
{
    if(!AccountData[playerid][IsLoggedIn])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be logged in.");

    if(AccountData[playerid][pInjured])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this while unconscious.");

    if(!isnull(params) && !strcmp(params, "leave", true))
    {
        if(!PBJoined[playerid])
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the Paintball arena.");
        PB_RestorePlayer(playerid);
        ShowTDN(playerid, NOTIFICATION_INFO, "You have left the Paintball arena.");
        return 1;
    }

    if(PBJoined[playerid])
        return ShowTDN(playerid, NOTIFICATION_INFO, "You are already in paintball. Use /paintball leave to exit.");

    if(IsPlayerInEvent(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in an event.");

    if(!PB_IsNearActor(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be near the Paintball actor.");

    new pbList[256];
    PB_BuildModeList(pbList, sizeof(pbList));
    Dialog_Show(playerid, PBModeSelect, DIALOG_STYLE_LIST,
        ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Paintball Arena",
        pbList, "Play", "Cancel");
    return 1;
}

Dialog:PBModeSelect(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;

    if(IsPlayerInEvent(playerid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently in an event."), 1;

    PB_SavePlayer(playerid);
    ResetPlayerWeapons(playerid);
    PBJoined[playerid] = true;

    new modeNames[4][] = {"FFA Arena", "Team Battle", "Deagle Challenge", "Sniper Challenge"};

    switch(listitem)
    {
        case 0: PBMode[playerid] = PB_MODE_FFA;
        case 1:
        {
            PBMode[playerid] = PB_MODE_TEAM;
            PBTeam[playerid] = g_PBNextTeam;
            g_PBNextTeam     = (g_PBNextTeam == 0) ? 1 : 0;
        }
        case 2: PBMode[playerid] = PB_MODE_DEAGLE;
        case 3: PBMode[playerid] = PB_MODE_SNIPER;
        default: { PBJoined[playerid] = false; return 1; }
    }

    PB_SpawnPlayer(playerid);
    SendClientMessageEx(playerid, -1, ""YELLOW"[Paintball] "WHITE"Welcome to %s! Use "YELLOW"/paintball leave"WHITE" to exit.", modeNames[listitem]);
    return 1;
}

CMD:addpaintball(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    if(IsValidDynamicActor(g_PBActor))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "A Paintball actor already exists. Use /removepaintball first.");

    new Float:x, Float:y, Float:z, Float:a;
    new vw = GetPlayerVirtualWorld(playerid);
    new interior = GetPlayerInterior(playerid);
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, a);

    g_PBActorPos[0] = x; g_PBActorPos[1] = y;
    g_PBActorPos[2] = z; g_PBActorPos[3] = a;

    g_PBActor = CreateDynamicActor(PB_ACTOR_SKIN, x, y, z, a, true, 100.0, vw, interior, -1, 30.0, -1, 0);
    g_PBLabel = CreateDynamic3DTextLabel(
        ""YELLOW"[ Paintball Arena ]\n"WHITE"Press "YELLOW"Y"WHITE" or "YELLOW"/paintball"WHITE" to enter",
        -1, x, y, z + 1.2, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    ApplyDynamicActorAnimation(g_PBActor, "RIFLE", "RIFLE_stand", 4.1, 1, 0, 0, 1, 0);

    new query[128];
    mysql_format(g_SQL, query, sizeof(query),
        "REPLACE INTO `paintball_actor` SET `x`=%f,`y`=%f,`z`=%f,`a`=%f,`vw`=%d,`interior`=%d",
        x, y, z, a, vw, interior);
    mysql_tquery(g_SQL, query);

    SetPlayerPos(playerid, x + 1.0, y, z);
    SendStaffMessage(X11_YELLOW, ""RED"%s "WHITE"placed the Paintball actor.", GetAdminName(playerid));
    return 1;
}

CMD:removepaintball(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    if(!IsValidDynamicActor(g_PBActor))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "No Paintball actor exists.");

    DestroyDynamicActor(g_PBActor);
    g_PBActor = STREAMER_TAG_ACTOR:INVALID_STREAMER_ID;
    if(IsValidDynamic3DTextLabel(g_PBLabel))
    {
        DestroyDynamic3DTextLabel(g_PBLabel);
        g_PBLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    }
    mysql_tquery(g_SQL, "DELETE FROM `paintball_actor`");
    SendStaffMessage(X11_YELLOW, ""RED"%s "WHITE"removed the Paintball actor.", GetAdminName(playerid));
    return 1;
}
