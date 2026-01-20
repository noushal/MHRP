function HideNotify(playerid)
{
	if(!IndexNotify[playerid]) return 1;
	--IndexNotify[playerid];
	MaxPlayerNotify[playerid]--;
	//NotifyLoadings(playerid);

	for(new i=-1;++i<12;) PlayerTextDrawDestroy(playerid, TextDrawNotifikasi[playerid][(IndexNotify[playerid]*12)+i]);
	return 1;
}
/*function NotifyLoadingUpdets(playerid)
{
	if(!IndexNotify[playerid]) return 1;
	for(new x=-1; ++x <IndexNotify[playerid];)
	{
		new Float:Value = LoadingNotif[playerid] * 109/110;
		for(new i=-1;++i<12;) PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][(x*12)+i], Value, -3.0);
		for(new i=-1;++i<12;) PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][(x*12)+i]);
	}
	return 1;
}
function NotifyLoadings(playerid)
{
    for(new x=-1; ++x <IndexNotify[playerid];)
	{
	    LoadingNotif[x] -= 10;
		NotifyLoadingUpdets(x);
		if(LoadingNotif[x] <= 5)
		{
			LoadingNotif[x] = 109;
		}
	}
	return 1;
}*/
ShowTDN(playerid, tipe, const Message[]) {
    switch(tipe) {
        case NOTIFICATION_INFO: {
            PlayerPlaySound(playerid, 5201, 0.0, 0.0, 0.0);
            ShowNotify(playerid, Message, 1);            
        }
        case NOTIFICATION_ERROR: {
            PlayerPlaySound(playerid, 5201, 0.0, 0.0, 0.0);
            ShowNotify(playerid, Message, 2);
        }
        case NOTIFICATION_SUKSES: {
            PlayerPlaySound(playerid, 5201, 0.0, 0.0, 0.0);
            ShowNotify(playerid, Message, 3);
        }
        case NOTIFICATION_SYNTAX: {
            PlayerPlaySound(playerid, 5201, 0.0, 0.0, 0.0);
            ShowNotify(playerid, Message, 4);
        }
		case NOTIFICATION_WARNING: {
            PlayerPlaySound(playerid, 5201, 0.0, 0.0, 0.0);
            ShowNotify(playerid, Message, 4);
        }
    }
    return 1;
}   

stock ShowNotify(const playerid, const string:message[], const icon)
{
	if(MaxPlayerNotify[playerid] == 5) return 1;
	MaxPlayerNotify[playerid]++;
	for(new x=-1; ++x <IndexNotify[playerid];)
	{
		for(new i=-1;++i<12;) PlayerTextDrawDestroy(playerid, TextDrawNotifikasi[playerid][(x*12) + i]);
		InfoNotify[playerid][IndexNotify[playerid]-x] = InfoNotify[playerid][(IndexNotify[playerid]-x)-1];
	}
    PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);
	format(InfoNotify[playerid][0][NotifyMessage], 320, "%s", message);
	InfoNotify[playerid][0][NotifyIcon] = icon;
	InfoNotify[playerid][0][NotifySize] = 3;
	
	++IndexNotify[playerid];
	new Float:new_x=0.0;
	for(new x=-1;++x<IndexNotify[playerid];)
	{
		CreateNotify(playerid, x, x * 12, new_x);
		new_x += (InfoNotify[playerid][x][NotifySize]*7.25)+25.0;
		new Float:Value = LoadingNotif[playerid]*101.0/100;
		PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][x], Value, 23.4);
	}
	SetTimerEx("HideNotify", 5000, false, "i", playerid);
	return 1;
}

stock CreateNotify(const playerid, index, i, const Float:new_x)
{
	new lines = InfoNotify[playerid][index][NotifySize];
	new Float:x = (lines * 12) + new_x;
	new Float:posisibaru = x-30.0;
	if(InfoNotify[playerid][index][NotifyIcon] == 1)
	{
	    TextDrawNotifikasi[playerid][i] = CreatePlayerTextDraw(playerid, 522.000, 16.000+posisibaru, "LD_SPAC:white");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 115.000, 45.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 323698943);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 520.000, 19.000+posisibaru, "LD_SPAC:white");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 119.000, 39.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 323698943);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 15.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 323698943);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 54.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 323698943);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 54.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 323698943);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 15.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 323698943);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 528.000, 28.000+posisibaru, "i");
	    PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.329, 1.999);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 64858111);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], -1);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 537.000, 25.000+posisibaru, InfoNotify[playerid][index][NotifyMessage]);
	    PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.119, 0.899);
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 639.000, 17.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);
	}
	if(InfoNotify[playerid][index][NotifyIcon] == 2)
	{
	    TextDrawNotifikasi[playerid][i] = CreatePlayerTextDraw(playerid, 522.000, 16.000+posisibaru, "LD_SPAC:white");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 115.000, 45.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 520.000, 19.000+posisibaru, "LD_SPAC:white");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 119.000, 39.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 15.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 54.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 54.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 15.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 27.000+posisibaru, "LD_BEAT:chit");
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 20.000, 23.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1689495809);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 537.000, 25.000+posisibaru, InfoNotify[playerid][index][NotifyMessage]);
	    PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.119, 0.899);
	    PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 639.000, 17.000);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

	    TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 525.000, 31.000+posisibaru, "X");
	    PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.319, 1.499);
	    PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 1143287551);
	    PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
	    PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
	    PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 2);
	    PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
	    PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);
	}
	if(InfoNotify[playerid][index][NotifyIcon] == 3)
	{
        TextDrawNotifikasi[playerid][i] = CreatePlayerTextDraw(playerid, 522.000, 16.000+posisibaru, "LD_SPAC:white");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 115.000, 45.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 657212415);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 520.000, 19.000+posisibaru, "LD_SPAC:white");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 119.000, 39.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 657212415);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 15.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 657212415);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 54.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 657212415);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 54.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 657212415);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 15.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 657212415);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 27.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 20.000, 23.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], 943808767);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 537.000, 25.000+posisibaru, InfoNotify[playerid][index][NotifyMessage]);
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.119, 0.899);
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 639.000, 17.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 526.000, 33.000+posisibaru, "/");
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.469, 1.199);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 2);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 523.000, 37.000+posisibaru, "\\");
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.379, 0.699);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 2);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);
	}
	if(InfoNotify[playerid][index][NotifyIcon] == 4)
	{
        TextDrawNotifikasi[playerid][i] = CreatePlayerTextDraw(playerid, 522.000, 16.000+posisibaru, "LD_SPAC:white");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 115.000, 45.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -2474497);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 520.000, 19.000+posisibaru, "LD_SPAC:white");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 119.000, 39.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -2474497);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 15.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -2474497);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 54.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -2474497);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 54.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -2474497);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 633.000, 15.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 7.000, 8.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -2474497);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 519.000, 27.000+posisibaru, "LD_BEAT:chit");
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 20.000, 23.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1332340225);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 255);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 4);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 537.000, 25.000+posisibaru, InfoNotify[playerid][index][NotifyMessage]);
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.119, 0.899);
        PlayerTextDrawTextSize(playerid, TextDrawNotifikasi[playerid][i], 639.000, 17.000);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 525.000, 45.000+posisibaru, "V");
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.260, -1.300);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -205185537);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 2);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 526.000, 22.000+posisibaru, "-");
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.449, 3.499);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -205185537);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 2);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);

        TextDrawNotifikasi[playerid][++i] = CreatePlayerTextDraw(playerid, 528.000, 34.000+posisibaru, "@");
        PlayerTextDrawLetterSize(playerid, TextDrawNotifikasi[playerid][i], 0.180, 0.799);
        PlayerTextDrawAlignment(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawColor(playerid, TextDrawNotifikasi[playerid][i], -1332340225);
        PlayerTextDrawSetShadow(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetOutline(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawBackgroundColor(playerid, TextDrawNotifikasi[playerid][i], 173425919);
        PlayerTextDrawFont(playerid, TextDrawNotifikasi[playerid][i], 0);
        PlayerTextDrawSetProportional(playerid, TextDrawNotifikasi[playerid][i], 1);
        PlayerTextDrawShow(playerid, TextDrawNotifikasi[playerid][i]);
	}
	return true;
}
