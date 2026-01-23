#include <YSI\y_hooks>

#include "SERVER/StoreRobbery/core.pwn"
#include "SERVER/StoreRobbery/func.pwn"
#include "SERVER/StoreRobbery/dialog.pwn"
#include "SERVER/StoreRobbery/timer.pwn"

hook OnGameModeInit()
{
    LoadAreaWarung();
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES)
	{
        foreach(new i : Shop) if (IsPlayerInRangeOfPoint(playerid, 3.0, WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2]))
		{
                new ytta;
                ytta = GetPVarInt(playerid, "RobberyCode");
                if(ytta)
                {  
                    forex(ix, 28)
                    {
                        PlayerTextDrawShow(playerid, ENTERKODERAMPOK[playerid][ix]);
                        SelectTextDraw(playerid, -1);
                    }
                }
           	}
    }    
    return 1;
}

CMD:asd(playerid, params[])
{
    forex(i, 26)
    {
        PlayerTextDrawShow(playerid, ENTERKODERAMPOK[playerid][i]);
        SelectTextDraw(playerid, -1);
    }
    return 1;
}
