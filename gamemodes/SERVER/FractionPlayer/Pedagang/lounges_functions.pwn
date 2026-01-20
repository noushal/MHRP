#include <YSI\y_hooks>

forward ProcessEsTeh(playerid);
public ProcessEsTeh(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Sugar") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough sugar, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Mineral Water") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Mineral Water, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Sugar", 10);
        Inventory_Remove(playerid, "Mineral Water", 10);
        Inventory_Add(playerid, "Iced Tea", 1546, 10);
        ShowItemBox(playerid, "Received 10x", "Iced Tea", 1546);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessNasiGoreng(playerid);
public ProcessNasiGoreng(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Rice") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough rice, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Chili Sauce") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough chili sauce, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Salt") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough salt, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Rice", 10);
        Inventory_Remove(playerid, "Salt", 10);
        Inventory_Remove(playerid, "Chili Sauce", 10);
        Inventory_Add(playerid, "Fried Rice", 2355, 10);
        ShowItemBox(playerid, "Received 10x", "Fried Rice", 2355);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessBakso(playerid);
public ProcessBakso(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Fish") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough fish, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Chili Sauce") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough chili sauce, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Salt") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough salt, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Fish", 10);
        Inventory_Remove(playerid, "Salt", 10);
        Inventory_Remove(playerid, "Chili Sauce", 10);
        Inventory_Add(playerid, "Meatball", 19567, 10);
        ShowItemBox(playerid, "Received 10x", "Meatball", 19567);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessNasiPecel(playerid);
public ProcessNasiPecel(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Fish") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough fish, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Rice") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough rice, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Chili Sauce") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough chili sauce, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Rice", 10);
        Inventory_Remove(playerid, "Fish", 10);
        Inventory_Remove(playerid, "Chili Sauce", 10);
        Inventory_Add(playerid, "Pecel Rice", 2355, 10);
        ShowItemBox(playerid, "Received 10x", "Pecel Rice", 19567);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessSusuFresh(playerid);
public ProcessSusuFresh(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Sugar") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough sugar, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Processed Milk") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Processed Milk, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Sugar", 10);
        Inventory_Remove(playerid, "Processed Milk", 10);
        Inventory_Add(playerid, "Fresh Milk", 19569, 10);
        ShowItemBox(playerid, "Received 10x", "Fresh Milk", 19569);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessBurdas(playerid);
public ProcessBurdas(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Chili Sauce") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough chili sauce, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Packaged Chicken") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Packaged Chicken, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Rice") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough rice, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Rice", 10);
        Inventory_Remove(playerid, "Chili Sauce", 10);
        Inventory_Remove(playerid, "Packaged Chicken", 10);
        Inventory_Add(playerid, "Spicy Porridge", 19568, 10);
        ShowItemBox(playerid, "Received 10x", "Spicy Porridge", 19568);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessKopiKenangan(playerid);
public ProcessKopiKenangan(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Sugar") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough sugar, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Mineral Water") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Mineral Water, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Mineral Water", 10);
        Inventory_Remove(playerid, "Sugar", 10);
        Inventory_Add(playerid, "Coffee", 19835, 10);
        ShowItemBox(playerid, "Received 10x", "Coffee", 19835);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward ProcessMatcha(playerid);
public ProcessMatcha(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if((!IsValidDynamicArea(Pedagang_Stuff[PdgCooking]) && !IsValidDynamicArea(Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if((!IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) && !IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])))
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Sugar") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough sugar, (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Mineral Water") < 10)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Mineral Water, (Min: 10)");
        return 0;
    }

    if(GetTotalWeightFloat(playerid) > 50)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 3)
    {
        KillTimer(pMasakTimer[playerid]);
        pMasakTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Mineral Water", 10);
        Inventory_Remove(playerid, "Sugar", 10);
        Inventory_Add(playerid, "Choco Matcha", 1667, 10);
        ShowItemBox(playerid, "Received 10x", "Choco Matcha", 1667);
    }
    else 
    {
        AccountData[playerid][ActivityTime]  ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/3;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}