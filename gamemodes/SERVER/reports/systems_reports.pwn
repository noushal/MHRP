#include <YSI\y_hooks>

//Enums
#define MAX_REPORTS (50)

enum reportData {
    bool:rExists,
    rType,
    rPlayer,
    rText[128 char]
};
new ReportData[MAX_REPORTS][reportData];

new ListReport[MAX_PLAYERS][MAX_REPORTS];
new ReportDelays[MAX_PLAYERS] = {0, ...};


Report_GetCount(playerid)
{
    new count;

    for (new i = 0; i != MAX_REPORTS; i ++)
    {
        if(ReportData[i][rExists] && ReportData[i][rPlayer] == playerid)
        {
			count++;
        }
    }
    return count;
}

Report_Count()
{
    new count;
    for(new i = 0; i != MAX_REPORTS; i ++) if(ReportData[i][rExists]){
        count++;
    }
    return count;
}

Report_Clear(playerid)
{
    for (new i = 0; i != MAX_REPORTS; i ++)
    {
        if(ReportData[i][rExists] && ReportData[i][rPlayer] == playerid)
        {
            Report_Remove(i);
        }
    }
}

Report_Add(playerid, const text[], type = 1)
{
    for (new i = 0; i != MAX_REPORTS; i ++)
    {
        if(!ReportData[i][rExists])
        {
            ReportData[i][rExists] = true;
            ReportData[i][rType] = type;
            ReportData[i][rPlayer] = playerid;

            strpack(ReportData[i][rText], text, 128 char);
            return i;
        }
    }
    return -1;
}

Report_Remove(reportid)
{
    if(reportid != -1 && ReportData[reportid][rExists] == true)
    {
        ReportData[reportid][rExists] = false;
        ReportData[reportid][rPlayer] = INVALID_PLAYER_ID;
    }
    return 1;
}

CMD:ar(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

    new reportid, text[128];
    if(sscanf(params, "ds[128]", reportid, text)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/ar [#Report ID] [Answer]");
    if(reportid < 0 || reportid >= MAX_REPORTS || !ReportData[reportid][rExists]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid #Report ID, use ~y~'/reports'~w~ to see the report list!");
    if(ReportData[reportid][rPlayer] == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "The report has expired, the player has left the city!");

    new targetid = ReportData[reportid][rPlayer];
    SendClientMessageEx(targetid, X11_RED, "[Report Answer]: "RED"%s"WHITE" has answered your report", AccountData[playerid][pAdminname]);
    SendClientMessageEx(targetid, -1, "~> %s", text);
    if(targetid != playerid) 
    {
        AccountData[playerid][aReceivedReports] ++;
    }
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has answered a report from "YELLOW"%s(%d)", AccountData[playerid][pAdminname], ReturnName(targetid), targetid);
    Report_Remove(reportid);
    return 1;
}

CMD:report(playerid, params[])
{
    new shstr[128], reportid = -1;
    if(sscanf(params, "s[128]", shstr)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/report [message]");
    if(Report_GetCount(playerid) >= 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already made a report, please wait for your report to be processed!");
    if(ReportDelays[playerid] >= gettime()) return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You must wait at least %d seconds!", ReportDelays[playerid] - gettime()));
    if((reportid = Report_Add(playerid, shstr)) != -1)
    {
        foreach(new i : Player) if (AccountData[i][IsLoggedIn] && AccountData[i][pTogAC]) if (AccountData[i][pAdmin] >= 1 || AccountData[i][pTheStars] >= 1)
        {
            SendClientMessageEx(i, X11_RED, "[Report #%d]:"WHITE" %s [%s] (%d)", reportid, ReturnName(playerid), AccountData[playerid][pUCP], playerid);
            SendClientMessageEx(i, -1, "~> %s", shstr);
        }
        ReportDelays[playerid] = gettime() + 350;
        Info(playerid, "Successfully sent the report, wait until your report is answered.");
        DCLog_Report(playerid, reportid, shstr);
    }
    else ShowTDN(playerid, NOTIFICATION_ERROR, "Report queue is full, please wait.");
    return 1;
}

CMD:reports(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 1 && AccountData[playerid][pTheStars] < 1) return PermissionError(playerid);

    new shstr[3046], frmtx[525], count = 0;
    format(shstr, sizeof(shstr), "#ID\tPlayer\tReported\n");
    for (new x = 0; x != MAX_REPORTS; x ++)
    {
        if(ReportData[x][rExists])
        {
            strunpack(frmtx, ReportData[x][rText]);

            format(shstr, sizeof(shstr), "%s#%d\t[%s] %s(%d)\t%.32s...\n", shstr, x, AccountData[ReportData[x][rPlayer]][pUCP], AccountData[ReportData[x][rPlayer]][pName], ReportData[x][rPlayer], frmtx);
            ListReport[playerid][count ++] = x;
        }
    }

    if(count == 0)
        Error(playerid, "There are no active reports at the moment!");
    else
        ShowPlayerDialog(playerid, DIALOG_REPORTS, DIALOG_STYLE_TABLIST_HEADERS, sprintf("Active Reports List ( "RED"%d Reports "WHITE")", Report_Count()), shstr, "Check", "Cancel");
    return 1;
}

CMD:clearreports(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

    new 
        count;
    
    for (new i = 0; i != MAX_REPORTS; i++)
    {
        if(ReportData[i][rExists]) {
            Report_Remove(i);
            count ++;
        }
    }
    if(!count)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no reports to delete!");
    
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has deleted all reports on the server.", GetAdminName(playerid));
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_REPORTS)
    {
        if(response)
        {
            new reportid = ListReport[playerid][listitem], frmxt[525], shstr[598];
            if(!ReportData[reportid][rExists]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid #Report ID, use ~y~'/reports'~w~ to see the report list!");

            strunpack(frmxt, ReportData[reportid][rText]);
            format(shstr, sizeof(shstr), ""WHITE"Player Detail: "PINK1"%s [%s] (%d)\n"WHITE"Reports: "YELLOW"%s\n"WHITE"Answer: "LIGHTGREEN"(Input Below)", 
            ReturnName(ReportData[reportid][rPlayer]), AccountData[ReportData[reportid][rPlayer]][pUCP], ReportData[reportid][rPlayer], frmxt);
            ShowPlayerDialog(playerid, DIALOG_REPORTSREPLY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Answer Report", shstr, "Answer", "Cancel");

            SetPVarInt(playerid, "ReportListitemID", reportid);
        }
        else return 0;
    }
    else if(dialogid == DIALOG_REPORTSREPLY)
    {
        if(response)
        {
            new reportid = GetPVarInt(playerid, "ReportListitemID"), shstr[598], frmxt[525];

            if(!ReportData[reportid][rExists]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid #Report ID, use ~y~'/reports'~w~ to see the report list!");
            if(isnull(inputtext))
            {
                format(shstr, sizeof(shstr), ""RED"Error:"WHITE" Cannot be empty!\n"WHITE"Player Detail: "PINK1"%s [%s] (%d)\n"WHITE"Reports: "YELLOW"%s\n"WHITE"Answer: "LIGHTGREEN"(Input Below)", 
                ReturnName(ReportData[reportid][rPlayer]), AccountData[ReportData[reportid][rPlayer]][pUCP], ReportData[reportid][rPlayer], frmxt);
                return ShowPlayerDialog(playerid, DIALOG_REPORTSREPLY, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Answer Report", shstr, "Answer", "Cancel");
            }

            new targetid = ReportData[reportid][rPlayer];
            SendClientMessageEx(targetid, X11_RED, "[Report Answer]: "RED"%s"WHITE" has answered your report", AccountData[playerid][pAdminname]);
            SendClientMessageEx(targetid, -1, "~> %s", inputtext);
            if(ReportData[reportid][rPlayer] != playerid) AccountData[playerid][aReceivedReports] ++;
            SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has answered a report from "YELLOW"%s(%d)", AccountData[playerid][pAdminname], AccountData[ReportData[reportid][rPlayer]][pName], ReportData[reportid][rPlayer]);
            Report_Remove(reportid);
            SetPVarInt(playerid, "ReportListitemID", -1);
        }
        else 
        {
            callcmd::reports(playerid, "\1");
            SetPVarInt(playerid, "ReportListitemID", -1);
        }
    }
    return 1;
}

ptask Player_ResetAsk[1000](playerid)
{
    if(!AccountData[playerid][IsLoggedIn])
        return 0;
    
    if(Report_GetCount(playerid) >= 1 && ReportDelays[playerid] <= gettime())
    {
        Report_Clear(playerid);
        SendClientMessage(playerid, X11_DARKORANGE, "<!> Your report was not processed, you can use the "YELLOW"'/report'"DARKORANGE" command again.");
    }

    if(Ask_GetCount(playerid) >= 1 && AccountData[playerid][pAskTime] <= gettime())
    {
        Ask_Clear(playerid);
        SendClientMessage(playerid, X11_DARKORANGE, "<!> Your question was not answered, you can use the "YELLOW"'/ask'"DARKORANGE" command again.");
    }
    return 1;
}
