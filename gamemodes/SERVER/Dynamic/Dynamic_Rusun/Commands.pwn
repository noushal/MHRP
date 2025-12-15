#include <YSI_Coding\y_hooks>

CMD:addrusuns(playerid, params[])
{
    if (AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);

    new price, name[128];
    if (sscanf(params, "ds[128]", price, name)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/addrusun [price 30 days] [apartment name]");

    new id;
    id = Rusun_Create(playerid, price, name);

    if (id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Dynamic Apartment has reached the server limit!");

    Info(playerid, "You have created Dynamic Apartment ID: %d - %s", id, name);
    return 1;
}

CMD:removerusun(playerid, params[])
{
    if (AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);
    
    new id;
    if (sscanf(params, "d", id)) return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/removerusun [apartment id]");
    if (!Iter_Contains(RusunDatas, id)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Apartment ID not found!");

    Rusun_Delete(id);
    Info(playerid, "You have deleted Dynamic Apartment ID: %d", id);
    return 1;   
}

// All System Player
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        static rsid = -1;

        if(AccountData[playerid][pInRusun] != -1 && IsPlayerInRangeOfPoint(playerid, 1.5, RusunsData[AccountData[playerid][pInRusun]][rIntPos][0], RusunsData[AccountData[playerid][pInRusun]][rIntPos][1], RusunsData[AccountData[playerid][pInRusun]][rIntPos][2]))
        {
            if (AccountData[playerid][ActivityTime] != 0) 
                return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, please wait until the progress is finished!");
          
            AccountData[playerid][ActivityTime] = 1;
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "OUT");
            ShowProgressBar(playerid);
            
            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            EnterRusunTimer[playerid] = SetTimerEx("OutFromRusun", 1000, true, "dd", playerid, AccountData[playerid][pInRusun]);
        }
        
        if(IsPlayerInRangeOfPoint(playerid, 1.5, 2234.7104, -1106.1246, 1050.8828) && GetPlayerVirtualWorld(playerid) == AccountData[playerid][pInRusun])
        {
            Dialog_Show(playerid, RUSUN_BRANKAS, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- %s",
            "Invite\
            \n"GRAY"Clothes\
            \nDiscard Clothes\
            \n"GRAY"Safe", "Select", "Cancel", RusunsData[AccountData[playerid][pInRusun]][rName]);
        }

        if ((rsid = Rusun_Nearest(playerid)) != -1)
        {
            if (RusunsData[rsid][rOwnerID] != 0)
            {
                if (RusunsData[rsid][rOwnerID] != AccountData[playerid][pID])
                {
                    PlayerPlaySound(playerid, 1085, 0.0, 0.0, 0.0);
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- %s", RusunsData[rsid][rName]),
                    "Already owned by another citizen!", "Close", "");
                }
                else
                {
                    AccountData[playerid][pInRusun] = rsid;
                    Dialog_Show(playerid, RUSUN_OWNED, DIALOG_STYLE_LIST, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- %s", RusunsData[rsid][rName]),
                    "Enter\
                    \n"GRAY"Check rental status", "Select", "Cancel");
                }
            }
            else
            {
                AccountData[playerid][pInRusun] = rsid;
                Dialog_Show(playerid, RUSUN_MENU, DIALOG_STYLE_TABLIST, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- %s", RusunsData[rsid][rName]),
                "Rent\t"GREEN"%s / month", "Select", "Cancel", FormatMoney(RusunsData[rsid][rPrice]));
            }
        }
    }
    return 1;
}

Dialog:RUSUN_MENU(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        AccountData[playerid][pInRusun] = -1;
        return 1;
    }

    new id = AccountData[playerid][pInRusun];

    if (AccountData[playerid][pOwnedRusun] == 1)
    {
        AccountData[playerid][pInRusun] = -1;
        ShowTDN(playerid, NOTIFICATION_ERROR, "Anda sudah menyewa rusun sebelumnya!");
        return 1;
    }

    if (AccountData[playerid][pMoney] < RusunsData[id][rPrice])
    {
        AccountData[playerid][pInRusun] = -1;
        ShowTDN(playerid, NOTIFICATION_ERROR, "Uang anda No mencukupi!");
        return 1;
    }

    TakePlayerMoneyEx(playerid, RusunsData[id][rPrice]);
    GetPlayerName(playerid, RusunsData[id][rOwner], MAX_PLAYER_NAME);
    RusunsData[id][rOwnerID] = AccountData[playerid][pID];
    AccountData[playerid][pOwnedRusun] = true;

    ShowTDN(playerid, NOTIFICATION_SUKSES, "Berhasil menyewa rusun");

    RusunRefresh(id);
    RusunSave(id);
    return 1;
}

Dialog:RUSUN_OWNED(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        AccountData[playerid][pInRusun] = -1;
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
        return 1;
    }

    new id = AccountData[playerid][pInRusun];

    if (AccountData[playerid][pInjured])
    {
        AccountData[playerid][pInRusun] = -1;
        ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
        return 1;
    }

    switch(listitem)
    {
        case 0: // Enter
        {
            if (AccountData[playerid][ActivityTime] != 0) 
                return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, please wait until the progress is finished!");
            
            AccountData[playerid][ActivityTime] = 1;
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "ENTERING");
            ShowProgressBar(playerid);

            ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
            EnterRusunTimer[playerid] = SetTimerEx("EnterToRusun", 1000, true, "dd", playerid, id);
        }
        case 1: 
        {
            RemainingRusunTimes(playerid);
        }
    }
    return 1;
}

Dialog:RUSUN_BRANKAS(playerid, response, listitem, inputtext[])
{
    if(!response) 
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    }

    switch(listitem)
    {
        case 0:
        {
            new id = RusunInside(playerid), frmxt[125], count = 0;
            foreach(new i : Player) if (i != playerid) if(IsPlayerInRangeOfPoint(i, 2.0, RusunsData[id][rExtPos][0], RusunsData[id][rExtPos][1], RusunsData[id][rExtPos][2]))
            {
                format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
                PlayerRusunInvite[playerid][count++] = i;
            }

            if(count == 0)
            {
                PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Invite Friend",
                "There are no players near your apartment door!", "Close", "");
            }

            Dialog_Show(playerid, RUSUN_INVITE, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Invite Friend", frmxt, "Select", "Cancel");
        }
        case 1:
        {
            ShowPlayerClothes(playerid);
        }
        case 2:
        {
            DropClothesPlayer(playerid);
        }
        case 3:
        {
            Dialog_Show(playerid, RUSUN_BROPTION, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
            "Store Item\n"GRAY"Take Item", "Select", "Cancel");
        }
    }
    return 1;
}

Dialog:RUSUN_INVITE(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        for (new i = 0; i < MAX_PLAYERS; i ++) 
            PlayerRusunInvite[playerid][i] = INVALID_PLAYER_ID;
        
        return 1;
    }

    new targetid = PlayerRusunInvite[playerid][listitem], id = -1;
    if ((id = RusunInside(playerid)) != -1)
    {
        if (!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        SetPVarInt(targetid, "RusunID", id);
        Dialog_Show(targetid, RUSUN_INVITECONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Undang Teman",
        "Someone is inviting you to enter their apartment", "Accept", "Decline");
    }
    return 1;
}

Dialog:RUSUN_INVITECONF(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        DeletePVar(playerid, "RusunID");
        ShowTDN(playerid, NOTIFICATION_INFO, "You have declined the invitation to enter the apartment");
        return 1;
    }

    new id = -1;
    if ((id = GetPVarInt(playerid, "RusunID")) != -1)
    {
        if (AccountData[playerid][ActivityTime] != 0)
            return ShowTDN(playerid, NOTIFICATION_WARNING, "You are doing something, please wait until the progress is finished!");
        
        AccountData[playerid][ActivityTime] = 1;
        EnterRusunTimer[playerid] = SetTimerEx("EnterToRusun", 1000, true, "dd", playerid, id);
        PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "ENTERING");
        ShowProgressBar(playerid);
        ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
    }
    return 1;
}

Dialog:RUSUN_BROPTION(playerid, response, listitem, inputtext[])
{
    if(!response) 
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    }
    new id = RusunInside(playerid);

    if(id == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not inside an apartment!");
    }

    switch(listitem)
    {
        case 0: //deposit
        {
            RusunBrankas[playerid][rusunbrankasID] = 0;
            RusunBrankas[playerid][rusunbrankasTemp] = EOS;
            RusunBrankas[playerid][rusunbrankasModel] = 0;
            RusunBrankas[playerid][rusunbrankasQuant] = 0;

            new str[1218], amounts, itemname[32], tss[128];
            format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/80kg)\n", AccountData[playerid][pRusunCapacity]);
            mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
            mysql_query(g_SQL, tss);
            if(cache_num_rows() > 0)
            {
                for(new x; x < cache_num_rows(); ++x)
                {
                    cache_get_value_name(x, "invItem", itemname);
                    cache_get_value_name_int(x, "invQuantity", amounts);

                    format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                }
                Dialog_Show(playerid, RUSUNVAULT_DEPOSIT, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Safe", str, "Select", "Cancel");
            }
            else 
            {
                PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Safe",
                "You have no items to store!", "Close", "");
            }
        }
        case 1: //withdraw
        {
            new str[2108], amounts, itemname[64], icsr[225];
            format(str, sizeof(str), "Item Name\tAmount\tWeight (%.3f/80kg)\n", AccountData[playerid][pRusunCapacity]);
            mysql_format(g_SQL, icsr, sizeof(icsr), "SELECT * FROM `player_rusunstorage` WHERE `ID`=%d", AccountData[playerid][pID]);
            mysql_query(g_SQL, icsr);
            if(cache_num_rows() > 0)
            {
                for(new x; x < cache_num_rows(); ++x)
                {
                    cache_get_value_name(x, "rsItemName", itemname);
                    cache_get_value_name_int(x, "rsItemQuantity", amounts);

                    format(str, sizeof(str), "%s%s\t%d\t-\n", str, itemname, amounts);
                }
                    Dialog_Show(playerid, RUSUNVAULT_WITHDRAW, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Safe", str, "Select", "Cancel");
            }
            else 
            {
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Safe",
                    "There are no items in the safe!", "Close", "");
            }
        }
    }
    return 1;
}

Dialog:RUSUNVAULT_DEPOSIT(playerid, response, listitem, inputtext[])
{
    new id = RusunInside(playerid);
    if(id == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No sedang didalam rusun!");
    }

    if(!response)
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    }

    if(listitem == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda belum memilih barang!");
    }

    new tss[712];
    mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `inventory` WHERE `ID`=%d", AccountData[playerid][pID]);
    mysql_query(g_SQL, tss);
    if(cache_num_rows() > 0)
    {
        if(listitem >= 0 && listitem < cache_num_rows())
        {
            cache_get_value_name(listitem, "invItem", RusunBrankas[playerid][rusunbrankasTemp]);
            cache_get_value_name_int(listitem, "invModel", RusunBrankas[playerid][rusunbrankasModel]);
            cache_get_value_name_int(listitem, "invQuantity", RusunBrankas[playerid][rusunbrankasQuant]);

            new shstr[529];
            format(shstr, sizeof(shstr), "You are about to store an item:\nName: %s\nAmount in bag: %d\nPlease enter the amount you want to store:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            Dialog_Show(playerid, RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Safe",
            shstr, "Input", "Cancel");
        }
    }
    return 1;
}

Dialog:RUSUNVAULT_IN(playerid, response, listitem, inputtext[])
{
    new id = RusunInside(playerid);
    if(id == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No sedang didalam rusun!");
    }

    if(!response)
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    }

    new shstr[512];
    if(isnull(inputtext))
    {
        format(shstr, sizeof(shstr), "Anda akan menyimpan item:\nNama: %s\nJumlah di Bag: %d\nNo dapat diisi kosong!\nMohon masukkan berapa jumlah yang ingin di simpan:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
        Dialog_Show(playerid, RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
        shstr, "Input", "Cancel");
        return 1;
    }

    if(!IsNumeric(inputtext))
    {
        format(shstr, sizeof(shstr), "Anda akan menyimpan item:\nNama: %s\nJumlah di Bag: %d\nHanya dapat diisi angka!\nMohon masukkan berapa jumlah yang ingin di simpan:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
        Dialog_Show(playerid, RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
        shstr, "Input", "Cancel");
        return 1;
    }

    if(strval(inputtext) < 1 || strval(inputtext) > RusunBrankas[playerid][rusunbrankasQuant])
    {
        format(shstr, sizeof(shstr), "Anda akan menyimpan item:\nNama: %s\nJumlah di Bag: %d\nJumlah No valid!\nMohon masukkan berapa jumlah yang ingin di simpan:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
        Dialog_Show(playerid, RUSUNVAULT_IN, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
        shstr, "Input", "Cancel");
        return 1;
    }

    new quantity = strval(inputtext);

    if(AccountData[playerid][pRusunCapacity] >= 80)
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Brankas rusun anda telah penuh!");
    
    Inventory_Remove(playerid, RusunBrankas[playerid][rusunbrankasTemp], quantity);
    ShowItemBox(playerid, sprintf("Removed %dx", quantity), RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel]);
    AddCapacityRusun(playerid, RusunBrankas[playerid][rusunbrankasTemp], quantity);

    new invstr[1218];
    mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `player_rusunstorage` WHERE `ID`=%d AND `rsItemName`='%s'", AccountData[playerid][pID], RusunBrankas[playerid][rusunbrankasTemp]);
    mysql_query(g_SQL, shstr);
    if(cache_num_rows() > 0)
    {
        mysql_format(g_SQL, invstr, sizeof(invstr), "UPDATE `player_rusunstorage` SET `rsItemQuantity` = `rsItemQuantity` + %d WHERE `ID`=%d AND `rsItemName`='%s'", quantity, AccountData[playerid][pID], RusunBrankas[playerid][rusunbrankasTemp]);
        mysql_tquery(g_SQL, invstr, "OnRusunDepo", "d", playerid);
    }
    else
    {
        mysql_format(g_SQL, invstr, sizeof(invstr), "INSERT INTO `player_rusunstorage` SET `ID`=%d, `rsItemName`='%s', `rsItemModel`=%d, `rsItemQuantity`=%d", AccountData[playerid][pID], RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel], quantity);
        mysql_tquery(g_SQL, invstr, "OnRusunDepo", "d", playerid);
    }
    return 1;
}

Dialog:RUSUNVAULT_WITHDRAW(playerid, response, listitem, inputtext[])
{
    new id = RusunInside(playerid);
    if(id == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No sedang didalam rusun!");
    }

    if(!response)
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    }

    if(listitem == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda belum memilih barang!");
    }

    new tss[1218];
    mysql_format(g_SQL, tss, sizeof(tss), "SELECT * FROM `player_rusunstorage` WHERE `ID`=%d", AccountData[playerid][pID]);
    mysql_query(g_SQL, tss);
    if(cache_num_rows() > 0)
    {
        if(listitem >= 0 && listitem < cache_num_rows())
        {
            cache_get_value_name_int(listitem, "rsItemID", RusunBrankas[playerid][rusunbrankasID]);
            cache_get_value_name(listitem, "rsItemName", RusunBrankas[playerid][rusunbrankasTemp]);
            cache_get_value_name_int(listitem, "rsItemModel", RusunBrankas[playerid][rusunbrankasModel]);
            cache_get_value_name_int(listitem, "rsItemQuantity", RusunBrankas[playerid][rusunbrankasQuant]);

            new shstr[529];
            format(shstr, sizeof(shstr), "You are about to take an item:\nName: %s\nAmount in safe: %d\nPlease enter the amount you want to take from the safe:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
            Dialog_Show(playerid, RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Safe",
            shstr, "Input", "Cancel");
        }
    }
    return 1;
}

Dialog:RUSUNVAULT_OUT(playerid, response, listitem, inputtext[])
{
    new id = RusunInside(playerid);
    if(id == -1)
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No sedang didalam rusun!");
    }

    if(!response)
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    }

    new shstr[512];
    if(isnull(inputtext))
    {
        format(shstr, sizeof(shstr), "Anda akan mengambil item:\nNama: %s\nJumlah di brankas: %d\nNo dapat diisi kosong!\nMohon masukkan berapa jumlah yang ingin anda ambil dari brankas:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
        Dialog_Show(playerid, RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
        shstr, "Input", "Cancel");
        return 1;
    }

    if(!IsNumeric(inputtext))
    {
        format(shstr, sizeof(shstr), "Anda akan mengambil item:\nNama: %s\nJumlah di brankas: %d\nHanya dapat diisi angka!\nMohon masukkan berapa jumlah yang ingin anda ambil dari brankas:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
        Dialog_Show(playerid, RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
        shstr, "Input", "Cancel");
        return 1;
    }

    if(strval(inputtext) < 1 || strval(inputtext) > RusunBrankas[playerid][rusunbrankasQuant])
    {
        format(shstr, sizeof(shstr), "Anda akan mengambil item:\nNama: %s\nJumlah di brankas: %d\nJumlah No valid!\nMohon masukkan berapa jumlah yang ingin anda ambil dari brankas:", RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasQuant]);
        Dialog_Show(playerid, RUSUNVAULT_OUT, DIALOG_STYLE_INPUT, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Brankas",
        shstr, "Input", "Cancel");
        return 1;
    }

    new quantity = strval(inputtext), tss[155];
    if(GetTotalWeightFloat(playerid) >= 50) return ShowTDN(playerid, NOTIFICATION_ERROR, "Inventory anda telah penuh!");

    RusunBrankas[playerid][rusunbrankasQuant] -= quantity;
    if(RusunBrankas[playerid][rusunbrankasQuant] > 0)
    {
        mysql_format(g_SQL, tss, sizeof(tss), "UPDATE `player_rusunstorage` SET `rsItemQuantity`=%d WHERE `rsItemID`=%d", RusunBrankas[playerid][rusunbrankasQuant], RusunBrankas[playerid][rusunbrankasID]);
        mysql_tquery(g_SQL, tss);
    } 
    else 
    {
        mysql_format(g_SQL, tss, sizeof(tss), "DELETE FROM `player_rusunstorage` WHERE `rsItemID`=%d", RusunBrankas[playerid][rusunbrankasID]);
        mysql_tquery(g_SQL, tss);
    }
    Inventory_Add(playerid, RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel], quantity);
    ShowItemBox(playerid, sprintf("Received %dx", quantity), RusunBrankas[playerid][rusunbrankasTemp], RusunBrankas[playerid][rusunbrankasModel]);
    ReduceCapacityRusun(playerid, RusunBrankas[playerid][rusunbrankasTemp], quantity);

    RusunBrankas[playerid][rusunbrankasID] = 0;
    RusunBrankas[playerid][rusunbrankasTemp] = EOS;
    RusunBrankas[playerid][rusunbrankasModel] = 0;
    RusunBrankas[playerid][rusunbrankasQuant] = 0;
    return 1;
}
