#define DCLOG_CH_BANK       "1455574242140749864"
#define DCLOG_CH_ATM        "1455574304526958723"
#define DCLOG_CH_REPORT     "1484994426995605634"
#define DCLOG_CH_LOGIN      "1484994478845591623"
#define DCLOG_CH_ADMINCMD   "1484994700166299831"
#define DCLOG_CH_ALLCMD     "1484995031134896198"
#define DCLOG_CH_GCHAT      "1484995619616718888"
#define DCLOG_CH_WARCHAT    "1484995619616718888"
#define DCLOG_CH_FBCHAT     "1484995619616718888"
#define DCLOG_CH_COORDS     "1455574173962469459"

static stock _DCLog_Timestamp(dest[], size = sizeof(dest))
{
    new y, mo, d, h, mi, s;
    getdate(y, mo, d);
    gettime(h, mi, s);
    format(dest, size, "%02d/%02d/%04d %02d:%02d:%02d", d, mo, y, h, mi, s);
}

static stock _DCLog_Send(const channelid[], DCC_Embed:emb)
{
    new DCC_Channel:ch = DCC_FindChannelById(channelid);
    if (!ch) { DCC_DeleteEmbed(emb); return 0; }
    DCC_SendChannelEmbedMessage(ch, emb);
    DCC_DeleteEmbed(emb);
    return 1;
}

stock DCLog_BankTransfer(playerid, const toName[], amount)
{
    new ts[24], amtBuf[32], balBuf[32], idBuf[8];
    _DCLog_Timestamp(ts);
    format(amtBuf, sizeof(amtBuf), "$%s", FormatMoney(amount));
    format(balBuf, sizeof(balBuf), "$%s", FormatMoney(AccountData[playerid][pBankMoney]));
    format(idBuf,  sizeof(idBuf),  "%d",  playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":arrows_counterclockwise: Bank Transfer", "", "", "", 0x2ECC71, ts);
    DCC_AddEmbedField(emb, "From",          AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",            idBuf,                        true);
    DCC_AddEmbedField(emb, "To",            toName,                       true);
    DCC_AddEmbedField(emb, "Amount",        amtBuf,                       true);
    DCC_AddEmbedField(emb, "Balance After", balBuf,                       true);
    DCC_AddEmbedField(emb, "IP",            ReturnIP(playerid),           true);
    _DCLog_Send(DCLOG_CH_BANK, emb);
}

stock DCLog_BankDeposit(playerid, amount)
{
    new ts[24], amtBuf[32], balBuf[32], idBuf[8];
    _DCLog_Timestamp(ts);
    format(amtBuf, sizeof(amtBuf), "$%s", FormatMoney(amount));
    format(balBuf, sizeof(balBuf), "$%s", FormatMoney(AccountData[playerid][pBankMoney]));
    format(idBuf,  sizeof(idBuf),  "%d",  playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":inbox_tray: Bank Deposit", "", "", "", 0x27AE60, ts);
    DCC_AddEmbedField(emb, "Player",        AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",            idBuf,                        true);
    DCC_AddEmbedField(emb, "Amount",        amtBuf,                       true);
    DCC_AddEmbedField(emb, "Balance After", balBuf,                       true);
    DCC_AddEmbedField(emb, "IP",            ReturnIP(playerid),           true);
    _DCLog_Send(DCLOG_CH_BANK, emb);
}

stock DCLog_BankWithdraw(playerid, amount)
{
    new ts[24], amtBuf[32], balBuf[32], idBuf[8];
    _DCLog_Timestamp(ts);
    format(amtBuf, sizeof(amtBuf), "$%s", FormatMoney(amount));
    format(balBuf, sizeof(balBuf), "$%s", FormatMoney(AccountData[playerid][pBankMoney]));
    format(idBuf,  sizeof(idBuf),  "%d",  playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":outbox_tray: Bank Withdraw", "", "", "", 0xE74C3C, ts);
    DCC_AddEmbedField(emb, "Player",        AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",            idBuf,                        true);
    DCC_AddEmbedField(emb, "Amount",        amtBuf,                       true);
    DCC_AddEmbedField(emb, "Balance After", balBuf,                       true);
    DCC_AddEmbedField(emb, "IP",            ReturnIP(playerid),           true);
    _DCLog_Send(DCLOG_CH_BANK, emb);
}

stock DCLog_ATMDeposit(playerid, amount)
{
    new ts[24], amtBuf[32], balBuf[32], idBuf[8];
    _DCLog_Timestamp(ts);
    format(amtBuf, sizeof(amtBuf), "$%s", FormatMoney(amount));
    format(balBuf, sizeof(balBuf), "$%s", FormatMoney(AccountData[playerid][pBankMoney]));
    format(idBuf,  sizeof(idBuf),  "%d",  playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":atm: ATM Deposit", "", "", "", 0x3498DB, ts);
    DCC_AddEmbedField(emb, "Player",        AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",            idBuf,                        true);
    DCC_AddEmbedField(emb, "Amount",        amtBuf,                       true);
    DCC_AddEmbedField(emb, "Balance After", balBuf,                       true);
    DCC_AddEmbedField(emb, "IP",            ReturnIP(playerid),           true);
    _DCLog_Send(DCLOG_CH_ATM, emb);
}

stock DCLog_ATMWithdraw(playerid, amount)
{
    new ts[24], amtBuf[32], balBuf[32], idBuf[8];
    _DCLog_Timestamp(ts);
    format(amtBuf, sizeof(amtBuf), "$%s", FormatMoney(amount));
    format(balBuf, sizeof(balBuf), "$%s", FormatMoney(AccountData[playerid][pBankMoney]));
    format(idBuf,  sizeof(idBuf),  "%d",  playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":atm: ATM Withdraw", "", "", "", 0xE67E22, ts);
    DCC_AddEmbedField(emb, "Player",        AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",            idBuf,                        true);
    DCC_AddEmbedField(emb, "Amount",        amtBuf,                       true);
    DCC_AddEmbedField(emb, "Balance After", balBuf,                       true);
    DCC_AddEmbedField(emb, "IP",            ReturnIP(playerid),           true);
    _DCLog_Send(DCLOG_CH_ATM, emb);
}

stock DCLog_Report(playerid, reportid, const message[])
{
    new ts[24], idBuf[8], ridBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf,  sizeof(idBuf),  "%d",  playerid);
    format(ridBuf, sizeof(ridBuf), "#%d", reportid);

    new DCC_Embed:emb = DCC_CreateEmbed(":warning: New Player Report", "", "", "", 0xE74C3C, ts);
    DCC_AddEmbedField(emb, "Report ID", ridBuf,                       true);
    DCC_AddEmbedField(emb, "Player",    AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",        idBuf,                        true);
    DCC_AddEmbedField(emb, "IP",        ReturnIP(playerid),           true);
    DCC_AddEmbedField(emb, "Message",   message,                      false);
    _DCLog_Send(DCLOG_CH_REPORT, emb);
}

stock DCLog_Login(playerid)
{
    new ts[24], idBuf[8], lvlBuf[8], famNameBuf[MAX_PLAYER_NAME];
    _DCLog_Timestamp(ts);
    format(idBuf,  sizeof(idBuf),  "%d", playerid);
    format(lvlBuf, sizeof(lvlBuf), "%d", AccountData[playerid][pLevel]);
    new fam = AccountData[playerid][pFamily];
    if (fam >= 0 && fam < MAX_FAMILIES) format(famNameBuf, sizeof(famNameBuf), "%s", FamData[fam][famName]);
    else format(famNameBuf, sizeof(famNameBuf), "None");

    new DCC_Embed:emb = DCC_CreateEmbed(":green_circle: Player Logged In", "", "", "", 0x2ECC71, ts);
    DCC_AddEmbedField(emb, "Name",    AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                        true);
    DCC_AddEmbedField(emb, "IP",      ReturnIP(playerid),           true);
    DCC_AddEmbedField(emb, "Level",   lvlBuf,                       true);
    DCC_AddEmbedField(emb, "Faction", GetFactName(playerid),        true);
    DCC_AddEmbedField(emb, "Gang",    famNameBuf,                   true);
    _DCLog_Send(DCLOG_CH_LOGIN, emb);
}

stock DCLog_Register(playerid)
{
    new ts[24], idBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf, sizeof(idBuf), "%d", playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":sparkles: New Character Registered", "", "", "", 0x9B59B6, ts);
    DCC_AddEmbedField(emb, "Name", AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",   idBuf,                        true);
    DCC_AddEmbedField(emb, "IP",   ReturnIP(playerid),           true);
    _DCLog_Send(DCLOG_CH_LOGIN, emb);
}

stock DCLog_Enter(playerid)
{
    new ts[24], idBuf[8], lvlBuf[8], factBuf[8], famBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf,   sizeof(idBuf),   "%d", playerid);
    format(lvlBuf,  sizeof(lvlBuf),  "%d", AccountData[playerid][pLevel]);
    format(factBuf, sizeof(factBuf), "%d", AccountData[playerid][pFaction]);
    format(famBuf,  sizeof(famBuf),  "%d", AccountData[playerid][pFamily]);

    new DCC_Embed:emb = DCC_CreateEmbed(":arrow_right: Player Entered Server", "", "", "", 0x1ABC9C, ts);
    DCC_AddEmbedField(emb, "Name",    AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                        true);
    DCC_AddEmbedField(emb, "IP",      ReturnIP(playerid),           true);
    DCC_AddEmbedField(emb, "Level",   lvlBuf,                       true);
    DCC_AddEmbedField(emb, "Faction", factBuf,                      true);
    DCC_AddEmbedField(emb, "Family",  famBuf,                       true);
    _DCLog_Send(DCLOG_CH_LOGIN, emb);
}

stock DCLog_Quit(playerid, reason)
{
    new ts[24], idBuf[8], lvlBuf[8], famNameBuf[MAX_PLAYER_NAME], reasonBuf[24];
    _DCLog_Timestamp(ts);
    format(idBuf,  sizeof(idBuf),  "%d", playerid);
    format(lvlBuf, sizeof(lvlBuf), "%d", AccountData[playerid][pLevel]);
    new fam = AccountData[playerid][pFamily];
    if (fam >= 0 && fam < MAX_FAMILIES) format(famNameBuf, sizeof(famNameBuf), "%s", FamData[fam][famName]);
    else format(famNameBuf, sizeof(famNameBuf), "None");
    switch (reason)
    {
        case 0: format(reasonBuf, sizeof(reasonBuf), "Timeout/Crash");
        case 1: format(reasonBuf, sizeof(reasonBuf), "Quit");
        case 2: format(reasonBuf, sizeof(reasonBuf), "Kicked/Banned");
        default: format(reasonBuf, sizeof(reasonBuf), "Unknown");
    }

    new DCC_Embed:emb = DCC_CreateEmbed(":red_circle: Player Logged Out", "", "", "", 0xE74C3C, ts);
    DCC_AddEmbedField(emb, "Name",    AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                        true);
    DCC_AddEmbedField(emb, "IP",      ReturnIP(playerid),           true);
    DCC_AddEmbedField(emb, "Level",   lvlBuf,                       true);
    DCC_AddEmbedField(emb, "Faction", GetFactName(playerid),        true);
    DCC_AddEmbedField(emb, "Gang",    famNameBuf,                   true);
    DCC_AddEmbedField(emb, "Reason",  reasonBuf,                    true);
    _DCLog_Send(DCLOG_CH_LOGIN, emb);
}

stock DCLog_AdminCmd(playerid, const cmd[], const params[])
{
    new ts[24], idBuf[8], cmdBuf[160];
    _DCLog_Timestamp(ts);
    format(idBuf,  sizeof(idBuf),  "%d",     playerid);
    format(cmdBuf, sizeof(cmdBuf), "/%s %s", cmd, params);

    new DCC_Embed:emb = DCC_CreateEmbed(":shield: Admin Command Used", "", "", "", 0xF39C12, ts);
    DCC_AddEmbedField(emb, "Admin",   AccountData[playerid][pAdminname], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                             true);
    DCC_AddEmbedField(emb, "Rank",    GetStaffRank(playerid),            true);
    DCC_AddEmbedField(emb, "IP",      ReturnIP(playerid),                true);
    DCC_AddEmbedField(emb, "Command", cmdBuf,                            false);
    _DCLog_Send(DCLOG_CH_ADMINCMD, emb);
}

stock DCLog_AllCmd(playerid, const cmd[], const params[])
{
    new ts[24], idBuf[8], cmdBuf[160];
    _DCLog_Timestamp(ts);
    format(idBuf,  sizeof(idBuf),  "%d",     playerid);
    format(cmdBuf, sizeof(cmdBuf), "/%s %s", cmd, params);

    new DCC_Embed:emb = DCC_CreateEmbed(":joystick: Command Used", "", "", "", 0x95A5A6, ts);
    DCC_AddEmbedField(emb, "Player",  AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                        true);
    DCC_AddEmbedField(emb, "IP",      ReturnIP(playerid),           true);
    DCC_AddEmbedField(emb, "Command", cmdBuf,                       false);
    _DCLog_Send(DCLOG_CH_ALLCMD, emb);
}

stock DCLog_GChat(playerid, const message[])
{
    new ts[24], idBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf, sizeof(idBuf), "%d", playerid);

    new DCC_Embed:emb = DCC_CreateEmbed(":globe_with_meridians: Global Chat", "", "", "", 0x1ABC9C, ts);
    DCC_AddEmbedField(emb, "Player",  AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                        true);
    DCC_AddEmbedField(emb, "Message", message,                      false);
    _DCLog_Send(DCLOG_CH_GCHAT, emb);
}

stock DCLog_WarChat(playerid, const chattype[], const message[], const groupname[] = "")
{
    new ts[24], idBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf, sizeof(idBuf), "%d", playerid);

    new grp[64];
    if (strlen(groupname) > 0) format(grp, sizeof(grp), "%s", groupname);
    else format(grp, sizeof(grp), "%s", GetFactName(playerid));

    new DCC_Embed:emb = DCC_CreateEmbed(":radio: Faction / War Chat", "", "", "", 0x9B59B6, ts);
    DCC_AddEmbedField(emb, "Type",    chattype,                     true);
    DCC_AddEmbedField(emb, "Player",  AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",      idBuf,                        true);
    DCC_AddEmbedField(emb, "Group",   grp,                          true);
    DCC_AddEmbedField(emb, "Message", message,                      false);
    _DCLog_Send(DCLOG_CH_WARCHAT, emb);
}

stock DCLog_FBChat(playerid, const message[])
{
    new ts[24], idBuf[8], famBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf,  sizeof(idBuf),  "%d", playerid);
    format(famBuf, sizeof(famBuf), "%d", AccountData[playerid][pFamily]);

    new DCC_Embed:emb = DCC_CreateEmbed(":busts_in_silhouette: Gang Chat", "", "", "", 0xE91E63, ts);
    DCC_AddEmbedField(emb, "Player",    AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",        idBuf,                        true);
    DCC_AddEmbedField(emb, "Family ID", famBuf,                       true);
    DCC_AddEmbedField(emb, "Message",   message,                      false);
    _DCLog_Send(DCLOG_CH_FBCHAT, emb);
}

stock DCLog_MyAngle(playerid, Float:x, Float:y, Float:z, Float:a)
{
    new ts[24], idBuf[8], xBuf[16], yBuf[16], zBuf[16], aBuf[16], intBuf[8], worldBuf[8];
    _DCLog_Timestamp(ts);
    format(idBuf,    sizeof(idBuf),    "%d",    playerid);
    format(xBuf,     sizeof(xBuf),     "%.4f",  x);
    format(yBuf,     sizeof(yBuf),     "%.4f",  y);
    format(zBuf,     sizeof(zBuf),     "%.4f",  z);
    format(aBuf,     sizeof(aBuf),     "%.4f",  a);
    format(intBuf,   sizeof(intBuf),   "%d",    GetPlayerInterior(playerid));
    format(worldBuf, sizeof(worldBuf), "%d",    GetPlayerVirtualWorld(playerid));

    new DCC_Embed:emb = DCC_CreateEmbed(":round_pushpin: Admin Coordinates", "", "", "", 0x9B59B6, ts);
    DCC_AddEmbedField(emb, "Admin",         AccountData[playerid][pName], true);
    DCC_AddEmbedField(emb, "ID",            idBuf,                        true);
    DCC_AddEmbedField(emb, "X",             xBuf,                         true);
    DCC_AddEmbedField(emb, "Y",             yBuf,                         true);
    DCC_AddEmbedField(emb, "Z",             zBuf,                         true);
    DCC_AddEmbedField(emb, "Angle",         aBuf,                         true);
    DCC_AddEmbedField(emb, "Interior",      intBuf,                       true);
    DCC_AddEmbedField(emb, "Virtual World", worldBuf,                     true);
    _DCLog_Send(DCLOG_CH_COORDS, emb);
}
