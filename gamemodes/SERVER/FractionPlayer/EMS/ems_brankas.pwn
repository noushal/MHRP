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
        new jumlah, str[128];
        if(sscanf(params, "d", jumlah))
        {
            ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setbems [jumlah]");
            return 1;
        }

        MoneySamd = jumlah;
        Medkit = jumlah;
        PillStress = jumlah;
        Bandage = jumlah;
        BrankasEms_Save();

        format(str, sizeof str, "Successfully set the EMS Safe amount to %d", jumlah);
        ShowTDN(playerid, NOTIFICATION_SUKSES, str);
    }
    return 1;
}