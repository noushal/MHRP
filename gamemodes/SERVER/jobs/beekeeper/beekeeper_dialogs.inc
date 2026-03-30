/*
 *  Beekeeping Job System - Dialog Handlers
 *  By Agent47
 *  Uses easyDialog system
 */

// Bee Shop Dialog
Dialog:BEE_SHOP(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection.");
    if(GetPlayerJob(playerid) != JOB_BEEKEEPER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a beekeeper!");

    switch(listitem)
    {
        case 0: // Buy Bee House
        {
            if(AccountData[playerid][pMoney] < PRICE_BEE_HOUSE)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You don't have enough money! Need $%d", PRICE_BEE_HOUSE));

            if(GetTotalWeightFloat(playerid) >= 145.0)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is almost full!");

            TakePlayerMoneyEx(playerid, PRICE_BEE_HOUSE);
            Inventory_Add(playerid, "Bee House", 2912, 1);
            ShowItemBox(playerid, "Received 1x", "Bee House", 2912);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You bought a Bee House for $%d", PRICE_BEE_HOUSE));
        }
        case 1: // Buy Queen Bee
        {
            if(AccountData[playerid][pMoney] < PRICE_QUEEN_BEE)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You don't have enough money! Need $%d", PRICE_QUEEN_BEE));

            if(GetTotalWeightFloat(playerid) >= 149.9)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            TakePlayerMoneyEx(playerid, PRICE_QUEEN_BEE);
            Inventory_Add(playerid, "Queen Bee", 1603, 1);
            ShowItemBox(playerid, "Received 1x", "Queen Bee", 1603);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You bought a Queen Bee for $%d", PRICE_QUEEN_BEE));
        }
        case 2: // Buy Worker Bees x10
        {
            if(AccountData[playerid][pMoney] < PRICE_WORKER_BEES)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You don't have enough money! Need $%d", PRICE_WORKER_BEES));

            if(GetTotalWeightFloat(playerid) >= 149.5)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            TakePlayerMoneyEx(playerid, PRICE_WORKER_BEES);
            Inventory_Add(playerid, "Worker Bee", 1603, 10);
            ShowItemBox(playerid, "Received 10x", "Worker Bee", 1603);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You bought 10 Worker Bees for $%d", PRICE_WORKER_BEES));
        }
        case 3: // Buy Bee Medicine
        {
            if(AccountData[playerid][pMoney] < PRICE_BEE_MEDICINE)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You don't have enough money! Need $%d", PRICE_BEE_MEDICINE));

            if(GetTotalWeightFloat(playerid) >= 149.8)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            TakePlayerMoneyEx(playerid, PRICE_BEE_MEDICINE);
            Inventory_Add(playerid, "Bee Medicine", 11738, 1);
            ShowItemBox(playerid, "Received 1x", "Bee Medicine", 11738);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You bought Bee Medicine for $%d", PRICE_BEE_MEDICINE));
        }
        case 4: // Buy Bee Wax
        {
            if(AccountData[playerid][pMoney] < PRICE_BEE_WAX_BUY)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You don't have enough money! Need $%d", PRICE_BEE_WAX_BUY));

            if(GetTotalWeightFloat(playerid) >= 149.7)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            TakePlayerMoneyEx(playerid, PRICE_BEE_WAX_BUY);
            Inventory_Add(playerid, "Bee Wax", 1279, 1);
            ShowItemBox(playerid, "Received 1x", "Bee Wax", 1279);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You bought Bee Wax for $%d", PRICE_BEE_WAX_BUY));
        }
    }
    return 1;
}

// Bee House Management Dialog
Dialog:BEE_HOUSE_MANAGE(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection.");
    if(GetPlayerJob(playerid) != JOB_BEEKEEPER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a beekeeper!");

    new houseid = PlayerBeekeeperVars[playerid][bkNearHouseID];
    if(houseid == -1 || !Iter_Contains(BeeHouses, houseid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid bee house!");

    if(BeeHouseData[houseid][bhOwnerID] != AccountData[playerid][pID])
        return ShowTDN(playerid, NOTIFICATION_ERROR, "This is not your bee house!");

    switch(listitem)
    {
        case 0: // Add Queen Bees
        {
            if(!PlayerHasItem(playerid, "Queen Bee"))
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Queen Bees in your inventory!");

            if(BeeHouseData[houseid][bhQueens] >= MAX_QUEENS_PER_HOUSE)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("This bee house already has maximum queens (%d)!", MAX_QUEENS_PER_HOUSE));

            Dialog_Show(playerid, BEE_ADD_QUEEN, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Queen Bees",
                sprintf("Current Queens: %d/%d\nYou have: %d Queen Bees\n\nEnter amount to add:",
                    BeeHouseData[houseid][bhQueens], MAX_QUEENS_PER_HOUSE,
                    Inventory_Count(playerid, "Queen Bee")),
                "Add", "Cancel");
        }
        case 1: // Add Worker Bees
        {
            if(!PlayerHasItem(playerid, "Worker Bee"))
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Worker Bees in your inventory!");

            if(BeeHouseData[houseid][bhWorkers] >= MAX_WORKERS_PER_HOUSE)
                return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("This bee house already has maximum workers (%d)!", MAX_WORKERS_PER_HOUSE));

            Dialog_Show(playerid, BEE_ADD_WORKER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Add Worker Bees",
                sprintf("Current Workers: %d/%d\nYou have: %d Worker Bees\n\nEnter amount to add:",
                    BeeHouseData[houseid][bhWorkers], MAX_WORKERS_PER_HOUSE,
                    Inventory_Count(playerid, "Worker Bee")),
                "Add", "Cancel");
        }
        case 2: // Collect Honey
        {
            if(BeeHouseData[houseid][bhHoneyStored] <= 0)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no honey to collect!");

            if(GetTotalWeightFloat(playerid) >= 149.5)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            new amount = BeeHouseData[houseid][bhHoneyStored];
            new honeyItem[16];
            format(honeyItem, sizeof(honeyItem), "%s", GetHoneyItemByCity(BeeHouseData[houseid][bhCity]));

            Inventory_Add(playerid, honeyItem, 2958, amount);
            BeeHouseData[houseid][bhHoneyStored] = 0;
            SaveBeeHouse(houseid);
            UpdateBeeHouseLabel(houseid);

            ShowItemBox(playerid, sprintf("Received %dx", amount), honeyItem, 2958);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You collected %d %s!", amount, honeyItem));
        }
        case 3: // Collect Wax
        {
            if(BeeHouseData[houseid][bhWaxStored] <= 0)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "There is no wax to collect!");

            if(GetTotalWeightFloat(playerid) >= 149.7)
                return ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");

            new amount = BeeHouseData[houseid][bhWaxStored];

            Inventory_Add(playerid, "Bee Wax", 1279, amount);
            BeeHouseData[houseid][bhWaxStored] = 0;
            SaveBeeHouse(houseid);
            UpdateBeeHouseLabel(houseid);

            ShowItemBox(playerid, sprintf("Received %dx", amount), "Bee Wax", 1279);
            ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You collected %d Bee Wax!", amount));
        }
        case 4: // Use Medicine
        {
            if(!BeeHouseData[houseid][bhInfected])
                return ShowTDN(playerid, NOTIFICATION_INFO, "This bee house is not infected.");

            if(!PlayerHasItem(playerid, "Bee Medicine"))
                return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Bee Medicine!");

            Inventory_Remove(playerid, "Bee Medicine", 1);
            BeeHouseData[houseid][bhInfected] = false;
            SaveBeeHouse(houseid);
            UpdateBeeHouseLabel(houseid);

            ShowItemBox(playerid, "Used 1x", "Bee Medicine", 11738);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You cured the bee house infection!");
        }
        case 5: // View Status
        {
            new statusStr[512], infectedStr[32];
            if(BeeHouseData[houseid][bhInfected]) {
                format(infectedStr, sizeof(infectedStr), ""RED"INFECTED!");
            } else {
                format(infectedStr, sizeof(infectedStr), ""GREEN"Healthy");
            }

            format(statusStr, sizeof(statusStr), ""WHITE"Bee House Status\n\nLocation: "YELLOW"%s\n"WHITE"Queens: "YELLOW"%d/%d\n"WHITE"Workers: "YELLOW"%d/%d\n"WHITE"Honey Stored: "YELLOW"%d\n"WHITE"Wax Stored: "YELLOW"%d\n"WHITE"Durability: "YELLOW"%d%%\n"WHITE"Health Status: %s", BeeHouseData[houseid][bhCity], BeeHouseData[houseid][bhQueens], MAX_QUEENS_PER_HOUSE, BeeHouseData[houseid][bhWorkers], MAX_WORKERS_PER_HOUSE, BeeHouseData[houseid][bhHoneyStored], BeeHouseData[houseid][bhWaxStored], BeeHouseData[houseid][bhDurability], infectedStr);

            Dialog_Show(playerid, BEE_STATUS_VIEW, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Bee House Status",
                statusStr, "Close", "");
        }
    }
    return 1;
}

// Status View Dialog (just close button)
Dialog:BEE_STATUS_VIEW(playerid, response, listitem, inputtext[])
{
    return 1;
}

// Add Queen Dialog
Dialog:BEE_ADD_QUEEN(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection.");

    new houseid = PlayerBeekeeperVars[playerid][bkNearHouseID];
    if(houseid == -1 || !Iter_Contains(BeeHouses, houseid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid bee house!");

    new amount = strval(inputtext);
    if(amount <= 0)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

    new available = Inventory_Count(playerid, "Queen Bee");
    if(amount > available)
        return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You only have %d Queen Bees!", available));

    new spaceLeft = MAX_QUEENS_PER_HOUSE - BeeHouseData[houseid][bhQueens];
    if(amount > spaceLeft)
        return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Can only add %d more queens!", spaceLeft));

    Inventory_Remove(playerid, "Queen Bee", amount);
    BeeHouseData[houseid][bhQueens] += amount;
    SaveBeeHouse(houseid);
    UpdateBeeHouseLabel(houseid);

    ShowItemBox(playerid, sprintf("Removed %dx", amount), "Queen Bee", 1603);
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Added %d Queen Bees to the bee house!", amount));
    return 1;
}

// Add Worker Dialog
Dialog:BEE_ADD_WORKER(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection.");

    new houseid = PlayerBeekeeperVars[playerid][bkNearHouseID];
    if(houseid == -1 || !Iter_Contains(BeeHouses, houseid))
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid bee house!");

    new amount = strval(inputtext);
    if(amount <= 0)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

    new available = Inventory_Count(playerid, "Worker Bee");
    if(amount > available)
        return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You only have %d Worker Bees!", available));

    new spaceLeft = MAX_WORKERS_PER_HOUSE - BeeHouseData[houseid][bhWorkers];
    if(amount > spaceLeft)
        return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("Can only add %d more workers!", spaceLeft));

    Inventory_Remove(playerid, "Worker Bee", amount);
    BeeHouseData[houseid][bhWorkers] += amount;
    SaveBeeHouse(houseid);
    UpdateBeeHouseLabel(houseid);

    ShowItemBox(playerid, sprintf("Removed %dx", amount), "Worker Bee", 1603);
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Added %d Worker Bees to the bee house!", amount));
    return 1;
}

// Honey Market Dialog (for selling at market type 10)
Dialog:BEE_MARKET_SELL(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection.");

    switch(listitem)
    {
        case 0: // LS Honey
        {
            new total = Inventory_Count(playerid, "LS Honey");
            if(total <= 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any LS Honey!");

            new valuepay = total * SELL_LS_HONEY;
            Inventory_Remove(playerid, "LS Honey", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "LS HONEY", 2958);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
        }
        case 1: // LV Honey
        {
            new total = Inventory_Count(playerid, "LV Honey");
            if(total <= 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any LV Honey!");

            new valuepay = total * SELL_LV_HONEY;
            Inventory_Remove(playerid, "LV Honey", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "LV HONEY", 2958);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
        }
        case 2: // SF Honey
        {
            new total = Inventory_Count(playerid, "SF Honey");
            if(total <= 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any SF Honey!");

            new valuepay = total * SELL_SF_HONEY;
            Inventory_Remove(playerid, "SF Honey", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "SF HONEY", 2958);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
        }
        case 3: // Bee Wax
        {
            new total = Inventory_Count(playerid, "Bee Wax");
            if(total <= 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any Bee Wax!");

            new valuepay = total * SELL_BEE_WAX;
            Inventory_Remove(playerid, "Bee Wax", total);
            GivePlayerMoneyEx(playerid, valuepay);
            ShowItemBox(playerid, sprintf("REMOVED %dx", total), "BEE WAX", 1279);
            ShowItemBox(playerid, sprintf("ADDED %s", FormatMoney(valuepay)), "MONEY", 1212);
        }
    }
    return 1;
}

// Confirm Place Bee House Dialog
Dialog:BEE_CONFIRM_PLACE(playerid, response, listitem, inputtext[])
{
    if(!response) {
        PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
        return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled placing the bee house.");
    }

    if(GetPlayerJob(playerid) != JOB_BEEKEEPER) {
        PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a beekeeper!");
    }

    if(!PlayerHasItem(playerid, "Bee House")) {
        PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a Bee House in your inventory!");
    }

    // Check if this is not the first house - must be within radius
    new firstHouse = GetPlayerFirstBeeHouse(playerid);
    if(firstHouse != -1) {
        new Float:dist = GetPlayerDistanceFromPoint(playerid,
            BeeHouseData[firstHouse][bhPosX],
            BeeHouseData[firstHouse][bhPosY],
            BeeHouseData[firstHouse][bhPosZ]);
        if(dist > BEE_HOUSE_PLACE_RADIUS) {
            PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
            return ShowTDN(playerid, NOTIFICATION_ERROR, sprintf("You must place bee houses within %.0fm of your first house!", BEE_HOUSE_PLACE_RADIUS));
        }
    }

    // Place the bee house
    PlaceBeeHouse(playerid);
    PlayerBeekeeperVars[playerid][bkPlacingHouse] = 0;
    return 1;
}
