stock LoadAreaWarung()
{
    RampokWarungStuff[dapetinkode1] = CreateDynamicSphere(411.495117, -1302.827148, 15.162620, 1.2);
    RampokWarungStuff[bobolberangkas1] = CreateDynamicSphere(406.425811, -1312.801513, 15.172621, 1.2);
}

function Dapetinkode(playerid)
{
    new randk = RandomEx(1111, 9999);
    switch(random(3))
    {
        case 0:
        {
            Error(playerid, "You have failed to hack the cashier, please try again");
            Inventory_Remove(playerid, "Lockpick", 1);           

            foreach(new i : Player)
            {
                if(AccountData[i][pFaction] == 1)
                {
                    //if(AccountData[i][pFactionDuty])
                    {
                        new Float:x, Float:y, Float:z;
                        GetPlayerPos(playerid, x, y, z);
                        SendClientMessageEx(i, COLOR_BLUE, "[POLICE ALERT]:{FFFFFF} There is suspicious activity going on at the area stall %s", GetLocation(x, y, z));
                    }
                }
            }                              
        }
        case 1:
        {
            Info(playerid, "When you open the cashier, please go to the safe and enter the code that has been given");
            SendClientMessageEx(playerid, -1, "[i] Robbery Code: {FF0000}%d", randk);
            SetPVarInt(playerid, "RobberyCode", randk);
            Inventory_Remove(playerid, "Lockpick", 1);    
  
        }
        case 2:
        {
            Info(playerid, "You have failed to hack the cashier, please try again");
            Inventory_Remove(playerid, "Lockpick", 1);               
            foreach(new i : Player)
            {
                if(AccountData[i][pFaction] == 1)
                {
                    //if(AccountData[i][pFactionDuty])
                    {
                        new Float:x, Float:y, Float:z;
                        GetPlayerPos(playerid, x, y, z);
                        SendClientMessageEx(i, COLOR_BLUE, "[POLICE ALERT]:{FFFFFF} There is suspicious activity going on at the area stall %s", GetLocation(x, y, z));
                    }
                }
            }               
        }
    }        
    return 1;
}
