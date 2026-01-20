enum eNotify
{
	NotifyIcon,
	NotifyMessage[320],
	NotifyLoading,
	NotifySize
}
new InfoNotify[MAX_PLAYERS][5][eNotify];
new MaxPlayerNotify[MAX_PLAYERS];
new PlayerText:TextDrawNotifikasi[MAX_PLAYERS][7*12];
new IndexNotify[MAX_PLAYERS];
new LoadingNotif[MAX_PLAYERS];