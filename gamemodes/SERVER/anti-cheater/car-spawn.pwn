new g_streamingPlayer[MAX_VEHICLES];
new g_streamedCars[MAX_PLAYERS];

#define  ACS_MAX_STREAMIN 100

hook OnPlayerUpdate(playerid)
{
    if(GetPlayerVehicleID(playerid) != 0)
    {
        if(GetPlayerVehicleID(playerid) != GetPVarInt(playerid, "Veiculo_Anterior"))
        {
            if(GetPVarInt(playerid, "Troca_Veiculo") > gettime())
            {
                if(AccountData[playerid][pAdmin] == 0)
                {
                    format(Strcmd, sizeof(Strcmd), "{FFFFFF}Hello, {FF000E}%s\n\n{FFFFFF}You have been kicked for suspected: {FF000E}CarTroll-Hack\n\n{FFFFFF}Note: If this violation continues, the punishment will be more severe. If this is a mistake,\nplease contact an Admin!",  AccountData[playerid][pName]);
                    ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "KCRP | Anti-Cheater", Strcmd, "Okay", "");
                   	KickEx(playerid);
                }
            }
            SetPVarInt(playerid, "Veiculo_Anterior", GetPlayerVehicleID(playerid));
            SetPVarInt(playerid, "Troca_Veiculo", gettime() + 2);
        }
    }

    if(g_streamedCars[playerid] >= ACS_MAX_STREAMIN)
	{
		for(new v; v < MAX_VEHICLES; v++)
		{
			if(!IsValidVehicle(v) || g_streamingPlayer[v] != playerid) continue;
			DestroyVehicle(v);
		}
        if(AccountData[playerid][pAdmin] == 0)
        {
            format(Strcmd, sizeof(Strcmd), "{FFFFFF}Hello, {FF000E}%s\n\n{FFFFFF}You have been kicked for suspected: {FF000E}CarTroll-Hack\n\n{FFFFFF}Note: If this violation continues, the punishment will be more severe. If this is a mistake,\nplease contact an Admin!",  AccountData[playerid][pName]);
            ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "KCRP | Anti-Cheater", Strcmd, "Okay", "");
            KickEx(playerid);
        }
	}
    return 1;
}

hook OnVehicleStreamIn(vehicleid, forplayerid)
{
	g_streamingPlayer[vehicleid] = forplayerid;
	g_streamedCars[forplayerid]++;
	return 1;
}

hook OnVehicleStreamOut(vehicleid, forplayerid)
{
	if(g_streamingPlayer[vehicleid] == forplayerid)
	{
		g_streamingPlayer[vehicleid] = INVALID_PLAYER_ID;
	}
	if(g_streamedCars[forplayerid] > 0)
	{
		g_streamedCars[forplayerid]--;
	}
	return 1;
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(AccountData[playerid][pAdmin] == 0)
    {
        if(newstate == PLAYER_STATE_DRIVER) //entered as driver
        {
            if((GetTickCount()-GetPVarInt(playerid, "cartime")) < 1000) // enters veh as driver faster than 1 once
            {
                SetPVarInt(playerid, "carspam", GetPVarInt(playerid, "carspam")+1);//Increase ticks
                if(GetPVarInt(playerid, "carspam") >= 5) // allows 5 seconds leeway to compensate for glitching, then kicks
                {
                    format(Strcmd, sizeof(Strcmd), "{FFFFFF}Hello, {FF000E}%s\n\n{FFFFFF}You have been kicked for suspected: {FF000E}CarTroll-Hack\n\n{FFFFFF}Note: If this violation continues, the punishment will be more severe. If this is a mistake,\nplease contact an Admin!",  AccountData[playerid][pName]);
                    ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "KCRP | Anti-Cheater", Strcmd, "Okay", "");
                    KickEx(playerid);
                }
            }
            SetPVarInt(playerid, "cartime", GetTickCount());//Last time entered car
        }
    }
    return 1;
}

