
new c_verific[MAX_PLAYERS];

hook OnPlayerConnect(playerid)
{
    if(c_verific[playerid] == 0)
    {
        c_verific[playerid] = SetTimerEx("VerificShot", 50, true, "i", playerid);
    }
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(c_verific[playerid]);
    DeletePVar(playerid, "c_velocity_u");
    c_verific[playerid] = 0;
    return 1;
}


forward VerificShot(playerid);
public VerificShot(playerid)
{
    if(IsPlayerInAnyVehicle(playerid))
    {
        new statev = GetPlayerState(playerid);
        if(statev == PLAYER_STATE_DRIVER) {
            new vehicleid = GetPlayerVehicleID(playerid);
            if(GetPVarInt(playerid, "c_velocity_u") == 0)
            {
                if(GetVehicleSpeed(vehicleid) < 20)
                {
                    SetPVarInt(playerid, "c_velocity_u", 1);
                }
            }
            else
            {
                if(GetVehicleSpeed(vehicleid) >= 74)
                {
                    //SendPlayerLog(playerid, "SUSPECTED", "Speed-Hack", "1145127021094121570");
                    format(Strcmd1, sizeof(Strcmd1), "{FFFFFF}Hello, {FF000E}%s\n\n{FFFFFF}You have been kicked for suspected: {FF000E}Speed-Hack\n\n{FFFFFF}Note: If this violation continues, the punishment will be more severe. If this is a mistake,\nplease contact an Admin!",  AccountData[playerid][pName]);
                    ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "KCRP | Anti-Cheater", Strcmd1, "Okay", "");
                    KickEx(playerid);
                }
            }
            if(GetVehicleSpeed(vehicleid) > 20)
            {
                SetPVarInt(playerid, "c_velocity_u", 0);
            }
        }
    }
    return 1;
}

