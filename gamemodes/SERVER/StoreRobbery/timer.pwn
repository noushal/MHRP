task PenguranganPerampokan2[1000]()
{
    if(GM[cooldownlojas1] > 0)
    {
        if(GM[cooldownlojas1] > 0)
        {
            GM[cooldownlojas1] --;
        }
        if(GM[cooldownlojas1]  <= 0)
        {
            GM[cooldownlojas1]  = 0;
        }
    }    
    return 1;
}

ptask PenguranganPerampokan[1000](playerid)
{
    new string[200];
    if(timerperampokan[playerid] > 0)
    {
        if(timerperampokan[playerid] > 0)
        {
            timerperampokan[playerid] --;
            if(timerperampokan[playerid]-300 < 1)
            {
                format(string, sizeof(string), "%d", timerperampokan[playerid]);
            }
            PlayerTextDrawSetString(playerid, PERAMPOKANTD[playerid][1], string);
            PlayerTextDrawShow(playerid, PERAMPOKANTD[playerid][1]);
        }
        if(timerperampokan[playerid] <= 0)
        {
            timerperampokan[playerid]  = 0;
            PlayerTextDrawHide(playerid, PERAMPOKANTD[playerid][0]);
            PlayerTextDrawHide(playerid, PERAMPOKANTD[playerid][1]);
            PlayerTextDrawHide(playerid, PERAMPOKANTD[playerid][2]);
            ClearAnimations(playerid, 0);
            TogglePlayerControllable(playerid, 1);
            GivePlayerMoneyEx(playerid, 50000);
            GM[cooldownlojas1] = 1800000;
        }
    }    
    return 1;
}
