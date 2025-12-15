#include <YSI\y_hooks>

new pTimerCrafting[MAX_PLAYERS] = {-1, ...};

enum e_stuffcrafting
{
    STREAMER_TAG_AREA: CraftingArea,
    STREAMER_TAG_3D_TEXT_LABEL:CraftingLabel
};
new Stuff_Craft[e_stuffcrafting];

hook OnScriptInit()
{
    Stuff_Craft[CraftingArea] = CreateDynamicSphere(-3846.5042, -2340.4231, 14.1018, 2.0, 0, 0, -1);
    Stuff_Craft[CraftingLabel] = CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Crafting", -1, -3846.5042, -2340.4231, 14.1018, 20.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, -1, 20.0, -1, 0);
}

hook OnPlayerConnect(playerid)
{
    pTimerCrafting[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pTimerCrafting[playerid]);
    pTimerCrafting[playerid] = -1;
    return 1;
}

forward Kevlar(playerid);
public Kevlar(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 50)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Material, need 50!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Besi") < 100)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Iron, need 100!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kayu Kemas") < 100)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Packed Wood, need 100!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Pakaian") < 100)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough Clothes, need 100!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Material", 50);
        Inventory_Remove(playerid, "Besi", 100);
        Inventory_Remove(playerid, "Kayu Kemas", 100);
        Inventory_Remove(playerid, "Pakaian", 100);
        Inventory_Add(playerid, "Kevlar", 19515, 1);
        ShowItemBox(playerid, "Received 1x", "Kevlar", 19515);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/20;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
forward Colt(playerid);
public Colt(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 80)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 80!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Tembaga") < 120)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough copper, you need 120!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Baja") < 25)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 25!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kayu Kemas") < 8)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 8!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Material", 80);
        Inventory_Remove(playerid, "Tembaga", 120);
        Inventory_Remove(playerid, "Baja", 25);
        Inventory_Remove(playerid, "Kayu Kemas", 8);

        GivePlayerWeaponEx(playerid, 22, 150);
		ShowItemBox(playerid, "Received 1x", "Colt-45", 346);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/20;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
forward DesertE(playerid);
public DesertE(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 250)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 250!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Baja") < 60)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 60!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kaca") < 10)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough glass, you need 10!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kayu Kemas") < 20)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 20!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        
        Inventory_Remove(playerid, "Material", 250);
        Inventory_Remove(playerid, "Baja", 60);
        Inventory_Remove(playerid, "Kaca", 10);
        Inventory_Remove(playerid, "Kayu Kemas", 20);

        GivePlayerWeaponEx(playerid, 24, 150);
		ShowItemBox(playerid, "Received 1x", "Desert Eagle", 378);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/20;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
forward Shotgun(playerid);
public Shotgun(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 400)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 400!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Besi") < 350)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough iron, you need 350!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Tembaga") < 250)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough copper, you need 250!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Berlian") < 8)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough diamonds, you need 8!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Baja") < 75)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 75!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Alumunium") < 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough aluminum, you need 150!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kaca") < 30)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough glass, you need 30!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kayu Kemas") < 100)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 100!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 120)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Material", 400);
        Inventory_Remove(playerid, "Besi", 350);
        Inventory_Remove(playerid, "Tembaga", 250);
        Inventory_Remove(playerid, "Berlian", 8);
        Inventory_Remove(playerid, "Baja", 75);
        Inventory_Remove(playerid, "Alumunium", 150);
        Inventory_Remove(playerid, "Kaca", 30);
        Inventory_Remove(playerid, "Kayu Kemas", 100);

        GivePlayerWeaponEx(playerid, 25, 200);
		ShowItemBox(playerid, "Received 1x", "SHOTGUN", 349);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 10;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/120;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
forward Mp5(playerid);
public Mp5(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 250)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 250!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kayu Kemas") < 160)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 160!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Baja") < 70)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 70!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Alumunium") < 75)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough aluminum, you need 75!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 120)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Material", 250);
        Inventory_Remove(playerid, "Kayu Kemas", 160);
        Inventory_Remove(playerid, "Baja", 70);
        Inventory_Remove(playerid, "Alumunium", 75);

        GivePlayerWeaponEx(playerid, 29, 250);
		ShowItemBox(playerid, "Received 1x", "MP5", 353);
    }
    else 
    {
        AccountData[playerid][ActivityTime] += 10;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/120;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
forward Ak47(playerid);
public Ak47(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 350)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 350!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Kayu Kemas") < 200)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 200!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Baja") < 150)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 150!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Material", 350);
        Inventory_Remove(playerid, "Kayu Kemas", 200);
        Inventory_Remove(playerid, "Baja", 150);

        GivePlayerWeaponEx(playerid, 30, 250);
		ShowItemBox(playerid, "Received 1x", "AK-47", 355);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/20;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}
forward Tec9(playerid);
public Tec9(playerid)
{
    if(!IsPlayerConnected(playerid))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        return 0;
    }

    if(!IsValidDynamicArea(Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(!IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][pInjured] != 0)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Material") < 450)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 450!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Besi") < 100)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough iron, you need 100!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Baja") < 75)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 75!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Alumunium") < 60)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough aluminum, you need 60!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Tembaga") < 500)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough copper, you need 500!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }


    if(Inventory_Count(playerid, "Emas") < 30)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough gold, you need 30!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(Inventory_Count(playerid, "Berlian") < 10)
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough diamonds, you need 10!");
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
        return 0;
    }

    if(AccountData[playerid][ActivityTime] >= 20)
    {
        KillTimer(pTimerCrafting[playerid]);
        pTimerCrafting[playerid] = -1;
        AccountData[playerid][ActivityTime] = 0;
        HideProgressBar(playerid);
        
        StopLoopingAnim(playerid);
        ClearAnimations(playerid, 1);
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

        Inventory_Remove(playerid, "Material", 450);
        Inventory_Remove(playerid, "Besi", 100);
        Inventory_Remove(playerid, "Baja", 75);
        Inventory_Remove(playerid, "Alumunium", 60);
        Inventory_Remove(playerid, "Tembaga", 500);
        Inventory_Remove(playerid, "Emas", 30);
        Inventory_Remove(playerid, "Berlian", 10);

        GivePlayerWeaponEx(playerid, 32, 200);
		ShowItemBox(playerid, "Received 1x", "TEC-9", 372);
    }
    else 
    {
        AccountData[playerid][ActivityTime] ++;

        new Float: progressvalue;
        progressvalue = AccountData[playerid][ActivityTime] * 103.0/20;
        PlayerTextDrawTextSize(playerid, Loading_Barbox[playerid], progressvalue, 10.000);
        PlayerTextDrawShow(playerid, Loading_Barbox[playerid]);
        return 0;
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInDynamicArea(playerid, Stuff_Craft[CraftingArea]))
        {
            if(AccountData[playerid][newCitizen]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are a new citizen and cannot craft yet.");
            if(AccountData[playerid][pFamily] < 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of a family!");
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");

            ShowPlayerDialog(playerid, DIALOG_CRAFTING, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", 
            "Kevlar\
            \n"GRAY"Colt 45\
            \nDesert Eagle\
            \n"GRAY"Shotgun\
            \nMP5\
            \n"GRAY"AK-47\
            \nTEC-9", "Select", "Cancel");
        }
    }
    return 1;
}

Dialog:DIALOG_CRAFTPASS(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][newCitizen]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are a new citizen and cannot craft yet.");
    if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of a family!");
    if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot craft!");

    if(isnull(inputtext)) return Dialog_Show(playerid, DIALOG_CRAFTPASS, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting Password",
    "Error: Cannot be empty!\nPlease enter the keyword/password to craft the weapon:", "Input", "Cancel");

    if(IsNumeric(inputtext)) if(isnull(inputtext)) return Dialog_Show(playerid, DIALOG_CRAFTPASS, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting Password",
    "Error: Cannot be a number!\nPlease enter the keyword/password to craft the weapon:", "Input", "Cancel");
    
    new jskc[600];
    if(!strcmp(inputtext, "mafiapentolayam", true))
    {
        switch(AccountData[playerid][pTempValue])
        {
            case 3: // Shotgun
            {
                format(jskc, sizeof(jskc), ""WHITE"You are about to craft a "RED"Shotgun"WHITE" with the following materials:\
                \n\nMaterials: "ORANGE"%d/400\
                \n"WHITE"Iron: "ORANGE"%d/350\
                \n"WHITE"Copper: "ORANGE"%d/250\
                \n"WHITE"Diamond: "ORANGE"%d/8\
                \n"WHITE"Steel: "ORANGE"%d/75\
                \n"WHITE"Aluminum: "ORANGE"%d/150\
                \n"WHITE"Glass: "ORANGE"%d/30\
                \n"WHITE"Packed Wood: "ORANGE"%d/100\
                \n\n"YELLOW"( Are you sure you want to craft this item? )", Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Besi"),
                Inventory_Count(playerid, "Tembaga"), Inventory_Count(playerid, "Berlian"), Inventory_Count(playerid, "Baja"), Inventory_Count(playerid, "Alumunium"), Inventory_Count(playerid, "Kaca"), 
                Inventory_Count(playerid, "Kayu Kemas"));
                ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
            }
            case 4: // MP5
            {
                format(jskc, sizeof(jskc), ""WHITE"You are about to craft an "RED"MP5"WHITE" with the following materials:\
                \n\nMaterials: "ORANGE"%d/250\
                \n"WHITE"Packed Wood: "ORANGE"%d/160\
                \n"WHITE"Steel: "ORANGE"%d/70\
                \n"WHITE"Aluminum: "ORANGE"%d/75\
                \n\n"YELLOW"( Are you sure you want to craft this item? )", Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Kayu Kemas"), 
                Inventory_Count(playerid, "Baja"), Inventory_Count(playerid, "Alumunium"));
                ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
            }
            case 5: // AK
            {
                format(jskc, sizeof(jskc), ""WHITE"You are about to craft an "RED"AK47"WHITE" with the following materials:\
                \n\nMaterials: "ORANGE"%d/350\
                \n"WHITE"Packed Wood: "ORANGE"%d/200\
                \n"WHITE"Steel: "ORANGE"%d/150\
                \n\n"YELLOW"( Are you sure you want to craft this item? )", Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Kayu Kemas"), 
                Inventory_Count(playerid, "Baja"));
                ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
            }
            case 6: // TEC
            {
                format(jskc, sizeof(jskc), ""WHITE"You are about to craft a "RED"Tec-9"WHITE" with the following materials:\
                \n\nMaterials: "ORANGE"%d/450\
                \n"WHITE"Iron: "ORANGE"%d/100\
                \n"WHITE"Steel: "ORANGE"%d/75\
                \n"WHITE"Aluminum: "ORANGE"%d/60\
                \n"WHITE"Copper: "ORANGE"%d/500\
                \n"WHITE"Gold: "ORANGE"%d/30\n\
                \n"WHITE"Diamond: "ORANGE"%d/10\
                \n\n"YELLOW"( Are you sure you want to craft this item? )",
                Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Besi"), Inventory_Count(playerid, "Baja"), Inventory_Count(playerid, "Alumunium"), Inventory_Count(playerid, "Tembaga"),
                Inventory_Count(playerid, "Emas"), Inventory_Count(playerid, "Berlian"));
                ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
            }
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_ERROR, "The password you entered is incorrect!");
        AccountData[playerid][pTempValue] = -1;
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_CRAFTING:
        {
            if(!response) return 1;
            if(AccountData[playerid][newCitizen]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are a new citizen and cannot craft yet.");
            if(AccountData[playerid][pFamily] == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of a family!");
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot craft!");
            
            static jskc[1056];
            switch(listitem)
            {
                case 0: // Kevlar
                {
                    format(jskc, sizeof(jskc), ""WHITE"You are about to craft "RED"Kevlar"WHITE" with the following materials:\
                    \n\nMaterials: "ORANGE"%d/50\
                    \n"WHITE"Iron: "ORANGE"%d/100\
                    \n"WHITE"Packed Wood: "ORANGE"%d/100\
                    \n"WHITE"Clothes: "ORANGE"%d/100\
                    \n\n"YELLOW"( Are you sure you want to craft this item? )", Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Besi"),
                    Inventory_Count(playerid, "Kayu Kemas"), Inventory_Count(playerid, "Pakaian"));
                    ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
                }
                case 1: // Colt
                {
                    format(jskc, sizeof(jskc), ""WHITE"You are about to craft a "RED"Colt 45"WHITE" with the following materials:\
                    \n\nMaterials: "ORANGE"%d/80\
                    \n"WHITE"Copper: "ORANGE"%d/120\
                    \n"WHITE"Steel: "ORANGE"%d/25\
                    \n"WHITE"Packed Wood: "ORANGE"%d/8\
                    \n\n"YELLOW"( Are you sure you want to craft this item? )", Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Tembaga"),
                    Inventory_Count(playerid, "Baja"), Inventory_Count(playerid, "Kayu Kemas"));
                    ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
                }
                case 2: // Desert Eagle
                {
                    format(jskc, sizeof(jskc), ""WHITE"You are about to craft a "RED"Desert Eagle"WHITE" with the following materials:\
                    \n\nMaterials: "ORANGE"%d/250\
                    \n"WHITE"Steel: "ORANGE"%d/60\
                    \n"WHITE"Glass: "ORANGE"%d/10\
                    \n"WHITE"Packed Wood: "ORANGE"%d/20\
                    \n\n"YELLOW"( Are you sure you want to craft this item? )", Inventory_Count(playerid, "Material"), Inventory_Count(playerid, "Baja"),
                    Inventory_Count(playerid, "Kaca"), Inventory_Count(playerid, "Kayu Kemas"));
                    ShowPlayerDialog(playerid, DIALOG_CRAFTINGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting", jskc, "Yes", "No");
                }
                case 3: // Shotgun
                {
                    Dialog_Show(playerid, DIALOG_CRAFTPASS, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting Password",
                    "Please enter the keyword/password to craft this weapon:", "Input", "Cancel");
                }
                case 4: // MP5
                {
                    Dialog_Show(playerid, DIALOG_CRAFTPASS, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting Password",
                    "Please enter the keyword/password to craft this weapon:", "Input", "Cancel");
                }
                case 5: // AK47
                {
                    Dialog_Show(playerid, DIALOG_CRAFTPASS, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting Password",
                    "Please enter the keyword/password to craft this weapon:", "Input", "Cancel");
                }
                case 6: // TEC-9
                {
                    Dialog_Show(playerid, DIALOG_CRAFTPASS, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Crafting Password",
                    "Please enter the keyword/password to craft this weapon:", "Input", "Cancel");
                }
            }
            AccountData[playerid][pTempValue] = listitem;
        }
        case DIALOG_CRAFTINGCONF:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You canceled the selection");
            switch(AccountData[playerid][pTempValue])
            {
                case 0: //kevlar
				{
					if(Inventory_Count(playerid, "Material") < 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 50!");
					if(Inventory_Count(playerid, "Besi") < 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough iron, you need 100!");
					if(Inventory_Count(playerid, "Kayu Kemas") < 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 100!");
                    if(Inventory_Count(playerid, "Pakaian") < 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough clothes, you need 100!");

                    AccountData[playerid][ActivityTime] = 1;
                    pTimerCrafting[playerid] = SetTimerEx("Kevlar", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
				case 1: // Colt-45
				{
                    if(Inventory_Count(playerid, "Material") < 80) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 80!");
                    if(Inventory_Count(playerid, "Tembaga") < 120) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough copper, you need 120!");
                    if(Inventory_Count(playerid, "Baja") < 25) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 25!");
                    if(Inventory_Count(playerid, "Kayu Kemas") < 8) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 8!");

                    AccountData[playerid][ActivityTime] = 1;
					pTimerCrafting[playerid] = SetTimerEx("Colt", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
				case 2: // Desert Eagle
				{
                    if(Inventory_Count(playerid, "Material") < 250) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 250!");
                    if(Inventory_Count(playerid, "Baja") < 60) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 60!");
                    if(Inventory_Count(playerid, "Kaca") < 10) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough glass, you need 10!");
                    if(Inventory_Count(playerid, "Kayu Kemas") < 20) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 20!");

                    AccountData[playerid][ActivityTime] = 1;
					pTimerCrafting[playerid] = SetTimerEx("DesertE", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
				case 3: // Shotgun
				{
                    if(Inventory_Count(playerid, "Material") < 400) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 400!");
                    if(Inventory_Count(playerid, "Besi") < 350) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough iron, you need 350!");
                    if(Inventory_Count(playerid, "Tembaga") < 250) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough copper, you need 250!");
                    if(Inventory_Count(playerid, "Berlian") < 8) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough diamonds, you need 8!");
                    if(Inventory_Count(playerid, "Baja") < 75) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 75!");
                    if(Inventory_Count(playerid, "Alumunium") < 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough aluminum, you need 150!");
                    if(Inventory_Count(playerid, "Kaca") < 30) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough glass, you need 30!");
                    if(Inventory_Count(playerid, "Kayu Kemas") < 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 100!");

                    AccountData[playerid][ActivityTime] = 1;
					pTimerCrafting[playerid] = SetTimerEx("Shotgun", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
				case 4: // Mp 5
				{
                    if(Inventory_Count(playerid, "Material") < 250) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 250!");
                    if(Inventory_Count(playerid, "Kayu Kemas") < 160) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 160!");
                    if(Inventory_Count(playerid, "Baja") < 70) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 70!");
                    if(Inventory_Count(playerid, "Alumunium") < 75) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough aluminum, you need 75!");

                    AccountData[playerid][ActivityTime] = 1;
					pTimerCrafting[playerid] = SetTimerEx("Mp5", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
				case 5: // Ak-47
				{
                    if(Inventory_Count(playerid, "Material") < 350) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 350!");
                    if(Inventory_Count(playerid, "Kayu Kemas") < 200) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough packed wood, you need 200!");
                    if(Inventory_Count(playerid, "Baja") < 150) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 150!");

                    AccountData[playerid][ActivityTime] = 1;
					pTimerCrafting[playerid] = SetTimerEx("Ak47", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
				case 6: // TEC-9
				{
                    if(Inventory_Count(playerid, "Material") < 450) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough materials, you need 450!");
                    if(Inventory_Count(playerid, "Besi") < 100) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough iron, you need 100!");
                    if(Inventory_Count(playerid, "Baja") < 75) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough steel, you need 75!");
                    if(Inventory_Count(playerid, "Alumunium") < 60) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough aluminum, you need 60!");
                    if(Inventory_Count(playerid, "Tembaga") < 500) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough copper, you need 500!");
                    if(Inventory_Count(playerid, "Emas") < 30) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough gold, you need 30!");
                    if(Inventory_Count(playerid, "Berlian") < 10) return ShowTDN(playerid, NOTIFICATION_ERROR, "Not enough diamonds, you need 10!");

                    AccountData[playerid][ActivityTime] = 1;
					pTimerCrafting[playerid] = SetTimerEx("Tec9", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "CRAFTING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
				}
            }
        }
    }
    return 0;
}