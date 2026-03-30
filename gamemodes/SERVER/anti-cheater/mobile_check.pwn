#include <YSI\y_hooks>

new bool:g_IsMobile[MAX_PLAYERS];
new bool:g_MobileChecked[MAX_PLAYERS];

stock bool:IsPlayerMobile(playerid)
{
    return g_IsMobile[playerid];
}

hook OnPlayerSpawn(playerid)
{
    if(!AccountData[playerid][IsLoggedIn])
    {
        g_IsMobile[playerid]      = false;
        g_MobileChecked[playerid] = false;
        return 1;
    }

    if(!g_MobileChecked[playerid])
    {
        g_MobileChecked[playerid] = true;
        new ver[24];
        GetPlayerVersion(playerid, ver, sizeof(ver));
        if(strfind(ver, "0.3", true) == 0 && strfind(ver, "-R", true) == -1)
        {
            g_IsMobile[playerid] = true;
            SendClientMessageEx(playerid, -1, ""YELLOW"[AC] "WHITE"Mobile client detected. Anticheat adjusted for mobile play.");
            foreach(new i : Player)
                if(AccountData[i][pAdmin] > 0)
                    SendClientMessageEx(i, -1, ""YELLOW"[AC] "WHITE"%s auto-detected as mobile (v: %s).", ReturnName(playerid), ver);
        }
    }
    return 1;
}

CMD:setmobile(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have permission.");

    new targetid, toggle;
    if(sscanf(params, "ud", targetid, toggle))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setmobile [playerid] [0/1]");

    if(!IsPlayerConnected(targetid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Player not found.");

    g_IsMobile[targetid]      = bool:toggle;
    g_MobileChecked[targetid] = true;
    SendClientMessageEx(playerid, -1, ""YELLOW"[AC] "WHITE"Set %s(%d) to %s mode.", ReturnName(targetid), targetid, toggle ? "mobile" : "PC");
    SendClientMessageEx(targetid, -1, ""YELLOW"[AC] "WHITE"An admin has set your mode to %s.", toggle ? "mobile" : "PC");
    return 1;
}
