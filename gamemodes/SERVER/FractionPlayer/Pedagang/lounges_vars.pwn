#include <YSI\y_hooks>

new pMasakTimer[MAX_PLAYERS] = {-1, ...};

new const PedagangRank[7][] = {
    "N/A",
    "Intern",
    "Junior",
    "Senior",
    "Manager",
    "Deputy CEO",
    "CEO"
};

enum e_pedagangstuff
{
    STREAMER_TAG_AREA:PdgDuty,
    STREAMER_TAG_AREA:PdgLocker,
    STREAMER_TAG_AREA:PdgGarasi,
    STREAMER_TAG_AREA:PdgCooking,
    STREAMER_TAG_AREA:PdgDesk,
    STREAMER_TAG_AREA:PdgKulkas,
    STREAMER_TAG_AREA:PdgKulkasEms,
    STREAMER_TAG_AREA:PdgCookingEms,

    Float:PdggaragePos[3],
    Float:pdggarageSpawnPos[4],
}
new Pedagang_Stuff[e_pedagangstuff];
new Pedagang_Objects[MAX_PLAYERS][8];

hook OnGameModeInit()
{
    Pedagang_Stuff[PdgDuty] = CreateDynamicSphere(525.2488, -1804.9529, 6.6213, 1.5, 0, 0, -1);
    Pedagang_Stuff[PdgLocker] = CreateDynamicSphere(519.5314, -1818.5277, 6.6212, 1.5, 0, 0, -1);
    Pedagang_Stuff[PdgGarasi] = CreateDynamicSphere(564.4105, -1765.8428, 5.8098, 1.5, 0, 0, -1);
    Pedagang_Stuff[PdgCooking] = CreateDynamicSphere(558.9795, -1821.7777, 6.9225, 1.5, 0, 0, -1);
    Pedagang_Stuff[PdgDesk] = CreateDynamicSphere(528.4994, -1818.0863, 6.6212, 1.5, 0, 0, -1);
    Pedagang_Stuff[PdgKulkas] = CreateDynamicSphere(556.8260, -1819.4840, 6.9225, 1.5, 0, 0, -1);

    Pedagang_Stuff[PdgKulkasEms] = CreateDynamicSphere(856.4885,712.6636,5005.0396, 1.5, 5, 5, -1);
    Pedagang_Stuff[PdgCookingEms] = CreateDynamicSphere(856.7956,717.3268,5005.0396, 1.5, 5, 5, -1);
    
    Pedagang_Stuff[PdggaragePos][0] = 564.4105;
    Pedagang_Stuff[PdggaragePos][1] = -1765.8428;
    Pedagang_Stuff[PdggaragePos][2] = 5.8098;

    Pedagang_Stuff[pdggarageSpawnPos][0] = 546.9823;
    Pedagang_Stuff[pdggarageSpawnPos][1] = -1766.5577;
    Pedagang_Stuff[pdggarageSpawnPos][2] = 5.7528;
    Pedagang_Stuff[pdggarageSpawnPos][3] = 92.8381;
}

hook OnPlayerConnect(playerid)
{
    pMasakTimer[playerid] = -1;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    KillTimer(pMasakTimer[playerid]);
    pMasakTimer[playerid] = -1;
    return 1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pFaction] == FACTION_MERCHANT)
    {
        if(areaid == Pedagang_Stuff[PdgDuty])
        {
            if(!AccountData[playerid][pDutyPedagang])
            {
                ShowKey(playerid, " ~g~On Duty", "Y");
            }
            else
            {
                ShowKey(playerid, " ~r~Off Duty", "Y");
            }
        }

        if(areaid == Pedagang_Stuff[PdgLocker] && AccountData[playerid][pDutyPedagang])
        {
            ShowKey(playerid, "Trader Locker", "Y");
        }

        if(areaid == Pedagang_Stuff[PdgGarasi] && AccountData[playerid][pDutyPedagang])
        {
            ShowKey(playerid, "Trader Garage", "Y");
        }

        if((areaid == Pedagang_Stuff[PdgCooking] || areaid == Pedagang_Stuff[PdgCookingEms]) && AccountData[playerid][pDutyPedagang])
        {
            ShowKey(playerid, "Cook", "Y");
        }

        if(areaid == Pedagang_Stuff[PdgDesk])
        {
            ShowKey(playerid, "Trader Desk", "Y");
        }

        if((areaid == Pedagang_Stuff[PdgKulkas] || areaid == Pedagang_Stuff[PdgKulkasEms])&& AccountData[playerid][pDutyPedagang])
        {
            ShowKey(playerid, "Trader Refrigerator", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == Pedagang_Stuff[PdgDuty])
    {
        HideShortKey(playerid);
    }

    if(areaid == Pedagang_Stuff[PdgLocker])
    {
        HideShortKey(playerid);
    }

    if(areaid == Pedagang_Stuff[PdgGarasi])
    {
        HideShortKey(playerid);
    }

    if((areaid == Pedagang_Stuff[PdgCooking] || areaid == Pedagang_Stuff[PdgCookingEms]))
    {
        HideShortKey(playerid);
    }

    if(areaid == Pedagang_Stuff[PdgDesk])
    {
        HideShortKey(playerid);
    }

    if((areaid == Pedagang_Stuff[PdgKulkas] || areaid == Pedagang_Stuff[PdgKulkasEms]))
    {
        HideShortKey(playerid);
    }
    return 1;
}

Dialog:DIALOG_PEDAGANG_PANEL(playerid, response, listitem, inputtext[])
{
    if (!response)
    {
        for (new i = 0; i < MAX_PLAYERS; i ++) NearestPlayer[playerid][i] = INVALID_PLAYER_ID;
        AccountData[playerid][pTarget] = INVALID_PLAYER_ID;
        return 1;
    }

    if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Trader faction!");
    new targetid = AccountData[playerid][pTarget];
    if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");
    if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious and cannot use the Panel!");
    switch(listitem)
    {
        case 0:// unpaid invoice
        {
            PeriksaInvoice(playerid, targetid);
        }
        case 1://Check Identity
        {
            CekIdentitas(playerid, targetid);
        }
        case 2:// Invoice
        {
            GivePlayerInvoice(playerid, targetid);
        }
        case 3:// Check Blacklist
        {
            ShowDurringBlacklist(playerid, targetid);
        }
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(AccountData[playerid][pFaction] == FACTION_MERCHANT)
        {
            if(IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgDuty]))
            {
                if(!AccountData[playerid][pDutyPedagang])
                {
                    AccountData[playerid][pDutyPedagang] = true;
                    AccountData[playerid][pDutyTimer] = SetTimerEx("FactDutyHour", 1000, true, "i", playerid);
                    Info(playerid, "You are now "GREEN"On Duty"WHITE" as a Trader");
                }
                else
                {
                    if(AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are still wearing trader clothes!");

                    AccountData[playerid][pDutyPedagang] = false;
                    Info(playerid, "You are now "RED"Off Duty"WHITE" as a Trader");
                }
                RefreshFactionMap(playerid);
                HideShortKey(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgLocker]) && AccountData[playerid][pDutyPedagang])
            {
                ShowPlayerDialog(playerid, DIALOG_LOCKERPEDAGANG, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Locker",
                "Normal Clothes\
                \n"GRAY"Trader 1\
                \nTrader 2\
                \n"GRAY"Trader 3", "Select", "Cancel");
                HideShortKey(playerid);
            }

            if((IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCooking]) || IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgCookingEms])) && AccountData[playerid][pDutyPedagang])
            {
                if(!AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Please change your clothes first!");
                ShowPlayerDialog(playerid, DIALOG_LOUNGES_MASAK, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Kitchen",
                "Name\tIngredient #1\tIngredient #2\tIngredient #3\
                \nRice\tRice\tSalt\tChili Sauce\
                \n"GRAY"Meatballs\tFish\tChili Sauce\tSalt\
                \nPecel Rice\tRice\tFish\tChili Sauce\
                \n"GRAY"Spicy Porridge\tRice\tChili Sauce\tPackaged Chicken\
                \nMilk\tSugar\tProcessed Milk\tSugar\
                \n"GRAY"Coffee\tSugar\tMineral Water\tMineral Water\
                \nChoco Matcha\tSugar\tMineral Water\t-\
                \n"GRAY"Iced Tea\tSugar\tSugar\tMineral Water", "Cook", "Cancel");
                HideShortKey(playerid);
            }

            if((IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgKulkas]) || IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgKulkasEms])) && AccountData[playerid][pDutyPedagang])
            {
                if(!AccountData[playerid][pUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Please change your clothes first!");

                new shstr[1218];
                format(shstr, sizeof(shstr), "Item Name\tStock\n");
                format(shstr, sizeof(shstr), "%sChili Sauce\t%d\n", shstr, Sambal);
                format(shstr, sizeof(shstr), "%s"GRAY"Rice\t%d\n", shstr, Beras);
                format(shstr, sizeof(shstr), "%sSugar\t%d\n", shstr, Gula);
                format(shstr, sizeof(shstr), "%s"GRAY"Salt\t%d\n", shstr, Garam);
                format(shstr, sizeof(shstr), "%sFish\t%d\n", shstr, Ikan);
                format(shstr, sizeof(shstr), "%s"GRAY"Packaged Chicken\t%d\n", shstr, AyamFillet);
                format(shstr, sizeof(shstr), "%sProcessed Milk\t%d\n", shstr, SusuOlahan);
                format(shstr, sizeof(shstr), "%s"GRAY"Mineral Water\t%d\n", shstr, AirMineral);
                format(shstr, sizeof(shstr), "%sFried Rice\t%d\n", shstr, NasiGoreng);
                format(shstr, sizeof(shstr), "%s"GRAY"Meatballs\t%d\n", shstr, Bakso);
                format(shstr, sizeof(shstr), "%sPecel Rice\t%d\n", shstr, NasiPecel);
                format(shstr, sizeof(shstr), "%s"GRAY"Spicy Porridge\t%d\n", shstr, BuburPedas);
                format(shstr, sizeof(shstr), "%sFresh Milk\t%d\n", shstr, SusuFresh);
                format(shstr, sizeof(shstr), "%s"GRAY"Iced Tea\t%d\n", shstr, EsTeh);
                format(shstr, sizeof(shstr), "%sCoffee\t%d\n", shstr, KopiKenangan);
                format(shstr, sizeof(shstr), "%s"GRAY"Choco Matcha\t%d\n", shstr, CochoMatcha);
                Dialog_Show(playerid, BrankasLounge, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", shstr, "Select", "Cancel");
                HideShortKey(playerid);
            }

            if(IsPlayerInRangeOfPoint(playerid, 1.5, Pedagang_Stuff[PdggaragePos][0], Pedagang_Stuff[PdggaragePos][1], Pedagang_Stuff[PdggaragePos][2]) && AccountData[playerid][pDutyPedagang])
            {
                ShowPlayerDialog(playerid, DIALOG_PEDAGANG_GARAGE, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Garage",
                "Take Out Vehicle\
                \n"GRAY"Store Vehicle\
                \nBuy Vehicle\
                \n"GRAY"Delete Vehicle", "Select", "Cancel");
                HideShortKey(playerid);
            }

            if(IsPlayerInDynamicArea(playerid, Pedagang_Stuff[PdgDesk]))
            {
                if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy CEO rank required to access the Desk!");
                Dialog_Show(playerid, BosDesk_Pedagang, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Bos Desk",
                "Invite\
                \n"GRAY"Manage Position\
                \nKick\
                \n"GRAY"View Members\
                \nFinancial Balance\
                \n"GRAY"Deposit Balance\
                \nWithdraw Balance", "Select", "Cancel");
                HideShortKey(playerid);
            }
        }
    }
    return 1;
}

Dialog:BosDesk_Pedagang(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                new frmxt[522], count = 0;

				foreach(new i : Player) if(i != playerid) if(IsPlayerNearPlayer(playerid, i, 1.5))
				{
					format(frmxt, sizeof(frmxt), "%sPlayer ID: %d\n", frmxt, i);
					NearestPlayer[playerid][count++] = i;
				}

				if(count == 0)
				{
					PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
					return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Invite",
					"There are no players nearby!", "Close", "");
				}

                Dialog_Show(playerid, Pedagang_Invite, DIALOG_STYLE_LIST, ""NEXODUS"Nexodus Roleplay "WHITE"- Boss Desk", frmxt, "Select", "Cancel");
            }
            case 1: // Kelola Jabatan offline / online
			{
                mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 6 ORDER BY Char_FactionRank DESC");

                new rows = cache_num_rows();
                if(rows)
                {
                    new fckname[64], fckrank, fcklastlogin[30], shstr[2048];

                    format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name(i, "Char_Name", fckname);
                        cache_get_value_name_int(i, "Char_FactionRank", fckrank);
                        cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                        format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, PedagangRank[fckrank], fcklastlogin);
                    }
                    ShowPlayerDialog(playerid, DIALOG_PEDSETRANK, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Set Position", shstr, "Select", "Cancel");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Set Position", "No Trader Members!", "Close", "");
                }
			}
			case 2:
			{
                mysql_query(g_SQL, "SELECT * FROM player_characters WHERE Char_Faction = 6 ORDER BY Char_FactionRank DESC");

                new rows = cache_num_rows();
                if(rows)
                {
                    new shstr[2048], fckname[64], fckrank, fcklastlogin[30];

                    format(shstr, sizeof(shstr), "Name\tRank\tLast Online\n");
                    for(new i; i < rows; ++i)
                    {
                        cache_get_value_name(i, "Char_Name", fckname);
                        cache_get_value_name_int(i, "Char_FactionRank", fckrank);
                        cache_get_value_name(i, "Char_LastLogin", fcklastlogin);

                        format(shstr, sizeof(shstr), "%s%s\t%s\t%s\n", shstr, fckname, PedagangRank[fckrank], fcklastlogin);
                    }
                    ShowPlayerDialog(playerid, DIALOG_PEDKICKMEMBER, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Member", shstr, "Kick", "Cancel");
                }
                else 
                {
                    PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                    return ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Member", "No Workshop Members!", "Close", "");
                }
			}
			case 3:
			{
				new duty[128], lstr[1024];
				format(lstr, sizeof lstr, "Name\tRank\tDuty Status\n");
				foreach(new i : Player) {
					if(AccountData[i][pFaction] == 6) {
						switch(AccountData[i][pDutyPedagang])
						{
							case 0:
							{
								duty = ""RED_E"Off Duty";
							}
							case 1:
							{
								duty = ""GREEN"On Duty";
							}
						}
						format(lstr, sizeof lstr, "%s%s(%d)\t%s\t%s", lstr, GetRPName(i), i, GetFactionRank(i), duty);
						format(lstr, sizeof lstr, "%s\n", lstr);
					}
				}
				format(lstr, sizeof lstr, "%s\n", lstr);
				Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Members", lstr, "Close", "");
			}
			case 4:
			{
				new sstr[512];
				format(sstr, sizeof sstr, "The current financial balance of the Trader is %s\nAnyone who embezzles company funds will be sanctioned or even\nexpelled!", FormatMoney(RestoMoneyVault));
				Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Financial Balance", sstr, "Close", "");
			}
			case 5:
			{
				new sstr[512];
				format(sstr, sizeof sstr, "Please follow this format:\nUse 'depo [amount]' to deposit into the Safe\nUse without brackets [] in the field below:");
				Dialog_Show(playerid, SaldoPedagangDeposit, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", sstr, "Input", "Cancel");
			}
			case 6:
			{
				new sstr[512];
				format(sstr, sizeof sstr, "Please follow this format:\nUse 'take [amount]' to withdraw from the Safe\nUse without brackets [] in the field below:");
				Dialog_Show(playerid, SaldoPedagangWithdraw, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", sstr, "Input", "Cancel");
			}
        }
    }
    else ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    return 1;
}
Dialog:SaldoPedagangDeposit(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the trader faction!");
    if(response)
    {
        new string[128], amount;
        if(sscanf(inputtext, "s[128]d", string, amount))
        {
            new sstr[512];
            format(sstr, sizeof sstr, "Please follow this format:\nUse 'depo [amount]' to deposit into the Safe\nUse without brackets [] in the field below:");
            Dialog_Show(playerid, SaldoPedagangDeposit, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", sstr, "Input", "Cancel");
            return 1;
        }
        if(!strcmp(string, "depo", true))
        {
            if(amount > AccountData[playerid][pMoney]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much money!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

            RestoMoneyVault += amount;
            TakePlayerMoneyEx(playerid, amount);
            ShowItemBox(playerid, sprintf("Removed %s", FormatMoney(amount)), "UANG", 1212);
            
            new query[255];
            mysql_format(g_SQL, query, sizeof(query), "UPDATE `stuffs` SET `restomoneyvault` = %d WHERE `ID` = 0", RestoMoneyVault);
            mysql_tquery(g_SQL, query);
            // BrankasFaction_Save();
        }
    }
    return 1;
}

Dialog:SaldoPedagangWithdraw(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;
    if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the trader faction!");
    if(response)
    {
        new string[128], amount;
        if(sscanf(inputtext, "s[128]d", string, amount))
        {
            new sstr[512];
            format(sstr, sizeof sstr, "Please follow this format:\nUse 'take [amount]' to withdraw from the Safe\nUse without brackets [] in the field below:");
            Dialog_Show(playerid, SaldoPedagangWithdraw, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", sstr, "Input", "Cancel");
            return 1;
        }
        if(!strcmp(string, "ambil", true))
        {
            if(amount > RestoMoneyVault) return ShowTDN(playerid, NOTIFICATION_ERROR, "The safe balance is not that much!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid amount!");

            RestoMoneyVault -= amount;
            GivePlayerMoneyEx(playerid, amount);
            ShowItemBox(playerid, sprintf("Received %s", FormatMoney(amount)), "UANG", 1212);
            
            // BrankasFaction_Save();
            new query[255];
            mysql_format(g_SQL, query, sizeof(query), "UPDATE `stuffs` SET `restomoneyvault` = %d WHERE `ID` = 0", RestoMoneyVault);
            mysql_tquery(g_SQL, query);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, "Pedagang");
        }
    }
    return 1;
}

Dialog:Pedagang_Invite(playerid, response, listitem, inputtext[])
{
    static icsr[855];
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
    if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Trader!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy CEO rank required to access the boss desk!");

    new targetid = NearestPlayer[playerid][listitem];
    if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    AccountData[targetid][pFaction] = FACTION_MERCHANT;
    AccountData[targetid][pFactionRank] = 1;
    RefreshFactionMap(targetid);
    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`= 6, `Char_FactionRank` = 1 WHERE `pID`=%d", AccountData[targetid][pID]);
    mysql_tquery(g_SQL, icsr);
    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully invited %s to the faction", AccountData[targetid][pName]));
    return 1;
}

Dialog:BrankasLounge(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                Dialog_Show(playerid, BrankasSambal, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            }
            case 1:
            {
                Dialog_Show(playerid, BrankasBeras, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            }
            case 2:
            {
                Dialog_Show(playerid, BrankasGula, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 3:
            {
                Dialog_Show(playerid, BrankasGaram, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 4:
            {
                Dialog_Show(playerid, BrankasIkan, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 5:
            {
                Dialog_Show(playerid, BrankasAyamFillet, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 6:
            {
                Dialog_Show(playerid, BrankasSusuOlahan, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 7:
            {
                Dialog_Show(playerid, BrankasAirMineral, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 8:
            {
                Dialog_Show(playerid, BrankasNasgor, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 9:
            {
                Dialog_Show(playerid, BrankasBakso, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 10:
            {
                Dialog_Show(playerid, BrankasNasiPecel, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 11:
            {
                Dialog_Show(playerid, BrankasBuburPedas, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 12:
            {
                Dialog_Show(playerid, BrankasSusuFresh, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 13:
            {
                Dialog_Show(playerid, BrankasEsTeh, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 14:
            {
                Dialog_Show(playerid, BrankasKopiKenangan, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
            case 15:
            {
                Dialog_Show(playerid, BrankasCochoMatcha, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Brankas Pedagang", "Mohon ikuti format berikut\n[ambil] [jumlah] atau [depo] [jumlah]\nMasukkan tanpa tanda ][ pada kolom dibawah ini:", "Input", "Cancel");
            }
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
}

Dialog:BrankasSambal(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasSambal, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > Sambal) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much chili sauce in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Sambal -= amount;
            Inventory_Add(playerid, "Sambal", 11722, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Chili Sauce!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Chili Sauce from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Sambal")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much chili sauce!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Sambal += amount;
            Inventory_Remove(playerid, "Sambal", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Sambal!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Chili Sauce into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasBeras(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasBeras, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > Beras) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Rice in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Beras -= amount;
            Inventory_Add(playerid, "Beras", 2060, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Rice!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Rice from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Beras")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Rice!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Beras += amount;
            Inventory_Remove(playerid, "Beras", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Beras!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Rice into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasGula(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasGula, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > Gula) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Sugar in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Gula -= amount;
            Inventory_Add(playerid, "Gula", 1575, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Sugar!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Sugar from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Gula")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Sugar!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Gula += amount;
            Inventory_Remove(playerid, "Gula", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Gula!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Sugar into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasGaram(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasGaram, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > Garam) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Salt in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Garam -= amount;
            Inventory_Add(playerid, "Garam", 1279, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Salt!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Salt from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Garam")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Salt!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Garam += amount;
            Inventory_Remove(playerid, "Garam", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Garam!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Salt into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasIkan(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasIkan, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > Ikan) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Fish in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Ikan -= amount;
            Inventory_Add(playerid, "Ikan", 19630, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Fish!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Fish from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Ikan")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Fish!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Ikan += amount;
            Inventory_Remove(playerid, "Ikan", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Ikan!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Fish into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasAyamFillet(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasAyamFillet, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > AyamFillet) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Packaged Chicken in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            AyamFillet -= amount;
            Inventory_Add(playerid, "Ayam Kemas", 2768, amount);
            ShowItemBox(playerid, sprintf("Received %dx", amount), "Ayam Kemas", 2768);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Packaged Chicken!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Packaged Chicken from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Ayam Kemas")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Packaged Chicken!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            AyamFillet += amount;
            Inventory_Remove(playerid, "Ayam Kemas", amount);
            ShowItemBox(playerid, sprintf("Removed %dx", amount), "Ayam Kemas", 2768);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Ayam Kemas!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Packaged Chicken into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasSusuOlahan(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasSusuOlahan, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > SusuOlahan) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Processed Milk in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            SusuOlahan -= amount;
            Inventory_Add(playerid, "Susu Olahan", 19570, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Processed Milk!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Processed Milk from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Susu Olahan")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Processed Milk!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            SusuOlahan += amount;
            Inventory_Remove(playerid, "Susu Olahan", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Susu Olahan!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Processed Milk into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasAirMineral(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasAirMineral, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > AirMineral) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Mineral Water in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            AirMineral -= amount;
            Inventory_Add(playerid, "Air Mineral", 19570, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Mineral Water!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Mineral Water from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Air Mineral")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Mineral Water!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            AirMineral += amount;
            Inventory_Remove(playerid, "Air Mineral", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Air Mineral!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Mineral Water into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasNasgor(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasNasgor, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > NasiGoreng) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Fried Rice in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            NasiGoreng -= amount;
            Inventory_Add(playerid, "Nasi Goreng", 2355, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Fried Rice!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Fried Rice from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Nasi Goreng")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Fried Rice!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            NasiGoreng += amount;
            Inventory_Remove(playerid, "Nasi Goreng", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Nasi Goreng!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Fried Rice into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasBakso(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasBakso, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > Bakso) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are not that many Meatballs in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Bakso -= amount;
            Inventory_Add(playerid, "Bakso", 19567, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Meatballs!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Meatballs from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Bakso")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that many Meatballs!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            Bakso += amount;
            Inventory_Remove(playerid, "Bakso", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Bakso!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Meatballs into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasNasiPecel(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasNasiPecel, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > NasiPecel) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Pecel Rice in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            NasiPecel -= amount;
            Inventory_Add(playerid, "Nasi Pecel", 2218, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Pecel Rice!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Pecel Rice from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Nasi Pecel")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Pecel Rice!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            NasiPecel += amount;
            Inventory_Remove(playerid, "Nasi Pecel", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Nasi Pecel!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Pecel Rice into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasBuburPedas(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasBuburPedas, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > BuburPedas) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Spicy Porridge in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            BuburPedas -= amount;
            Inventory_Add(playerid, "Bubur Pedas", 19568, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Spicy Porridge!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Spicy Porridge from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Bubur Pedas")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Spicy Porridge!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            BuburPedas += amount;
            Inventory_Remove(playerid, "Bubur Pedas", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Bubur Pedas!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Spicy Porridge into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasSusuFresh(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasSusuFresh, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > SusuFresh) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Fresh Milk in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            SusuFresh -= amount;
            Inventory_Add(playerid, "Susu Fresh", 19569, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Fresh Milk!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Fresh Milk from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Susu Fresh")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Fresh Milk!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            SusuFresh += amount;
            Inventory_Remove(playerid, "Susu Fresh", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Susu Fresh!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Fresh Milk into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasEsTeh(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasEsTeh, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > EsTeh) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Iced Tea in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            EsTeh -= amount;
            Inventory_Add(playerid, "Es Teh", 1546, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Iced Tea!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Iced Tea from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Es Teh")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Iced Tea!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            EsTeh += amount;
            Inventory_Remove(playerid, "Es Teh", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Es Teh!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Iced Tea into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasKopiKenangan(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasKopiKenangan, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > KopiKenangan) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Coffee in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            KopiKenangan -= amount;
            Inventory_Add(playerid, "Kopi Kenangan", 19835, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Coffee!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Coffee from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Kopi Kenangan")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Coffee!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            KopiKenangan += amount;
            Inventory_Remove(playerid, "Kopi Kenangan", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Kopi Kenangan!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Coffee into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

Dialog:BrankasCochoMatcha(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new option[128], amount;
        if(sscanf(inputtext,"s[128]d", option, amount))
        {
            Dialog_Show(playerid, BrankasCochoMatcha, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Safe", "Please follow this format\n[take] [amount] or [depo] [amount]\nEnter without brackets [] in the field below:", "Input", "Cancel");
            return 1;
        }

        if(!strcmp(option, "ambil", true))
        {
            if(amount > CochoMatcha) return ShowTDN(playerid, NOTIFICATION_ERROR, "There is not that much Choco Matcha in the safe!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            CochoMatcha -= amount;
            Inventory_Add(playerid, "Choco Matcha", 1667, amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "You took Choco Matcha!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Took %d Choco Matcha from the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
        else if(!strcmp(option, "depo", true))
        {
            if(amount > Inventory_Count(playerid, "Choco Matcha")) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have that much Choco Matcha!");
            if(amount < 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Invalid input!");

            CochoMatcha += amount;
            Inventory_Remove(playerid, "Choco Matcha", amount);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda menyimpan Choco Matcha!");
            BrankasLounge_Save();

            static frmtx[255];
            format(frmtx, sizeof(frmtx), "TRADER - Put %d Choco Matcha into the Refrigerator", amount);
            AddFMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], amount, frmtx);
        }
    }
    else 
    {
        ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");
    }
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_LOCKERPEDAGANG:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Trader faction!");

            switch(listitem)
            {
                case 0: // Biasa
                {
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "You changed into normal clothes.");
                    SetPlayerSkin(playerid, AccountData[playerid][pSkin]);
                    AccountData[playerid][pUsingUniform] = false;
                }
                case 1:
                {
                    AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (167) : (205);
                    SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
                    AccountData[playerid][pUsingUniform] = true;
                }
                case 2: 
                {
                    AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (155) : (172);
                    SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
                    AccountData[playerid][pUsingUniform] = true;
                }
                case 3: 
                {
                    AccountData[playerid][pUniform] = (AccountData[playerid][pGender] == 1) ? (189) : (263);
                    SetPlayerSkin(playerid, AccountData[playerid][pUniform]);
                    AccountData[playerid][pUsingUniform] = true;
                }
            }
        }
        case DIALOG_PEDAGANG_GARAGE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not part of the Trader faction!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

            switch(listitem)
            {
                case 0:// Take Out Vehicle
                {   
                    if(!CountPlayerFactVehInGarage(playerid, FACTION_MERCHANT)) return ShowTDN(playerid, NOTIFICATION_WARNING, "You don't have any vehicles stored in this garage!");

                    new id, count = CountPlayerFactVehInGarage(playerid, FACTION_MERCHANT), lstr[596];
                    format(lstr, sizeof(lstr), "No\tVehicle Model\tPlate Number\n");
                    for(new itt = 0; itt < count; itt++)
                    {
                        id = GetVehicleIDStoredFactGarage(playerid, itt, FACTION_MERCHANT);
                        if(itt == count)
                        {
                            format(lstr, sizeof(lstr), "%s%d\t%s\t%s", lstr, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                        } else format(lstr, sizeof(lstr), "%s%d\t%s\t%s\n", lstr, itt+1, GetVehicleModelName(PlayerVehicle[id][pVehModelID]), PlayerVehicle[id][pVehPlate]);
                    }
                    ShowPlayerDialog(playerid, DIALOG_PEDAGANG_GARAGE_TAKEOUT, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Trader Garage", lstr, "Select", "Cancel");
                }
                case 1:// Store Vehicle
                {
                    new carid = -1, bool: foundnearby = false;
                    if((carid = Vehicle_Nearest(playerid, 15.0)) != -1)
                    {
                        if(PlayerVehicle[carid][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
                        if(PlayerVehicle[carid][pVehRental] > 0) return ShowTDN(playerid, NOTIFICATION_ERROR, "Rental vehicles cannot be stored in the Faction garage!");
                        if(PlayerVehicle[carid][pVehFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "That vehicle is not a Trader vehicle!");
                        Vehicle_GetStatus(carid);
                        PlayerVehicle[carid][pVehFactStored] = FACTION_MERCHANT;

                        foundnearby = true;

                        if(IsValidVehicle(PlayerVehicle[carid][pVehPhysic]))
                        {
                            DisableVehicleSpeedCap(PlayerVehicle[carid][pVehPhysic]);
                            SetVehicleNeonLights(PlayerVehicle[carid][pVehPhysic], false, PlayerVehicle[carid][pVehNeon], 0);

                            DestroyVehicle(PlayerVehicle[carid][pVehPhysic]);
                            PlayerVehicle[carid][pVehPhysic] = INVALID_VEHICLE_ID;
                        }
                    }
                    if(!foundnearby) return ShowTDN(playerid, NOTIFICATION_ERROR, "There are no Trader vehicles of yours nearby!");
                }
                case 2:// Buy Vehicle
                {
                    ShowPlayerDialog(playerid, DIALOG_PEDAGANG_GARAGE_BUY, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Take Vehicle", 
                    "Model\
                    \nRancher Resto\
                    \n"GRAY"Sanchez\
                    \nVans Hotdogs\
                    \n"GRAY"Camper Delivery", "Select", "Cancel");
                }
                case 3:// Delete Vehicle
                {
                    new frmtdel[158];
                    mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 6 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
                    mysql_query(g_SQL, frmtdel);

                    new rows = cache_num_rows();
                    if(rows)
                    {
                        new list[255], havpid, havmod;
                        
                        format(list, sizeof(list), "Database ID\tModel\n");
                        for(new x; x < rows; ++x)
                        {
                            cache_get_value_name_int(x, "id", havpid);
                            cache_get_value_name_int(x, "PVeh_ModelID", havmod);

                            format(list, sizeof(list), "%s%d\t%s\n", list, havpid, GetVehicleModelName(havmod));
                        }
                        ShowPlayerDialog(playerid, DIALOG_PEDAGANG_GARAGE_DELETE, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Nexodus Roleplay "WHITE"- Delete Vehicle", list, "Delete", "Cancel");
                    }
                    else 
                    {
                        PlayerPlaySound(playerid, 5206, 0.0, 0.0, 0.0);
                        return Dialog_Show(playerid, ShowOnly, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Delete Vehicle", "You do not have a Trader vehicle", "Close", "");
                    }
                }
            }
        }
        case DIALOG_PEDAGANG_GARAGE_BUY:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Trader!");
            
            // new count = 0;
            // foreach(new i : PvtVehicles)
            // {
            //     if(PlayerVehicle[i][pVehExists] && PlayerVehicle[i][pVehOwnerID] == AccountData[playerid][pID])
            //         count ++;
            // }

            // if(count >= GetPlayerVehicleLimit(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "Slot Vehicle anda telah penuh!");

            switch(listitem)
            {
                case 0:// Rancher
                {
                    VehicleFaction_Create(playerid, 489, FACTION_MERCHANT, Pedagang_Stuff[pdggarageSpawnPos][0], Pedagang_Stuff[pdggarageSpawnPos][1], Pedagang_Stuff[pdggarageSpawnPos][2], Pedagang_Stuff[pdggarageSpawnPos][3], 82, 82, 6000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 1:// sanchez
                {
                    VehicleFaction_Create(playerid, 468, FACTION_MERCHANT, Pedagang_Stuff[pdggarageSpawnPos][0], Pedagang_Stuff[pdggarageSpawnPos][1], Pedagang_Stuff[pdggarageSpawnPos][2], Pedagang_Stuff[pdggarageSpawnPos][3], 82, 82, 4000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 2:// sanchez
                {
                    VehicleFaction_Create(playerid, 588, FACTION_MERCHANT, Pedagang_Stuff[pdggarageSpawnPos][0], Pedagang_Stuff[pdggarageSpawnPos][1], Pedagang_Stuff[pdggarageSpawnPos][2], Pedagang_Stuff[pdggarageSpawnPos][3], 82, 82, 8000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
                case 3:// Camper Delivery
                {
                    VehicleFaction_Create(playerid, 483, FACTION_MERCHANT, Pedagang_Stuff[pdggarageSpawnPos][0], Pedagang_Stuff[pdggarageSpawnPos][1], Pedagang_Stuff[pdggarageSpawnPos][2], Pedagang_Stuff[pdggarageSpawnPos][3], 6, 3, 10000);
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Purchase successful!");
                }
            }
        }
        case DIALOG_PEDAGANG_GARAGE_TAKEOUT:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of the Trader faction!");
            if(listitem == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            new id = GetVehicleIDStoredFactGarage(playerid, listitem, FACTION_MERCHANT);
            if(id == -1) return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected a vehicle to take out!");

            if(!IsPlayerInRangeOfPoint(playerid, 2.0, Pedagang_Stuff[PdggaragePos][0], Pedagang_Stuff[PdggaragePos][1], Pedagang_Stuff[PdggaragePos][2])) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not at the trader garage!");
            if(PlayerVehicle[id][pVehOwnerID] != AccountData[playerid][pID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "This vehicle is not yours!");
            PlayerVehicle[id][pVehParked] = -1;
            PlayerVehicle[id][pVehHouseGarage] = -1;
            PlayerVehicle[id][pVehHelipadGarage] = -1;
            PlayerVehicle[id][pVehFamiliesGarage] = -1;
            PlayerVehicle[id][pVehFactStored] = -1;

            PlayerVehicle[id][pVehWorld] = GetPlayerVirtualWorld(playerid);
            PlayerVehicle[id][pVehInterior] = GetPlayerInterior(playerid);

            if(PlayerVehicle[id][pVehLocked]) {
                PlayerVehicle[id][pVehLocked] = false;
            }

            PlayerVehicle[id][pVehPos][0] = Pedagang_Stuff[pdggarageSpawnPos][0];
            PlayerVehicle[id][pVehPos][1] = Pedagang_Stuff[pdggarageSpawnPos][1];
            PlayerVehicle[id][pVehPos][2] = Pedagang_Stuff[pdggarageSpawnPos][2];
            PlayerVehicle[id][pVehPos][3] = Pedagang_Stuff[pdggarageSpawnPos][3];

            OnPlayerVehicleRespawn(id);
            SetTimerEx("ForcedPlayerHopInVehicle", 1500, false, "idd", playerid, PlayerVehicle[id][pVehPhysic], 0);
        }
        case DIALOG_PEDAGANG_GARAGE_DELETE:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_INFO, "You are not a Trader member");

            new frmtdel[158], Cache:execute;
            mysql_format(g_SQL, frmtdel, sizeof(frmtdel), "SELECT * FROM `player_vehicles` WHERE `PVeh_Faction` = 6 AND `PVeh_OwnerID` = %d", AccountData[playerid][pID]);
            execute = mysql_query(g_SQL, frmtdel, true);
            if(cache_num_rows())
            {
                new havpid, havmods, havprice, kckstr[255], strgbg[128];
                
                if(listitem >= 0 && listitem < cache_num_rows())
                {
                    cache_get_value_name_int(listitem, "id", havpid);
                    cache_get_value_name_int(listitem, "PVeh_ModelID", havmods);
                    cache_get_value_name_int(listitem, "PVeh_Price", havprice);

                    format(kckstr, sizeof(kckstr), "You have successfully deleted the vehicle:\
                    \nDatabase ID: %d\
                    \nModel: %s", havpid, GetVehicleModelName(havmods));
                    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Delete Vehicle", kckstr, "Close", "");

                    new pvid = GetFactionVehicleIDFromListitem(playerid, listitem, FACTION_MERCHANT);

                    PlayerVehicle[pvid][pVehExists] = false;
                    if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                    {
                        DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                        SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                        DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                        PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                    }
                    mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `id` = %d", havpid);
                    mysql_tquery(g_SQL, strgbg);

                    Iter_SafeRemove(PvtVehicles, pvid, pvid);
                }
            }
            cache_delete(execute);
        }
        case DIALOG_RANK_SET_PEDAGANG:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Trader member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy CEO Rank required to access the Boss Desk!");

            if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEDAGANG, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
            "Error: Cannot be empty!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Intern\n\
            2. Junior\n\
            3. Senior\n\
            4. Manager\n\
            5. Deputy CEO\n\
            6. CEO", "Set", "Cancel");

            if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEDAGANG, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
            "Error: Only numbers can be entered!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Intern\n\
            2. Junior\n\
            3. Senior\n\
            4. Manager\n\
            5. Deputy CEO\n\
            6. CEO", "Set", "Cancel");

            if(strval(inputtext) < 1 || strval(inputtext) > AccountData[playerid][pFactionRank]) return ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEDAGANG, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
            "Error: Cannot be set to a rank lower than 1 or higher than your own!\n\
            Please select the position to be set (enter numbers only):\n\
            1. Intern\n\
            2. Junior\n\
            3. Senior\n\
            4. Manager\n\
            5. Deputy CEO\n\
            6. CEO", "Set", "Cancel");

            new affah[128];
            mysql_format(g_SQL, affah, sizeof(affah), "UPDATE `player_characters` SET `Char_FactionRank`=%d WHERE `pID`=%d", strval(inputtext), AccountData[playerid][pTempSQLFactMemberID]);
            mysql_tquery(g_SQL, affah);

            foreach(new i : Player)
            {
                if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && AccountData[playerid][pTempSQLFactMemberID] == AccountData[i][pID])
                {
                    AccountData[i][pFactionRank] = strval(inputtext);
                    ShowTDN(i, NOTIFICATION_INFO, "Your new position in the faction has been changed");
                }
            }

            ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully changed the faction position of that player");
        }
        case DIALOG_PEDKICKMEMBER:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Trader member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy CEO rank required to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 6 ORDER BY `Char_FactionRank` DESC");
            if(cache_num_rows())
            {
                new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

                cache_get_value_name_int(listitem, "pID", pidrow);
                cache_get_value_name(listitem, "Char_Name", fckname);
                cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
                cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot kick yourself!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot kick a rank higher than yours!");

                /* Vehicle pribadi yg milik faction di cek*/
                new strgbg[158];
                mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 6", pidrow);
                mysql_tquery(g_SQL, strgbg);

                foreach(new i : Player)
                {
                    if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
                    {
                        AccountData[i][pFaction] = 0;
                        AccountData[i][pFactionRank] = 0;

                        //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik dihapus
                        foreach(new pvid : PvtVehicles)
                        {
                            if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                            {
                                if(PlayerVehicle[pvid][pVehFaction] == FACTION_MERCHANT)
                                {
                                    PlayerVehicle[pvid][pVehExists] = false;

                                    if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                                    {
                                        DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                                        SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                                        DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                                        PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                                    }

                                    Iter_SafeRemove(PvtVehicles, pvid, pvid);
                                }
                            }
                        }
                        if(AccountData[i][pDutyPedagang])
                            AccountData[i][pDutyPedagang] = false;
                        if(AccountData[i][pUsingUniform])
                            AccountData[i][pUsingUniform] = false;
                        SetPlayerSkin(i, AccountData[i][pSkin]);
                        RefreshFactionMap(i);
                        ShowTDN(i, NOTIFICATION_WARNING, "You have been removed from the Trader faction!");
                    }
                }
                mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
                mysql_tquery(g_SQL, icsr);
                format(kckstr, sizeof(kckstr), "You have successfully kicked a member:\n\
                Name: %s\n\
                Rank: %s\n\
                Last Online: %s", fckname, PedagangRank[fckrank], fcklastlogin);
                ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Member",
                kckstr, "Close", "");

                AccountData[playerid][pTempSQLFactMemberID] = -1;
                AccountData[playerid][pTempSQLFactRank] = 0;
            }
        }
        case DIALOG_PEDSETRANK:
        {
            if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Trader member!");
            if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimum Deputy CEO rank required to access the Boss Desk!");

            mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 6 ORDER BY `Char_FactionRank` DESC");
            new rows = cache_num_rows();
            if(rows)
            {
                cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
                cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
                if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set your own position!");
                if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot set a position for a rank higher than yours!");
                ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEDAGANG, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Manage Position", \
                "Please select the position to be set (enter numbers only):\n\
                1. Intern\n\
                2. Junior\n\
                3. Senior\n\
                4. Manager\n\
                5. Deputy CEO\n\
                6. CEO", "Set", "Cancel");
            }
        }
        case DIALOG_LOUNGES_MASAK:
        {
            if(!response) return 0;
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are busy, please wait until the progress is complete!");
            if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Trader!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            switch(listitem)
            {
                case 0:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessNasiGoreng", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 1:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessBakso", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 2:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessNasiPecel", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 3:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessBurdas", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 4:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessSusuFresh", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 5:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessKopiKenangan", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 6:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessMatcha", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
                case 7:
                {
                    AccountData[playerid][ActivityTime] = 1;
                    pMasakTimer[playerid] = SetTimerEx("ProcessEsTeh", 1000, true, "d", playerid);
                    PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "COOKING");
                    ShowProgressBar(playerid);
                    ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
                }
            }
        }
    }
    return 0;
}

/*DialogPages:PedagangSetRank(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota Pedagang Nexodus!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Wakil CEO untuk mengakses Bos Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 6 ORDER BY `Char_FactionRank` DESC");
    new rows = cache_num_rows();
    if(rows)
    {
        cache_get_value_name_int(listitem, "pID", AccountData[playerid][pTempSQLFactMemberID]);
        cache_get_value_name_int(listitem, "Char_FactionRank", AccountData[playerid][pTempSQLFactRank]);
        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Kamu No dapat mengatur jabatan sendiri!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat mengatur jabatan rank diatasmu!");
        ShowPlayerDialog(playerid, DIALOG_RANK_SET_PEDAGANG, DIALOG_STYLE_INPUT, ""NEXODUS"Nexodus Roleplay "WHITE"- Kelola Jabatan", \
        "Silahkan Select jabatan untuk ditetapkan (masukkan angka saja):\n\
        1. Magang\n\
        2. Junior\n\
        3. Senior\n\
        4. Manager\n\
        5. Wakil CEO\n\
        6. CEO", "Set", "Cancel");
    }
    return 1;
}

DialogPages:PedagangKickMember(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "Anda telah membatalkan pilihan");
    if(AccountData[playerid][pFaction] != FACTION_MERCHANT) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda bukan anggota Pedagang Nexodus!");
    if(AccountData[playerid][pFactionRank] < 5) return ShowTDN(playerid, NOTIFICATION_ERROR, "Minimal rank Wakil CEO untuk mengakses Bos Desk!");

    mysql_query(g_SQL, "SELECT * FROM `player_characters` WHERE `Char_Faction` = 6 ORDER BY `Char_FactionRank` DESC");
    if(cache_num_rows())
    {
        new pidrow, fckname[64], fckrank, fcklastlogin[30], kckstr[225], icsr[128];

        cache_get_value_name_int(listitem, "pID", pidrow);
        cache_get_value_name(listitem, "Char_Name", fckname);
        cache_get_value_name_int(listitem, "Char_FactionRank", fckrank);
        cache_get_value_name(listitem, "Char_LastLogin", fcklastlogin);

        if(AccountData[playerid][pID] == AccountData[playerid][pTempSQLFactMemberID]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda No dapat kick diri sendiri!");
        if(AccountData[playerid][pTempSQLFactRank] >= AccountData[playerid][pFactionRank]) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat kick pangkat diatasmu!");

        // Vehicle pribadi yg milik faction di cek
        new strgbg[158];
        mysql_format(g_SQL, strgbg, sizeof(strgbg), "DELETE FROM `player_vehicles` WHERE `PVeh_OwnerID`=%d AND `PVeh_Faction` = 6", pidrow);
        mysql_tquery(g_SQL, strgbg);

        foreach(new i : Player)
        {
            if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && pidrow == AccountData[i][pID])
            {
                AccountData[i][pFaction] = 0;
                AccountData[i][pFactionRank] = 0;

                //jika Vehicle pribadi ada di server dan player sedang online, maka Vehicle fisik dihapus
                foreach(new pvid : PvtVehicles)
                {
                    if(PlayerVehicle[pvid][pVehExists] && PlayerVehicle[pvid][pVehOwnerID] == AccountData[i][pID])
                    {
                        if(PlayerVehicle[pvid][pVehFaction] == FACTION_MERCHANT)
                        {
                            PlayerVehicle[pvid][pVehExists] = false;

                            if(IsValidVehicle(PlayerVehicle[pvid][pVehPhysic]))
                            {
                                DisableVehicleSpeedCap(PlayerVehicle[pvid][pVehPhysic]);
                                SetVehicleNeonLights(PlayerVehicle[pvid][pVehPhysic], false, PlayerVehicle[pvid][pVehNeon], 0);

                                DestroyVehicle(PlayerVehicle[pvid][pVehPhysic]);
                                PlayerVehicle[pvid][pVehPhysic] = INVALID_VEHICLE_ID;
                            }

                            Iter_SafeRemove(PvtVehicles, pvid, pvid);
                        }
                    }
                }
                if(AccountData[i][pDutyPedagang])
                    AccountData[i][pDutyPedagang] = false;
                if(AccountData[i][pUsingUniform])
                    AccountData[i][pUsingUniform] = false;
                SetPlayerSkin(i, AccountData[i][pSkin]);
                RefreshFactionMap(i);
                ShowTDN(i, NOTIFICATION_WARNING, "Anda telah dikeluarkan dari faction Pedagang Nexodus!");
            }
        }
        mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `player_characters` SET `Char_Faction`=0, `Char_FactionRank`=0, `Char_UsingUniform`=0 WHERE `pID`=%d", pidrow);
        mysql_tquery(g_SQL, icsr);
        format(kckstr, sizeof(kckstr), "Anda telah berhasil menendang anggota:\n\
        Nama: %s\n\
        Rank: %s\n\
        Last Online: %s", fckname, PedagangRank[fckrank], fcklastlogin);
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Nexodus Roleplay "WHITE"- Kick Anggota",
        kckstr, "Close", "");

        AccountData[playerid][pTempSQLFactMemberID] = -1;
        AccountData[playerid][pTempSQLFactRank] = 0;
    }
    return 1;
}*/