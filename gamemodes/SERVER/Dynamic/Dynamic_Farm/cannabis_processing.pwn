#include <YSI\y_hooks>

new 
    STREAMER_TAG_AREA:kanabisOlah;

stock LabelOlah()
{
    kanabisOlah = CreateDynamicSphere(873.7858, -15.7096, 63.1953, 4.0, 0, 0);
}

hook OnGameModeInit()
{
    LabelOlah();
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == kanabisOlah)
    {
        ShowKey(playerid, "Process Cannabis", "Y");
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == kanabisOlah)
    {
        HideShortKey(playerid);
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInDynamicArea(playerid, kanabisOlah))
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, please wait!");

            AccountData[playerid][ActivityTime] = 1;
            pOlahKanabis[playerid] = SetTimerEx("MengolahKanabis", 1000, true, "i", playerid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PROCESSING CANNABIS");
            ShowProgressBar(playerid);
            ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
        }
    }
    return 1;
}

forward MengolahKanabis(playerid);
public MengolahKanabis(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(kanabisOlah))
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, kanabisOlah))
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pBeratItem] >= 50)
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Your inventory is full");
        return 0;
    }

    if(AccountData[playerid][pInjured])
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Cannabis") < 10)
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Cannabis! (Min: 10)");
        return 0;
    }

    if(Inventory_Count(playerid, "Plastic") < 20)
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Plastic! (Min: 20)");
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 15)
    {
        KillTimer(pOlahKanabis[playerid]);
        pOlahKanabis[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);

        ClearAnimations(playerid, 1);
        StopLoopingAnim(playerid);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        Inventory_Remove(playerid, "Cannabis", 10);
        Inventory_Remove(playerid, "Plastic", 20);
        Inventory_Add(playerid, "Marijuana", 1575, 1);
        ShowItemBox(playerid, "Removed 20x", "Plastic", 1264);
        ShowItemBox(playerid, "Removed 10x", "Cannabis", 19473);
        ShowItemBox(playerid, "Received 1x", "Marijuana", 1575);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/15;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}