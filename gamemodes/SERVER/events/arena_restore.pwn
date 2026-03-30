#include <YSI\y_hooks>

new bool:AR_Checked[MAX_PLAYERS];
new AR_RestoreRoom[MAX_PLAYERS]; // 1=custom room, 2=paintball

hook OnGameModeInitEx()
{
    static q[] = "CREATE TABLE IF NOT EXISTS `arena_restore` (`name` VARCHAR(24) NOT NULL PRIMARY KEY,`px` FLOAT NOT NULL, `py` FLOAT NOT NULL,`pz` FLOAT NOT NULL, `pa` FLOAT NOT NULL,`interior` INT NOT NULL DEFAULT 0,`vw` INT NOT NULL DEFAULT 0,`health` FLOAT NOT NULL DEFAULT 100.0,`armour` FLOAT NOT NULL DEFAULT 0.0,`w0` INT DEFAULT 0, `a0` INT DEFAULT 0,`w1` INT DEFAULT 0, `a1` INT DEFAULT 0,`w2` INT DEFAULT 0, `a2` INT DEFAULT 0,`w3` INT DEFAULT 0, `a3` INT DEFAULT 0,`w4` INT DEFAULT 0, `a4` INT DEFAULT 0,`w5` INT DEFAULT 0, `a5` INT DEFAULT 0,`w6` INT DEFAULT 0, `a6` INT DEFAULT 0,`w7` INT DEFAULT 0, `a7` INT DEFAULT 0,`w8` INT DEFAULT 0, `a8` INT DEFAULT 0,`w9` INT DEFAULT 0, `a9` INT DEFAULT 0,`w10` INT DEFAULT 0, `a10` INT DEFAULT 0,`w11` INT DEFAULT 0, `a11` INT DEFAULT 0,`w12` INT DEFAULT 0, `a12` INT DEFAULT 0, `isInRoom` TINYINT NOT NULL DEFAULT 0)";
    mysql_tquery(g_SQL, q, "", "");
    mysql_tquery(g_SQL, "ALTER TABLE `arena_restore` ADD COLUMN IF NOT EXISTS `isInRoom` TINYINT NOT NULL DEFAULT 0", "", "");
    return 1;
}

hook OnPlayerConnect(playerid)
{
    AR_Checked[playerid]     = false;
    AR_RestoreRoom[playerid] = 0;
    return 1;
}

hook OnPlayerSpawn(playerid)
{
    if(!AR_Checked[playerid] && AccountData[playerid][IsLoggedIn])
    {
        AR_Checked[playerid] = true;
        new query[128];
        mysql_format(g_SQL, query, sizeof(query),
            "SELECT * FROM `arena_restore` WHERE `name`='%e' LIMIT 1",
            AccountData[playerid][pName]);
        mysql_tquery(g_SQL, query, "AR_CheckRestore", "d", playerid);
    }
    return 1;
}

stock ArenaRestore_Clear(playerid)
{
    new query[96];
    mysql_format(g_SQL, query, sizeof(query),
        "DELETE FROM `arena_restore` WHERE `name`='%e'",
        AccountData[playerid][pName]);
    mysql_tquery(g_SQL, query);
}

forward AR_CheckRestore(playerid);
public AR_CheckRestore(playerid)
{
    if(!IsPlayerConnected(playerid) || !AccountData[playerid][IsLoggedIn]) return;
    if(!cache_num_rows()) return;

    new Float:px, Float:py, Float:pz, Float:pa;
    new interior, vw;
    new Float:hp, Float:ar;
    new isInRoom;
    cache_get_value_name_float(0, "px", px);
    cache_get_value_name_float(0, "py", py);
    cache_get_value_name_float(0, "pz", pz);
    cache_get_value_name_float(0, "pa", pa);
    cache_get_value_name_int(0, "interior", interior);
    cache_get_value_name_int(0, "vw", vw);
    cache_get_value_name_float(0, "health", hp);
    cache_get_value_name_float(0, "armour", ar);
    cache_get_value_name_int(0, "isInRoom", isInRoom);

    ResetPlayerWeapons(playerid);
    AccountData[playerid][pACTime] = gettime() + 3;
    for(new s = 0; s < 13; s++)
    {
        AccountData[playerid][pGuns][s] = 0;
        AccountData[playerid][pAmmo][s] = 0;
    }
    SetPlayerHealth(playerid, hp);
    SetPlayerArmour(playerid, ar);

    new colname[5], wid, ammo;
    for(new s = 0; s < 13; s++)
    {
        format(colname, sizeof(colname), "w%d", s);
        cache_get_value_name_int(0, colname, wid);
        format(colname, sizeof(colname), "a%d", s);
        cache_get_value_name_int(0, colname, ammo);
        if(wid > 0) GivePlayerWeaponEx(playerid, wid, ammo);
    }

    // Override AccountData position fields so TimersSpawn and any other
    // deferred reads use the pre-arena values instead of the paintball position.
    AccountData[playerid][pPosX]  = px;
    AccountData[playerid][pPosY]  = py;
    AccountData[playerid][pPosZ]  = pz;
    AccountData[playerid][pPosA]  = pa;
    AccountData[playerid][pInt]   = interior;
    AccountData[playerid][pWorld] = vw;

    // Kill the freeze timer queued by the login sequence (it would have TP'd
    // the player back to the paintball position stored in the players table).
    if(AccountData[playerid][pFreeze])
    {
        KillTimer(AccountData[playerid][pFreezeTimer]);
        AccountData[playerid][pFreeze] = 0;
        TogglePlayerControllable(playerid, true);
    }

    AR_RestoreRoom[playerid] = isInRoom;
    ArenaRestore_Clear(playerid);

    if(isInRoom == 1)
        SendClientMessageEx(playerid, -1,
            ""YELLOW"[!] "WHITE"You have been removed from the Custom Room as you disconnected from the server.");
    else if(isInRoom == 2)
        SendClientMessageEx(playerid, -1,
            ""YELLOW"[!] "WHITE"You have been removed from the Paintball Arena as you disconnected from the server.");
    else
        SendClientMessageEx(playerid, -1,
            ""YELLOW"[!] "WHITE"Your weapons and position have been restored from before you crashed.");

    // Re-issue SetPlayerPositionEx with the correct pre-arena position.
    // This kills any existing freeze timer internally and queues a fresh TP.
    SetPlayerPositionEx(playerid, px, py, pz, pa, 3000);
}
