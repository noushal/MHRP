#include <YSI_Coding\y_hooks>

#define             MAX_RACING_CP             51

enum E_PLAYER_RACING {
    bool:raceExists,
    bool:raceStarted,
    raceWinner,
    raceFinish,
    Float:raceX[MAX_RACING_CP],
    Float:raceY[MAX_RACING_CP],
    Float:raceZ[MAX_RACING_CP],
    bool:racePosExists[MAX_RACING_CP],
    raceCountdown,
    raceTimer,
};

enum {
    RACE_CP_NORMAL = 0,
    RACE_CP_FINISH
};
new
    RaceData[MAX_PLAYERS][E_PLAYER_RACING],
    RaceWith[MAX_PLAYERS],
    InRace[MAX_PLAYERS],
    RaceIndex[MAX_PLAYERS];

#define MAX_RACE_LIST 32
new ListedItems[MAX_PLAYERS][MAX_RACE_LIST];

Race_ResetData(playerid) {

    RaceData[playerid][raceExists] = false;
    RaceData[playerid][raceStarted] = false;
    RaceData[playerid][raceWinner] = INVALID_PLAYER_ID;
    RaceData[playerid][raceFinish] = -1;

    for(new i = 0; i < MAX_RACING_CP; i++) {
        RaceData[playerid][raceX][i] = 0.0;
        RaceData[playerid][raceY][i] = 0.0;
        RaceData[playerid][raceZ][i] = 0.0;
        RaceData[playerid][racePosExists][i] = false;
    }

    return 1;
}

Race_SetCheckpoint(playerid, index)
{
    if(!IsPlayerConnected(playerid)) return 0;
    if(index < 0 || index >= MAX_RACING_CP) return Info(playerid, "Invalid checkpoint index!");

    new Float:x, Float:y, Float:z;

    if(IsPlayerInAnyVehicle(playerid))
        GetVehiclePos(GetPlayerVehicleID(playerid), x, y, z);
    else
        GetPlayerPos(playerid, x, y, z);

    RaceData[playerid][raceX][index] = x;
    RaceData[playerid][raceY][index] = y;
    RaceData[playerid][raceZ][index] = z;
    RaceData[playerid][racePosExists][index] = true;

    Success(playerid, "Checkpoint %d successfully saved!", index + 1);
    return 1;
}

IsPlayerHasRaceCP(playerid) {

    new is_have = 0;
    for(new i = 0; i < MAX_RACING_CP; i++) if(RaceData[playerid][racePosExists][i]) {
        is_have = 1;
        break;
    }
    return is_have;
}

Race_GetLastAvailableCP(playerid) {

    new index_result = -1;
    for(new i = 0; i < MAX_RACING_CP; i++) if(!RaceData[playerid][racePosExists][i]) {
        index_result = i;
        break;
    }
    return index_result;
}

Race_ResetPlayer(playerid) {

    InRace[playerid] = false;
    RaceIndex[playerid] = -1;
    RaceWith[playerid] = INVALID_PLAYER_ID;

    DisablePlayerRaceCheckpoint(playerid);
    return 1;
}

Race_ProgressCP(playerid)
{
    new racing = RaceWith[playerid];
    new index = RaceIndex[playerid];

    if(index < 0 || index >= MAX_RACING_CP || !RaceData[racing][racePosExists][index])
        return Info(playerid, "Invalid checkpoint!");

    // Kalau ini checkpoint terakhir (FINISH)
    if(index == RaceData[racing][raceFinish])
    {
        if(RaceData[racing][raceWinner] == INVALID_PLAYER_ID)
            RaceData[racing][raceWinner] = playerid;

        if(RaceData[racing][raceWinner] == playerid)
        {
            foreach(new i : Player) if(InRace[i] && RaceWith[i] == racing) // "The first finish position was obtained by"
                SendClientMessageEx(i, X11_LIMEGREEN, "[Race]: "WHITE"The first finish position was obtained by "YELLOW"%s", ReturnName(playerid));
        }

        Race_ResetPlayer(playerid);

        if(Race_IsAnyPlayerInRace(racing) == INVALID_PLAYER_ID)
        {
            SendClientMessage(playerid, X11_LIMEGREEN, "[Race]: "WHITE"Race finished, all players in the race have entered the finish checkpoint!");
            RaceData[racing][raceStarted] = false;
        }
    }
    else
    {
        RaceIndex[playerid]++; // <-- Update index SEBELUM nge-set CP baru

        new nextIndex = RaceIndex[playerid];

        // CP terakhir sebelum finish
        if(nextIndex == RaceData[racing][raceFinish])
        {
            SetPlayerRaceCheckpoint(playerid, 1, // CP tipe FINISH
                RaceData[racing][raceX][nextIndex],
                RaceData[racing][raceY][nextIndex],
                RaceData[racing][raceZ][nextIndex],
                0.0, 0.0, 0.0, 5.0);
            RemovePlayerMapIcon(playerid, 98);
        }
        else
        {
            PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
            SetPlayerRaceCheckpoint(playerid, 0,
                RaceData[racing][raceX][nextIndex],
                RaceData[racing][raceY][nextIndex],
                RaceData[racing][raceZ][nextIndex],
                RaceData[racing][raceX][nextIndex + 1],
                RaceData[racing][raceY][nextIndex + 1],
                RaceData[racing][raceZ][nextIndex + 1],
                5.0);
            SetPlayerMapIcon(playerid, 98,
                RaceData[racing][raceX][nextIndex + 1],
                RaceData[racing][raceY][nextIndex + 1],
                RaceData[racing][raceZ][nextIndex + 1],
                56, X11_WHITE, MAPICON_GLOBAL);
        }
    }
    return 1;
}

Race_SetStart(playerid, time) {

    RaceData[playerid][raceStarted] = true;
    RaceData[playerid][raceTimer] = 0;
    RaceData[playerid][raceCountdown] = time;

    return 1;
}

Race_IsAnyPlayerInRace(playerid) {
    new index = INVALID_PLAYER_ID;
    foreach(new i : Player) if(InRace[i] && RaceWith[i] == playerid) {

        index = i;
        break;
    }
    return index;
}
hook OnPlayerConnect(playerid) {

    Race_ResetData(playerid);

    RaceWith[playerid] = INVALID_PLAYER_ID;
    InRace[playerid] = false;
    RaceIndex[playerid] = -1;
}

hook OnPlayerDisconnectEx(playerid) {

    foreach(new i : Player) if(InRace[i] && RaceWith[i] == playerid) {

        if(i == playerid)
            continue;

        Race_ResetPlayer(i); // "The racing organizer exits the server, the race is automatically stopped."
        Info(playerid, "The race organizer has left the server, the race is automatically stopped.");
    }
}

Dialog:DIALOG_LOAD_RACE(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(listitem >= 0 && listitem < MAX_RACE_LIST)
        {
            new query[172];
            mysql_format(g_SQL, query, sizeof(query),
                "SELECT * FROM `race_checkpoints` WHERE `RaceID` = '%d' ORDER BY `ID` ASC;",
                ListedItems[playerid][listitem]);
            mysql_tquery(g_SQL, query, "OnLoadRace", "d", playerid);
        } // "Invalid race index."
        else Info(playerid, "Invalid race index.");
    }
    return 1;
}

ptask Race_Countdown[1000](playerid)
{
    if(!RaceData[playerid][raceStarted]) return;

    if(RaceData[playerid][raceCountdown] == 0)
    {
        if(!RaceData[playerid][racePosExists][0] || !RaceData[playerid][racePosExists][1]) {
            Info(playerid, "Invalid checkpoint, cancel the race.");
            RaceData[playerid][raceTimer] = 0;
            return;
        }

        foreach(new i : Player) if(RaceWith[i] == playerid && !InRace[i])
        {
            GameTextForPlayer(i, "~g~Start!", 3000, 3);
            PlayerPlaySound(i, 1057, 0.0, 0.0, 0.0);
            InRace[i] = true;
            RaceIndex[i] = 0;

            SetPlayerRaceCheckpoint(i, 0,
                RaceData[playerid][raceX][0],
                RaceData[playerid][raceY][0],
                RaceData[playerid][raceZ][0],
                RaceData[playerid][raceX][1],
                RaceData[playerid][raceY][1],
                RaceData[playerid][raceZ][1],
                5.0);
            TogglePlayerControllable(i, true);
        }

        RaceData[playerid][raceTimer] = 0;
    }
    else
    {
        RaceData[playerid][raceCountdown]--;

        foreach(new i : Player) if(RaceWith[i] == playerid)
        {
            new text[8];
            format(text, sizeof(text), "~y~%d", RaceData[playerid][raceCountdown]);
            GameTextForPlayer(i, text, 1000, 3);
            PlayerPlaySound(i, 1056, 0.0, 0.0, 0.0);
        }
    }
}


/*Function:OnRaceListCreated(playerid) {

    new get_id = cache_insert_id();
    new string[2048]; // Buffer untuk query batch insert
    new query_batch[2048]; // Buffer untuk query batch insert
    new batch_size = 0;

    // Mulai batch query insert
    for(new i = 0; i < 50; i++) {
        if(RaceData[playerid][racePosExists][i]) {

            new query_part[256];

            if(i == RaceData[playerid][raceFinish]) {
                // Finish point
                mysql_format(query_part, sizeof(query_part),
                    "('%d', '%d', '%.4f', '%.4f', '%.4f', '%d'),",
                    get_id, RACE_CP_FINISH, RaceData[playerid][raceX][i], RaceData[playerid][raceY][i], RaceData[playerid][raceZ][i], i
                );
            } else {
                // Normal checkpoint
                mysql_format(query_part, sizeof(query_part),
                    "('%d', '%d', '%.4f', '%.4f', '%.4f', '%d'),",
                    get_id, RACE_CP_NORMAL, RaceData[playerid][raceX][i], RaceData[playerid][raceY][i], RaceData[playerid][raceZ][i], i
                );
            }

            // Tambahkan query part ke dalam batch
            strcat(query_batch, query_part);
            batch_size++;

            // Setiap 50 checkpoint, kirim query batch ke database
            if(batch_size >= 50) {
                query_batch[strlen(query_batch)-1] = '\0'; // Menghapus koma terakhir
                mysql_format(string, sizeof(string), "INSERT INTO `race_checkpoints` (`RaceID`, `Type`, `PosX`, `PosY`, `PosZ`, `CPIndex`) VALUES %s", query_batch);
                mysql_tquery(g_SQL, string);
                batch_size = 0; // Reset batch size
                query_batch[0] = '\0'; // Reset query batch
            }
        }
    }

    // Kirim sisa data jika ada
    if(batch_size > 0) {
        query_batch[strlen(query_batch)-1] = '\0'; // Menghapus koma terakhir
        mysql_format(string, sizeof(string), "INSERT INTO `race_checkpoints` (`RaceID`, `Type`, `PosX`, `PosY`, `PosZ`, `CPIndex`) VALUES %s", query_batch);
        mysql_tquery(g_SQL, string);
    }

    return 1;
}*/

/* Commands */
CMD:race(playerid, params[], help) {

    new type[24], string[128];

    if(sscanf(params, "s[24]S()[128]", type, string))
        return Syntax(playerid, "/race [save/load/scp/finish/invite/kick/start/removefinish/leave]"); // "save/load/scp/finish/invite/kick/start/removefinish/leave"

    if(!strcmp(type, "scp", true)) {

        new index,
            real_index;

        if(sscanf(string, "d", index))
            return Info(playerid, "/race [scp] [Checkpoint 1 - 50]"), Info(playerid, "Not mandatory up to 50, 50 is only the maximum checkpoint limit.");


        if(index < 1 || index > 50)
            return Info(playerid, "Invalid checkpoint index!"); // "Invalid checkpoint index!"

        real_index = index - 1;

        if(index > 1 && !RaceData[playerid][racePosExists][real_index - 1]) // "Checkpoint %d does not exist yet! You must set the previous checkpoint first!"
            return Success(playerid, "Checkpoint %d does not exist yet! You must set the previous checkpoint first!", real_index);

        Race_SetCheckpoint(playerid, real_index);
    }
    else if(!strcmp(type, "save", true)) {

        if(!IsPlayerHasRaceCP(playerid))
            return Info(playerid, "Kamu belum mengatur checkpoint satupun!");

        if(RaceData[playerid][raceFinish] == -1)
            return Info(playerid, "Kamu belum mengatur checkpoint finish!");

        if(isnull(string))
            return Info(playerid, "/race [save] <name>");

        if(strlen(string) > 24)
            return Info(playerid, "Nama map balapan No boleh lebih dari 24 huruf.");

        new query[156];
        mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `races` WHERE `RaceName` = '%s'", string);
        mysql_tquery(g_SQL, query, "CheckRaceName", "ds", playerid, string);

    }
    else if(!strcmp(type, "load", true)) {

        new query[156];
        mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `races` WHERE `OwnerID` = '%d'", AccountData[playerid][pID]);
        mysql_tquery(g_SQL, query, "OnLoadRaceCheck", "d", playerid);
    }
    else if(!strcmp(type, "removefinish", true)) {

        if(RaceData[playerid][raceStarted])
            return Info(playerid, "Cannot use this when the race has started.");

        if(RaceData[playerid][raceFinish] == -1)
            return Info(playerid, "You haven't set a finish checkpoint yet.");

        Info(playerid, "You have deleted the finish checkpoint.");

        new
            index = RaceData[playerid][raceFinish];

        RaceData[playerid][raceFinish] = -1;
        RaceData[playerid][raceX][index] = 0.0;
        RaceData[playerid][raceY][index] = 0.0;
        RaceData[playerid][raceZ][index] = 0.0;
        RaceData[playerid][racePosExists][index] = false;
    }
    else if(!strcmp(type, "kick", true)) {
        new targetid;

        if(sscanf(string, "u", targetid))
            return Info(playerid, "/race [kick] [playerid/PartOfName]");

        if(!IsPlayerConnected(targetid) || !IsPlayerNearPlayer(playerid, targetid, 5.0))
            return Info(playerid, "You must be near this player.");

        if(RaceWith[targetid] != playerid)
            return Info(playerid, "That player is not in your race!");

        Race_ResetPlayer(targetid);
        Success(playerid, "You have removed %s from your race.", ReturnName(targetid)); // "You have removed %s from your race."
        Success(targetid, "You have been removed from the race by %s.", ReturnName(playerid)); // "You have been removed from the race by %s."
    }
    else if(!strcmp(type, "leave", true))
    {
        if(RaceWith[playerid] == INVALID_PLAYER_ID)
            return Info(playerid, "You are not in any race.");

        if(RaceWith[playerid] == playerid)
            return Info(playerid, "Kamu adalah pemilik balapan dan No bisa keluar sendiri. Gunakan /race cancel jika ingin membatalkan.");

        new host = RaceWith[playerid];

        Race_ResetPlayer(playerid);
        SendClientMessage(playerid, X11_LIMEGREEN, "[Race]: "WHITE"You have left the race.");

        if(IsPlayerConnected(host))
            SendClientMessageEx(host, COLOR_RED, "[Race]: "WHITE"%s has left your race.", ReturnName(playerid));

        // Cek apakah semua peserta sudah keluar
        new count = 0;
        foreach(new i : Player) if(RaceWith[i] == host && i != host) count++;

        if(count == 0) { // "There are no more players in your race."
            SendClientMessage(host, COLOR_RED, "[Race]: "WHITE"There are no more players in your race.");
        }
    }

    else if(!strcmp(type, "invite", true))
    {
        new targetid;

        if(sscanf(string, "u", targetid))
            return Info(playerid, "/race [invite] [playerid/PartOfName]");

        if(!IsPlayerConnected(targetid))
            return Info(playerid, "Player not found.");

        if(playerid == targetid)
            return Info(playerid, "You cannot invite yourself!");

        if(!IsPlayerNearPlayer(playerid, targetid, 5.0))
            return Info(playerid, "You must be near the player (max 5 meters).");

        if(!IsPlayerHasRaceCP(playerid))
            return Info(playerid, "You haven't set up the race checkpoints yet. Use /race setcp.");

        if(RaceWith[targetid] != INVALID_PLAYER_ID)
            return Info(playerid, "That player is already in a race session.");

        RaceWith[targetid] = playerid;

        Servers(playerid, "You have invited %s to your race.", ReturnName(targetid));
        Servers(targetid, "You have been invited by %s to their race. Use /race leave to exit.", ReturnName(playerid));
    }
    else if(!strcmp(type, "finish", true)) {

        if(!IsPlayerHasRaceCP(playerid))
            return Info(playerid, "You haven't set any checkpoints yet!");

        if(RaceData[playerid][raceFinish] != -1)
            return Info(playerid, "Kamu sudah mengatur Checkpoint finish! (/race removefinish terlebih dahulu)");
        new index = Race_GetLastAvailableCP(playerid),
            Float:x, Float:y, Float:z;

        if(index == -1)
            return Info(playerid, "Cannot set finish checkpoint, please report to a Developer.");

        if(index == 1)
            return Info(playerid, "Cannot create Finish, please create 1 more Checkpoint.");

        if(IsPlayerInAnyVehicle(playerid))
            GetVehiclePos(GetPlayerVehicleID(playerid), x, y, z);
        else
            GetPlayerPos(playerid, x, y, z);

        RaceData[playerid][raceFinish] = index;
        RaceData[playerid][raceX][index] = x;
        RaceData[playerid][raceY][index] = y;
        RaceData[playerid][raceZ][index] = z;
        RaceData[playerid][racePosExists][index] = true;

        Info(playerid, "Finish checkpoint successfully set!"); // "Finish checkpoint successfully set!"
    }
    else if(!strcmp(type, "start", true)) {

        if(!IsPlayerHasRaceCP(playerid))
            return Info(playerid, "You haven't set any checkpoints yet!");

        if(RaceData[playerid][raceFinish] == -1)
            return Info(playerid, "You haven't set a finish checkpoint yet!");

        if(RaceData[playerid][raceStarted])
            return Info(playerid, "The race has already started!");

        new time, freeze;

        if(sscanf(string, "dd", time, freeze)) // "countdown (second)", "freeze = 0 | not freeze = 1"
            return Info(playerid, "/race [start] [countdown (second)] [freeze = 0 | not freeze = 1]");

        if(time < 1 || time > 20)
            return Info(playerid, "Invalid time in second!");

        if(freeze < 0 || freeze > 1)
            return Info(playerid, "Invalid freeze option.");

        RaceWith[playerid] = playerid;
        Race_SetStart(playerid, time + 1);

        foreach(new i : Player) if(RaceWith[i] == playerid) {
            TogglePlayerControllable(i, freeze);
            SetCameraBehindPlayer(i);
            SendClientMessageEx(i, X11_LIMEGREEN, "[Race]: "WHITE"%s has initiated the race to start in %d seconds.", ReturnName(playerid), time);
        }
    }
    return 1;
}

forward OnLoadRaceCheck(playerid);
public OnLoadRaceCheck(playerid) {
    new e_str[512], count = 0;
    if(cache_num_rows()) {
        for(new i = 0; i < cache_num_rows(); i++) {
            new race_name[24], build_date[26], id;
            cache_get_value_name(i, "RaceName", race_name);
            cache_get_value_name(i, "CreationDate", build_date);
            cache_get_value_name_int(i, "ID", id);

            strcat(e_str, sprintf("%s\t%s\n", race_name, build_date));

            // Menyimpan ID race untuk pemain
            ListedItems[playerid][count++] = id;
        }
        Dialog_Show(playerid, DIALOG_LOAD_RACE, DIALOG_STYLE_TABLIST, "Race List", e_str, "Load", "Close");
    }
    return 1;
}

forward CheckRaceName(playerid, name[]);
public CheckRaceName(playerid, name[])
{
    if(cache_num_rows()) { // "This map name is already in use!"
        return Info(playerid, "This map name is already in use!");
    }

    new query[256];
    mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `races` (`OwnerID`, `RaceName`, `CreationDate`) VALUES('%d', '%s', '%s')",
        AccountData[playerid][pID], name, SQLDateFromTimestamp(gettime()));

    // Insert race metadata, lalu callback-nya kita ambil RaceID yang baru
    mysql_tquery(g_SQL, query, "OnRaceListCreated", "ds", playerid, name);
    return 1;
}

forward OnRaceListCreated(playerid, name[]);
public OnRaceListCreated(playerid, name[])
{
    new lastid = cache_insert_id(); // Ambil RaceID dari INSERT terakhir

    if(lastid <= 0)
        return Info(playerid, "Failed to save race, please try again.");

    new query[256];
    for(new i = 0; i < MAX_RACING_CP; i++) {
        if(!RaceData[playerid][racePosExists][i])
            continue;

        new type = (i == RaceData[playerid][raceFinish]) ? RACE_CP_FINISH : RACE_CP_NORMAL;

        mysql_format(g_SQL, query, sizeof(query),
            "INSERT INTO `race_checkpoints` (`RaceID`, `CPIndex`, `PosX`, `PosY`, `PosZ`, `Type`) VALUES (%d, %d, %.4f, %.4f, %.4f, %d)",
            lastid, i, RaceData[playerid][raceX][i], RaceData[playerid][raceY][i], RaceData[playerid][raceZ][i], type
        );
        mysql_tquery(g_SQL, query);
    }
    SendClientMessageEx(playerid, X11_LIMEGREEN, "Race '%s' saved successfully!", name);
    return 1;
}

forward OnLoadRace(playerid);
public OnLoadRace(playerid) {
    if(cache_num_rows()) {

        RaceData[playerid][raceFinish] = -1;

        for(new i = 0; i < MAX_RACING_CP; i++) {
            RaceData[playerid][raceX][i] = 0.0;
            RaceData[playerid][raceY][i] = 0.0;
            RaceData[playerid][raceZ][i] = 0.0;
            RaceData[playerid][racePosExists][i] = false;
        }

        for(new i = 0; i < cache_num_rows(); i++) {
            new race_idx[16], idx, Float:x, Float:y, Float:z, type;

            cache_get_value_name(i, "CPIndex", race_idx, sizeof(race_idx));
            idx = strval(race_idx); // <- ubah string CPIndex ke integer

            if(idx < 0 || idx >= MAX_RACING_CP)
                continue; // skip kalau index No valid

            cache_get_value_name_int(i, "Type", type);
            cache_get_value_name_float(i, "PosX", x);
            cache_get_value_name_float(i, "PosY", y);
            cache_get_value_name_float(i, "PosZ", z);

            RaceData[playerid][raceX][idx] = x;
            RaceData[playerid][raceY][idx] = y;
            RaceData[playerid][raceZ][idx] = z;
            RaceData[playerid][racePosExists][idx] = true;

            if(type == RACE_CP_FINISH) {
                printf("[Race Load] FINISH checkpoint found at index %d", idx);
                RaceData[playerid][raceFinish] = idx;
            }
        }

        SendClientMessage(playerid, X11_LIMEGREEN, "[Race]: "WHITE"You have successfully loaded the race map.");
    }
    return 1;
}

stock SQLDateFromTimestamp(timestamp)
{
	new year, month, day, hour, minute, second;
	TimestampToDate(timestamp, year, month, day, hour, minute, second, 7);

	static str[26];
	format(str, sizeof(str), "%04d-%02d-%02d %02d:%02d:%02d", year, month, day, hour, minute, second);
	return str;
}
