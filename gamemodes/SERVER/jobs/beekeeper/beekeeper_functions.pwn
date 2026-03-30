/*
 *  Beekeeping Job System - Main Functions
 *  By Agent47
 */

// ============================================================================
// HOOKS
// ============================================================================

hook OnGameModeInit()
{
    // Create global bee shop 3D label
    CreateDynamic3DTextLabel(""GREEN"[Y] "WHITE"Bee Shop\n"LIGHTGREY"Buy beekeeping supplies", -1, BEE_SHOP_X, BEE_SHOP_Y, BEE_SHOP_Z + 0.5, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);

    // Load bee houses from database
    mysql_tquery(g_SQL, "SELECT * FROM bee_houses", "LoadBeeHouses");

    // Start production timer (checks every 60 seconds)
    BeeProductionTimerID = SetTimer("BeeProductionTimer", 60000, true);

    printf("[Beekeeper]: Beekeeping job system initialized.");
    return 1;
}

hook OnGameModeExit()
{
    // Kill production timer
    if(BeeProductionTimerID != -1) {
        KillTimer(BeeProductionTimerID);
        BeeProductionTimerID = -1;
    }

    // Save all bee houses
    foreach(new i : BeeHouses) {
        SaveBeeHouse(i);
    }
    return 1;
}

hook OnPlayerConnect(playerid)
{
    // Initialize player beekeeper variables
    PlayerBeekeeperVars[playerid][bkShopIcon] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;
    PlayerBeekeeperVars[playerid][bkShopLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    PlayerBeekeeperVars[playerid][bkShopArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    PlayerBeekeeperVars[playerid][bkNearHouseID] = -1;
    PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    UnloadVarsBeekeeper(playerid);
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(GetPlayerJob(playerid) != JOB_BEEKEEPER) return 1;

        // Check if near bee shop
        if(IsPlayerInRangeOfPoint(playerid, 2.0, BEE_SHOP_X, BEE_SHOP_Y, BEE_SHOP_Z))
        {
            Dialog_Show(playerid, BEE_SHOP, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Bee Shop",
                "Item\tPrice\n\
                Bee House\t"GREEN"$5,000\n\
                "GRAY"Queen Bee\t"GREEN"$1,000\n\
                Worker Bees x10\t"GREEN"$500\n\
                "GRAY"Bee Medicine\t"GREEN"$200\n\
                Bee Wax\t"GREEN"$100", "Buy", "Cancel");
            return 1;
        }

        // Check if near owned bee house
        new houseid;
        if(IsPlayerNearBeeHouse(playerid, houseid))
        {
            PlayerBeekeeperVars[playerid][bkNearHouseID] = houseid;

            new infectedStr[32];
            if(BeeHouseData[houseid][bhInfected]) {
                format(infectedStr, sizeof(infectedStr), ""RED"Use Medicine (INFECTED!)");
            } else {
                format(infectedStr, sizeof(infectedStr), ""GRAY"Use Medicine (Healthy)");
            }

            Dialog_Show(playerid, BEE_HOUSE_MANAGE, DIALOG_STYLE_LIST, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Bee House Management",
                sprintf("Add Queen Bees (Current: %d/%d)\n\
                "GRAY"Add Worker Bees (Current: %d/%d)\n\
                Collect Honey (Stored: %d)\n\
                "GRAY"Collect Wax (Stored: %d)\n\
                %s\n\
                View Status",
                    BeeHouseData[houseid][bhQueens], MAX_QUEENS_PER_HOUSE,
                    BeeHouseData[houseid][bhWorkers], MAX_WORKERS_PER_HOUSE,
                    BeeHouseData[houseid][bhHoneyStored],
                    BeeHouseData[houseid][bhWaxStored],
                    infectedStr),
                "Select", "Cancel");
            return 1;
        }
    }
    return 1;
}

// ============================================================================
// JOB LOAD/UNLOAD FUNCTIONS
// ============================================================================

stock LoadVarsBeekeeper(playerid)
{
    UnloadVarsBeekeeper(playerid);

    if(AccountData[playerid][pJob] == JOB_BEEKEEPER)
    {
        // Create shop map icon for this player
        PlayerBeekeeperVars[playerid][bkShopIcon] = CreateDynamicMapIcon(BEE_SHOP_X, BEE_SHOP_Y, BEE_SHOP_Z, 62, X11_YELLOW, 0, 0, playerid, 500.0, MAPICON_GLOBAL, -1, 0);
    }
    return 1;
}

stock UnloadVarsBeekeeper(playerid)
{
    if(IsValidDynamicMapIcon(PlayerBeekeeperVars[playerid][bkShopIcon]))
        DestroyDynamicMapIcon(PlayerBeekeeperVars[playerid][bkShopIcon]);
    PlayerBeekeeperVars[playerid][bkShopIcon] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;

    if(IsValidDynamic3DTextLabel(PlayerBeekeeperVars[playerid][bkShopLabel]))
        DestroyDynamic3DTextLabel(PlayerBeekeeperVars[playerid][bkShopLabel]);
    PlayerBeekeeperVars[playerid][bkShopLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;

    if(IsValidDynamicArea(PlayerBeekeeperVars[playerid][bkShopArea]))
        DestroyDynamicArea(PlayerBeekeeperVars[playerid][bkShopArea]);
    PlayerBeekeeperVars[playerid][bkShopArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;

    PlayerBeekeeperVars[playerid][bkNearHouseID] = -1;
    PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
    return 1;
}

// ============================================================================
// DATABASE FUNCTIONS
// ============================================================================

public LoadBeeHouses()
{
    new rows = cache_num_rows();
    if(rows)
    {
        for(new i = 0; i < rows; i++)
        {
            new id;
            cache_get_value_name_int(i, "ID", id);

            if(id >= 0 && id < MAX_BEE_HOUSES)
            {
                BeeHouseData[id][bhID] = id;
                cache_get_value_name_int(i, "OwnerID", BeeHouseData[id][bhOwnerID]);
                cache_get_value_name_float(i, "PosX", BeeHouseData[id][bhPosX]);
                cache_get_value_name_float(i, "PosY", BeeHouseData[id][bhPosY]);
                cache_get_value_name_float(i, "PosZ", BeeHouseData[id][bhPosZ]);
                cache_get_value_name_int(i, "Durability", BeeHouseData[id][bhDurability]);
                cache_get_value_name_int(i, "Queens", BeeHouseData[id][bhQueens]);
                cache_get_value_name_int(i, "Workers", BeeHouseData[id][bhWorkers]);
                cache_get_value_name_int(i, "HoneyStored", BeeHouseData[id][bhHoneyStored]);
                cache_get_value_name_int(i, "WaxStored", BeeHouseData[id][bhWaxStored]);

                new infected;
                cache_get_value_name_int(i, "Infected", infected);
                BeeHouseData[id][bhInfected] = (infected == 1);

                cache_get_value_name(i, "City", BeeHouseData[id][bhCity], 4);
                cache_get_value_name_int(i, "LastProduction", BeeHouseData[id][bhLastProduction]);

                Iter_Add(BeeHouses, id);
                CreateBeeHouseObject(id);
            }
        }
        printf("[Beekeeper]: Loaded %d bee houses from database.", rows);
    }
    return 1;
}

public SaveBeeHouse(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;

    new query[512];
    mysql_format(g_SQL, query, sizeof(query),
        "UPDATE bee_houses SET OwnerID=%d, PosX=%f, PosY=%f, PosZ=%f, Durability=%d, Queens=%d, Workers=%d, HoneyStored=%d, WaxStored=%d, Infected=%d, City='%e', LastProduction=%d WHERE ID=%d",
        BeeHouseData[houseid][bhOwnerID],
        BeeHouseData[houseid][bhPosX],
        BeeHouseData[houseid][bhPosY],
        BeeHouseData[houseid][bhPosZ],
        BeeHouseData[houseid][bhDurability],
        BeeHouseData[houseid][bhQueens],
        BeeHouseData[houseid][bhWorkers],
        BeeHouseData[houseid][bhHoneyStored],
        BeeHouseData[houseid][bhWaxStored],
        BeeHouseData[houseid][bhInfected] ? 1 : 0,
        BeeHouseData[houseid][bhCity],
        BeeHouseData[houseid][bhLastProduction],
        BeeHouseData[houseid][bhID]);

    mysql_tquery(g_SQL, query);
    return 1;
}

// ============================================================================
// BEE HOUSE MANAGEMENT
// ============================================================================

public CreateBeeHouseObject(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;

    // Create the bee house object (wooden crate model 2912)
    BeeHouseData[houseid][bhObject] = CreateDynamicObject(2912,
        BeeHouseData[houseid][bhPosX],
        BeeHouseData[houseid][bhPosY],
        BeeHouseData[houseid][bhPosZ] - 0.5,
        0.0, 0.0, 0.0, 0, 0, -1, 100.0);

    // Create interaction area
    BeeHouseData[houseid][bhArea] = CreateDynamicSphere(
        BeeHouseData[houseid][bhPosX],
        BeeHouseData[houseid][bhPosY],
        BeeHouseData[houseid][bhPosZ],
        3.0, 0, 0, -1);

    // Create 3D label
    UpdateBeeHouseLabel(houseid);

    return 1;
}

stock UpdateBeeHouseLabel(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;

    // Destroy existing label if any
    if(IsValidDynamic3DTextLabel(BeeHouseData[houseid][bhLabel]))
        DestroyDynamic3DTextLabel(BeeHouseData[houseid][bhLabel]);

    // Get owner name
    new ownerName[MAX_PLAYER_NAME] = "Unknown";
    foreach(new p : Player) {
        if(AccountData[p][pID] == BeeHouseData[houseid][bhOwnerID]) {
            format(ownerName, sizeof(ownerName), "%s", AccountData[p][pName]);
            break;
        }
    }

    // Build label text
    new bhLabelText[256], infectedStr[32] = "";
    if(BeeHouseData[houseid][bhInfected]) {
        format(infectedStr, sizeof(infectedStr), "\n"RED"[INFECTED!]");
    }

    format(bhLabelText, sizeof(bhLabelText), ""YELLOW"[Bee House]\n"WHITE"Owner: "LIGHTGREY"%s\n"WHITE"Queens: "YELLOW"%d/%d "WHITE"| Workers: "YELLOW"%d/%d\n"WHITE"Honey: "YELLOW"%d "WHITE"| Wax: "YELLOW"%d\n"WHITE"Durability: "YELLOW"%d%%%s\n"GREEN"[Y] "WHITE"Manage", ownerName, BeeHouseData[houseid][bhQueens], MAX_QUEENS_PER_HOUSE, BeeHouseData[houseid][bhWorkers], MAX_WORKERS_PER_HOUSE, BeeHouseData[houseid][bhHoneyStored], BeeHouseData[houseid][bhWaxStored], BeeHouseData[houseid][bhDurability], infectedStr);

    BeeHouseData[houseid][bhLabel] = CreateDynamic3DTextLabel(bhLabelText, -1,
        BeeHouseData[houseid][bhPosX],
        BeeHouseData[houseid][bhPosY],
        BeeHouseData[houseid][bhPosZ] + 1.0,
        10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, -1, 10.0);

    return 1;
}

public DestroyBeeHouse(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;

    // Notify owner if online
    foreach(new p : Player) {
        if(AccountData[p][pID] == BeeHouseData[houseid][bhOwnerID]) {
            ShowTDN(p, NOTIFICATION_WARNING, "Your bee house has been destroyed!");
            break;
        }
    }

    // Destroy streamer objects
    if(IsValidDynamicObject(BeeHouseData[houseid][bhObject]))
        DestroyDynamicObject(BeeHouseData[houseid][bhObject]);

    if(IsValidDynamic3DTextLabel(BeeHouseData[houseid][bhLabel]))
        DestroyDynamic3DTextLabel(BeeHouseData[houseid][bhLabel]);

    if(IsValidDynamicArea(BeeHouseData[houseid][bhArea]))
        DestroyDynamicArea(BeeHouseData[houseid][bhArea]);

    // Delete from database
    mysql_tquery(g_SQL, sprintf("DELETE FROM bee_houses WHERE ID=%d", BeeHouseData[houseid][bhID]));

    // Reset data
    ResetBeeHouseData(houseid);
    Iter_Remove(BeeHouses, houseid);

    return 1;
}

stock PlaceBeeHouse(playerid)
{
    if(GetPlayerJob(playerid) != JOB_BEEKEEPER)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a beekeeper!");

    if(!PlayerHasItem(playerid, "Bee House"))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Bee House in your inventory!");

    new houseid = GetFreeBeeHouseSlot();
    if(houseid == -1)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Maximum bee houses reached on the server!");

    // Get player position
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);

    // Determine city
    new city[4];
    format(city, sizeof(city), "%s", GetCityFromPos(x, y, z));

    // Remove from inventory
    Inventory_Remove(playerid, "Bee House", 1);

    // Set bee house data
    BeeHouseData[houseid][bhID] = houseid;
    BeeHouseData[houseid][bhOwnerID] = AccountData[playerid][pID];
    BeeHouseData[houseid][bhPosX] = x;
    BeeHouseData[houseid][bhPosY] = y;
    BeeHouseData[houseid][bhPosZ] = z;
    BeeHouseData[houseid][bhDurability] = 100;
    BeeHouseData[houseid][bhQueens] = 0;
    BeeHouseData[houseid][bhWorkers] = 0;
    BeeHouseData[houseid][bhHoneyStored] = 0;
    BeeHouseData[houseid][bhWaxStored] = 0;
    BeeHouseData[houseid][bhInfected] = false;
    format(BeeHouseData[houseid][bhCity], 4, "%s", city);
    BeeHouseData[houseid][bhLastProduction] = gettime();

    Iter_Add(BeeHouses, houseid);

    // Create objects
    CreateBeeHouseObject(houseid);

    // Insert into database
    new query[512];
    mysql_format(g_SQL, query, sizeof(query),
        "INSERT INTO bee_houses (ID, OwnerID, PosX, PosY, PosZ, Durability, Queens, Workers, HoneyStored, WaxStored, Infected, City, LastProduction) VALUES (%d, %d, %f, %f, %f, %d, %d, %d, %d, %d, %d, '%e', %d)",
        houseid,
        BeeHouseData[houseid][bhOwnerID],
        BeeHouseData[houseid][bhPosX],
        BeeHouseData[houseid][bhPosY],
        BeeHouseData[houseid][bhPosZ],
        BeeHouseData[houseid][bhDurability],
        BeeHouseData[houseid][bhQueens],
        BeeHouseData[houseid][bhWorkers],
        BeeHouseData[houseid][bhHoneyStored],
        BeeHouseData[houseid][bhWaxStored],
        0,
        BeeHouseData[houseid][bhCity],
        BeeHouseData[houseid][bhLastProduction]);
    mysql_tquery(g_SQL, query);

    ShowItemBox(playerid, "Used 1x", "Bee House", 2912);
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Bee house placed in %s! Add queen and worker bees to start production.", city));
    return 1;
}

// ============================================================================
// PRODUCTION TIMER
// ============================================================================

public BeeProductionTimer()
{
    new currentTime = gettime();

    foreach(new i : BeeHouses)
    {
        // Check if enough time has passed since last production
        if(currentTime - BeeHouseData[i][bhLastProduction] >= HONEY_PRODUCTION_TIME)
        {
            // Only produce if there are queens and workers
            if(BeeHouseData[i][bhQueens] > 0 && BeeHouseData[i][bhWorkers] > 0)
            {
                if(!BeeHouseData[i][bhInfected])
                {
                    ProduceHoney(i);
                }
                else
                {
                    ApplyInfectionDamage(i);
                }
            }
            BeeHouseData[i][bhLastProduction] = currentTime;
        }
    }
    return 1;
}

public ProduceHoney(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;

    // Production formula: honey = (queens * workers) / 10
    new honeyProduced = (BeeHouseData[houseid][bhQueens] * BeeHouseData[houseid][bhWorkers]) / 10;
    if(honeyProduced < 1) honeyProduced = 1;

    // Wax production: 20% of honey
    new waxProduced = honeyProduced / 5;
    if(waxProduced < 1) waxProduced = 1;

    BeeHouseData[houseid][bhHoneyStored] += honeyProduced;
    BeeHouseData[houseid][bhWaxStored] += waxProduced;

    // Durability loss: -1% per cycle
    BeeHouseData[houseid][bhDurability] -= 1;

    // Check for destruction
    if(BeeHouseData[houseid][bhDurability] <= 0)
    {
        DestroyBeeHouse(houseid);
        return 1;
    }

    // Infection check: 5% chance
    CheckInfection(houseid);

    // Save and update label
    SaveBeeHouse(houseid);
    UpdateBeeHouseLabel(houseid);

    return 1;
}

public CheckInfection(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;
    if(BeeHouseData[houseid][bhInfected]) return 0;

    new chance = random(100);
    if(chance < INFECTION_CHANCE)
    {
        BeeHouseData[houseid][bhInfected] = true;
        UpdateBeeHouseLabel(houseid);

        // Notify owner if online
        foreach(new p : Player) {
            if(AccountData[p][pID] == BeeHouseData[houseid][bhOwnerID]) {
                ShowTDN(p, NOTIFICATION_WARNING, "One of your bee houses has become infected! Use medicine to cure it.");
                break;
            }
        }
    }
    return 1;
}

public ApplyInfectionDamage(houseid)
{
    if(!Iter_Contains(BeeHouses, houseid)) return 0;
    if(!BeeHouseData[houseid][bhInfected]) return 0;

    // Kill 5 workers per cycle if infected
    BeeHouseData[houseid][bhWorkers] -= 5;
    if(BeeHouseData[houseid][bhWorkers] < 0)
        BeeHouseData[houseid][bhWorkers] = 0;

    SaveBeeHouse(houseid);
    UpdateBeeHouseLabel(houseid);

    return 1;
}

// ============================================================================
// COMMANDS
// ============================================================================

CMD:beestat(playerid, params[])
{
    if(GetPlayerJob(playerid) != JOB_BEEKEEPER)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a beekeeper!");

    new count = GetPlayerBeeHouseCount(playerid);
    if(count == 0)
        return ShowTDN(playerid, NOTIFICATION_INFO, "You don't have any bee houses placed.");

    new string[1024], line[128], idx = 0;
    format(string, sizeof(string), "ID\tLocation\tQueens\tWorkers\tHoney\tDurability\tStatus\n");

    foreach(new i : BeeHouses)
    {
        if(BeeHouseData[i][bhOwnerID] == AccountData[playerid][pID])
        {
            new status[16];
            if(BeeHouseData[i][bhInfected]) {
                format(status, sizeof(status), ""RED"Infected");
            } else {
                format(status, sizeof(status), ""GREEN"Healthy");
            }

            format(line, sizeof(line), "%d\t%s\t%d/%d\t%d/%d\t%d\t%d%%\t%s\n",
                idx + 1,
                BeeHouseData[i][bhCity],
                BeeHouseData[i][bhQueens], MAX_QUEENS_PER_HOUSE,
                BeeHouseData[i][bhWorkers], MAX_WORKERS_PER_HOUSE,
                BeeHouseData[i][bhHoneyStored],
                BeeHouseData[i][bhDurability],
                status);
            strcat(string, line);
            idx++;
        }
    }

    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Your Bee Houses", string, "Close", "");
    return 1;
}

// Admin command to delete bee house
CMD:removebh(playerid, params[])
{
    if(CheckAdmin(playerid, 5))
        return PermissionError(playerid);

    new houseid;
    if(sscanf(params, "d", houseid))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removebh [house id from /beestat or nearby]");

    if(!Iter_Contains(BeeHouses, houseid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid bee house ID!");

    DestroyBeeHouse(houseid);
    SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" removed bee house ID %d.", GetAdminName(playerid), houseid);
    return 1;
}

// ============================================================================
// INVENTORY USE HANDLER
// ============================================================================

// This needs to be called from inventory use system
stock OnPlayerUseBeeHouse(playerid)
{
    if(GetPlayerJob(playerid) != JOB_BEEKEEPER)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You need to be a Beekeeper to place bee houses!");

    if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on foot to place a bee house!");

    // Check if first house or within radius
    new firstHouse = GetPlayerFirstBeeHouse(playerid);
    if(firstHouse != -1) {
        new Float:dist = GetPlayerDistanceFromPoint(playerid,
            BeeHouseData[firstHouse][bhPosX],
            BeeHouseData[firstHouse][bhPosY],
            BeeHouseData[firstHouse][bhPosZ]);
        if(dist > BEE_HOUSE_PLACE_RADIUS) {
            return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You must place bee houses within %.0fm of your first house!", BEE_HOUSE_PLACE_RADIUS));
        }
    }

    // Get city for placement
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    new city[4];
    format(city, sizeof(city), "%s", GetCityFromPos(x, y, z));

    PlayerBeekeeperVars[playerid][bkPlacingHouse] = 1;
    Dialog_Show(playerid, BEE_CONFIRM_PLACE, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Place Bee House",
        sprintf(""WHITE"You are about to place a bee house.\n\nLocation: "YELLOW"%s\n"WHITE"City: "YELLOW"%s\n\n"WHITE"Honey produced here will be "YELLOW"%s Honey"WHITE".\n\nConfirm placement?",
            (firstHouse == -1) ? "First Location (Anywhere)" : "Within 50m of first house",
            city,
            city),
        "Place", "Cancel");
    return 1;
}
