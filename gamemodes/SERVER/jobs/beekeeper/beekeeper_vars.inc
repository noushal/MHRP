/*
 *  Beekeeping Job System - Variables & Defines
 *  By Agent47
 */

#include <YSI\y_hooks>

// Bee House Limits
#define MAX_BEE_HOUSES          500
#define MAX_QUEENS_PER_HOUSE    5
#define MAX_WORKERS_PER_HOUSE   50
#define HONEY_PRODUCTION_TIME   300  // 5 minutes in seconds
#define INFECTION_CHANCE        5    // 5% per cycle
#define BEE_HOUSE_PLACE_RADIUS  50.0 // Subsequent houses must be within 50m of first

// Bee Shop Location (Near LS Farm area)
#define BEE_SHOP_X              -550.0
#define BEE_SHOP_Y              -180.0
#define BEE_SHOP_Z              78.4

// Item Prices
#define PRICE_BEE_HOUSE         5000
#define PRICE_QUEEN_BEE         1000
#define PRICE_WORKER_BEES       500  // For 10 workers
#define PRICE_BEE_MEDICINE      200
#define PRICE_BEE_WAX_BUY       100

// Sell Prices at Market
#define SELL_LS_HONEY           100
#define SELL_LV_HONEY           120
#define SELL_SF_HONEY           130
#define SELL_BEE_WAX            50

// Bee House Data Structure
enum E_BeeHouse {
    bhID,
    bhOwnerID,
    Float:bhPosX,
    Float:bhPosY,
    Float:bhPosZ,
    bhDurability,
    bhQueens,
    bhWorkers,
    bhHoneyStored,
    bhWaxStored,
    bool:bhInfected,
    bhCity[4],
    bhLastProduction,
    STREAMER_TAG_OBJECT:bhObject,
    STREAMER_TAG_3D_TEXT_LABEL:bhLabel,
    STREAMER_TAG_AREA:bhArea
};
new BeeHouseData[MAX_BEE_HOUSES][E_BeeHouse];
new Iterator:BeeHouses<MAX_BEE_HOUSES>;

// Player-specific beekeeper variables
enum E_BeekeeperPlayer {
    STREAMER_TAG_MAP_ICON:bkShopIcon,
    STREAMER_TAG_3D_TEXT_LABEL:bkShopLabel,
    STREAMER_TAG_AREA:bkShopArea,
    bkNearHouseID,
    bkPlacingHouse
};
new PlayerBeekeeperVars[MAX_PLAYERS][E_BeekeeperPlayer];

// Timers
new BeeProductionTimerID = -1;

// Forward declarations
forward LoadBeeHouses();
forward OnBeeHouseLoaded();
forward SaveBeeHouse(houseid);
forward BeeProductionTimer();
forward ProduceHoney(houseid);
forward CheckInfection(houseid);
forward ApplyInfectionDamage(houseid);
forward CreateBeeHouseObject(houseid);
forward DestroyBeeHouse(houseid);

// Stock functions

// Get city name from coordinates
stock GetCityFromPos(Float:x, Float:y, Float:z) {
    new city[4];
    // Los Santos area
    if(x > -2997.0 && x < 2997.0 && y > -3000.0 && y < 0.0) {
        format(city, sizeof(city), "LS");
        return city;
    }
    // Las Venturas area
    if(x > 869.0 && x < 2997.0 && y > 596.0 && y < 2993.0) {
        format(city, sizeof(city), "LV");
        return city;
    }
    // San Fierro area
    if(x > -2997.0 && x < -869.0 && y > -742.0 && y < 2993.0) {
        format(city, sizeof(city), "SF");
        return city;
    }
    // Default to LS
    format(city, sizeof(city), "LS");
    #pragma unused z
    return city;
}

// Get honey item name by city
stock GetHoneyItemByCity(const city[]) {
    new item[16];
    if(!strcmp(city, "LS", true)) {
        format(item, sizeof(item), "LS Honey");
    } else if(!strcmp(city, "LV", true)) {
        format(item, sizeof(item), "LV Honey");
    } else if(!strcmp(city, "SF", true)) {
        format(item, sizeof(item), "SF Honey");
    } else {
        format(item, sizeof(item), "LS Honey");
    }
    return item;
}

// Get honey sell price by city
stock GetHoneyPriceByCity(const city[]) {
    if(!strcmp(city, "LS", true)) return SELL_LS_HONEY;
    if(!strcmp(city, "LV", true)) return SELL_LV_HONEY;
    if(!strcmp(city, "SF", true)) return SELL_SF_HONEY;
    return SELL_LS_HONEY;
}

// Get player's bee house count
stock GetPlayerBeeHouseCount(playerid) {
    new count = 0;
    foreach(new i : BeeHouses) {
        if(BeeHouseData[i][bhOwnerID] == AccountData[playerid][pID]) {
            count++;
        }
    }
    return count;
}

// Get player's first bee house ID
stock GetPlayerFirstBeeHouse(playerid) {
    foreach(new i : BeeHouses) {
        if(BeeHouseData[i][bhOwnerID] == AccountData[playerid][pID]) {
            return i;
        }
    }
    return -1;
}

// Get nearest bee house to player
stock GetNearestBeeHouse(playerid) {
    new Float:minDist = 99999.0, nearestID = -1;
    foreach(new i : BeeHouses) {
        if(BeeHouseData[i][bhOwnerID] == AccountData[playerid][pID]) {
            new Float:dist = GetPlayerDistanceFromPoint(playerid, BeeHouseData[i][bhPosX], BeeHouseData[i][bhPosY], BeeHouseData[i][bhPosZ]);
            if(dist < minDist) {
                minDist = dist;
                nearestID = i;
            }
        }
    }
    return nearestID;
}

// Check if player is near any of their bee houses
stock IsPlayerNearBeeHouse(playerid, &houseid) {
    foreach(new i : BeeHouses) {
        if(BeeHouseData[i][bhOwnerID] == AccountData[playerid][pID]) {
            if(IsPlayerInRangeOfPoint(playerid, 3.0, BeeHouseData[i][bhPosX], BeeHouseData[i][bhPosY], BeeHouseData[i][bhPosZ])) {
                houseid = i;
                return 1;
            }
        }
    }
    return 0;
}

// Get free bee house slot
stock GetFreeBeeHouseSlot() {
    return Iter_Free(BeeHouses);
}

// Reset bee house data
stock ResetBeeHouseData(houseid) {
    BeeHouseData[houseid][bhID] = 0;
    BeeHouseData[houseid][bhOwnerID] = 0;
    BeeHouseData[houseid][bhPosX] = 0.0;
    BeeHouseData[houseid][bhPosY] = 0.0;
    BeeHouseData[houseid][bhPosZ] = 0.0;
    BeeHouseData[houseid][bhDurability] = 100;
    BeeHouseData[houseid][bhQueens] = 0;
    BeeHouseData[houseid][bhWorkers] = 0;
    BeeHouseData[houseid][bhHoneyStored] = 0;
    BeeHouseData[houseid][bhWaxStored] = 0;
    BeeHouseData[houseid][bhInfected] = false;
    BeeHouseData[houseid][bhCity][0] = '\0';
    BeeHouseData[houseid][bhLastProduction] = 0;
    BeeHouseData[houseid][bhObject] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
    BeeHouseData[houseid][bhLabel] = STREAMER_TAG_3D_TEXT_LABEL: INVALID_STREAMER_ID;
    BeeHouseData[houseid][bhArea] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
}
