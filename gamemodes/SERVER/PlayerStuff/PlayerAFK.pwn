#include <YSI\y_hooks>

new
    AFKTick[MAX_PLAYERS] = { 0, ... },
    AFKChecker[MAX_PLAYERS] = { 0, ... },
    AFKTime[MAX_PLAYERS] = { 0, ... };

hook OnPlayerConnect(playerid)
{
    AFKTick[playerid] = 0;
    AFKChecker[playerid] = 0;
    AFKTime[playerid] = 0;
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    AFKTick[playerid] = 0;
    AFKChecker[playerid] = 0;
    AFKTime[playerid] = 0;
    return 1;
}

hook OnPlayerUpdate(playerid)
{
    if(!AccountData[playerid][pSpawned])
        return 0;
    
    AFKTick[playerid] ++;
    return 1;
}

ptask Player_AFKUpdate[1000](playerid)
{
    if(!AccountData[playerid][pSpawned])
        return 0;
    
    if(AFKTick[playerid] > 10000) AFKTick[playerid] = 1, AFKChecker[playerid] = 0;
    if(AFKChecker[playerid] < AFKTick[playerid] && GetPlayerState(playerid)) AFKChecker[playerid] = AFKTick[playerid], AFKTime[playerid] = 0;
    if(AFKChecker[playerid] == AFKTick[playerid] && GetPlayerState(playerid)) 
    {
        new Float:x,Float:y,Float:z,Float:cx,Float:cy,Float:cz;

		GetPlayerPos(playerid, x, y, z);
		GetPlayerCameraPos(playerid, cx, cy, cz);

		if(AccountData[playerid][pAFKPos][0] == x && AccountData[playerid][pAFKPos][1] == y && AccountData[playerid][pAFKPos][2] == z && AccountData[playerid][pAFKPos][3] == cx && AccountData[playerid][pAFKPos][4] == cy && AccountData[playerid][pAFKPos][5] == cz)
		{
			AccountData[playerid][pAFKTime]++;

		    if(!AccountData[playerid][pAFK] && AccountData[playerid][pAFKTime] >= 180)
		    {
				SendCustomMessage(playerid, "AFK", "You are now in "LIGHTGREEN"Away from Keyboard"WHITE" mode.");
			    AccountData[playerid][pAFK] = 1;
			    SetPlayerChatBubble(playerid, "[Sedang Melamun]", X11_DARKORANGE, 15.0, 1200);
			    //SetPlayerColor(playerid, COLOR_GREY);
			}
		}
		else
		{
			if(AccountData[playerid][pAFK])
			{
			    if(AccountData[playerid][pAFKTime] < 120)
			    {
			    	SendCustomMessage(playerid, "AFK", "You are no longer in "LIGHTGREEN"Away from Keyboard "WHITE"after %d seconds.", AccountData[playerid][pAFKTime]);
				}
				else
				{
				    SendCustomMessage(playerid, "AFK", "You are no longer in "LIGHTGREEN"Away from Keyboard "WHITE"after %d minutes.", AccountData[playerid][pAFKTime] / 60);
				}
				AccountData[playerid][pAFK] = 0;
				TogglePlayerControllable(playerid, true);
				//SetFactionColor(playerid);
			}

			AccountData[playerid][pAFKTime] = 0;
		}

		AccountData[playerid][pAFKPos][0] = x;
		AccountData[playerid][pAFKPos][1] = y;
		AccountData[playerid][pAFKPos][2] = z;
		AccountData[playerid][pAFKPos][3] = cx;
		AccountData[playerid][pAFKPos][4] = cy;
		AccountData[playerid][pAFKPos][5] = cz;
        /*AFKTime[playerid] ++;
        if(AFKTime[playerid] > 2)
        {
            SendCustomMessage(playerid, "AFK", "You are now in "LIGHTGREEN"Away from Keyboard"WHITE" mode.");
            SetPlayerChatBubble(playerid, "[Sedang Melamun]", X11_DARKORANGE, 15.0, 1200);
        }*/
    }
    return 1;
}
