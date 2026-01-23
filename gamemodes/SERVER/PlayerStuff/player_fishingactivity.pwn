#include <YSI\y_hooks>
new pTimerMancing[MAX_PLAYERS] = {-1, ...};
new pTimerSellFish[MAX_PLAYERS] = {-1, ...};
#define Fishing:: fishing_
enum Fishing::PlayerStuff
{
    bool:Fishing::isFishing,
    PlayerText:Fishing::gui_1[4],
    PlayerText:Fishing::gui_2[11],
    bool:Fishing::activeProgress,
    bool:Fishing::activeProgress2,
    bool:Fishing::directionProgress,
    Fishing::currentProgress1,
    Fishing::currentProgress2,
    Fishing::timerProgress,
    Fishing::timerProgress2,
    Fishing::timerProgress3,
    Fishing::type
}
new Fishing::Player[MAX_PLAYERS][Fishing::PlayerStuff];
//new Fishing::Data[Fishing::GlobalStuff];
new contactTime[MAX_PLAYERS];
new contactTime2[MAX_PLAYERS];
new STREAMER_TAG_AREA:FishingArea[15];
new STREAMER_TAG_AREA:SellFishArea;
new STREAMER_TAG_AREA:SellFishIlegalArea;

static Float:FishingPoint[][] =
{
    {357.1809, -2089.1594, 7.8359},
    {376.1256, -2089.1594, 7.8359},
    {390.1011, -2089.1592, 7.8359},
    {403.7756, -2089.1580, 7.8359}
};


hook OnPlayerConnect(playerid)
{
    pTimerMancing[playerid] = -1;
    pTimerSellFish[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerMancing[playerid]);
    KillTimer(pTimerSellFish[playerid]);
    pTimerMancing[playerid] = -1;
    pTimerSellFish[playerid] = -1;
    return 1;
}

hook OnGameModeInit()
{
    for(new x = 0; x < 4; x ++)
    {
        FishingArea[x] = CreateDynamicSphere(FishingPoint[x][0], FishingPoint[x][1], FishingPoint[x][2], 2.0, 0, 0, -1), CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Fishing", -1, FishingPoint[x][0], FishingPoint[x][1], FishingPoint[x][2], 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, -1, 15.0, -1, 0);
    }
    SellFishArea = CreateDynamicSphere(-2057.3674, -2464.5283, 31.1797, 2.0, 0, 0, -1); 
    SellFishIlegalArea = CreateDynamicSphere(2160.7388, -102.3210, 2.7500, 2.0, 0, 0, -1);
    CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Sell Shark/Turtle", -1, 2160.7388, -102.3210, 2.7500, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, -1, 15.0, -1, 0);
    CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Sell Fish", -1, -2057.3674, -2464.5283, 31.1797, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0, -1, 15.0, -1, 0);
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInDynamicArea(playerid, SellFishArea))
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
            if(!PlayerHasItem(playerid, "Freshwater Fish")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any freshwater fish to sell!");

            AccountData[playerid][ActivityTime] = 1;
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SELLING FISH");
            ShowProgressBar(playerid);

            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            pTimerSellFish[playerid] = SetTimerEx("SellingFish", 1000, true, "d", playerid);
        }

        if(IsPlayerInDynamicArea(playerid, SellFishIlegalArea))
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
            new count, count2;
            foreach(new i : Player) if (IsPlayerConnected(i)) if (SQL_IsCharacterLogged(i))
            {
                if(AccountData[i][pFaction] == FACTION_POLICE && AccountData[i][pDutyPD]) count++;
                if(AccountData[i][pFaction] == FACTION_EMS && AccountData[i][pDutyEms]) count2++;
            }
            if(count <= 4 && count2 <= 2) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum 4 Police on Duty & 2 EMS on Duty");
            
            ShowPlayerDialog(playerid, DIALOG_SELLFISH_ILEGAL, DIALOG_STYLE_LIST, ""MHRP"Mallu Hub Roleplay "WHITE"- Sell Illegal Fish",
            "Shark\nTurtle", "Select", "Cancel");
        }

        for(new x = 0; x < 15; x ++)
        {
            if(IsPlayerInDynamicArea(playerid, FishingArea[x]))
            {
                if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
                if(!PlayerHasItem(playerid, "Fishing Rod")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a fishing rod!");
                if(!PlayerHasItem(playerid, "Bait")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have any bait!");
                if(Fishing::Player[playerid][Fishing::isFishing]) return Info(playerid, "You are already fishing.");
                Fishing::Player[playerid][Fishing::isFishing] = true;
                Fishing::ShowProgressbar(playerid);

                AccountData[playerid][ActivityTime] = 1;
                ApplyAnimationEx(playerid, "SWORD", "sword_block", 50.0, 0, 1, 0, 1, 1, 1);
                SetPlayerAttachedObject(playerid, 9,18632,6,0.079376,0.037070,0.007706,181.482910,0.000000,0.000000,1.000000,1.000000,1.000000);
                //pTimerMancing[playerid] = SetTimerEx("FishingTime", 1000, true, "dd", playerid, x);
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_SELLFISH_ILEGAL:
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, wait until the progress is complete!");
            switch(listitem)
            {
                case 0: //hiu
                {
                    if(!PlayerHasItem(playerid, "Shark")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a shark!");
                    
                    AccountData[playerid][ActivityTime] = 1;
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SELL SHARK");
                    ShowProgressBar(playerid);

                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                    pTimerSellFish[playerid] = SetTimerEx("SellShark", 1000, true, "i", playerid);
                }
                case 1: //turtle
                {
                    if(!PlayerHasItem(playerid, "Turtle")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a turtle!");
                    
                    AccountData[playerid][ActivityTime] = 1;
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "SELL TURTLE");
                    ShowProgressBar(playerid);

                    ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                    pTimerSellFish[playerid] = SetTimerEx("SellTurtle", 1000, true, "i", playerid);
                }
            }
        }
    }
    return 1;
}

/* Other Func */
forward SellTurtle(playerid);
public SellTurtle(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, SellFishIlegalArea))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsValidDynamicArea(SellFishIlegalArea))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Turtle"))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a turtle!");
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        new count = Inventory_Count(playerid, "Turtle");
        new price = count * 150;

        SendClientMessageEx(playerid, -1, "[i] You received "RED"%s"WHITE" red money from selling "YELLOW"%dx"WHITE" turtles", FormatMoney(price), count);
        Inventory_Remove(playerid, "Turtle", count);
        ShowItemBox(playerid, sprintf("Removed %dx", count), "Turtle", 1609);
        AccountData[playerid][pRedMoney] += price;
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward SellShark(playerid);
public SellShark(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, SellFishIlegalArea))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsValidDynamicArea(SellFishIlegalArea))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Shark"))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have a shark!");
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        new count = Inventory_Count(playerid, "Shark");
        new price = count * 250;

        SendClientMessageEx(playerid, -1, "[i] You received "RED"%s"WHITE" red money from selling "YELLOW"%dx"WHITE" sharks", FormatMoney(price), count);
        Inventory_Remove(playerid, "Shark", count);
        ShowItemBox(playerid, sprintf("Removed %dx", count), "Shark", 1608);
        AccountData[playerid][pRedMoney] += price;
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward FishingTime(playerid, x);
public FishingTime(playerid, x)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        return 0;
    }

    if(!IsValidDynamicArea(FishingArea[x]))
    {
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, FishingArea[x]))
    {
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        RemovePlayerAttachedObject(playerid, 9);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        
        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        RemovePlayerAttachedObject(playerid, 9);

        Inventory_Remove(playerid, "Bait");
        ShowItemBox(playerid, "Removed 1x", "Bait", 1603);

        new rands = RandomEx(1, 58), randikan = RandomEx(3, 10);
        switch(rands)
        {
            case 1..10:
            {
                Inventory_Add(playerid, "Freshwater Fish", 1599, randikan);
                ShowItemBox(playerid, sprintf("Received %dx", randikan), "Freshwater Fish", 1599);
            }
            case 11..21:
            {
                SendClientMessageEx(playerid, -1, "[i] Your fishing rod was carried away by a large fish and fell to the bottom of the sea");
                Inventory_Remove(playerid, "Fishing Rod");
            }
            case 22..31:
            {
                SendClientMessage(playerid, -1, "[i] You got nothing but food waste");
                Inventory_Add(playerid, "Sampah Makanan", 2840);
                ShowItemBox(playerid, "Received 1x", "Sampah Makanan", 2840);
            }
            case 32..50:
            {
                Inventory_Add(playerid, "Freshwater Fish", 1599);
                ShowItemBox(playerid, "Removed 1x", "Bait", 1603);
                ShowItemBox(playerid, "Received 1x", "Freshwater Fish", 1599);
            }
            case 51..53:
            {
                Inventory_Add(playerid, "Freshwater Fish", 1599, 50);
                ShowItemBox(playerid, "Received 50x", "Freshwater Fish", 1599);
                Info(playerid, "You are lucky to get "YELLOW"50"WHITE" fish today");
            }
            case 54..55:
            {
                Inventory_Add(playerid, "Turtle", 1609);
                ShowItemBox(playerid, "Received 1x", "Turtle", 1609);
            }
            case 56..57:
            {
                Inventory_Add(playerid, "Shark", 1608);
                ShowItemBox(playerid, "Received 1x", "Shark", 1608);
            }
        }
        GivePlayerXP(playerid, 1);
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;
        return 0;
    }
    return 1;
}

forward SellingFish(playerid);
public SellingFish(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(SellFishArea))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, SellFishArea))
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }
    
    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pTimerSellFish[playerid]);
        pTimerSellFish[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    
        new value = Inventory_Count(playerid, "Freshwater Fish");
        ShowItemBox(playerid, sprintf("Removed %dx", value), "Freshwater Fish", 1599);
        ShowItemBox(playerid, sprintf("Received %s", FormatMoney(value * 3)), "Money", 1212);
        Inventory_Remove(playerid, "Freshwater Fish", value);
        GivePlayerMoneyEx(playerid, (value * 3));
    }
    else
    {
        AccountData[playerid][ActivityTime] ++;

        static Float:progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

Function:AwaitBite(playerid)
{
    Fishing::RemoveProgressbar(playerid);
    Fishing::RemoveProgressbar2(playerid);
    for(new x = 0; x < 15; x ++)
    {
    	if(IsPlayerInDynamicArea(playerid, FishingArea[x]))
     	{
            if(Fishing::Player[playerid][Fishing::isFishing])
			{
                Info(playerid, "Your pole has a fish on the line, get ready!");
                switch(random(4))
				{
                    case 0:
					{
                        //Fishing::Player[playerid][Fishing::type] = Fishing::Tuna;
                        Fishing::ShowProgressbar2(playerid, 2);
                    }
                    case 1:
					{
                       // Fishing::Player[playerid][Fishing::type] = Fishing::Salmon;
                        Fishing::ShowProgressbar2(playerid, 3);
                    }
                    case 2:
					{
                      //  Fishing::Player[playerid][Fishing::type] = Fishing::Trout;
                        Fishing::ShowProgressbar2(playerid, 4);
                    }
                    case 3:
					{
                     //   Fishing::Player[playerid][Fishing::type] = Fishing::Anchovy;
                        Fishing::ShowProgressbar2(playerid, 5);
                    }
                }
            }
        }
    }
    return 1;
}
/* Progress */
Fishing::RemoveProgressbar(playerid)
{
    forex(i, 4)
	{
        if(IsValidPlayerTextDraw(playerid, Fishing::Player[playerid][Fishing::gui_1][i]))
		{
            PlayerTextDrawDestroy(playerid, Fishing::Player[playerid][Fishing::gui_1][i]);
        }
    }
    Fishing::Player[playerid][Fishing::activeProgress] = false;
    Fishing::Player[playerid][Fishing::directionProgress] = false;
    KillTimer(Fishing::Player[playerid][Fishing::timerProgress]);
    Fishing::Player[playerid][Fishing::timerProgress] = -1;
    Fishing::Player[playerid][Fishing::currentProgress1] = 0;
    return 1;
}

Fishing::RemoveProgressbar2(playerid)
{
    forex(i, 11)
	{
        if(IsValidPlayerTextDraw(playerid, Fishing::Player[playerid][Fishing::gui_2][i]))
		{
            PlayerTextDrawDestroy(playerid, Fishing::Player[playerid][Fishing::gui_2][i]);
        }
    }
    StopAudioStreamForPlayer(playerid);
    Fishing::Player[playerid][Fishing::activeProgress2] = false;
    KillTimer(Fishing::Player[playerid][Fishing::timerProgress2]);
    Fishing::Player[playerid][Fishing::timerProgress2] = 0;
    KillTimer(Fishing::Player[playerid][Fishing::timerProgress3]);
    Fishing::Player[playerid][Fishing::timerProgress3] = 0;
    Fishing::Player[playerid][Fishing::currentProgress2] = 0;
    contactTime[playerid] = 0;
    contactTime2[playerid] = 0;
    return 1;
}

Fishing::isActiveProgress2(playerid)
    return Fishing::Player[playerid][Fishing::activeProgress2];

forward Fishing_UpdateTimer(playerid);
public Fishing_UpdateTimer(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    if (Fishing::Player[playerid][Fishing::directionProgress])
	{
        Fishing::Player[playerid][Fishing::currentProgress1]--;
        if (Fishing::Player[playerid][Fishing::currentProgress1] <= 0)
		{
            Fishing::Player[playerid][Fishing::currentProgress1] = 0;
            Fishing::Player[playerid][Fishing::directionProgress] = false;
        }
    }
	else
	{
        Fishing::Player[playerid][Fishing::currentProgress1]++;
        if (Fishing::Player[playerid][Fishing::currentProgress1] >= 50)
		{
            Fishing::Player[playerid][Fishing::currentProgress1] = 50;
            Fishing::Player[playerid][Fishing::directionProgress] = true;
        }
    }

    if(IsValidPlayerTextDraw(playerid, Fishing::Player[playerid][Fishing::gui_1][2]))
	{
        PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 117.000, Fishing::Player[playerid][Fishing::currentProgress1] * -133 / 50);
        PlayerTextDrawShow(playerid, Fishing::Player[playerid][Fishing::gui_1][2]);
    }
    return 1;
}

forward Fishing_UpdateTimer2(playerid);
public Fishing_UpdateTimer2(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    Fishing::Player[playerid][Fishing::currentProgress2]--;
    if (Fishing::Player[playerid][Fishing::currentProgress2] <= 0)
	{
        Fishing::Player[playerid][Fishing::currentProgress2] = 0;
        Fishing::RemoveProgressbar2(playerid);
        CancelSelectTextDraw(playerid);
        TogglePlayerControllable(playerid, 1);
        ClearAnimations(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        RemovePlayerAttachedObject(playerid, 9);
        KillTimer(pTimerMancing[playerid]);
        pTimerMancing[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
		ClearAnimations(playerid, 1);
  		StopLoopingAnim(playerid);
  		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
  		ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
  		RemovePlayerAttachedObject(playerid, 9);

		Fishing::Player[playerid][Fishing::isFishing] = false;
		Info(playerid, "You failed to catch anything!"); // "You failed to catch anything!"
    }

    if(IsValidPlayerTextDraw(playerid, Fishing::Player[playerid][Fishing::gui_2][4]))
	{
        PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 11.500, Fishing::Player[playerid][Fishing::currentProgress2] * -125.000 / 100);
        PlayerTextDrawShow(playerid, Fishing::Player[playerid][Fishing::gui_2][4]);
        // SendClientMessageEx(playerid, -1, "%d", Fishing::Player[playerid][Fishing::currentProgress2]);
    }
    return 1; // "You failed to catch anything!"
}

Fishing::ShowProgressbar(playerid, Duration = 5)
{
    if(!IsPlayerConnected(playerid)) return 0;
    Fishing::Player[playerid][Fishing::gui_1][0] = CreatePlayerTextDraw(playerid, 270.000, -190.000, "New textdraw");
    PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 0.300, 1.500);
    PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 1);
    PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_1][0], -1);
    PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 1);
    PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 1);
    PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 150);
    PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 1);
    PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_1][0], 1);

    Fishing::Player[playerid][Fishing::gui_1][1] = CreatePlayerTextDraw(playerid, 258.000, 102.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 125.000, 235.000);
    PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 1);
    PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 80);
    PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 1);
    PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 0);
    PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 255);
    PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 4);
    PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_1][1], 1);

    Fishing::Player[playerid][Fishing::gui_1][2] = CreatePlayerTextDraw(playerid, 262.000, 333.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 117.000, -133.000);
    PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 1);
    PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 6219263);
    PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 0);
    PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 0);
    PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 255);
    PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 4);
    PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_1][2], 1);

    Fishing::Player[playerid][Fishing::gui_1][3] = CreatePlayerTextDraw(playerid, 390.000, 106.000, "Catch the fish by moving the gray box with 'click_button'");
    PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 0.159, 1.099);
    PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 460.000, 49.000);
    PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 1);
    PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_1][3], -1);
    PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 1);
    PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 144);
    PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 0);
    PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 0);
    PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 150);
    PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 1);
    PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_1][3], 1);

    forex(i, 4)
	{
        PlayerTextDrawShow(playerid, Fishing::Player[playerid][Fishing::gui_1][i]);
    }
    new Timer = Duration*1000/100;
    Fishing::Player[playerid][Fishing::activeProgress] = true;
    Fishing::Player[playerid][Fishing::directionProgress] = false;
    Fishing::Player[playerid][Fishing::currentProgress1] = 0;
    Fishing::Player[playerid][Fishing::timerProgress] = SetTimerEx("Fishing_UpdateTimer", Timer, true, "i", playerid);
    SetTimerEx("AwaitBite", RandomEx(7000, 12000), false, "i", playerid);
    // SetTimerEx("Fishing_CatchTimer", RandomEx(3000, 5000), false, "i", playerid);
    return 1;
}

Fishing::ShowProgressbar2(playerid, Duration = 3)
{
    if(!IsPlayerConnected(playerid)) return 0;
    Fishing::Player[playerid][Fishing::gui_2][0] = CreatePlayerTextDraw(playerid, 369.000, 298.000, "ld_bum:blkdot");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 15.500, -130.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 657212415);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 1);
	PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 50);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][0], 1);

	Fishing::Player[playerid][Fishing::gui_2][1] = CreatePlayerTextDraw(playerid, 375.000, 286.000, "ld_bum:blkdot");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 12.000, -110.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 657212415);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 1);
	PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 50);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][1], 1);

	Fishing::Player[playerid][Fishing::gui_2][2] = CreatePlayerTextDraw(playerid, 371.000, 295.000, "ld_bum:blkdot");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 11.500, -125.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 1687547391);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 1);
    PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 150);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][2], 1);

	Fishing::Player[playerid][Fishing::gui_2][3] = CreatePlayerTextDraw(playerid, 371.000, 184.000, "ld_bum:blkdot");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 11.500, -14.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 2096890111);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 1);
	PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 50);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][3], 1);

	Fishing::Player[playerid][Fishing::gui_2][4] = CreatePlayerTextDraw(playerid, 371.000, 295.000, "ld_bum:blkdot");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 11.500, -125.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][4], -1061109505);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 1);
	PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 50);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][4], 1);

	Fishing::Player[playerid][Fishing::gui_2][5] = CreatePlayerTextDraw(playerid, 369.000, 163.000, "Preview_Model");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 15.500, 29.500);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 255);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 0);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 0);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 5);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 1);
	PlayerTextDrawSetPreviewModel(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 19630);
	PlayerTextDrawSetPreviewRot(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 25.000, 0.000, -25.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Fishing::Player[playerid][Fishing::gui_2][5], 1, 1);

	Fishing::Player[playerid][Fishing::gui_2][6] = CreatePlayerTextDraw(playerid, 359.000, 294.000, "ld_beat:chit");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 37.000, 46.500);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 657212415);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 1);
	PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 50);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][6], 1);

	Fishing::Player[playerid][Fishing::gui_2][7] = CreatePlayerTextDraw(playerid, 362.000, 298.000, "ld_beat:chit");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 31.000, 38.500);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 1687547391);
	PlayerTextDrawUseBox(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 1);
	PlayerTextDrawBoxColor(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 50);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 1);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 4);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 1);
	PlayerTextDrawSetSelectable(playerid, Fishing::Player[playerid][Fishing::gui_2][7], 1);

	Fishing::Player[playerid][Fishing::gui_2][8] = CreatePlayerTextDraw(playerid, 365.000, 287.000, "Preview_Model");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 0.600, 2.000);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 24.000, 60.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 255);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 0);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 0);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 5);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 1);
	PlayerTextDrawSetPreviewModel(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 19630);
	PlayerTextDrawSetPreviewRot(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 25.000, 0.000, -25.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, Fishing::Player[playerid][Fishing::gui_2][8], 1, 1);

	Fishing::Player[playerid][Fishing::gui_2][9] = CreatePlayerTextDraw(playerid, 392.000, 308.000, "Strike_Fish");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 0.216, 1.200);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 400.000, 17.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][9], -1);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 0);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 1);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][9], 1);

	Fishing::Player[playerid][Fishing::gui_2][10] = CreatePlayerTextDraw(playerid, 395.000, 316.000, "PRESS_BUTTON");
	PlayerTextDrawLetterSize(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 0.137, 0.699);
	PlayerTextDrawTextSize(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 400.000, 17.000);
	PlayerTextDrawAlignment(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 1);
	PlayerTextDrawColor(playerid, Fishing::Player[playerid][Fishing::gui_2][10], -1);
	PlayerTextDrawSetShadow(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 0);
	PlayerTextDrawSetOutline(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 0);
	PlayerTextDrawBackgroundColor(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 255);
	PlayerTextDrawFont(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 1);
	PlayerTextDrawSetProportional(playerid, Fishing::Player[playerid][Fishing::gui_2][10], 1);
	
    forex(i, 11)
	{
        PlayerTextDrawShow(playerid, Fishing::Player[playerid][Fishing::gui_2][i]);
    }
    SelectTextDraw(playerid, COLOR_LOGS);
    new Timer = Duration*3000/100;
    Fishing::Player[playerid][Fishing::activeProgress2] = true;

    Fishing::Player[playerid][Fishing::currentProgress2] = RandomEx(45, 65);
    Fishing::Player[playerid][Fishing::timerProgress2] = SetTimerEx("Fishing_UpdateTimer2", Timer, true, "i", playerid);
    Fishing::Player[playerid][Fishing::timerProgress3] = SetTimerEx("CheckContact", 1000, true, "i", playerid); // Set a timer to check every second
    return 1;
}

Function:CheckContact(playerid)
{
    if(Fishing::isActiveProgress2(playerid))
	{
        if(Fishing::Player[playerid][Fishing::currentProgress2] >= 70)
		{
            contactTime[playerid]++;
            if(contactTime[playerid] == 4)
			{
                contactTime[playerid] = 0;
                Fishing::RemoveProgressbar2(playerid);
                for(new x = 0; x < 15; x ++)
			    {
			    	if(IsPlayerInDynamicArea(playerid, FishingArea[x]))
			     	{
                        if(Fishing::Player[playerid][Fishing::isFishing])
						{
                            Fishing::Player[playerid][Fishing::isFishing] = false;
                            KillTimer(pTimerMancing[playerid]);
					        pTimerMancing[playerid] = -1;
					        AccountData[playerid][ActivityTime] = 0;
                            CancelSelectTextDraw(playerid);
					        ClearAnimations(playerid, 1);
					        StopLoopingAnim(playerid);
					        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
					        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
					        RemovePlayerAttachedObject(playerid, 9);

					        Inventory_Remove(playerid, "Bait");
					        ShowItemBox(playerid, "Removed 1x", "Bait", 1603);

					        new rands = RandomEx(1, 58);
					        switch(rands)
					        {
					            case 1..10:
					            {
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][15], sprintf("%d",10));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][17], sprintf("$3"));
									forex(i,18)
									{
									    PlayerTextDrawShow(playerid, FishInfo[playerid][i]);
									}
									SetTimerEx("HideIkanTD", 5000, false, "i", playerid);
					                Inventory_Add(playerid, "Freshwater Fish", 1599, 10);
					                ShowItemBox(playerid, sprintf("Received %dx", 10), "Freshwater Fish", 1599);
					            }
					            case 11..21:
					            {
					                SendClientMessageEx(playerid, -1, "[i] Your fishing rod was dragged by a big fish and fell to the bottom of the sea");
					                Inventory_Remove(playerid, "Fishing Rod");
					            }
					            case 22..31:
					            {
					                SendClientMessage(playerid, -1, "[i] You got nothing and received food waste");
					                Inventory_Add(playerid, "Sampah Makanan", 2840);
					                ShowItemBox(playerid, "Received 1x", "Sampah Makanan", 2840);
					            }
					            case 32..50:
					            {
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][15], sprintf("1"));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][17], sprintf("$3"));
									forex(i,18)
									{
									    PlayerTextDrawShow(playerid, FishInfo[playerid][i]);
									}
									SetTimerEx("HideIkanTD", 5000, false, "i", playerid);
					                Inventory_Add(playerid, "Freshwater Fish", 1599);
					                ShowItemBox(playerid, "Removed 1x", "Bait", 1603);
					                ShowItemBox(playerid, "Received 1x", "Freshwater Fish", 1599);
					            }
					            case 51..53:
					            {
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][15], sprintf("25"));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][17], sprintf("$3"));
									forex(i,18)
									{
									    PlayerTextDrawShow(playerid, FishInfo[playerid][i]);
									}
									SetTimerEx("HideIkanTD", 5000, false, "i", playerid);
					                Inventory_Add(playerid, "Freshwater Fish", 1599, 25);
					                ShowItemBox(playerid, "Received 50x", "Freshwater Fish", 1599);
					                Info(playerid, "You are lucky because you got "YELLOW"25"WHITE" fish today");
					            }
					            case 54..55:
					            {
					                PlayerTextDrawSetPreviewModel(playerid, FishInfo[playerid][15], 1609);
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][13], sprintf("Turtle"));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][15], sprintf("1"));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][17], sprintf("$150"));
					                forex(i,18)
									{
									    PlayerTextDrawShow(playerid, FishInfo[playerid][i]);
									}
									SetTimerEx("HideIkanTD", 5000, false, "i", playerid);
					                Inventory_Add(playerid, "Turtle", 1609);
					                ShowItemBox(playerid, "Received 1x", "Turtle", 1609);
					            }
					            case 56..57:
					            {
					                PlayerTextDrawSetPreviewModel(playerid, FishInfo[playerid][15], 1608);
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][13], sprintf("Shark"));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][15], sprintf("1"));
					                PlayerTextDrawSetString(playerid, FishInfo[playerid][17], sprintf("$250"));
					                forex(i,18)
									{
									    PlayerTextDrawShow(playerid, FishInfo[playerid][i]);
									}
									SetTimerEx("HideIkanTD", 5000, false, "i", playerid);
					                Inventory_Add(playerid, "Shark", 1608);
					                ShowItemBox(playerid, "Received 1x", "Shark", 1608);
					            }
					        }
					        GivePlayerXP(playerid, 1);
                        }
                    }
                }
                //Fishing::Player[playerid][Fishing::type] = Fishing::None;
            }
        }
		else
		{
            contactTime2[playerid]++;
            if(contactTime2[playerid] == 3)
			{
                Fishing::RemoveProgressbar2(playerid);
                contactTime2[playerid] = 0;
                AccountData[playerid][ActivityTime] = 0;
                KillTimer(pTimerMancing[playerid]);
		        pTimerMancing[playerid] = -1;
		        AccountData[playerid][ActivityTime] = 0;
		        ClearAnimations(playerid, 1);
		        CancelSelectTextDraw(playerid);
		        StopLoopingAnim(playerid);
		        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
		        RemovePlayerAttachedObject(playerid, 9);
              //  Fishing::Player[playerid][Fishing::type] = Fishing::None;
				Fishing::Player[playerid][Fishing::isFishing] = false;
				Info(playerid, "You failed to catch anything!");
            }
        }
    }
    return 1;
}

Fishing::ResetPlayer(playerid)
{
 //   Fishing::Player[playerid][Fishing::type] = Fishing::None;
    Fishing::Player[playerid][Fishing::isFishing] = false;
    Fishing::RemoveProgressbar(playerid);
    Fishing::RemoveProgressbar2(playerid);
    return 1;
}
