#include <YSI\y_hooks>

hook OnPlayerDisconnect(playerid, reason)
{
    forex(i, 3)
    {
        PlayerTextDrawDestroy(playerid, PlayerTextdraws[playerid][textdraw_taxi][i]);
    }
    return 1;
}

IsPlayerInsideTaxi(playerid)
{
    new vehicleid = GetPlayerVehicleID(playerid);

    if(GetVehicleModel(vehicleid) == 420 || GetVehicleModel(vehicleid) == 438 || GetVehicleModel(vehicleid) == 561 || GetVehicleModel(vehicleid) == 405)
    {
        foreach(new i : Player)
        {
            if((i != playerid) && (AccountData[i][pFaction] == FACTION_TRANSPORT && AccountData[i][pDutyTrans] && AccountData[i][pTaxiDuty] && GetPlayerState(i) == PLAYER_STATE_DRIVER) && GetPlayerVehicleID(i) == vehicleid)
            {
                return 1;
            }
        }
    }
    return 0;
}

LeaveTaxi(playerid, driverid)
{
    if(driverid != INVALID_PLAYER_ID && IsPlayerConnected(driverid))
    {
        TakePlayerMoneyEx(playerid, AccountData[playerid][pTaxiFee]);
        GivePlayerMoneyEx(driverid, AccountData[playerid][pTaxiFee]);

        SendCustomMessage(playerid, "[Transportation Fare]", "You have paid "GREEN"%s"WHITE" to the Transportation driver", FormatMoney(AccountData[playerid][pTaxiFee]));
        SendCustomMessage(driverid, "[Transportation Fare]", "You received a payment of "GREEN"%s"WHITE" from "YELLOW"%s(%d)"WHITE" as a Transportation passenger", FormatMoney(AccountData[playerid][pTaxiFee]), ReturnName(playerid), playerid);

        AccountData[playerid][pTaxiFee] = 0;
        AccountData[playerid][pTaxiPlayer] = INVALID_PLAYER_ID;
        AccountData[playerid][pTaxiRunDistance] = 0;
    }
    return 1;
}

Taxi_GUI(playerid, bool:mode)
{
    if(mode)
    {
        PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_taxi][0]);
        PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_taxi][1]);
        PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_taxi][2]);
    }
    else
    {   
        PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_taxi][0]);
        PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_taxi][1]);
        PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_taxi][2]);
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_TRANSORDER:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have cancelled the selection.");
            if(AccountData[playerid][pTaxiPlayer] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently a passenger in a Transportation vehicle!");

            new Float:x, Float:y, Float:z;
            GetPlayerPos(playerid, x, y, z);
            if(isnull(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_TRANSORDER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Order Transportation",
                "Error: Cannot be empty!\nHi, where do you want to go today?", "Input", "Cancel");
                return 1;
            }

            if(IsNumeric(inputtext))
            {
                ShowPlayerDialog(playerid, DIALOG_TRANSORDER, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Order Transportation",
                "Error: Cannot be numbers!\nHi, where do you want to go today?", "Input", "Cancel");
                return 1;
            }

            foreach(new i : Player) if (AccountData[i][pFaction] == FACTION_TRANSPORT && AccountData[i][pDutyTrans])
            {
                SendCustomMessage(i, "[Transportation Request]", "Client: "YELLOW"(id: %d) %s"WHITE" Phone: "LIGHTGREEN"%s"WHITE" Lock: "SKYBLUE"%s", playerid, ReturnName(playerid), AccountData[playerid][pPhone], GetLocation(x, y, z));
                SendCustomMessage(i, "[Message]", "[ "ORANGE"%s"WHITE" ]", inputtext);
                SendCustomMessage(i, "NOTE", "Use the command "YELLOW"'/accept taxi [client id]'"WHITE" to respond to the call");
            }
            AccountData[playerid][pTaxiOrder] = 1;
            SetPVarFloat(playerid, "pX", x);
            SetPVarFloat(playerid, "pY", y);
            SetPVarFloat(playerid, "pZ", z);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully ordered transportation");
        }
    }
    return 1;
}

CMD:taxiduty(playerid, params[])
{
    if(AccountData[playerid][pFaction] != FACTION_TRANSPORT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Transportation faction!");
    if(!AccountData[playerid][pDutyTrans]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be on Transportation duty first!");
    if(!IsPlayerInAnyVehicle(playerid) || GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must be driving a vehicle to use this!");

    if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 420 || GetVehicleModel(GetPlayerVehicleID(playerid)) == 438 || GetVehicleModel(GetPlayerVehicleID(playerid)) == 561 || GetVehicleModel(GetPlayerVehicleID(playerid)) == 405)
    {
        if(!AccountData[playerid][pTaxiDuty])
        {
            AccountData[playerid][pTaxiDuty] = 1;
            Info(playerid, "You have "GREEN"activated"WHITE" the meter");
            Taxi_GUI(playerid, true);
        }
        else
        {
            AccountData[playerid][pTaxiDuty] = 0;
            Info(playerid, "You have "RED"deactivated"WHITE" the meter");
            Taxi_GUI(playerid, false);
        }
    }
    else ShowTDN(playerid, NOTIFICATION_ERROR, "This is not a Transportation vehicle!");
    return 1;
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(newstate == PLAYER_STATE_ONFOOT && oldstate == PLAYER_STATE_DRIVER)
    {
        if(AccountData[playerid][pDutyTrans] && AccountData[playerid][pTaxiDuty] && AccountData[playerid][pFaction] == FACTION_TRANSPORT)
        {
            /*foreach (new i : Player) if (AccountData[i][pTaxiPlayer] == playerid && IsPlayerInVehicle(i, GetPlayerVehicleID(playerid))) {
                LeaveTaxi(i, playerid);
            }*/

            Taxi_GUI(playerid, false);
        }
    }
    if(newstate == PLAYER_STATE_DRIVER && AccountData[playerid][pFaction] == FACTION_TRANSPORT)
    {
        if(AccountData[playerid][pDutyTrans] && AccountData[playerid][pTaxiDuty])
        {
            if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 420 || GetVehicleModel(GetPlayerVehicleID(playerid)) == 438 || GetVehicleModel(GetPlayerVehicleID(playerid)) == 561 || GetVehicleModel(GetPlayerVehicleID(playerid)) == 405)
            {
                Taxi_GUI(playerid, true);
            }
        }
    }
    if(newstate == PLAYER_STATE_PASSENGER && IsPlayerInsideTaxi(playerid)) 
    {
        if(AccountData[playerid][pMoney] < 1)
        {
            RemovePlayerFromVehicle(playerid);
            SendClientMessageEx(playerid, X11_ORANGE1, "Taxi: "WHITE"Exited the taxi, you do not have enough money!");
            return 1;
        }
        new driverid = GetVehicleDriver(GetPlayerVehicleID(playerid));

        AccountData[playerid][pTaxiFee] = 0;
        AccountData[playerid][pTaxiPlayer] = driverid;

        Info(driverid, ""YELLOW"%s(%d)"WHITE" entered as a passenger.", ReturnName(playerid), playerid);
        Info(playerid, "You entered the taxi of "YELLOW"%s(%d)", ReturnName(driverid), driverid);
        GetPlayerPos(playerid, AccountData[playerid][tPos][0], AccountData[playerid][tPos][1], AccountData[playerid][tPos][2]);
    }
    if(oldstate == PLAYER_STATE_PASSENGER && AccountData[playerid][pTaxiFee] > 0 && AccountData[playerid][pTaxiPlayer] != INVALID_PLAYER_ID)
    {
        LeaveTaxi(playerid, AccountData[playerid][pTaxiPlayer]);
        forex(i, 3) PlayerTextDrawHide(playerid, PlayerTextdraws[playerid][textdraw_taxi][i]);
    }
    return 1;
}

ptask Player_TaxiUpdate[1000](playerid)
{
    if(!SQL_IsCharacterLogged(playerid))
        return 0;
    
    new earned = 0;

    // Taxi Gui Display
    if(AccountData[playerid][pFaction] == FACTION_TRANSPORT && AccountData[playerid][pDutyTrans])
    {
        foreach(new i : Player) if(IsPlayerInVehicle(i, GetPlayerVehicleID(playerid)))
        {
            if(AccountData[i][pTaxiPlayer] == playerid)
            {
                earned += AccountData[i][pTaxiFee];
            }
        }

        PlayerTextDrawSetString(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], sprintf("%s", FormatMoney(earned)));
    }

    if(IsPlayerInsideTaxi(playerid))
    {
        new
            Float:x, 
            Float:y,
            Float:z;
        
        GetPlayerPos(playerid, x, y, z);

        new Float:distance = GetDistanceBetweenPoints(AccountData[playerid][tPos][0], AccountData[playerid][tPos][1], AccountData[playerid][tPos][2], x, y, z);

        if(distance > 100.0)
        {
            GetPlayerPos(playerid, AccountData[playerid][tPos][0], AccountData[playerid][tPos][1], AccountData[playerid][tPos][2]);
            AccountData[playerid][pTaxiFee] += 30;

            if(++AccountData[playerid][pTaxiRunDistance] == 5)
            {
                GivePlayerMoneyEx(AccountData[playerid][pTaxiPlayer], 150);
                Info(AccountData[playerid][pTaxiPlayer], "You received a $150 bonus from the government for a 100-meter trip.");
                AccountData[playerid][pTaxiRunDistance] = 0;
            }
        }
        forex(i, 3) {
            PlayerTextDrawSetString(playerid, PlayerTextdraws[playerid][textdraw_taxi][2], sprintf("%s", FormatMoney(AccountData[playerid][pTaxiFee])));
            PlayerTextDrawShow(playerid, PlayerTextdraws[playerid][textdraw_taxi][i]);
        }
    }
    return 1;
}

/*CMD:122(playerid, params[])
{
    if(!SQL_IsCharacterLogged(playerid)) return 0;
    
    new notes[125];
    if(sscanf(params, "s[125]", notes)) return Syntax(playerid, "/122 [mau diantar kemana?]");
    if(strlen(params) < 0) return Error(playerid, "Message No dapat kosong!");
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);

    foreach(new i : Player) if (AccountData[i][pJob] == JOB_TAXI && AccountData[i][pJobDuty])
    {
        SendCustomMessage(i, "[Taxi Request]", "Client: "YELLOW"(id: %d) %s"WHITE" Phone: "LIGHTGREEN"%s"WHITE" Lock: "SKYBLUE"%s", playerid, ReturnName(playerid), AccountData[playerid][pPhone], GetLocation(x, y, z));
        SendCustomMessage(i, "[Message]", "[ "ORANGE"%s"WHITE" ]", notes);
        SendCustomMessage(i, "NOTE", "Use Command "YELLOW"'/accept taxi [client id]'"WHITE" None merespon panggilan");
    }
    AccountData[playerid][pTaxiOrder] = 1;
    SetPVarFloat(playerid, "pX", x);
    SetPVarFloat(playerid, "pY", y);
    SetPVarFloat(playerid, "pZ", z);
    ShowTDN(playerid, NOTIFICATION_SUKSES, "Berhasil memesan Taxi, tunggu respon driver!");
    return 1;
}

CMD:jobduty(playerid, params[])
{
    if(AccountData[playerid][pJob] != JOB_TAXI)
        return Error(playerid, "Anda bukan seorang supir taxi!");
    
    if(AccountData[playerid][pInjured])
        return Error(playerid, "Anda No dapat duty ketika sedang pingsan!");
    
    if(AccountData[playerid][pMaskOn])
        return Error(playerid, "Lepas topeng terlebih dahulu!");
    
    if(AccountData[playerid][pJobDuty])
    {
        AccountData[playerid][pJobDuty] = 0;
        Taxi_GUI(playerid, false);
        Info(playerid, "Anda sekarang "RED"Off Duty"WHITE" sebagai taxi driver");
    }
    else
    {
        new modelid = GetVehicleModel(GetPlayerVehicleID(playerid));

        if(modelid != 420 && modelid != 438)
            return Error(playerid, "Kamu harus didalam Vehicle taxi!");
        
        if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
            return Error(playerid, "Anda harus to Driver jika ingin Duty Taxi!");
        
        foreach (new i : Player) if (AccountData[i][pTaxiPlayer] == playerid && IsPlayerInVehicle(i, GetPlayerVehicleID(playerid))) {
            LeaveTaxi(i, playerid);
        }

        Info(playerid, "Anda sekarang "GREEN"On Duty"WHITE" sebagai taxi driver");

        Taxi_GUI(playerid, true);
        AccountData[playerid][pJobDuty] = 1;
    }
    return 1;
}*/
