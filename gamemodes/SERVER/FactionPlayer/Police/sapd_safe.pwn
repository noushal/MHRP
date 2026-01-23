#include <YSI\y_hooks>

new 
    SapdMoney;

BrankasPolice_Save()
{
    new str[2024];
    
    format(str, sizeof str, "UPDATE brankas_police SET sapdmoney='%d' WHERE id=0", 
    SapdMoney);
    return mysql_tquery(g_SQL, str);
}

function LoadBrankasPolice()
{
    cache_get_value_name_int(0, "sapdmoney", SapdMoney);
    printf("[Safe]: Loaded Police Safe");
}

CMD:setbpolice(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);
    
    new amount, str[512];
    if(sscanf(params, "d", amount))
    {
        ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setbpolice [amount]");
        return 1;
    }

    format(str, sizeof str, "Successfully filled the police safe with ~g~%s", FormatMoney(amount));
    ShowTDN(playerid, NOTIFICATION_SUKSES, str);
    SapdMoney = amount;
    BrankasPolice_Save();
    return 1;
}