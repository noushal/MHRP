// THIS IS THE Rider SAFE

new 
    MoneyGojek;

BrankasGojek_Save()
{
    new sstr[712];
    format(sstr, sizeof sstr, "UPDATE rider_safe SET moneygojek='%d' WHERE id=0",
    MoneyGojek);
    return mysql_tquery(g_SQL, sstr);
}

function LoadBrankasGojek()
{
    cache_get_value_name_int(0, "moneygojek", MoneyGojek);
    printf("[Safe] Loaded PT Rider safe...");
}

CMD:setbrider(playerid, params[])
{
    if(AccountData[playerid][pAdmin] >= 7)
    {
        new amount, str[512];
        if(sscanf(params, "d", amount))
        {
            ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setbrider [amount]");
            return 1;
        }

        MoneyGojek = amount;
        BrankasGojek_Save();
        format(str, sizeof str, "You have set the Rider safe amount to %s", FormatMoney(amount));
        ShowTDN(playerid, NOTIFICATION_SUKSES, str);
    }
    return 1;
}