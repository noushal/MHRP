#include <YSI\y_hooks>

hook OnGameModeInit()
{
    CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Access Sports Store", -1, 1386.4347, 293.3129, 19.5469 + 0.3, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInRangeOfPoint(playerid, 2.5, 1386.4347, 293.3129, 19.5469))
        {
            if(!Dialog_Opened(playerid))
            {
                ShowPlayerDialog(playerid, DIALOG_SPORTSTORE, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Sports Store",
                "Item Name\tPrice\
                \nStick Golf\t$2500\
                \n"GRAY"Baseball\t"GRAY"$3000\
                \nNightstick\t$2500\
                \n"GRAY"Knife\t"GRAY"$5000\
                \nShovel\t$3000\
                \n"GRAY"Pool Cue\t"GRAY"$4000\
                \nKatana\t$10000\
                \n"GRAY"Umbrella Handle\t"GRAY"$2500", "Select", "Cancel");
            }
        }
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_SPORTSTORE:
        {
            if(!response) return InfoBatal(playerid);
            switch(listitem)
            {
                case 0://Stick Golf
                {
                    new value = 2500;
                    new weaponid = 2;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $2500", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Golf Club for $2500");
                }
                case 1://Baseball
                {
                    new value = 3000;
                    new weaponid = 5;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $3000", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Baseball Bat for $3000");
                }
                case 2://Tongkat Satpam
                {
                    new value = 2500;
                    new weaponid = 3;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $2500", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Nightstick for $2500");
                }
                case 3://Pisau
                {
                    new value = 5000;
                    new weaponid = 4;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $5000", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Knife for $5000");
                }
                case 4://Shovel
                {
                    new value = 3000;
                    new weaponid = 6;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $3000", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Shovel for $3000");
                }
                case 5://Stick Billiard
                {
                    new value = 4000;
                    new weaponid = 7;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $4000", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Pool Cue for $4000");
                }
                case 6://Katana
                {
                    new value = 10000;
                    new weaponid = 8;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $10000", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased a Katana for $10000");
                }
                case 7://Gagang Payung
                {
                    new value = 2500;
                    new weaponid = 15;
                    new ammo = 1;
                    if(GetPlayerMoney(playerid) < value) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money to buy this!");

                    TakePlayerMoneyEx(playerid, value);
                    GivePlayerWeaponEx(playerid, weaponid, ammo);
                    ShowItemBox(playerid, "Removed $2500", "MONEY", 1212);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully purchased an Umbrella Handle for $2500");
                }
            }
        }
    }
    return 1;
}
