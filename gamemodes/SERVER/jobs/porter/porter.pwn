#include <YSI_Coding\y_hooks>
new pPorterCarrying[MAX_PLAYERS];
new pPorterDropIDX[MAX_PLAYERS];
new STREAMER_TAG_AREA:Porter_StartArea;

new Float:PorterDropCoord[][3] =
{
    {2323.3389,596.2735,7.9351},
    {2336.8845,554.0403,7.9351},
    {2350.8552,554.1630,7.9351},
    {2269.8518,553.9836,7.9351},
    {2252.8513,553.9343,7.9351},
    {2250.1328,579.0118,7.9351},
    {2265.6797,578.8082,8.0336}
};

GetPorterDropIDX(playerid)
{
    for(new d; d < sizeof(PorterDropCoord); d++)
    {
        if(IsPlayerInRangeOfPoint(playerid, 2.0, PorterDropCoord[d][0], PorterDropCoord[d][1], PorterDropCoord[d][2]))
        {
            return d;
        }
    }
    return -1;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pJob] == JOB_PORTER && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(areaid == Porter_StartArea)
        {
            //ShowNotifBox(playerid, "Press ~p~'Y' ~w~to Carry Goods");
            ShowKey(playerid, "~w~Carry Goods", "Y");
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(areaid == Porter_StartArea)
    {
        PlayerPlaySound(playerid, 30803, 0.0, 0.0, 0.0);
        HideShortKey(playerid);
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInRangeOfPoint(playerid, 3.0, 2386.5820,563.6393,10.3691))
        {
            if(AccountData[playerid][pJob] != JOB_PORTER) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a Porter!");

            ShowLockerTD(playerid);
        }

        if(IsPlayerInDynamicArea(playerid, Porter_StartArea))
        {
            if(AccountData[playerid][pJob] != JOB_PORTER) return 1;
            if(!AccountData[playerid][pIsUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must wear a work uniform!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this right now!");
            if(AccountData[playerid][pActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait for the progress bar to finish!");
            if(pPorterCarrying[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are currently carrying goods, deliver them to their destination!");

            pPorterCarrying[playerid] = true;
            pPorterDropIDX[playerid] = random(7);
            SetPlayerAttachedObject(playerid, 9, 1271, 1, 0.286000, 0.625999, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);

            switch(pPorterDropIDX[playerid])
            {
                case 0:
                {
                    //ShowPlayerFooter(playerid, "Place the goods at ~r~B3A1C2", 5555);
                    Info(playerid, "Place the goods at B3A1C2");
                }
                case 1:
                {
                    //ShowPlayerFooter(playerid, "Place the goods at ~r~B2A3C1", 5555);
                    Info(playerid, "Place the goods at B2A3C1");
                }
                case 2:
                {
                    //ShowPlayerFooter(playerid, "Place the goods at ~r~B1A2C3", 5555);
                    Info(playerid, "Place the goods at B1A2C3");
                }
                case 3:
                {
                    //ShowPlayerFooter(playerid, "Place the goods at ~r~A2B1C3", 5555);
                    Info(playerid, "Place the goods at A2B1C3");
                }
                case 4:
                {
                 //   ShowPlayerFooter(playerid, "Place the goods at ~r~A1B3C2", 5555);
                    Info(playerid, "Place the goods at A1B3C2");
                }
                case 5:
                {
                    //ShowPlayerFooter(playerid, "Place the goods at ~r~C1A3B2", 5555);
                    Info(playerid, "Place the goods at C1A3B2");
                }
                case 6:
                {
                  //  ShowPlayerFooter(playerid, "Place the goods at ~r~C2A1B1", 5555);
                    Info(playerid, "Place the goods at C2A1B1");
                }
            }
            //HideNotifBox(playerid);
        }

        if(GetPorterDropIDX(playerid) != -1)
        {
            if(AccountData[playerid][pJob] != JOB_PORTER) return 1;
            if(!AccountData[playerid][pIsUsingUniform]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You must wear a work uniform!");
            if(AccountData[playerid][pInjured]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You cannot do this right now!");
            if(AccountData[playerid][pActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait for the progress bar to finish!");
            if(!pPorterCarrying[playerid]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not carrying any goods!");
            if(pPorterDropIDX[playerid] != GetPorterDropIDX(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "This location does not match these goods!");

            new ranweight = RandomEx(1, 20);
            new salary = 22*ranweight;

            GivePlayerMoneyEx(playerid, salary);
            ShowTDN(playerid, NOTIFICATION_INFO, sprintf("You received ~g~$%s ~l~from goods weighing ~r~%d kg", FormatMoney(salary), ranweight));
            //ShowItemBox(playerid, "Cash", sprintf("Received $%sx", FormatMoney(salary)), 1212, 5);

            ApplyAnimation(playerid, "CARRY", "putdwn", 4.1, false, false, false, false, 0, true);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

            RemovePlayerAttachedObject(playerid, 9);

            pPorterDropIDX[playerid] = -1;
            pPorterCarrying[playerid] = false;

            //HideNotifBox(playerid);
        }
    }
    return 1;
}
