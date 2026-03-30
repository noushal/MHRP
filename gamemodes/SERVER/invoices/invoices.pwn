#include <YSI\y_hooks>

GivePlayerInvoice(playerid, targetid)
{
    if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
    if(!IsPlayerNearPlayer(playerid, targetid, 3.0)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not near that player!");

    ShowPlayerDialog(playerid, DIALOG_INVOICE_NAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice", "Please enter a name for this invoice:", "Input", "Cancel");
    return 1;
}

PeriksaInvoice(playerid, targetid)
{
    new shstr[200];
    mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `invoices` WHERE `Owner`=%d ORDER BY Cost DESC", AccountData[targetid][pID]);
    new Cache:execute = mysql_query(g_SQL, shstr);
    if(cache_num_rows() > 0)
    {
        new invoicename[32], invoicecost, affah[600];
        format(affah, sizeof(affah), "Invoice Name\tInvoice Amount\n");
        for(new x; x < cache_num_rows(); ++x)
        {
            cache_get_value_name(x, "Name", invoicename);
            cache_get_value_name_int(x, "Cost", invoicecost);

            format(affah, sizeof(affah), "%s%s\t"RED"%s\n", affah, invoicename, FormatMoney(invoicecost));
        }
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Pending Invoice", affah, "Close", "");
    }
    else
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Pending Invoice", "That player has no pending invoices.", "Close", "");
    
    cache_delete(execute);
    return 1;
}

ShowPlayerInvoice(playerid)
{
    new shstr[200];
    mysql_format(g_SQL, shstr, sizeof(shstr), "SELECT * FROM `invoices` WHERE `Owner`=%d ORDER BY Cost DESC", AccountData[playerid][pID]);
    new Cache:execute = mysql_query(g_SQL, shstr);
    new rows = cache_num_rows();
    if(rows)
    {
        new invoicename[32], invoicecost, affah[600];
        format(affah, sizeof(affah), "Invoice Name\tInvoice Amount\n");
        for(new x; x < rows; ++x)
        {
            cache_get_value_name(x, "Name", invoicename);
            cache_get_value_name_int(x, "Cost", invoicecost);

            format(affah, sizeof(affah), "%s%s\t"RED"%s\n", affah, invoicename, FormatMoney(invoicecost));
        }
        ShowPlayerDialog(playerid, DIALOG_PAY_INVOICE, DIALOG_STYLE_TABLIST_HEADERS, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Pending Invoice", affah, "Select", "Cancel");
    }
    else
    {
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Unpaid Invoice",
        "You do not have any unpaid invoices.", "Close", "");
    }

    cache_delete(execute);
    return 1;
}

forward OnInvoiceCreated(playerid, invoicetarget);
public OnInvoiceCreated(playerid, invoicetarget)
{
    ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully created an invoice for someone!");
    ShowTDN(invoicetarget, NOTIFICATION_INFO, "You have received an invoice from someone.");
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_INVOICE_NAME)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection.");
        if(AccountData[playerid][pFaction] == FACTION_NONE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of any faction!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

        if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_INVOICE_NAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: Name cannot be empty!\nPlease enter a name for this invoice:", "Input", "Cancel");

        if(IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_INVOICE_NAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: Must be a name format, not numbers!\nPlease enter a name for this invoice:", "Input", "Cancel");

        if(strlen(inputtext) < 1 || strlen(inputtext) > 128) return ShowPlayerDialog(playerid, DIALOG_INVOICE_NAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: Name cannot be less than 1 character or more than 125!\nPlease enter a name for this invoice:", "Input", "Cancel");

        if(!IsValidFormatText(inputtext)) return ShowPlayerDialog(playerid, DIALOG_INVOICE_NAME, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: Cannot use quotation marks ' '\nPlease enter a name for this invoice:", "Input", "Cancel");

        SetPVarString(playerid, "InvoiceName", inputtext);
        ShowPlayerDialog(playerid, DIALOG_INVOICE_COST, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice", "Please enter the invoice amount in the field below:", "Input", "Cancel");
    }
    else if(dialogid == DIALOG_INVOICE_COST)
    {
        if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection.");
        if(AccountData[playerid][pFaction] == FACTION_NONE) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a member of any faction!");
        if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");

        new targetid = AccountData[playerid][pTarget];
        if(!IsPlayerConnected(targetid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not connected to the server!");
        if(!IsPlayerNearPlayer(playerid, targetid, 3.5)) return ShowTDN(playerid, NOTIFICATION_ERROR, "That player is not near you!");

        if(isnull(inputtext)) return ShowPlayerDialog(playerid, DIALOG_INVOICE_COST, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: Invoice amount cannot be empty\nPlease enter the invoice amount in the field below:", "Input", "Cancel");

        if(!IsNumeric(inputtext)) return ShowPlayerDialog(playerid, DIALOG_INVOICE_COST, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: Only numbers can be entered!\nPlease enter the invoice amount in the field below:", "Input", "Cancel");

        if(strval(inputtext) < 1) return ShowPlayerDialog(playerid, DIALOG_INVOICE_COST, DIALOG_STYLE_INPUT, ""KCRP"KRYPTON CITY ROLEPLAY "WHITE"- Invoice",
        "Error: You cannot enter an amount less than $1 for invoices!\nPlease enter the invoice amount in the field below:", "Input", "Cancel");

        new cost = strval(inputtext), invoicename[125], cQuery[598];
        GetPVarString(playerid, "InvoiceName", invoicename, sizeof(invoicename));
        
        mysql_format(g_SQL, cQuery, sizeof(cQuery), "INSERT INTO `invoices` SET `Name`='%s', `Sender`=%d, `Faction`=%d, `Cost`=%d, `Owner`=%d", invoicename, AccountData[playerid][pID], AccountData[playerid][pFaction], cost, AccountData[targetid][pID]);
        mysql_tquery(g_SQL, cQuery, "OnInvoiceCreated", "dd", playerid, targetid);
    }
    else if(dialogid == DIALOG_PAY_INVOICE)
    {
        if(!response)
        {
            return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection.");
        }

        if(listitem == -1) 
        {
            return ShowTDN(playerid, NOTIFICATION_ERROR, "You have not selected an invoice to pay!");
        }

        new cQuery[200];
        mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `invoices` WHERE `Owner`=%d ORDER BY Cost DESC", AccountData[playerid][pID]);
        new Cache:execute = mysql_query(g_SQL, cQuery);
        if(cache_num_rows() > 0)
        {
            new invid, sender, cost, factid;
            if(listitem >= 0 && listitem < cache_num_rows())
            {
                cache_get_value_name_int(listitem, "invoiceID", invid);
                cache_get_value_name_int(listitem, "Faction", factid);
                cache_get_value_name_int(listitem, "Sender", sender);
                cache_get_value_name_int(listitem, "Cost", cost);

                if(AccountData[playerid][pBankMoney] < cost) return ShowTDN(playerid, NOTIFICATION_ERROR, "Your account balance is insufficient to pay the invoice!");
  
                if(factid == 1) // Police Faction ID
                {
                    new rasberry[200], sha[200], icsr[200];
                    foreach(new i : Player)
                    {
                        if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && sender == AccountData[i][pID])
                        {
                            AccountData[i][pBankMoney] += (cost/100)*60;
                            ShowTDN(i, NOTIFICATION_INFO, "Someone has paid the invoice you issued.");
                            Info(i, "Your account balance is now "GREEN"%s"WHITE" ~> "GREEN"%s", FormatMoney(AccountData[i][pBankMoney]-(cost/100)*60), FormatMoney(AccountData[i][pBankMoney]));
                        }
                    }
                    mysql_format(g_SQL, rasberry, sizeof(rasberry), "UPDATE `player_characters` SET `Char_BankMoney` = `Char_BankMoney` + %d WHERE `pID` = %d", (cost/100)*60, sender);
                    mysql_tquery(g_SQL, rasberry);

                    AccountData[playerid][pBankMoney] -= cost;
                    PoliceMoneyVault += (cost/100)*40; // 40% income goes to the faction safe!

                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully paid an invoice of ~g~%s", FormatMoney(cost)));
                    
                    mysql_format(g_SQL, sha, sizeof(sha), "DELETE FROM `invoices` WHERE `invoiceID`=%d", invid);
                    mysql_tquery(g_SQL, sha);

                    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `stuffs` SET `policemoneyvault`=%d WHERE `ID`=0", PoliceMoneyVault);
                    mysql_tquery(g_SQL, icsr);

                }
                else if(factid == 2) // Government Faction ID
                {
                    new rasberry[200], sha[200], icsr[200];
                    foreach(new i : Player)
                    {
                        if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && sender == AccountData[i][pID])
                        {
                            AccountData[i][pBankMoney] += (cost/100)*30;
                            ShowTDN(i, NOTIFICATION_INFO, "Someone has paid the invoice you issued.");
                            Info(i, "Your account balance is now "GREEN"%s"WHITE" ~> "GREEN"%s", FormatMoney(AccountData[i][pBankMoney]-(cost/100)*30), FormatMoney(AccountData[i][pBankMoney]));
                        }
                    }
                    mysql_format(g_SQL, rasberry, sizeof(rasberry), "UPDATE `player_characters` SET `Char_BankMoney` = `Char_BankMoney` + %d WHERE `pID` = %d", (cost/100)*30, sender);
                    mysql_tquery(g_SQL, rasberry);

                    AccountData[playerid][pBankMoney] -= cost;
                    PemerintahMoneyVault += (cost/100)*70; // 70% income goes to the faction safe!
                    
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully paid an invoice of ~g~%s", FormatMoney(cost)));
                    
                    mysql_format(g_SQL, sha, sizeof(sha), "DELETE FROM `invoices` WHERE `invoiceID`=%d", invid);
                    mysql_tquery(g_SQL, sha);

                    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `stuffs` SET `pemerintahmoneyvault`=%d WHERE `ID`=0", PemerintahMoneyVault);
                    mysql_tquery(g_SQL, icsr);
                }
                else if(factid == 3) // EMS Faction ID
                {
                    new rasberry[200], sha[200], icsr[200];
                    foreach(new i : Player)
                    {
                        if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && sender == AccountData[i][pID])
                        {
                            AccountData[i][pBankMoney] += (cost/100)*20;
                            ShowTDN(i, NOTIFICATION_INFO, "Someone has paid the invoice you issued.");
                            Info(i, "Your account balance is now "GREEN"%s"WHITE" ~> "GREEN"%s", FormatMoney(AccountData[i][pBankMoney]-(cost/100)*20), FormatMoney(AccountData[i][pBankMoney]));
                        }
                    }
                    mysql_format(g_SQL, rasberry, sizeof(rasberry), "UPDATE `player_characters` SET `Char_BankMoney` = `Char_BankMoney` + %d WHERE `pID` = %d", (cost/100)*20, sender);
                    mysql_tquery(g_SQL, rasberry);

                    AccountData[playerid][pBankMoney] -= cost;
                    EMSMoneyVault += (cost/100)*80; // 80% income goes to the faction safe!
                    
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully paid an invoice of ~g~%s", FormatMoney(cost)));
                    
                    mysql_format(g_SQL, sha, sizeof(sha), "DELETE FROM `invoices` WHERE `invoiceID`=%d", invid);
                    mysql_tquery(g_SQL, sha);

                    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `stuffs` SET `emsmoneyvault`=%d WHERE `ID`=0", EMSMoneyVault);
                    mysql_tquery(g_SQL, icsr);
                }
                else if(factid == 5) // Workshop Faction ID
                {
                    new rasberry[200], sha[200], icsr[200];
                    foreach(new i : Player)
                    {
                        if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && sender == AccountData[i][pID])
                        {
                            AccountData[i][pBankMoney] += (cost/100)*20;
                            ShowTDN(i, NOTIFICATION_INFO, "Someone has paid the invoice you issued.");
                            Info(i, "Your account balance is now "GREEN"%s"WHITE" ~> "GREEN"%s", FormatMoney(AccountData[i][pBankMoney]-(cost/100)*20), FormatMoney(AccountData[i][pBankMoney]));
                        }
                    }
                    mysql_format(g_SQL, rasberry, sizeof(rasberry), "UPDATE `player_characters` SET `Char_BankMoney` = `Char_BankMoney` + %d WHERE `pID` = %d", (cost/100)*20, sender);
                    mysql_tquery(g_SQL, rasberry);

                    AccountData[playerid][pBankMoney] -= cost;
                    BengkelMoneyVault += (cost/100)*80; // 80% income goes to the faction safe!
                    
                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully paid an invoice of ~g~%s", FormatMoney(cost)));
                    
                    mysql_format(g_SQL, sha, sizeof(sha), "DELETE FROM `invoices` WHERE `invoiceID`=%d", invid);
                    mysql_tquery(g_SQL, sha);

                    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `stuffs` SET `bengkelmoneyvault`=%d WHERE `ID`=0", BengkelMoneyVault);
                    mysql_tquery(g_SQL, icsr);
                }
                else if(factid == 6) // Merchant Faction ID
                {
                    new rasberry[200], sha[200], icsr[200];
                    foreach(new i : Player)
                    {
                        if(AccountData[i][IsLoggedIn] && AccountData[i][pSpawned] && sender == AccountData[i][pID])
                        {
                            AccountData[i][pBankMoney] += (cost/100)*20;
                            ShowTDN(i, NOTIFICATION_INFO, "Someone has paid the invoice you issued.");
                            Info(i, "Your account balance is now "GREEN"%s"WHITE" ~> "GREEN"%s", FormatMoney(AccountData[i][pBankMoney]-(cost/100)*20), FormatMoney(AccountData[i][pBankMoney]));
                        }
                    }
                    mysql_format(g_SQL, rasberry, sizeof(rasberry), "UPDATE `player_characters` SET `Char_BankMoney` = `Char_BankMoney` + %d WHERE `pID` = %d", (cost/100)*20, sender);
                    mysql_tquery(g_SQL, rasberry);

                    AccountData[playerid][pBankMoney] -= cost;
                    RestoMoneyVault += (cost/100)*80; // 80% income goes to the faction safe!

                    ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Successfully paid an invoice of ~g~%s", FormatMoney(cost)));
                    
                    mysql_format(g_SQL, sha, sizeof(sha), "DELETE FROM `invoices` WHERE `invoiceID`=%d", invid);
                    mysql_tquery(g_SQL, sha);

                    mysql_format(g_SQL, icsr, sizeof(icsr), "UPDATE `stuffs` SET `restomoneyvault`=%d WHERE `ID`=0", RestoMoneyVault);
                    mysql_tquery(g_SQL, icsr);
                }
            }
        }
        cache_delete(execute);
    }
    return 1;
}

// GetSender(sender)
// {
//     foreach(new i : Player) if (IsPlayerConnected(i) && AccountData[i][IsLoggedIn] && AccountData[i][pID] == sender)
//     {
//         return i;
//     }
//     return INVALID_PLAYER_ID;
// }
