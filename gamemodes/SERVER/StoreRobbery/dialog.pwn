Dialog:DIALOG_MASUKINKODE(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new kode = strval(inputtext);
        new ytta;
        ytta = GetPVarInt(playerid, "RobberyCode");
        if(kode == ytta)
        {
            if(GM[cooldownlojas1] == 0)
            {
                PlayerTextDrawShow(playerid, PERAMPOKANTD[playerid][0]);
                PlayerTextDrawShow(playerid, PERAMPOKANTD[playerid][1]);
                PlayerTextDrawShow(playerid, PERAMPOKANTD[playerid][2]);
                timerperampokan[playerid] = 300;
                DeletePVar(playerid, "RobberyCode");
                if(AccountData[playerid][ActivityTime] == 1) return Error(playerid, "You are still in activity progress");
                TogglePlayerControllable(playerid, 0);
                foreach(new i : Player)
                {
                    if(AccountData[i][pFaction] == 1)
                    {
                        new Float:x, Float:y, Float:z;
                        GetPlayerPos(playerid, x, y, z);
                        SendClientMessageEx(i, COLOR_BLUE, "[POLICE ALERT]:{FFFFFF} There have been shop robberies in the area %s", GetLocation(x, y, z));
                    }
                }                    
                Info(playerid, "You've broken into the safe");                  
            }
            else
            {
                Error(playerid, "This shop was just robbed");
            }
        }
        else
        {
            Info(playerid, "The code you entered is incorrect.");
        }        
    }
    return 1;
}
