#include <YSI\y_hooks>

#include "SERVER/rampokwarung/core.pwn"
#include "SERVER/rampokwarung/func.pwn"
#include "SERVER/rampokwarung/dialog.pwn"
#include "SERVER/rampokwarung/timer.pwn"

hook OnGameModeInit()
{
    LoadAreaWarung();
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_YES)
	{
        foreach(new i : Warung) if (IsPlayerInRangeOfPoint(playerid, 3.0, WarungData[i][warungPOS][0], WarungData[i][warungPOS][1], WarungData[i][warungPOS][2]))
		{
                //if(MarketData[i][getcodeArea] == 0) return Error(playerid, "Point get code belum di tetapkan");
                new ytta;
                ytta = GetPVarInt(playerid, "Koderampok");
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
