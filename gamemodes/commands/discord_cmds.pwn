#define DCMD_PREFIX '!'
#include <discord-cmd>

#define DCCMD_CH_ADMIN      "1484994743732666459"
#define DCCMD_CH_WHITELIST  "1484994279741849831"

static s_Find_Channel;
static s_WH_Channel;
static s_WH_AdminName[DCC_USERNAME_SIZE];
static s_WH_CharName[MAX_PLAYER_NAME];
static DCC_Message:s_WH_Message = DCC_Message:0;

static stock bool:_IsAdminCh(DCC_Channel:ch)
{
    return ch == DCC_FindChannelById(DCCMD_CH_ADMIN);
}

static stock bool:_IsWLCh(DCC_Channel:ch)
{
    return ch == DCC_FindChannelById(DCCMD_CH_WHITELIST);
}

static stock _GetDCName(DCC_User:user, dest[DCC_USERNAME_SIZE])
{
    DCC_GetUserName(user, dest);
}

static stock _DCCmd_Timestamp(dest[], size = sizeof(dest))
{
    new y, mo, d, h, mi, s;
    getdate(y, mo, d);
    gettime(h, mi, s);
    format(dest, size, "%02d/%02d/%04d %02d:%02d:%02d", d, mo, y, h, mi, s);
}

static stock _GetJobName(job, dest[], size = 32)
{
    switch (job)
    {
        case JOB_BUS:          format(dest, size, "Bus Driver");
        case JOB_MINER:        format(dest, size, "Miner");
        case JOB_LUMBERJACK:   format(dest, size, "Lumberjack");
        case JOB_BUTCHER:      format(dest, size, "Butcher");
        case JOB_TAILOR:       format(dest, size, "Tailor");
        case JOB_OILMAN:       format(dest, size, "Oil Worker");
        case JOB_FISHERMAN:    format(dest, size, "Fisherman");
        case JOB_MILKER:       format(dest, size, "Milker");
        case JOB_FARMER:       format(dest, size, "Farmer");
        case JOB_KARGO:        format(dest, size, "Hauler");
        case JOB_RECYCLER:     format(dest, size, "Recycler");
        case JOB_DRIVER_MIXERS:format(dest, size, "Mixer Driver");
        case JOB_PORTER:       format(dest, size, "Porter");
        case JOB_BEEKEEPER:    format(dest, size, "Beekeeper");
        default:               format(dest, size, "Unemployed");
    }
}

static stock _DCCmd_AuditLog(DCC_User:user, const cmdFull[])
{
    new ts[24], adminName[DCC_USERNAME_SIZE];
    _DCCmd_Timestamp(ts);
    _GetDCName(user, adminName);

    new DCC_Channel:logCh = DCC_FindChannelById(DCCMD_CH_ADMIN);
    if (!logCh) return;

    new DCC_Embed:emb = DCC_CreateEmbed(":shield: Discord Admin Command", "", "", "", 0xF39C12, ts);
    DCC_AddEmbedField(emb, "Admin",   adminName, true);
    DCC_AddEmbedField(emb, "Command", cmdFull,   false);
    DCC_SendChannelEmbedMessage(logCh, emb);
    DCC_DeleteEmbed(emb);
}

DCMD:makeadmin(user, channel, params[])
{
    if (!_IsAdminCh(DCC_Channel:channel)) return 0;

    new name[MAX_PLAYER_NAME], level;
    if (sscanf(params, "s[24]d", name, level))
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Usage: `!makeadmin [name] [level 0-6]`");
        return 1;
    }
    if (level < 0 || level > 6)
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Level must be between **0** and **6**.");
        return 1;
    }

    new query[256];
    mysql_format(g_SQL, query, sizeof(query),
        "UPDATE `player_characters` SET `Char_Admin`=%d, `Char_AdminName`='%e' WHERE `Char_Name`='%e'",
        level, name, name);
    mysql_tquery(g_SQL, query);

    foreach(new i : Player)
    {
        if (!strcmp(AccountData[i][pName], name, true))
        {
            AccountData[i][pAdmin] = level;
            format(AccountData[i][pAdminname], MAX_PLAYER_NAME, name);
            SendClientMessageEx(i, -1, ""VERONADOT"[Discord] Your admin level has been set to %d.", level);
            break;
        }
    }

    new cmdFull[80];
    format(cmdFull, sizeof(cmdFull), "!makeadmin %s %d", name, level);
    _DCCmd_AuditLog(DCC_User:user, cmdFull);

    new ts[24], adminName[DCC_USERNAME_SIZE], lvlBuf[8];
    _DCCmd_Timestamp(ts);
    _GetDCName(DCC_User:user, adminName);
    format(lvlBuf, sizeof(lvlBuf), "%d", level);

    new DCC_Embed:emb = DCC_CreateEmbed(":shield: Admin Level Updated", "", "", "", 0xF39C12, ts);
    DCC_AddEmbedField(emb, "Player",    name,      true);
    DCC_AddEmbedField(emb, "New Level", lvlBuf,    true);
    DCC_AddEmbedField(emb, "Set By",    adminName, true);
    DCC_SendChannelEmbedMessage(DCC_Channel:channel, emb);
    DCC_DeleteEmbed(emb);
    return 1;
}

DCMD:ann(user, channel, params[])
{
    if (!_IsAdminCh(DCC_Channel:channel)) return 0;
    if (isnull(params))
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Usage: `!ann [message]`");
        return 1;
    }

    new adminName[DCC_USERNAME_SIZE];
    _GetDCName(DCC_User:user, adminName);

    ShowServerAnnouncement(params);

    new ts[24];
    _DCCmd_Timestamp(ts);
    new DCC_Embed:emb = DCC_CreateEmbed(":mega: Announcement Sent", "", "", "", 0x1ABC9C, ts);
    DCC_AddEmbedField(emb, "By",      adminName, true);
    DCC_AddEmbedField(emb, "Message", params,    false);
    DCC_SendChannelEmbedMessage(DCC_Channel:channel, emb);
    DCC_DeleteEmbed(emb);
    return 1;
}

DCMD:tp(user, channel, params[])
{
    if (!_IsAdminCh(DCC_Channel:channel)) return 0;

    new name[MAX_PLAYER_NAME];
    new Float:x, Float:y, Float:z;

    if (!sscanf(params, "s[24]fff", name, x, y, z))
    {
        // coords mode
    }
    else
    {
        new dest[8];
        if (sscanf(params, "s[24]s[8]", name, dest) || strcmp(dest, "mall", true))
        {
            DCC_SendChannelMessage(DCC_Channel:channel, ":x: Usage: `!tp [name] [x] [y] [z]` or `!tp [name] mall`");
            return 1;
        }
        x = 1129.3982; y = -1432.5464; z = 15.7969;
    }

    new bool:found = false;
    foreach(new i : Player)
    {
        if (!strcmp(AccountData[i][pName], name, true) && AccountData[i][pSpawned])
        {
            SetPlayerPos(i, x, y, z);
            SendClientMessageEx(i, -1, ""VERONADOT"[Discord] You have been teleported by an admin.");
            found = true;

            new ts[24], adminName[DCC_USERNAME_SIZE], coordBuf[48];
            _DCCmd_Timestamp(ts);
            _GetDCName(DCC_User:user, adminName);
            format(coordBuf, sizeof(coordBuf), "%.2f, %.2f, %.2f", x, y, z);

            new DCC_Embed:emb = DCC_CreateEmbed(":arrow_right: Player Teleported", "", "", "", 0x3498DB, ts);
            DCC_AddEmbedField(emb, "Player",  name,      true);
            DCC_AddEmbedField(emb, "To",      coordBuf,  true);
            DCC_AddEmbedField(emb, "By",      adminName, true);
            DCC_SendChannelEmbedMessage(DCC_Channel:channel, emb);
            DCC_DeleteEmbed(emb);
            break;
        }
    }

    if (!found)
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Player not found online or not spawned.");
    return 1;
}

DCMD:find(user, channel, params[])
{
    if (!_IsAdminCh(DCC_Channel:channel)) return 0;
    if (isnull(params))
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Usage: `!find [name]`");
        return 1;
    }

    foreach(new i : Player)
    {
        if (strfind(AccountData[i][pName], params, true) != -1)
        {
            new cmdFull[64];
            format(cmdFull, sizeof(cmdFull), "!find %s", params);
            _DCCmd_AuditLog(DCC_User:user, cmdFull);

            new ts[24];
            _DCCmd_Timestamp(ts);

            new idBuf[8], lvlBuf[8], pingBuf[8], adminBuf[8], wlBuf[4], vipBuf[4], warnBuf[8];
            new moneyBuf[32], bankBuf[32], jobName[32], gangNameBuf[MAX_PLAYER_NAME], genderStr[8];
            format(idBuf,    sizeof(idBuf),    "%d",  i);
            format(lvlBuf,   sizeof(lvlBuf),   "%d",  AccountData[i][pLevel]);
            format(pingBuf,  sizeof(pingBuf),  "%d",  GetPlayerPing(i));
            format(adminBuf, sizeof(adminBuf), "%d",  AccountData[i][pAdmin]);
            format(wlBuf,    sizeof(wlBuf),    "%s",  AccountData[i][pWhitelist] ? "Yes" : "No");
            format(vipBuf,   sizeof(vipBuf),   "%s",  AccountData[i][pVip] ? "Yes" : "No");
            format(warnBuf,  sizeof(warnBuf),  "%d",  AccountData[i][pWarn]);
            format(moneyBuf, sizeof(moneyBuf), "$%s", FormatMoney(AccountData[i][pMoney]));
            format(bankBuf,  sizeof(bankBuf),  "$%s", FormatMoney(AccountData[i][pBankMoney]));
            format(genderStr,sizeof(genderStr),"%s",  AccountData[i][pGender] == 0 ? "Male" : "Female");
            _GetJobName(AccountData[i][pJob], jobName);
            if (AccountData[i][pFamily] >= 0) format(gangNameBuf, sizeof(gangNameBuf), "%s", FamData[AccountData[i][pFamily]][famName]);
            else format(gangNameBuf, sizeof(gangNameBuf), "None");

            new DCC_Embed:emb = DCC_CreateEmbed(":green_circle: Player Found (Online)", "", "", "", 0x2ECC71, ts);
            DCC_AddEmbedField(emb, "Name",       AccountData[i][pName],      true);
            DCC_AddEmbedField(emb, "ID",         idBuf,                      true);
            DCC_AddEmbedField(emb, "IP",         ReturnIP(i),                true);
            DCC_AddEmbedField(emb, "Ping",       pingBuf,                    true);
            DCC_AddEmbedField(emb, "UCP",        AccountData[i][pUCP],       true);
            DCC_AddEmbedField(emb, "Phone",      AccountData[i][pPhone],     true);
            DCC_AddEmbedField(emb, "Level",      lvlBuf,                     true);
            DCC_AddEmbedField(emb, "Gender",     genderStr,                  true);
            DCC_AddEmbedField(emb, "Age",        AccountData[i][pAge],       true);
            DCC_AddEmbedField(emb, "Money",      moneyBuf,                   true);
            DCC_AddEmbedField(emb, "Bank",       bankBuf,                    true);
            DCC_AddEmbedField(emb, "Job",        jobName,                    true);
            DCC_AddEmbedField(emb, "Faction",    GetFactName(i),             true);
            DCC_AddEmbedField(emb, "Gang",       gangNameBuf,                true);
            DCC_AddEmbedField(emb, "Admin Lvl",  adminBuf,                   true);
            DCC_AddEmbedField(emb, "Warns",      warnBuf,                    true);
            DCC_AddEmbedField(emb, "VIP",        vipBuf,                     true);
            DCC_AddEmbedField(emb, "Whitelist",  wlBuf,                      true);
            DCC_AddEmbedField(emb, "Reg Date",   AccountData[i][pRegDate],   true);
            DCC_AddEmbedField(emb, "Last Login", AccountData[i][pLastLogin], true);
            DCC_AddEmbedField(emb, "Discord ID", "N/A",                      true);
            DCC_SendChannelEmbedMessage(DCC_Channel:channel, emb);
            DCC_DeleteEmbed(emb);
            return 1;
        }
    }

    s_Find_Channel = _:channel;

    new cmdFull[64];
    format(cmdFull, sizeof(cmdFull), "!find %s", params);
    _DCCmd_AuditLog(DCC_User:user, cmdFull);

    new query[512];
    mysql_format(g_SQL, query, sizeof(query),
        "SELECT `Char_Name`, `Char_UCP`, `Char_Level`, `Char_Admin`, `Char_Whitelist`, `Char_Vip`, `Char_Job`, `Char_Faction`, `Char_Family`, `Char_PhoneNum`, `Char_Money`, `Char_BankMoney`, `Char_Warn`, `Char_RegisterDate`, `Char_LastLogin`, `Char_DiscordID`, `Char_Gender`, `Char_Age` FROM `player_characters` WHERE `Char_Name` LIKE '%%%e%%' LIMIT 1",
        params);
    mysql_tquery(g_SQL, query, "OnDCFind", "");
    return 1;
}

forward OnDCFind();
public OnDCFind()
{
    new DCC_Channel:ch = DCC_Channel:s_Find_Channel;
    if (!cache_num_rows())
    {
        DCC_SendChannelMessage(ch, ":x: No player found with that name.");
        return 1;
    }

    new name[MAX_PLAYER_NAME], ucp[22], phone[32], discordId[64], regDate[50], lastLogin[50], age[50];
    new level, adminLvl, whitelist, vip, job, faction, family, money, bank, warns, gender;
    cache_get_value_name(0, "Char_Name",         name);
    cache_get_value_name(0, "Char_UCP",          ucp);
    cache_get_value_name(0, "Char_PhoneNum",     phone);
    cache_get_value_name(0, "Char_DiscordID",    discordId);
    cache_get_value_name(0, "Char_RegisterDate", regDate);
    cache_get_value_name(0, "Char_LastLogin",    lastLogin);
    cache_get_value_name(0, "Char_Age",          age);
    cache_get_value_name_int(0, "Char_Level",    level);
    cache_get_value_name_int(0, "Char_Admin",    adminLvl);
    cache_get_value_name_int(0, "Char_Whitelist",whitelist);
    cache_get_value_name_int(0, "Char_Vip",      vip);
    cache_get_value_name_int(0, "Char_Job",      job);
    cache_get_value_name_int(0, "Char_Faction",  faction);
    cache_get_value_name_int(0, "Char_Family",   family);
    cache_get_value_name_int(0, "Char_Money",    money);
    cache_get_value_name_int(0, "Char_BankMoney",bank);
    cache_get_value_name_int(0, "Char_Warn",     warns);
    cache_get_value_name_int(0, "Char_Gender",   gender);

    new lvlBuf[8], adminBuf[8], wlBuf[4], vipBuf[4], warnBuf[8], moneyBuf[32], bankBuf[32], jobName[32], gangNameBuf[MAX_PLAYER_NAME], genderStr[8], factionNameBuf[32];
    format(lvlBuf,      sizeof(lvlBuf),      "%d",  level);
    format(adminBuf,    sizeof(adminBuf),    "%d",  adminLvl);
    format(wlBuf,       sizeof(wlBuf),       "%s",  whitelist ? "Yes" : "No");
    format(vipBuf,      sizeof(vipBuf),      "%s",  vip ? "Yes" : "No");
    format(warnBuf,     sizeof(warnBuf),     "%d",  warns);
    format(moneyBuf,    sizeof(moneyBuf),    "$%s", FormatMoney(money));
    format(bankBuf,     sizeof(bankBuf),     "$%s", FormatMoney(bank));
    format(genderStr,   sizeof(genderStr),   "%s",  gender == 0 ? "Male" : "Female");
    _GetJobName(job, jobName);
    if (family >= 0 && family < MAX_FAMILIES) format(gangNameBuf, sizeof(gangNameBuf), "%s", FamData[family][famName]);
    else format(gangNameBuf, sizeof(gangNameBuf), "None");
    if (faction >= 0 && faction < 8) format(factionNameBuf, sizeof(factionNameBuf), "%s", FactName[faction]);
    else format(factionNameBuf, sizeof(factionNameBuf), "Unknown");
    if (strlen(discordId)  < 1) format(discordId,  sizeof(discordId),  "N/A");
    if (strlen(phone)      < 1) format(phone,       sizeof(phone),      "N/A");
    if (strlen(regDate)    < 1) format(regDate,     sizeof(regDate),    "N/A");
    if (strlen(lastLogin)  < 1) format(lastLogin,   sizeof(lastLogin),  "N/A");

    new ts[24];
    _DCCmd_Timestamp(ts);
    new DCC_Embed:emb = DCC_CreateEmbed(":orange_circle: Player Found (Offline)", "", "", "", 0xE67E22, ts);
    DCC_AddEmbedField(emb, "Name",       name,      true);
    DCC_AddEmbedField(emb, "ID",         "N/A",     true);
    DCC_AddEmbedField(emb, "IP",         "N/A",     true);
    DCC_AddEmbedField(emb, "Ping",       "N/A",     true);
    DCC_AddEmbedField(emb, "UCP",        ucp,       true);
    DCC_AddEmbedField(emb, "Phone",      phone,     true);
    DCC_AddEmbedField(emb, "Level",      lvlBuf,    true);
    DCC_AddEmbedField(emb, "Gender",     genderStr, true);
    DCC_AddEmbedField(emb, "Age",        age,       true);
    DCC_AddEmbedField(emb, "Money",      moneyBuf,  true);
    DCC_AddEmbedField(emb, "Bank",       bankBuf,   true);
    DCC_AddEmbedField(emb, "Job",        jobName,   true);
    DCC_AddEmbedField(emb, "Faction",    factionNameBuf, true);
    DCC_AddEmbedField(emb, "Gang",       gangNameBuf,    true);
    DCC_AddEmbedField(emb, "Admin Lvl",  adminBuf,  true);
    DCC_AddEmbedField(emb, "Warns",      warnBuf,   true);
    DCC_AddEmbedField(emb, "VIP",        vipBuf,    true);
    DCC_AddEmbedField(emb, "Whitelist",  wlBuf,     true);
    DCC_AddEmbedField(emb, "Reg Date",   regDate,   true);
    DCC_AddEmbedField(emb, "Last Login", lastLogin, true);
    DCC_AddEmbedField(emb, "Discord ID", discordId, true);
    DCC_SendChannelEmbedMessage(ch, emb);
    DCC_DeleteEmbed(emb);
    return 1;
}

DCMD:wh(user, channel, params[])
{
    if (!_IsWLCh(DCC_Channel:channel)) return 0;
    if (isnull(params))
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Usage: `!wh [character name]`");
        return 1;
    }

    s_WH_Channel = _:channel;
    s_WH_Message = DCMD_GetCommandMessageId();
    _GetDCName(DCC_User:user, s_WH_AdminName);
    format(s_WH_CharName, sizeof(s_WH_CharName), params);

    new query[256];
    mysql_format(g_SQL, query, sizeof(query),
        "UPDATE `player_characters` SET `Char_Whitelist`=1 WHERE `Char_Name`='%e'",
        params);
    mysql_tquery(g_SQL, query, "OnDCWhitelist", "");
    return 1;
}

forward OnDCWhitelist();
public OnDCWhitelist()
{
    new DCC_Channel:ch = DCC_Channel:s_WH_Channel;

    if (!cache_affected_rows())
    {
        new DCC_Embed:emb = DCC_CreateEmbed(":x: Whitelist Failed", "", "", "", 0xE74C3C, "");
        DCC_AddEmbedField(emb, "Reason", "Character not found in database.", false);
        DCC_SendChannelEmbedMessage(ch, emb);
        DCC_DeleteEmbed(emb);
        if (s_WH_Message != DCC_Message:0) { DCC_DeleteMessage(s_WH_Message); s_WH_Message = DCC_Message:0; }
        return 1;
    }

    foreach(new i : Player)
    {
        if (!strcmp(AccountData[i][pName], s_WH_CharName, true))
        {
            AccountData[i][pWhitelist] = 1;
            break;
        }
    }

    new ts[24];
    _DCCmd_Timestamp(ts);
    new DCC_Embed:emb = DCC_CreateEmbed(":white_check_mark: Player Whitelisted", "", "", "", 0x2ECC71, ts);
    DCC_AddEmbedField(emb, "Character",      s_WH_CharName,  true);
    DCC_AddEmbedField(emb, "Whitelisted By", s_WH_AdminName, true);
    DCC_SendChannelEmbedMessage(ch, emb);
    DCC_DeleteEmbed(emb);
    if (s_WH_Message != DCC_Message:0) { DCC_DeleteMessage(s_WH_Message); s_WH_Message = DCC_Message:0; }
    return 1;
}

DCMD:makehelper(user, channel, params[])
{
    if (!_IsAdminCh(DCC_Channel:channel)) return 0;

    new name[MAX_PLAYER_NAME], level;
    if (sscanf(params, "s[24]d", name, level))
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Usage: `!makehelper [name] [level 0-4]`");
        return 1;
    }
    if (level < 0 || level > 4)
    {
        DCC_SendChannelMessage(DCC_Channel:channel, ":x: Level must be between **0** and **4**.");
        return 1;
    }

    new query[256];
    mysql_format(g_SQL, query, sizeof(query),
        "UPDATE `player_characters` SET `Char_HelperLevel`=%d WHERE `Char_Name`='%e'",
        level, name);
    mysql_tquery(g_SQL, query);

    foreach(new i : Player)
    {
        if (!strcmp(AccountData[i][pName], name, true))
        {
            AccountData[i][pHelper] = level;
            SendClientMessageEx(i, -1, ""VERONADOT"[Discord] Your helper level has been set to %d.", level);
            break;
        }
    }

    new ts[24], adminName[DCC_USERNAME_SIZE], lvlBuf[8];
    _DCCmd_Timestamp(ts);
    _GetDCName(DCC_User:user, adminName);
    format(lvlBuf, sizeof(lvlBuf), "%d", level);

    new DCC_Embed:emb = DCC_CreateEmbed(":handshake: Helper Level Updated", "", "", "", 0x00BFFF, ts);
    DCC_AddEmbedField(emb, "Player",    name,      true);
    DCC_AddEmbedField(emb, "New Level", lvlBuf,    true);
    DCC_AddEmbedField(emb, "Set By",    adminName, true);
    DCC_SendChannelEmbedMessage(DCC_Channel:channel, emb);
    DCC_DeleteEmbed(emb);
    return 1;
}
