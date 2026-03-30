#include <YSI\y_hooks>

#define COLOR_HELPER_CHAT   0x42F4EEFF
#define COLOR_HELPER_MSG    0x00BFFFFF
#define COLOR_NEWBIE        0x00BFFFFF
#define HELPER_CHAT_MAX_LEN 100

#define DCLOG_CH_HELPERLOG   "1484994700166299831"
new helperMOTD[128];
static DCC_Channel:s_HelperLog;


GetHelperRank(playerid)
{
    new string[24];
    switch(AccountData[playerid][pHelper])
    {
        case 1: string = "Junior Helper";
        case 2: string = "General Helper";
        case 3: string = "Senior Helper";
        case 4: string = "Head Helper";
        default: string = "None";
    }
    return string;
}

Helper_Broadcast(color, const msg[])
{
    foreach(new i : Player)
    {
        if (AccountData[i][IsLoggedIn] && (AccountData[i][pHelper] > 0 || AccountData[i][pAdmin] > 0) && !AccountData[i][pToggleHelper])
            SendClientMessage(i, color, msg);
    }
}

Helper_DoReturn(playerid)
{
    SetPlayerHealth(playerid, AccountData[playerid][pHelperSavedHP]);
    SetPlayerArmour(playerid, AccountData[playerid][pHelperSavedArmour]);
    SetPlayerPos(playerid, AccountData[playerid][pHelperSavedX], AccountData[playerid][pHelperSavedY], AccountData[playerid][pHelperSavedZ]);
    SetPlayerFacingAngle(playerid, AccountData[playerid][pHelperSavedA]);
    SetPlayerInterior(playerid, AccountData[playerid][pHelperSavedInt]);
    SetPlayerVirtualWorld(playerid, AccountData[playerid][pHelperSavedWorld]);
    SetCameraBehindPlayer(playerid);
    AccountData[playerid][pAcceptedHelp] = 0;
    SendClientMessage(playerid, COLOR_WHITE, "** You were returned to your previous position.");
}

hook OnGameModeInit()
{
    s_HelperLog = DCC_FindChannelById(DCLOG_CH_HELPERLOG);
    return 1;
}

forward UnfreezeNewbie(playerid);
public  UnfreezeNewbie(playerid)
{
    TogglePlayerControllable(playerid, 1);
}

forward OnHelperListResult(playerid);
public  OnHelperListResult(playerid)
{
    new rows = cache_num_rows();
    if (!rows)
        return SendClientMessage(playerid, COLOR_GREY, "[Helpers] No helpers found in the database.");

    SendClientMessage(playerid, COLOR_YELLOW, "[Helper Roster]:");
    for (new i = 0; i < rows; i++)
    {
        new hname[MAX_PLAYER_NAME], lastlogin[50], rankStr[24];
        new hlevel;
        cache_get_value_name_int(i, "Char_HelperLevel", hlevel);
        cache_get_value_name(i, "Char_Name", hname);
        cache_get_value_name(i, "Char_LastLogin", lastlogin);
        switch(hlevel)
        {
            case 1: rankStr = "Junior Helper";
            case 2: rankStr = "General Helper";
            case 3: rankStr = "Senior Helper";
            case 4: rankStr = "Head Helper";
            default: rankStr = "Unknown";
        }
        SendClientMessageEx(playerid, COLOR_WHITE, " %s — %s (Last login: %s)", hname, rankStr, lastlogin);
    }
    return 1;
}

forward OnSetHelperLevelResult(playerid, username[], level);
public  OnSetHelperLevelResult(playerid, username[], level)
{
    if (!cache_num_rows())
        return SendClientMessage(playerid, COLOR_RED, "[Helper] That character does not exist.");

    new curLevel;
    cache_get_value_name_int(0, "Char_HelperLevel", curLevel);
    if (AccountData[playerid][pAdmin] < 6 && curLevel > AccountData[playerid][pHelper] && level < curLevel)
        return SendClientMessage(playerid, COLOR_RED, "[Helper] That player has a higher level than you and cannot be demoted.");

    new query[220];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_HelperLevel`=%d WHERE `Char_Name`='%e'", level, username);
    mysql_tquery(g_SQL, query);

    SendStaffMessage(X11_YELLOW, "[Helper] %s offline set %s's helper level to %d.", AccountData[playerid][pAdminname], username, level);
    if (s_HelperLog) {
        new logStr[160];
        format(logStr, sizeof(logStr), "%s offline set %s's helper level to %d.", AccountData[playerid][pAdminname], username, level);
        DCC_SendChannelMessage(s_HelperLog, logStr);
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if (dialogid == DIALOG_NEWBWELCOME)
    {
        if (response)
        {
            new count;
            foreach(new i : Player) if (AccountData[i][pHelper] > 0 && AccountData[i][pSpawned]) count++;

            if (count > 0)
            {
                format(AccountData[playerid][pHelpRequest], 128, "Show me around, I am new here.");
                new bcast[200];
                format(bcast, sizeof(bcast), "** Help Request: New Player %s [%d] is requesting a helper to show them around. **", AccountData[playerid][pName], playerid);
                Helper_Broadcast(COLOR_HELPER_MSG, bcast);
                AccountData[playerid][pHelperLastRequest] = gettime();
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Your help request was sent to all online helpers.");
            }
            else
            {
                ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "No Helpers Online",
                    "Unfortunately there are no helpers online right now.\nTry /newbie — the community can help with basic questions!", "OK", "");
            }
        }
        return 1;
    }

    if (dialogid == DIALOG_NEWBIE)
    {
        if (response)
        {
            if (isnull(inputtext)) return SendClientMessage(playerid, COLOR_RED, "[Newbie] You cannot send an empty question!"), 1;
            if (strlen(inputtext) > 110) return SendClientMessage(playerid, COLOR_RED, "[Newbie] That message is too long!"), 1;

            if (AccountData[playerid][pAdmin] < 2 && AccountData[playerid][pHelper] == 0)
                AccountData[playerid][pHelperLastNewbie] = gettime();

            SetPVarInt(playerid, "HelperSendQuestion", 1);
            SetPVarString(playerid, "HelperQuestion", inputtext);

            new bcast[200];
            format(bcast, sizeof(bcast), "[Newbie] Question from %s [%d]: %s | /nanswer [id] [answer]", AccountData[playerid][pName], playerid, inputtext);
            Helper_Broadcast(COLOR_NEWBIE, bcast);
            SendClientMessage(playerid, COLOR_WHITE, "[Newbie] Your question was submitted. A helper will reply shortly.");
        }
        return 1;
    }
    return 0;
}


CMD:gethelp(playerid, params[])     return callcmd::helpme(playerid, params);
CMD:requesthelp(playerid, params[]) return callcmd::helpme(playerid, params);
CMD:helpme(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/helpme [your question]");
    if (AccountData[playerid][pHelper] > 0)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are a helper and cannot use this command.");
    if (AccountData[playerid][pHelperHelpMuted])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are muted from submitting help requests.");
    if (gettime() - AccountData[playerid][pHelperLastRequest] < 30)
        return SendClientMessageEx(playerid, COLOR_RED, "[Helper] Please wait %d more seconds before submitting another request.",
            30 - (gettime() - AccountData[playerid][pHelperLastRequest]));

    format(AccountData[playerid][pHelpRequest], 128, "%s", params);
    new bcast[200];
    format(bcast, sizeof(bcast), "** Help Request from %s [%d]: %s **", AccountData[playerid][pName], playerid, params);
    Helper_Broadcast(COLOR_HELPER_MSG, bcast);
    AccountData[playerid][pHelperLastRequest] = gettime();
    ShowTDN(playerid, NOTIFICATION_SUKSES, "Your help request was sent to all online helpers.");
    return 1;
}

CMD:newb(playerid, params[]) return callcmd::newbie(playerid, params);
CMD:n(playerid, params[])    return callcmd::newbie(playerid, params);
CMD:newbie(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelperNewbieMuted])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are muted from the newbie chat.");
    if (AccountData[playerid][pToggleNewbie])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have newbie chat toggled off. Use /tognewbie to enable it.");
    if (gettime() - AccountData[playerid][pHelperLastNewbie] < 30)
        return SendClientMessageEx(playerid, COLOR_RED, "[Newbie] Please wait %d more seconds.",
            30 - (gettime() - AccountData[playerid][pHelperLastNewbie]));

    ShowPlayerDialog(playerid, DIALOG_NEWBIE, DIALOG_STYLE_INPUT, "Ask a Question",
        "Type your question below.\nOnly server/game-related questions will be answered.", "Send", "Cancel");
    return 1;
}

CMD:tognewbie(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (!AccountData[playerid][pToggleNewbie]) {
        AccountData[playerid][pToggleNewbie] = 1;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Newbie chat hidden.");
    } else {
        AccountData[playerid][pToggleNewbie] = 0;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Newbie chat enabled.");
    }
    return 1;
}

CMD:helpers(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    SendClientMessage(playerid, COLOR_YELLOW, "[Helpers Online]:");
    new found;
    foreach(new i : Player)
    {
        if (AccountData[i][pHelper] > 0 && AccountData[i][pSpawned])
        {
            if (AccountData[playerid][pAdmin] > 0 || AccountData[playerid][pHelper] > 0)
                SendClientMessageEx(playerid, COLOR_WHITE, " [%d] %s %s | Requests: %d | Newbies: %d",
                    i, GetHelperRank(i), AccountData[i][pName], AccountData[i][pHelperRequests], AccountData[i][pHelperNewbies]);
            else
                SendClientMessageEx(playerid, COLOR_WHITE, " [%d] %s %s", i, GetHelperRank(i), AccountData[i][pName]);
            found++;
        }
    }
    if (!found) SendClientMessage(playerid, COLOR_GREY, " No helpers are currently online.");
    return 1;
}


CMD:listhelp(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);

    SendClientMessage(playerid, COLOR_YELLOW, "[Pending Help Requests]:");
    new found;
    foreach(new i : Player)
    {
        if (!isnull(AccountData[i][pHelpRequest])) {
            SendClientMessageEx(playerid, COLOR_WHITE, " %s [%d]: %s", AccountData[i][pName], i, AccountData[i][pHelpRequest]);
            found++;
        }
    }
    if (!found) SendClientMessage(playerid, COLOR_GREY, " No pending help requests.");
    SendClientMessage(playerid, COLOR_HELPER_MSG, " /accepthelp [id] | /denyhelp [id] | /answerhelp [id] [msg]");
    return 1;
}

CMD:accepthelp(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);

    new targetid;
    if (sscanf(params, "u", targetid))     return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/accepthelp [ID]");
    if (!IsPlayerConnected(targetid))      return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");
    if (!AccountData[targetid][pSpawned])  return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has not spawned yet.");
    if (isnull(AccountData[targetid][pHelpRequest]))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no pending help request.");

    if (!AccountData[playerid][pAcceptedHelp])
    {
        GetPlayerPos(playerid, AccountData[playerid][pHelperSavedX], AccountData[playerid][pHelperSavedY], AccountData[playerid][pHelperSavedZ]);
        GetPlayerFacingAngle(playerid, AccountData[playerid][pHelperSavedA]);
        GetPlayerHealth(playerid, AccountData[playerid][pHelperSavedHP]);
        GetPlayerArmour(playerid, AccountData[playerid][pHelperSavedArmour]);
        AccountData[playerid][pHelperSavedInt]   = GetPlayerInterior(playerid);
        AccountData[playerid][pHelperSavedWorld] = GetPlayerVirtualWorld(playerid);
    }

    new Float:tx, Float:ty, Float:tz;
    GetPlayerPos(targetid, tx, ty, tz);
    SetPlayerPos(playerid, tx, ty, tz);
    SetPlayerInterior(playerid, GetPlayerInterior(targetid));
    SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(targetid));
    SetCameraBehindPlayer(playerid);

    SetPlayerHealth(playerid, 32767.0);

    TogglePlayerControllable(targetid, 0);
    SetTimerEx("UnfreezeNewbie", 5000, false, "i", targetid);

    AccountData[playerid][pAcceptedHelp] = 1;
    AccountData[playerid][pHelperRequests]++;
    AccountData[targetid][pHelpRequest][0] = EOS;

    new query[150];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_HelperRequests`=%d WHERE `pID`=%d",
        AccountData[playerid][pHelperRequests], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, query);

    SendClientMessageEx(playerid, COLOR_WHITE, "** You accepted %s's help request. Use /hreturn to go back to your position.", AccountData[targetid][pName]);
    SendClientMessageEx(targetid, COLOR_YELLOW, "** %s has accepted your help request and is now assisting you.", AccountData[playerid][pName]);

    new bcast[180];
    format(bcast, sizeof(bcast), "[Helper] %s accepted %s's help request.", AccountData[playerid][pName], AccountData[targetid][pName]);
    Helper_Broadcast(COLOR_RED, bcast);
    return 1;
}

CMD:denyhelp(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);

    new targetid;
    if (sscanf(params, "u", targetid))  return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/denyhelp [ID]");
    if (!IsPlayerConnected(targetid))   return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");
    if (isnull(AccountData[targetid][pHelpRequest]))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no pending help request.");

    AccountData[targetid][pHelpRequest][0] = EOS;
    SendClientMessageEx(playerid, COLOR_WHITE, "** You denied %s's help request.", AccountData[targetid][pName]);
    SendClientMessageEx(targetid, COLOR_RED,   "** %s has denied your help request.", AccountData[playerid][pName]);

    new bcast[180];
    format(bcast, sizeof(bcast), "[Helper] %s denied %s's help request.", AccountData[playerid][pName], AccountData[targetid][pName]);
    Helper_Broadcast(COLOR_RED, bcast);
    return 1;
}

CMD:answerhelp(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);

    new targetid, msg[128];
    if (sscanf(params, "us[128]", targetid, msg)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/answerhelp [ID] [message]");
    if (!IsPlayerConnected(targetid))             return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");
    if (isnull(AccountData[targetid][pHelpRequest]))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no pending help request.");

    AccountData[playerid][pHelperRequests]++;
    AccountData[targetid][pHelpRequest][0] = EOS;

    new query[150];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_HelperRequests`=%d WHERE `pID`=%d",
        AccountData[playerid][pHelperRequests], AccountData[playerid][pID]);
    mysql_tquery(g_SQL, query);

    if (strlen(msg) > HELPER_CHAT_MAX_LEN) {
        SendClientMessageEx(targetid, COLOR_YELLOW, "** Answer from %s: %.*s...", AccountData[playerid][pName], HELPER_CHAT_MAX_LEN, msg);
        SendClientMessageEx(targetid, COLOR_YELLOW, "** (continued) ...%s", msg[HELPER_CHAT_MAX_LEN]);
    } else
        SendClientMessageEx(targetid, COLOR_YELLOW, "** Answer from %s: %s", AccountData[playerid][pName], msg);

    new bcast[180];
    format(bcast, sizeof(bcast), "[Helper] %s answered %s's help request.", AccountData[playerid][pName], AccountData[targetid][pName]);
    Helper_Broadcast(COLOR_RED, bcast);
    return 1;
}

CMD:sta(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);

    new targetid;
    if (sscanf(params, "u", targetid))  return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sta [ID] — escalate request to admins");
    if (!IsPlayerConnected(targetid))   return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");
    if (isnull(AccountData[targetid][pHelpRequest]))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has no pending help request.");

    Report_Add(targetid, AccountData[targetid][pHelpRequest]);
    AccountData[targetid][pHelpRequest][0] = EOS;

    SendClientMessageEx(playerid, COLOR_WHITE,  "** You escalated %s's request to the admin team.", AccountData[targetid][pName]);
    SendClientMessageEx(targetid, COLOR_HELPER_MSG, "** %s has escalated your request to the admins.", AccountData[playerid][pName]);
    return 1;
}

CMD:helpreturn(playerid, params[]) return callcmd::hreturn(playerid, params);
CMD:hreturn(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);
    if (!AccountData[playerid][pAcceptedHelp])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not accepted any help request.");
    Helper_DoReturn(playerid);
    return 1;
}

CMD:c(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1 && AccountData[playerid][pAdmin] < 1) return PermissionError(playerid);
    if (isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/c [message]");
    if (AccountData[playerid][pToggleHelper])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You have helper chat toggled off. Use /togglehelper to enable it.");

    new line[200];
    if (strlen(params) > HELPER_CHAT_MAX_LEN) {
        format(line, sizeof(line), "* [HC] %s %s: %.*s...", GetStaffRank(playerid), AccountData[playerid][pName], HELPER_CHAT_MAX_LEN, params);
        Helper_Broadcast(COLOR_HELPER_CHAT, line);
        format(line, sizeof(line), "* [HC] %s: ...%s", AccountData[playerid][pName], params[HELPER_CHAT_MAX_LEN]);
        Helper_Broadcast(COLOR_HELPER_CHAT, line);
    } else {
        format(line, sizeof(line), "* [HC] %s %s: %s", GetStaffRank(playerid), AccountData[playerid][pName], params);
        Helper_Broadcast(COLOR_HELPER_CHAT, line);
    }

    return 1;
}

CMD:togglehelper(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);
    if (!AccountData[playerid][pToggleHelper]) {
        AccountData[playerid][pToggleHelper] = 1;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Helper chat hidden.");
    } else {
        AccountData[playerid][pToggleHelper] = 0;
        ShowTDN(playerid, NOTIFICATION_SUKSES, "Helper chat enabled.");
    }
    return 1;
}

CMD:hh(playerid, params[])    return callcmd::helperhelp(playerid, params);
CMD:hhelp(playerid, params[]) return callcmd::helperhelp(playerid, params);
CMD:helperhelp(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1) return PermissionError(playerid);
    if (AccountData[playerid][pHelper] >= 1)
        SendClientMessage(playerid, COLOR_HELPER_MSG, "[Junior+] /listhelp, /accepthelp, /denyhelp, /answerhelp, /sta, /hreturn, /c, /helpers");
    if (AccountData[playerid][pHelper] >= 2)
        SendClientMessage(playerid, COLOR_HELPER_MSG, "[General+] /nmute, /hmute, /nanswer");
    if (AccountData[playerid][pHelper] >= 3)
        SendClientMessage(playerid, COLOR_HELPER_MSG, "[Senior+] /olisthelpers, /checknewbies");
    if (AccountData[playerid][pHelper] >= 4)
        SendClientMessage(playerid, COLOR_HELPER_MSG, "[Head+] /makehelper, /omakehelper, /sethelpmotd");
    return 1;
}


CMD:na(playerid, params[]) return callcmd::nanswer(playerid, params);
CMD:nanswer(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pHelper] < 1 && AccountData[playerid][pAdmin] < 2) return PermissionError(playerid);

    new targetid, answer[128];
    if (sscanf(params, "us[128]", targetid, answer)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/nanswer [ID] [answer]");
    if (!IsPlayerConnected(targetid))               return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");
    if (!GetPVarInt(targetid, "HelperSendQuestion")) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not waiting for a newbie answer.");

    new question[128];
    GetPVarString(targetid, "HelperQuestion", question, sizeof(question));

    if (AccountData[playerid][pHelper] == 1 && AccountData[playerid][pAdmin] < 2)
    {
        AccountData[playerid][pHelperNewbies]++;
        new query[150];
        mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_HelperNewbies`=%d WHERE `pID`=%d",
            AccountData[playerid][pHelperNewbies], AccountData[playerid][pID]);
        mysql_tquery(g_SQL, query);
    }

    foreach(new i : Player)
    {
        if (!AccountData[i][pToggleNewbie]) {
            SendClientMessageEx(i, COLOR_NEWBIE, "[Newbie] Q | %s: %s", AccountData[targetid][pName], question);
            SendClientMessageEx(i, COLOR_NEWBIE, "[Newbie] A | %s: %s", AccountData[playerid][pName], answer);
        }
    }
    SendClientMessageEx(targetid, COLOR_HELPER_MSG, "* %s has answered your question.", AccountData[playerid][pName]);
    DeletePVar(targetid, "HelperSendQuestion");
    DeletePVar(targetid, "HelperQuestion");
    return 1;
}

CMD:nmute(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 2 && AccountData[playerid][pHelper] < 2) return PermissionError(playerid);

    new targetid;
    if (sscanf(params, "u", targetid))  return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/nmute [ID]");
    if (!IsPlayerConnected(targetid))   return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");

    if (!AccountData[targetid][pHelperNewbieMuted]) {
        AccountData[targetid][pHelperNewbieMuted] = 1;
        SendStaffMessage(X11_YELLOW, "[Helper] %s muted %s from newbie chat.", AccountData[playerid][pAdminname], AccountData[targetid][pName]);
        SendClientMessageEx(targetid, COLOR_RED, "** You have been muted from newbie chat by %s.", AccountData[playerid][pAdminname]);
    } else {
        AccountData[targetid][pHelperNewbieMuted] = 0;
        SendStaffMessage(X11_YELLOW, "[Helper] %s unmuted %s from newbie chat.", AccountData[playerid][pAdminname], AccountData[targetid][pName]);
        SendClientMessageEx(targetid, COLOR_YELLOW, "** You have been unmuted from newbie chat by %s.", AccountData[playerid][pAdminname]);
    }
    return 1;
}

CMD:hmute(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 2 && AccountData[playerid][pHelper] < 2) return PermissionError(playerid);

    new targetid;
    if (sscanf(params, "u", targetid))  return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/hmute [ID]");
    if (!IsPlayerConnected(targetid))   return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");

    if (!AccountData[targetid][pHelperHelpMuted]) {
        AccountData[targetid][pHelperHelpMuted] = 1;
        SendStaffMessage(X11_YELLOW, "[Helper] %s muted %s from help requests.", AccountData[playerid][pAdminname], AccountData[targetid][pName]);
        SendClientMessageEx(targetid, COLOR_RED, "** You have been muted from help requests by %s.", AccountData[playerid][pAdminname]);
    } else {
        AccountData[targetid][pHelperHelpMuted] = 0;
        SendStaffMessage(X11_YELLOW, "[Helper] %s unmuted %s from help requests.", AccountData[playerid][pAdminname], AccountData[targetid][pName]);
        SendClientMessageEx(targetid, COLOR_YELLOW, "** You have been unmuted from help requests by %s.", AccountData[playerid][pAdminname]);
    }
    return 1;
}


CMD:checknewbies(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pHelper] < 3) return PermissionError(playerid);

    new targetid;
    if (sscanf(params, "u", targetid))  return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/checknewbies [ID]");
    if (!IsPlayerConnected(targetid))   return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");

    SendClientMessageEx(playerid, COLOR_WHITE, "[Helper] %s (Lv.%d) has answered %d newbie questions and handled %d help requests.",
        AccountData[targetid][pName], AccountData[targetid][pLevel], AccountData[targetid][pHelperNewbies], AccountData[targetid][pHelperRequests]);
    return 1;
}

CMD:olisthelpers(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 6 && AccountData[playerid][pHelper] < 3) return PermissionError(playerid);

    mysql_tquery(g_SQL,
        "SELECT `Char_Name`, `Char_LastLogin`, `Char_HelperLevel` FROM `player_characters` WHERE `Char_HelperLevel` > 0 ORDER BY `Char_HelperLevel` DESC",
        "OnHelperListResult", "d", playerid);
    return 1;
}


CMD:makehelper(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 6 && AccountData[playerid][pHelper] < 4) return PermissionError(playerid);

    new targetid, level;
    if (sscanf(params, "ui", targetid, level)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/makehelper [ID] [level 0-4]");
    if (!IsPlayerConnected(targetid))          return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected.");
    if (!AccountData[targetid][IsLoggedIn])    return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has not logged in yet.");
    if (!(0 <= level <= 4))                    return ShowTDN(playerid, NOTIFICATION_ERROR, "Valid levels: 0 to 4.");
    if (AccountData[playerid][pAdmin] < 6 && AccountData[targetid][pHelper] > AccountData[playerid][pHelper] && level < AccountData[targetid][pHelper])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "That player has a higher helper level and cannot be demoted by you.");

    if (level == 0 && AccountData[targetid][pAcceptedHelp])
        Helper_DoReturn(targetid);

    AccountData[targetid][pHelper] = level;

    new query[150];
    mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_HelperLevel`=%d WHERE `pID`=%d",
        level, AccountData[targetid][pID]);
    mysql_tquery(g_SQL, query);

    SendStaffMessage(X11_YELLOW, "[Helper] %s set %s's helper level to %d (%s).",
        AccountData[playerid][pAdminname], AccountData[targetid][pName], level, GetHelperRank(targetid));
    SendClientMessageEx(playerid, COLOR_HELPER_MSG, "* You made %s a %s (level %d).", AccountData[targetid][pName], GetHelperRank(targetid), level);
    SendClientMessageEx(targetid, COLOR_HELPER_MSG, "* %s has made you a %s (level %d).", AccountData[playerid][pAdminname], GetHelperRank(targetid), level);

    if (s_HelperLog) {
        new logStr[160];
        format(logStr, sizeof(logStr), "%s set %s's helper level to %d (%s).",
            AccountData[playerid][pAdminname], AccountData[targetid][pName], level, GetHelperRank(targetid));
        DCC_SendChannelMessage(s_HelperLog, logStr);
    }
    return 1;
}

CMD:omakehelper(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 6 && AccountData[playerid][pHelper] < 4) return PermissionError(playerid);

    new username[MAX_PLAYER_NAME], level;
    if (sscanf(params, "s[24]i", username, level)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/omakehelper [name] [level 0-4]");
    if (!(0 <= level <= 4)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Valid levels: 0 to 4.");

    foreach(new i : Player)
    {
        if (AccountData[i][IsLoggedIn] && !strcmp(AccountData[i][pName], username, true))
            return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is online. Use /makehelper instead.");
    }

    new query[220];
    mysql_format(g_SQL, query, sizeof(query),
        "SELECT `Char_HelperLevel` FROM `player_characters` WHERE `Char_Name`='%e' LIMIT 1", username);
    mysql_tquery(g_SQL, query, "OnSetHelperLevelResult", "dsd", playerid, username, level);
    return 1;
}

CMD:sethelpmotd(playerid, params[])
{
    if (!SQL_IsCharacterLogged(playerid)) return 0;
    if (AccountData[playerid][pAdmin] < 6 && AccountData[playerid][pHelper] < 4) return PermissionError(playerid);
    if (isnull(params)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/sethelpmotd [message] — use 'none' to clear");

    if (!strcmp(params, "none", true)) {
        helperMOTD[0] = EOS;
        SendStaffMessage(X11_YELLOW, "[Helper] %s cleared the helper MOTD.", AccountData[playerid][pAdminname]);
    } else {
        format(helperMOTD, sizeof(helperMOTD), "%s", params);
        SendStaffMessage(X11_YELLOW, "[Helper] %s set the helper MOTD: %s", AccountData[playerid][pAdminname], helperMOTD);
    }
    return 1;
}
