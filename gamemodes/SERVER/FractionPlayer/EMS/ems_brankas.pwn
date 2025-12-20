// THIS IS THE EMS SAFE
new 
    MoneySamd,
    Medkit,
    PillStress,
    Bandage;

BrankasEms_Save()
{
    new sstr[1056];
    format(sstr, sizeof sstr, "UPDATE brankas_ems SET moneysamd='%d',medkit='%d',pillstress='%d',bandage='%d' WHERE id=0",
    MoneySamd, Medkit, PillStress, Bandage);
    return mysql_tquery(g_SQL, sstr);
}

function LoadBrankasEms()
{
    cache_get_value_name_int(0, "moneysamd", MoneySamd);
    cache_get_value_name_int(0, "medkit", Medkit);
    cache_get_value_name_int(0, "pillstress", PillStress);
    cache_get_value_name_int(0, "bandage", Bandage);
	printf("[Safe] Loaded Medical Data...");
}

CMD:setbems(playerid, params[])
{
    if(AccountData[playerid][pAdmin] == 7)
    {
        new amount, str[128];
        if(sscanf(params, "d", amount))
        {
            ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setbems [amount]");
            return 1;
        }

        MoneySamd = amount;
        Medkit = amount;
        PillStress = amount;
        Bandage = amount;
        BrankasEms_Save();

        format(str, sizeof str, "Successfully set the EMS Safe amount to %d", amount);
        ShowTDN(playerid, NOTIFICATION_SUKSES, str);
    }
    return 1;
}