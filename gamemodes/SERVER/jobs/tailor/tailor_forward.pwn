#include <YSI\y_hooks>

new pThreadTimer[MAX_PLAYERS] = {-1, ...};

hook OnPlayerConnect(playerid)
{
    pThreadTimer[playerid] = -1;
    pClothTimer[playerid] = -1;
    pJahitTimer[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pThreadTimer[playerid]);
    KillTimer(pClothTimer[playerid]);
    KillTimer(pJahitTimer[playerid]);
    pThreadTimer[playerid] = -1;
    pClothTimer[playerid] = -1;
    pJahitTimer[playerid] = -1;
    return 1;
}

forward CollectThread(playerid);
public CollectThread(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pThreadTimer[playerid]);
        pThreadTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pThreadTimer[playerid]);
        pThreadTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetTotalWeightStatus(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pThreadTimer[playerid]);
        pThreadTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!TailorBenang_Area(playerid))
    {
        KillTimer(pThreadTimer[playerid]);
        pThreadTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Feather"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Fur! (Min: 1)");
        KillTimer(pThreadTimer[playerid]);
        pThreadTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 150)
    {
        KillTimer(pThreadTimer[playerid]);
        pThreadTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Feather", 1);
        Inventory_Add(playerid, "Thread", 1902, 2);
        ShowItemBox(playerid, "Removed 1x", "Fur", 19517);
        ShowItemBox(playerid, "Received 2x", "Thread", 1902);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 18.75;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/150;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward CollectCloth(playerid);
public CollectCloth(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pClothTimer[playerid]);
        pClothTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!TailorKaC_Area(playerid))
    {
        KillTimer(pClothTimer[playerid]);
        pClothTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pClothTimer[playerid]);
        pClothTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Thread"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Thread! (Min: 1)");
        KillTimer(pClothTimer[playerid]);
        pClothTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetTotalWeightStatus(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pClothTimer[playerid]);
        pClothTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }
    
    if(AccountData[playerid][ActivityTime] >= 120)
    {
        KillTimer(pClothTimer[playerid]);
        pClothTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Thread", 1);
        Inventory_Add(playerid, "Cloth", 11747, 2);
        ShowItemBox(playerid, "Received 2x", "Cloth", 11747);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 15;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/120;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

forward CollectClothing(playerid);
public CollectClothing(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pJahitTimer[playerid]);
        pJahitTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!TailorKaC_Area(playerid))
    {
        KillTimer(pJahitTimer[playerid]);
        pJahitTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(IsPlayerInjured(playerid))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        KillTimer(pJahitTimer[playerid]);
        pJahitTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(GetTotalWeightStatus(playerid) >= 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full!");
        KillTimer(pJahitTimer[playerid]);
        pJahitTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!PlayerHasItem(playerid, "Cloth"))
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Cloth! (Min: 1)");
        KillTimer(pJahitTimer[playerid]);
        pJahitTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 145)
    {
        KillTimer(pJahitTimer[playerid]);
        pJahitTimer[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Cloth", 1);
        Inventory_Add(playerid, "Clothing", 2399, 1);
        ShowItemBox(playerid, "Removed 1x", "Cloth", 11747);
        ShowItemBox(playerid, "Received 1x", "Clothes", 2399);
        GivePlayerXP(playerid, DEFAULT_XP);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 14.5;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/145;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
