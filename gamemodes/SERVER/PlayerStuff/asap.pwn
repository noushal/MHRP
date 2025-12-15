//#include <YSI_Coding/y_hooks>

new SmokeObject[MAX_PLAYERS];

CMD:asap(playerid, const params[])
{
    if (!IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, 0xFF0000FF, "You must be inside a vehicle!");

    new vehicleid = GetPlayerVehicleID(playerid);

    if (strcmp(params, "on", true) == 0)
    {
        if (SmokeObject[playerid] != INVALID_OBJECT_ID)
            return SendClientMessage(playerid, 0xFFFF00FF, "Exhaust smoke is already active!");

        CreateBlackSmoke(playerid, vehicleid);
        SendClientMessage(playerid, 0x00FF00FF, "Exhaust smoke has been ACTIVATED!");
    }
    else if (strcmp(params, "off", true) == 0)
    {
        if (SmokeObject[playerid] == INVALID_OBJECT_ID)
            return SendClientMessage(playerid, 0xFFFF00FF, "Exhaust smoke is already off!");

        DestroyBlackSmoke(playerid);
        SendClientMessage(playerid, 0xFF0000FF, "Exhaust smoke has been DEACTIVATED!");
    }
    else
    {
        SendClientMessage(playerid, 0xFFFFFF00, "Usage: /asap [on/off]");
    }
    return 1;
}

CreateBlackSmoke(playerid, vehicleid)
{
    if (SmokeObject[playerid] != INVALID_OBJECT_ID) return;

    new Float:x, Float:y, Float:z;
    GetVehiclePos(vehicleid, x, y, z);

    // Adjust the position so that the effect is on the exhaust
    x -= 1.2;  // Move back
    y += 0.3;  // Slightly to the side
    z -= 0.5;  // Move down a bit

    // Create a thick black smoke object (18723)
    SmokeObject[playerid] = CreateDynamicObject(18723, x, y, z, 0.000000, 0.000000, 0.000000, 0, 0, -1, 300.00, 300.00);

    // Attach to vehicle
    AttachDynamicObjectToVehicle(SmokeObject[playerid], vehicleid, -1.2, 0.3, -0.5, 0.0, 0.0, 0.0);

    // Timer to update the effect
    SetTimerEx("UpdateBlackSmoke", 2000, true, "d", playerid);
}

DestroyBlackSmoke(playerid)
{
    if (SmokeObject[playerid] != INVALID_OBJECT_ID)
    {
        DestroyDynamicObject(SmokeObject[playerid]);
        SmokeObject[playerid] = INVALID_OBJECT_ID;
    }
}

function UpdateBlackSmoke(playerid)
{
    if (!IsPlayerInAnyVehicle(playerid))
    {
        DestroyBlackSmoke(playerid);
        return 0;
    }

    new vehicleid = GetPlayerVehicleID(playerid);
    new Float:x, Float:y, Float:z;
    GetVehiclePos(vehicleid, x, y, z);

    // Update the smoke effect position to keep it on the exhaust
    x -= 1.2;
    y += 0.3;
    z -= 0.5;

    SetDynamicObjectPos(SmokeObject[playerid], x, y, z);
    return 1;
}
