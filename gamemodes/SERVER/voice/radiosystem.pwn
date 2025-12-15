#include <YSI\y_hooks>

new PlayerText: NXRP_RadioTD[MAX_PLAYERS][13];
new PlayerText: NXRP_VoiceTD[MAX_PLAYERS][1];

new bool: ToggleRadio[MAX_PLAYERS] = { false, ... };
new bool: RadioMicOn[MAX_PLAYERS] = { false, ... };
new PlayerInFreq[MAX_PLAYERS];

VoiceSistemLoadTextdraw(playerid)
{
    NXRP_RadioTD[playerid][0] = CreatePlayerTextDraw(playerid, 393.000, 366.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][0], 100.000, 90.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][0], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][0], 255);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][0], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][0], 1);

    NXRP_RadioTD[playerid][1] = CreatePlayerTextDraw(playerid, 396.000, 380.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][1], 94.000, 34.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][1], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][1], -1448498689);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][1], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][1], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][1], 1);

    NXRP_RadioTD[playerid][2] = CreatePlayerTextDraw(playerid, 397.000, 414.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][2], 30.000, 18.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][2], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][2], 1768516095);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][2], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][2], 1);

    NXRP_RadioTD[playerid][3] = CreatePlayerTextDraw(playerid, 459.000, 414.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][3], 30.000, 18.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][3], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][3], 1768516095);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][3], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][3], 1);

    NXRP_RadioTD[playerid][4] = CreatePlayerTextDraw(playerid, 429.000, 414.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][4], 28.000, 18.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][4], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][4], 1768516095);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][4], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][4], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][4], 1);

    NXRP_RadioTD[playerid][5] = CreatePlayerTextDraw(playerid, 443.000, 366.000, "Nexoduslkie");
    PlayerTextDrawLetterSize(playerid, NXRP_RadioTD[playerid][5], 0.170, 1.299);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][5], 2);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][5], -1);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][5], 150);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][5], 1);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][5], 1);

    NXRP_RadioTD[playerid][6] = CreatePlayerTextDraw(playerid, 409.000, 383.000, "FREQ");
    PlayerTextDrawLetterSize(playerid, NXRP_RadioTD[playerid][6], 0.180, 1.399);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][6], 2);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][6], 255);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][6], 150);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][6], 1);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][6], 1);

    NXRP_RadioTD[playerid][7] = CreatePlayerTextDraw(playerid, 442.000, 391.000, "0");
    PlayerTextDrawLetterSize(playerid, NXRP_RadioTD[playerid][7], 0.369, 1.800);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][7], 2);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][7], 255);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][7], 150);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][7], 3);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][7], 1);

    NXRP_RadioTD[playerid][8] = CreatePlayerTextDraw(playerid, 412.000, 415.000, "power");
    PlayerTextDrawLetterSize(playerid, NXRP_RadioTD[playerid][8], 0.180, 1.600);
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][8], 11.000, 25.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][8], 2);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][8], 150);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][8], 2);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][8], 1);
    PlayerTextDrawSetSelectable(playerid, NXRP_RadioTD[playerid][8], 1);

    NXRP_RadioTD[playerid][9] = CreatePlayerTextDraw(playerid, 443.000, 415.000, "ttp");
    PlayerTextDrawLetterSize(playerid, NXRP_RadioTD[playerid][9], 0.180, 1.600);
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][9], 11.000, 25.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][9], 2);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][9], 150);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][9], 2);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][9], 1);
    PlayerTextDrawSetSelectable(playerid, NXRP_RadioTD[playerid][9], 1);

    NXRP_RadioTD[playerid][10] = CreatePlayerTextDraw(playerid, 474.000, 415.000, "setfq");
    PlayerTextDrawLetterSize(playerid, NXRP_RadioTD[playerid][10], 0.180, 1.600);
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][10], 11.000, 25.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][10], 2);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][10], 150);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][10], 2);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][10], 1);
    PlayerTextDrawSetSelectable(playerid, NXRP_RadioTD[playerid][10], 1);

    NXRP_RadioTD[playerid][11] = CreatePlayerTextDraw(playerid, 456.000, 356.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][11], 21.000, 10.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][11], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][11], 255);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][11], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][11], 1);

    NXRP_RadioTD[playerid][12] = CreatePlayerTextDraw(playerid, 480.000, 328.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, NXRP_RadioTD[playerid][12], 9.000, 39.000);
    PlayerTextDrawAlignment(playerid, NXRP_RadioTD[playerid][12], 1);
    PlayerTextDrawColor(playerid, NXRP_RadioTD[playerid][12], 255);
    PlayerTextDrawSetShadow(playerid, NXRP_RadioTD[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_RadioTD[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, NXRP_RadioTD[playerid][12], 255);
    PlayerTextDrawFont(playerid, NXRP_RadioTD[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, NXRP_RadioTD[playerid][12], 1);

    NXRP_VoiceTD[playerid][0] = CreatePlayerTextDraw(playerid, 563.000, 427.000, "VOICE: ~B~NORMAL");
    PlayerTextDrawLetterSize(playerid, NXRP_VoiceTD[playerid][0], 0.220, 1.399);
    PlayerTextDrawAlignment(playerid, NXRP_VoiceTD[playerid][0], 1);
    PlayerTextDrawColor(playerid, NXRP_VoiceTD[playerid][0], -1);
    PlayerTextDrawSetShadow(playerid, NXRP_VoiceTD[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, NXRP_VoiceTD[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, NXRP_VoiceTD[playerid][0], 150);
    PlayerTextDrawFont(playerid, NXRP_VoiceTD[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, NXRP_VoiceTD[playerid][0], 1);

    // NXRP_VoiceTD[playerid][0] = CreatePlayerTextDraw(playerid, 398.000, 413.000, "LD_BUM:blkdot");
    // PlayerTextDrawTextSize(playerid, NXRP_VoiceTD[playerid][0], 8.000, 6.000);
    // PlayerTextDrawAlignment(playerid, NXRP_VoiceTD[playerid][0], 1);
    // PlayerTextDrawColor(playerid, NXRP_VoiceTD[playerid][0], -1);
    // PlayerTextDrawSetShadow(playerid, NXRP_VoiceTD[playerid][0], 0);
    // PlayerTextDrawSetOutline(playerid, NXRP_VoiceTD[playerid][0], 0);
    // PlayerTextDrawBackgroundColor(playerid, NXRP_VoiceTD[playerid][0], 255);
    // PlayerTextDrawFont(playerid, NXRP_VoiceTD[playerid][0], 4);
    // PlayerTextDrawSetProportional(playerid, NXRP_VoiceTD[playerid][0], 1);

    // NXRP_VoiceTD[playerid][1] = CreatePlayerTextDraw(playerid, 398.000, 421.000, "LD_BUM:blkdot");
    // PlayerTextDrawTextSize(playerid, NXRP_VoiceTD[playerid][1], 8.000, 6.000);
    // PlayerTextDrawAlignment(playerid, NXRP_VoiceTD[playerid][1], 1);
    // PlayerTextDrawColor(playerid, NXRP_VoiceTD[playerid][1], -1);
    // PlayerTextDrawSetShadow(playerid, NXRP_VoiceTD[playerid][1], 0);
    // PlayerTextDrawSetOutline(playerid, NXRP_VoiceTD[playerid][1], 0);
    // PlayerTextDrawBackgroundColor(playerid, NXRP_VoiceTD[playerid][1], 255);
    // PlayerTextDrawFont(playerid, NXRP_VoiceTD[playerid][1], 4);
    // PlayerTextDrawSetProportional(playerid, NXRP_VoiceTD[playerid][1], 1);

    // NXRP_VoiceTD[playerid][2] = CreatePlayerTextDraw(playerid, 398.000, 429.000, "LD_BUM:blkdot");
    // PlayerTextDrawTextSize(playerid, NXRP_VoiceTD[playerid][2], 8.000, 6.000);
    // PlayerTextDrawAlignment(playerid, NXRP_VoiceTD[playerid][2], 1);
    // PlayerTextDrawColor(playerid, NXRP_VoiceTD[playerid][2], -1);
    // PlayerTextDrawSetShadow(playerid, NXRP_VoiceTD[playerid][2], 0);
    // PlayerTextDrawSetOutline(playerid, NXRP_VoiceTD[playerid][2], 0);
    // PlayerTextDrawBackgroundColor(playerid, NXRP_VoiceTD[playerid][2], 255);
    // PlayerTextDrawFont(playerid, NXRP_VoiceTD[playerid][2], 4);
    // PlayerTextDrawSetProportional(playerid, NXRP_VoiceTD[playerid][2], 1);
}

VoiceSistemUnloadTextdraw(playerid)
{
    for(new x = 0; x < 13; x++)
    {
        PlayerTextDrawDestroy(playerid, NXRP_RadioTD[playerid][x]);
    }
    PlayerTextDrawDestroy(playerid, NXRP_VoiceTD[playerid][0]);
    // PlayerTextDrawDestroy(playerid, NXRP_VoiceTD[playerid][1]);
    // PlayerTextDrawDestroy(playerid, NXRP_VoiceTD[playerid][2]);
}

RadioTextdrawToggle(playerid, bool: toggle)
{
    if(!toggle)
    {
        for(new x; x < 13; x++)
        {
            PlayerTextDrawHide(playerid, NXRP_RadioTD[playerid][x]);
        }
    }
    else
    {
        for(new x; x < 13; x++)
        {
            PlayerTextDrawShow(playerid, NXRP_RadioTD[playerid][x]);
        }
    }
    return 1;
}

//-----------------------------------------------------------------
hook OnPlayerConnect(playerid)
{
    ToggleRadio[playerid] = false;
    RadioMicOn[playerid] = false;
    PlayerInFreq[playerid] = 0;
    VoiceSistemLoadTextdraw(playerid);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    ToggleRadio[playerid] = false;
    RadioMicOn[playerid] = false;
    PlayerInFreq[playerid] = 0;
    VoiceSistemUnloadTextdraw(playerid);
    return 1;
}

hook OnPlayerSpawn(playerid)
{
    //PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][0]);
    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][1]);
    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][2]);
    return 1;
}

hook OnPlayerUpdate(playerid)
{
    if (IsPlayerInWater(playerid))
	{
		if (PlayerHasItem(playerid, "Smartphone"))
		{
			Inventory_Remove(playerid, "Smartphone", Inventory_Count(playerid, "Smartphone"));
			Info(playerid, "Your smartphone was damaged by water!");
		}

		if (PlayerHasItem(playerid, "Radio"))
		{
            if (ToggleRadio[playerid] && PlayerInFreq[playerid] != 0)
            {
                ToggleRadio[playerid] = false;
                RadioMicOn[playerid] = false;
                PlayerInFreq[playerid] = 0;
                CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", playerid, false);
                CallRemoteFunction("UpdatePlayerVoiceRadioToggle", "dd", playerid, false);
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, false, 0);
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "0");
                RemovePlayerAttachedObject(playerid, 9);
                
                Inventory_Remove(playerid, "Radio", Inventory_Count(playerid, "Radio"));
                Info(playerid, "Your radio was damaged and the channel was disconnected due to water!");
            }
            else
            {
                Inventory_Remove(playerid, "Radio", Inventory_Count(playerid, "Radio"));
                Info(playerid, "Your radio was damaged by water!");
            }
		}
	}
    return 1;
}

hook ClickDynPlayerTextdraw(playerid, PlayerText: playertextid)
{
    if(playertextid == NXRP_RadioTD[playerid][10]) //set freq
    {   
        ShowPlayerDialog(playerid, DIALOG_RADIO_FREQ, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Radio Fx",
        "Enter the radio frequency you want to apply in the field below\
        \n(Frequency must be between 0 - 9999)\
        \nNote: Enter frequency 0 to disconnect the frequency channel/neutral", "Submit", "Cancel");
    }
    else if(playertextid == NXRP_RadioTD[playerid][9]) // Close
    {
        SendRPMeAboveHead(playerid, "closes their radio.", X11_PLUM1);
        if(!IsPlayerInAnyVehicle(playerid))
        {
            ClearAnimations(playerid, 1);
            ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        }
        RemovePlayerAttachedObject(playerid, 9);
        RadioTextdrawToggle(playerid, false);
        CancelSelectTextDraw(playerid);
    }
    else if(playertextid == NXRP_RadioTD[playerid][8]) // Power
    {
        RadioMicOn[playerid] = false;
        CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", playerid, false);
        switch(ToggleRadio[playerid])
        {
            case false:
            {
                ToggleRadio[playerid] = true;
                CallRemoteFunction("UpdatePlayerVoiceRadioToggle", "dd", playerid, true);
                if(!IsPlayerInAnyVehicle(playerid))
                {
                    ClearAnimations(playerid, 1);
                    ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
                }
                RemovePlayerAttachedObject(playerid, 9);
                ShowTDN(playerid, NOTIFICATION_INFO, "Successfully turned on the radio");
                
                CancelSelectTextDraw(playerid);
                RadioTextdrawToggle(playerid, false);
            }
            case true:
            {
                ToggleRadio[playerid] = false;
                CallRemoteFunction("UpdatePlayerVoiceRadioToggle", "dd", playerid, false);
                if(!IsPlayerInAnyVehicle(playerid))
                {
                    ClearAnimations(playerid, 1);
                    ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
                }
                RemovePlayerAttachedObject(playerid, 9);
                ShowTDN(playerid, NOTIFICATION_INFO, "Successfully turned off the radio");
                
                CancelSelectTextDraw(playerid);
                RadioTextdrawToggle(playerid, false);
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_RADIO_FREQ:
        {
            if(!response) return 1;
            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RADIO_FREQ, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Radio Fx",
            "Error: Cannot be empty!\nEnter the radio frequency you want to apply in the field below\
            \n(Frequency must be between 0 - 9999)\
            \nNote: Enter frequency 0 to disconnect the frequency channel/neutral", "Submit", "Cancel");

            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RADIO_FREQ, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Radio Fx",
            "Error: Only numbers can be entered!\nEnter the radio frequency you want to apply in the field below\
            \n(Frequency must be between 0 - 9999)\
            \nNote: Enter frequency 0 to disconnect the frequency channel/neutral", "Submit", "Cancel");

            if(strval(inputtext) < 0 || strval(inputtext) > 9999) return ShowPlayerDialog(playerid, DIALOG_RADIO_FREQ, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Radio Fx",
            "Error: Frequency must be between 0 - 9999!\nEnter the radio frequency you want to apply in the field below\
            \n(Frequency must be between 0 - 9999)\
            \nNote: Enter frequency 0 to disconnect the frequency channel/neutral", "Submit", "Cancel");

            new freq = strval(inputtext);
            PlayerInFreq[playerid] = freq;
            
            if(freq == 0)
            {
                ToggleRadio[playerid] = false;
                RadioMicOn[playerid] = false;
                CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", playerid, false);
                CallRemoteFunction("UpdatePlayerVoiceRadioToggle", "dd", playerid, false);
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, false, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully disconnected the radio channel");
            }
            else if(freq == 1)
            {
                if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 1 is for Police but can be accessed by EMS!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else if(freq == 2)
            {
                if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 2 is for EMS but can be accessed by Police!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else if(freq == 3)
            {
                if(AccountData[playerid][pFaction] != FACTION_GOVERNMENT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 3 is for Government Agencies only!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else if(freq == 4)
            {
                if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_TRANSPORT && AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 4 is for Transportation but can be accessed by Police and EMS!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else if(freq == 5)
            {
                if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_MECHANIC && AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 5 is for Mechanics but can be accessed by Police and EMS!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else if(freq == 6)
            {
                if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_MERCHANT && AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 6 is for Merchants but can be accessed by Police and EMS!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else if(freq <= 10)
            {
                if(AccountData[playerid][pFaction] != FACTION_POLICE && AccountData[playerid][pFaction] != FACTION_EMS && AccountData[playerid][pFaction] != FACTION_RIDE_HAILING) return ShowTDN(playerid, NOTIFICATION_ERROR, "Freq 7 - 10 is for joint Police and EMS channels!");
                
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            else
            {
                PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], "1");
                CallRemoteFunction("AssignFreqToFSVoice", "ddd", playerid, true, freq);
                ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully connected to frequency ~y~%d", freq));
            }
            PlayerTextDrawSetString(playerid, NXRP_RadioTD[playerid][7], sprintf("%d", freq));
            ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
            RemovePlayerAttachedObject(playerid, 9);
            RadioTextdrawToggle(playerid, false);
            CancelSelectTextDraw(playerid);
        }
        case DIALOG_VOICEKEYS:
        {
            if(!response) return 1;
            switch(listitem)
            {
                case 0: // B Default
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Voice Keys successfully changed to B Key");
                    CallRemoteFunction("UpdatePlayerVoiceKeys", "dd", playerid, 1); // Default
                }
                case 1: // B Default
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Voice Keys successfully changed to R Key");
                    CallRemoteFunction("UpdatePlayerVoiceKeys", "dd", playerid, 2); // Default
                }
                case 2: // B Default
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Voice Keys successfully changed to X Key");
                    CallRemoteFunction("UpdatePlayerVoiceKeys", "dd", playerid, 3); // Default
                }
                case 3: // B Default
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Voice Keys successfully changed to Z Key");
                    CallRemoteFunction("UpdatePlayerVoiceKeys", "dd", playerid, 4); // Default
                }
                case 4: // Tombol Mouse Tengah
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Voice Keys successfully changed to Shift Key");
                    CallRemoteFunction("UpdatePlayerVoiceKeys", "dd", playerid, 5); // Default
                }
            }
        }
        case DIALOG_VOICEMODE:
        {
            if(!response) return 1;
            switch(listitem)
            {
                case 0: // teriak
                {
                    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][0]);
                    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][1]);
                    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][2]);
                   // PlayerTextDrawSetString(playerid, NXRP_VoiceTD[playerid][0], "VOICE: ~r~TERIAK");
                   // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][0]);
                    Info(playerid, "Successfully changed voice mode to "RED"Shout");
                    CallRemoteFunction("UpdatePlayerVoiceDistance", "ddf", playerid, 3, 30.0);
                }
                case 1: // Normal
                {
                    // PlayerTextDrawHide(playerid, NXRP_VoiceTD[playerid][0]);
                    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][1]);
                    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][2]);
                    //PlayerTextDrawSetString(playerid, NXRP_VoiceTD[playerid][0], "VOICE: ~B~NORMAL");
                    //PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][0]);
                    Info(playerid, "Successfully changed voice mode to "SKYBLUE"Normal");
                    CallRemoteFunction("UpdatePlayerVoiceDistance", "ddf", playerid, 2, 15.0);
                }
                case 2: // Teriak
                {
                    // PlayerTextDrawHide(playerid, NXRP_VoiceTD[playerid][0]);
                    // PlayerTextDrawHide(playerid, NXRP_VoiceTD[playerid][1]);
                    // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][2]);
                    //PlayerTextDrawSetString(playerid, NXRP_VoiceTD[playerid][0], "VOICE: ~y~BERBISIK");
                   // PlayerTextDrawShow(playerid, NXRP_VoiceTD[playerid][0]);
                    Info(playerid, "Successfully changed voice mode to "YELLOW"Whisper");
                    CallRemoteFunction("UpdatePlayerVoiceDistance", "ddf", playerid, 1, 8.0);
                }
            }
        }
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if (PRESSED(KEY_WALK) && !IsPlayerInAnyVehicle(playerid) || PRESSED(KEY_FIRE) && IsPlayerInAnyVehicle(playerid))
    {
        if (PlayerHasItem(playerid, "Radio") && ToggleRadio[playerid] && PlayerInFreq[playerid] >= 1)
        {   
            switch(RadioMicOn[playerid])
            {
                case false:
                {
                    RadioMicOn[playerid] = true;
                    GameTextForPlayer(playerid, "~w~Radio Mic~n~~g~On", 2500, 6);
                    CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", playerid, true);
                }
                case true:
                {
                    
                    RadioMicOn[playerid] = false;
                    GameTextForPlayer(playerid, "~w~Radio Mic~n~~r~Off", 2500, 6);
                    CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", playerid, false);
                }
            }
        }
    }
    return 1;
}

CMD:r(playerid, params[])
{
    if (!PlayerHasItem(playerid, "Radio")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a radio!");
    if (IsPlayerInWater(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You can't open the radio while in the water!");

    SendRPMeAboveHead(playerid, "opens their radio", X11_PLUM1);
    if (!IsPlayerInAnyVehicle(playerid))
    {
        ApplyAnimationEx(playerid, "ped", "Jetpack_Idle", 4.1, 0, 0, 0, 1, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19942, 5, 0.043000, 0.022999, -0.006000, -112.000022, -34.900020, -8.500002, 1.000000, 1.000000, 1.000000);
    }

    Inventory_Close(playerid);
    RadioTextdrawToggle(playerid, true);
    SelectTextDraw(playerid, COLOR_CLIENT);
    return 1;
}

/*CMD:r(playerid, params[])
{
    if(!AccountData[playerid][pRadio]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a radio!");

    SendRPMeAboveHead(playerid, "opens their radio.", X11_PLUM1);
    if(!IsPlayerInAnyVehicle(playerid))
    {
        ApplyAnimation(playerid, "ped", "Jetpack_Idle", 4.1, 0, 0, 0, 1, 0, 1);
        SetPlayerAttachedObject(playerid, 9, 19942, 5, 0.043000, 0.022999, -0.006000, -112.000022, -34.900020, -8.500002, 1.000000, 1.000000, 1.000000);
    }

    RadioTextdrawToggle(playerid, true);
    SelectTextDraw(playerid, 0x00EAFFFF);
    return 1;
}*/

CMD:sv(playerid, params[])
{
    if(!IsPlayerConnected(playerid)) return 0;

    ShowPlayerDialog(playerid, DIALOG_VOICEMODE, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Voice Range",
    ""RED"Shout\
    \nNormal\
    \n"YELLOW"Whisper", "Select", "Cancel");
    return 1;
}

CMD:vkeys(playerid, params[])
{
    if(!IsPlayerConnected(playerid))
        return 0;
    
    ShowPlayerDialog(playerid, DIALOG_VOICEKEYS, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Voice Keybind",
    "Keybind: B (Default)\
    \n"GRAY"Keybind: R\
    \nKeybind: X\
    \n"GRAY"Keybind: Z\
    \nKeybind: SHIFT", "Select", "Cancel");
    return 1;
}

/*CMD:giveradio(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 5) return PermissionError(playerid);
	
	new otherid;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/giveradio [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(AccountData[otherid][pRadio]) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player already has a radio!");

	AccountData[otherid][pRadio] = 1;
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has given you a Radio.", AccountData[playerid][pAdminname]);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has given a Radio to player "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);

	new query[255];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Radio`=1 WHERE `pID`=%d", AccountData[otherid][pID]);
	mysql_tquery(g_SQL, query);
	return 1;
}*/

CMD:atakeradio(playerid, params[])
{
	if(AccountData[playerid][pAdmin] < 3) return PermissionError(playerid);

	new 
		otherid
	;
	if(sscanf(params, "u", otherid)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/atakeradio [name/playerid]");
	if(!IsPlayerConnected(otherid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
	if(!PlayerHasItem(otherid, "Radio")) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player does not have a Radio!");

    Inventory_Remove(otherid, "Radio", Inventory_Count(otherid, "Radio"));
	SendClientMessageEx(otherid, X11_YELLOW, "[AdmCmd] "RED"%s"ARWIN1" has taken your Radio.", AccountData[playerid][pAdminname]);
	SendStaffMessage(X11_YELLOW, ""RED"%s"ARWIN1" has taken the Radio from player "YELLOW"%s(%d).", AccountData[playerid][pAdminname], AccountData[otherid][pName], otherid);
    if(ToggleRadio[otherid] || RadioMicOn[otherid])
    {
        ToggleRadio[otherid] = false;
        RadioMicOn[otherid] = false;
        CallRemoteFunction("UpdatePlayerVoiceMicToggle", "dd", otherid, false);
        CallRemoteFunction("UpdatePlayerVoiceRadioToggle", "dd", otherid, false);
        CallRemoteFunction("AssignFreqToFSVoice", "ddd", otherid, true, 0);
        PlayerTextDrawSetString(otherid, NXRP_RadioTD[otherid][7], "0");
    }

	// new query[255];
	// mysql_format(g_SQL, query, sizeof(query), "UPDATE `player_characters` SET `Char_Radio`=0 WHERE `pID`=%d", AccountData[otherid][pID]);
	// mysql_tquery(g_SQL, query);
	return 1;
}