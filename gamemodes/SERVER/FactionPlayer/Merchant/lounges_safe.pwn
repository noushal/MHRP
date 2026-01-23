#include <YSI\y_hooks>

new ChiliSauce,
    Rice,
    Sugar,
    Salt,
    Fish,
    ChickenFillet,
    ProcessedMilk,
    MineralWater,
    FriedRice,
    Meatball,
    PecelRice,
    SpicyPorridge,
    FreshMilk,
    IcedTea,
    Coffee,
    ChocoDrink;

BrankasLounge_Save()
{
    new str[2024];
    
    format(str, sizeof str, "UPDATE brankas_lounges SET ChiliSauce='%d', Rice='%d', Sugar='%d', Salt='%d', Fish='%d', ChickenFillet='%d', ProcessedMilk='%d', MineralWater='%d', FriedRice='%d', Meatball='%d', PecelRice='%d', SpicyPorridge='%d', FreshMilk='%d', IcedTea='%d', Coffee='%d', ChocoDrink='%d' WHERE id=0", 
    ChiliSauce, Rice, Sugar, Salt, Fish, ChickenFillet, ProcessedMilk, MineralWater, FriedRice, Meatball, PecelRice, SpicyPorridge, FreshMilk, IcedTea, Coffee, ChocoDrink);
    return mysql_tquery(g_SQL, str);
}

function LoadBrankasLounges()
{
    cache_get_value_name_int(0, "ChiliSauce", ChiliSauce);
    cache_get_value_name_int(0, "Rice", Rice);
    cache_get_value_name_int(0, "Sugar", Sugar);
    cache_get_value_name_int(0, "Salt", Salt);
    cache_get_value_name_int(0, "Fish", Fish);
    cache_get_value_name_int(0, "ChickenFillet", ChickenFillet);
    cache_get_value_name_int(0, "ProcessedMilk", ProcessedMilk);
    cache_get_value_name_int(0, "MineralWater", MineralWater);
    cache_get_value_name_int(0, "FriedRice", FriedRice);
    cache_get_value_name_int(0, "Meatball", Meatball);
    cache_get_value_name_int(0, "PecelRice", PecelRice);
    cache_get_value_name_int(0, "SpicyPorridge", SpicyPorridge);
    cache_get_value_name_int(0, "FreshMilk", FreshMilk);
    cache_get_value_name_int(0, "IcedTea", IcedTea);
    cache_get_value_name_int(0, "Coffee", Coffee);
    cache_get_value_name_int(0, "ChocoDrink", ChocoDrink);
	printf("[Safe] Loaded Data Lounges...");
}

CMD:setblounge(playerid, params[])
{
    if(AccountData[playerid][pAdmin] < 6)
        return PermissionError(playerid);
    
    new amount;
    if(sscanf(params, "d", amount))
        return ShowTDN(playerid, NOTIFICATION_SYNTAX, "/setblounge [amount]");
    
    ChiliSauce = amount;
    Rice = amount;
    Sugar = amount;
    Salt = amount;
    Fish = amount;
    ChickenFillet = amount;
    ProcessedMilk = amount;
    MineralWater = amount;
    FriedRice = amount;
    Meatball = amount;
    PecelRice = amount;
    SpicyPorridge = amount;
    FreshMilk = amount;
    IcedTea = amount;
    Coffee = amount;
    ChocoDrink = amount;
    BrankasLounge_Save();
    return 1;
}