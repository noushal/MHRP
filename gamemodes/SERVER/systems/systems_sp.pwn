#include <YSI_Coding\y_hooks>

CMD:ilovemhrp(playerid, params[])
{
    if(IsPlayerInAnyVehicle(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are in a vehicle!");
    if(AccountData[playerid][pStarterpack]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have already claimed the starter pack!");

    new Float:posx,Float:posy,Float:posz;
    GetPlayerPos(playerid, posx,posy,posz);
    Inventory_Remove(playerid, "Backpack");
    Inventory_Add(playerid, "Smartphone", 18870, 1);
    Inventory_Add(playerid, "Fried Rice", 2355, 10);
    Inventory_Add(playerid, "Iced Tea", 1546, 10);
    ShowItemBox(playerid, "Received 1x", "Smartphone", 18870);
    ShowItemBox(playerid, "Received 10x", "Fried Rice", 2355);
    ShowItemBox(playerid, "Received 10x", "Iced Tea", 1546);   
    AccountData[playerid][pStarterpack] = true;
    Vehicle_Create(playerid, 468, FACTION_NONE, posx, posy, posz, 0.0, 1, 1, 10000);
    //PutPlayerInVehicle(playerid, vehicleid, 0);
    return 1;
}
