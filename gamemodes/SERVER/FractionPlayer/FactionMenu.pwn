DisplayFactionMenu(playerid)
{
    if (!AccountData[playerid][IsLoggedIn]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda harus login!");

    ShowFactionMenu(playerid);
    return 1;
}

ShowFactionMenu(playerid)
{
    if (AccountData[playerid][pFaction] == FACTION_POLICE)
    {
        new sha[600];
        strcat(sha, ""WHITE"Check License\n");
        strcat(sha, ""GRAY"Unpaid Invoice\n");
        strcat(sha, ""WHITE"Identity Card\n");
        strcat(sha, ""GRAY"Search\n");
        strcat(sha, ""WHITE"Cuff\n");
        strcat(sha, ""GRAY"Uncuff\n");
        strcat(sha, ""WHITE"Drag\n");
        strcat(sha, ""GRAY"Undrag\n");
        strcat(sha, ""WHITE"Put in car\n");
        strcat(sha, ""GRAY"Force out\n");
        strcat(sha, ""WHITE"Manual Invoice\n");
        strcat(sha, ""GRAY"Imprison\n");
        strcat(sha, ""WHITE"Release from prison\n");
        strcat(sha, ""GRAY"Take dirty money\n");
        strcat(sha, ""WHITE"Remove bag\n");
        strcat(sha, ""GRAY"Check blacklist\n");
        strcat(sha, ""WHITE"Check Weapon\n");
        strcat(sha, ""GRAY"Criminal Record\n");
        strcat(sha, ""WHITE"Create criminal record\n");
        strcat(sha, ""GRAY"Delete criminal record\n");
        ShowPlayerDialog(playerid, DIALOG_POLICE_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Faction Panel (Police)", sha, "Select", "Cancel");
    }
    
    if (AccountData[playerid][pFaction] == FACTION_GOVERNMENT)
    {
        new sha[300];
        strcat(sha, ""WHITE"Identity Card\n");
        strcat(sha, ""GRAY"Unpaid Invoice\n");
        strcat(sha, ""WHITE"Manual Invoice\n");
        strcat(sha, ""GRAY"Drag\n");
        strcat(sha, ""WHITE"Undrag\n");
        strcat(sha, ""GRAY"Cuff\n");
        strcat(sha, ""WHITE"Uncuff\n");
        strcat(sha, ""GRAY"Check blacklist\n");
        ShowPlayerDialog(playerid, DIALOG_PEMERINTAH_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Faction Panel (Govt)", sha, "Select", "Cancel");
    }

    if (AccountData[playerid][pFaction] == FACTION_EMS)
    {
        new str[300];
        strcat(str, ""WHITE"Revive\n");
        strcat(str, ""GRAY"Treatment\n");
        strcat(str, ""WHITE"Drag\n");
        strcat(str, ""GRAY"Undrag\n");
        strcat(str, ""WHITE"Cuff\n");
        strcat(str, ""GRAY"Uncuff\n");
        strcat(str, ""WHITE"Unpaid Invoice\n");
        strcat(str, ""GRAY"Manual Invoice\n");
        strcat(str, ""WHITE"Check\n");
        strcat(str, ""GRAY"Put victim in vehicle\n");
        strcat(str, ""WHITE"Drop victim\n");
        strcat(str, ""GRAY"Check blacklist\n");
        ShowPlayerDialog(playerid, DIALOG_EMS_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Faction Panel (EMS)", str, "Select", "Cancel");
    }

    if (AccountData[playerid][pFaction] == FACTION_MECHANIC)
    {
        new str[300];
        strcat(str, ""WHITE"Identity Card\n");
        strcat(str, ""GRAY"Unpaid Invoice\n");
        strcat(str, ""WHITE"Manual Invoice\n");
        strcat(str, ""GRAY"Check blacklist\n");
        strcat(str, ""WHITE"Tie\n");
        strcat(str, ""GRAY"Untie\n");
        ShowPlayerDialog(playerid, DIALOG_BENGKEL_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Faction Panel (Workshop)", str, "Select", "Cancel");
    }

    if (AccountData[playerid][pFaction] == FACTION_MERCHANT)
    {
        new str[300];
        strcat(str, ""WHITE"Unpaid Invoice\n");
        strcat(str, ""GRAY"Identity Card\n");
        strcat(str, ""WHITE"Manual Invoice\n");
        strcat(str, ""GRAY"Check blacklist\n");
        Dialog_Show(playerid, DIALOG_PEDAGANG_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Faction Panel (Trader)", str, "Select", "Cancel");
    }

    if (AccountData[playerid][pFaction] == FACTION_RIDE_HAILING)
    {
        new str[400];
        strcat(str, ""WHITE"Revive\n");
        strcat(str, ""GRAY"Treatment\n");
        strcat(str, ""WHITE"Drag\n");
        strcat(str, ""GRAY"Undrag\n");
        strcat(str, ""WHITE"Cuff\n");
        strcat(str, ""GRAY"Uncuff\n");
        strcat(str, ""WHITE"Unpaid Invoice\n");
        strcat(str, ""GRAY"Check\n");
        strcat(str, ""WHITE"Check Blacklist\n");
        Dialog_Show(playerid, DIALOG_TENTARA_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Faction Panel (Army)", str, "Select", "Cancel");
    }

    if (AccountData[playerid][pFamily] != -1)
    {
        new str[400];
        strcat(str, ""WHITE"Search\n");
        strcat(str, ""GRAY"Tie\n");
        strcat(str, ""WHITE"Untie\n");
        strcat(str, ""GRAY"Drag\n");
        strcat(str, ""WHITE"Undrag\n");
        strcat(str, ""GRAY"Put in car\n");
        strcat(str, ""WHITE"Force out\n");
        strcat(str, ""GRAY"Bag\n");
        strcat(str, ""WHITE"Unbag\n");
        strcat(str, ""GRAY"Take dirty money\n");
        strcat(str, ""WHITE"Force take money\n");
        strcat(str, ""GRAY"Check Weapon\n");

        ShowPlayerDialog(playerid, DIALOG_FAMILY_PANEL, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE" - Faction Menu (Gang)", str, "Select", "Cancel");
    }
    return 1;
}

Dialog:DialogKantongPanel(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        for (new i = 0; i < MAX_PLAYERS; i ++)
            NearestPlayer[playerid][i] = INVALID_PLAYER_ID;
        return 1;
    }
    
    new targetid = NearestPlayer[playerid][listitem];
    if (!IsPlayerConnected(targetid)) 
    {
        for (new i = 0; i < MAX_PLAYERS; i ++)
            NearestPlayer[playerid][i] = INVALID_PLAYER_ID;
        
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No terkoneksi ke server!");
    }

    if (targetid != INVALID_PLAYER_ID)
    {
        AccountData[playerid][pTarget] = targetid;
        DisplayFactionMenu(playerid);
    }
    return 1;
}

Dialog:PANEL_NONE(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
        return 1;
    }

    new frmtx[255], count = 0;
    foreach(new i : Player) if (i != playerid) if (IsPlayerNearPlayer(playerid, i, 2.5))
    {
        format(frmtx, sizeof(frmtx), "%sPlayer ID: %d\n", frmtx, i);
        NearestPlayer[playerid][count ++] = i;
    }

    if (count != 0) {
        if (GetPVarInt(playerid, "OnCarry") && IsDragging[playerid] != INVALID_PLAYER_ID)
        {
            new CarryID = IsDragging[playerid];
            TogglePlayerControllable(CarryID, true);
            AccountData[CarryID][pDraggedBy] = INVALID_PLAYER_ID;
            
            IsDragging[playerid] = INVALID_PLAYER_ID;
            DeletePVar(playerid, "OnCarry");
            SendRPMeAboveHead(playerid, "Releases the carry", X11_LIGHTGREEN);
        }
        else
            Dialog_Show(playerid, PANEL_DRAG, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Drag/Undrag Person", frmtx, "Select", "Cancel");
    } else {
        ShowTDN(playerid, NOTIFICATION_WARNING, "There are no players nearby!");
        for (new i = 0; i < MAX_PLAYERS; i ++) NearestPlayer[playerid][i] = INVALID_PLAYER_ID;
    } 
    return 1;
}

Dialog:PANEL_DRAG(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    }

    if (AccountData[playerid][pInjured])
    {
        return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No dapat melakukan ini saat sedang pingsan!");
    }

    new targetid = NearestPlayer[playerid][listitem];
    if (!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No terkoneksi ke server!");
    if (!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No dekat dengan anda!");
    if (AccountData[playerid][pDraggedBy] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda sedang digendong seseorang!");
    
    if (!GetPVarInt(playerid, "OnCarry") && IsDragging[playerid] == INVALID_PLAYER_ID)
    {
        Dialog_Show(targetid, PANEL_DRAGCONF, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Drag/Undrag Person",
        "Someone wants to carry you, do you agree?\nYou can release the carry with '/uncarry'", "Agree", "Decline");
        AccountData[targetid][pDragOffer] = playerid;
        // foreach(new i : Player) if (IsPlayerConnected(i))
        // {
        //     if (IsDragging[i] == targetid) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut sedang digendong seseorang!");
        // }

        // IsDragging[playerid] = targetid;
        // AccountData[targetid][pDraggedBy] = playerid;
        // ShowTDN(targetid, NOTIFICATION_WARNING, "Seseorang telah menggendong anda");
        
        // SetPVarInt(playerid, "OnCarry", 1);
    }
    return 1;
}

Dialog:PANEL_DRAGCONF(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        ShowTDN(AccountData[playerid][pDragOffer], NOTIFICATION_WARNING, "The player refused to be carried!");
        AccountData[playerid][pDragOffer] = INVALID_PLAYER_ID;
        return 1;
    }

    new CarryID = AccountData[playerid][pDragOffer];
    if (!IsPlayerConnected(CarryID) || CarryID == INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No terkoneksi ke server!");
    if (!IsPlayerNearPlayer(playerid, CarryID, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut No di dekat anda!");
    if (IsDragging[CarryID] != INVALID_PLAYER_ID) return ShowTDN(playerid, NOTIFICATION_ERROR, "Pemain tersebut sedang menggendong orang lain!"); 

    IsDragging[CarryID] = playerid;
    SetPVarInt(CarryID, "OnCarry", 1);

    AccountData[playerid][pDraggedBy] = CarryID;
    AccountData[playerid][pDragOffer] = INVALID_PLAYER_ID;
    ShowTDN(CarryID, NOTIFICATION_INFO, "You are carrying someone");
    ShowTDN(playerid, NOTIFICATION_SUKSES, "You have accepted the Dragging request");
    return 1;
}
