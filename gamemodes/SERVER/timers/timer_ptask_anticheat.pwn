#include <YSI\y_hooks>

ptask AntiCheat_Update[999](playerid)
{
    //Anti-Cheat Vehicle health hack
	if(AccountData[playerid][pAdmin] < 2)
	{
		for(new v, j = GetVehiclePoolSize(); v <= j; v++) if(GetVehicleModel(v))
		{
			new Float:health;
			GetVehicleHealth(v, health);
			if( (health > VehicleHealthSecurityData[v]) && VehicleHealthSecurity[v] == false && v != ShowroomVeh[playerid])
			{
				if(GetPlayerVehicleID(playerid) == v)
				{
					new playerState = GetPlayerState(playerid);
					if(playerState == PLAYER_STATE_DRIVER)
					{
						SetValidVehicleHealth(v, VehicleHealthSecurityData[v]);
						SendClientMessageToAllEx(Y_YELLOW, "VeronaSecurity: %s has been kicked from the server for using Auto Repair Vehicle!", AccountData[playerid][pName]);
						KickEx(playerid);
					}
				}
			}
			if(VehicleHealthSecurity[v] == true)
			{
				VehicleHealthSecurity[v] = false;
			}
			VehicleHealthSecurityData[v] = health;
		}
	}
	//Anti-Money Hack
	if(GetPlayerMoney(playerid) > AccountData[playerid][pMoney])
	{
		ResetPlayerMoney(playerid);
		GivePlayerMoney(playerid, AccountData[playerid][pMoney]);
		//SendAdminMessage(COLOR_RED, "Possible money hacks detected on %s(%i). Check on this player. "LG_E"($%d).", AccountData[playerid][pName], playerid, GetPlayerMoney(playerid) - AccountData[playerid][pMoney]);
	}
	//Weapon AC
	if(AccountData[playerid][pAdmin] < 2 && GetPlayerFaction(playerid) != FACTION_POLICE)
	{
		if(AccountData[playerid][pSpawned] == 1 && !IsPlayerInEvent(playerid))
		{
			if(GetPlayerWeapon(playerid) != AccountData[playerid][pWeapon] || GetPlayerWeapon(playerid) != WeaponFaction[playerid])
			{
				AccountData[playerid][pWeapon] = GetPlayerWeapon(playerid);

				if(AccountData[playerid][pWeapon] >= 1 && AccountData[playerid][pWeapon] <= 45 && AccountData[playerid][pWeapon] != 40 && AccountData[playerid][pWeapon] != 2 && AccountData[playerid][pGuns][g_aWeaponSlots[AccountData[playerid][pWeapon]]] != GetPlayerWeapon(playerid))
				{
					AccountData[playerid][pACWarns]++;

					if(AccountData[playerid][pACWarns] < MAX_ANTICHEAT_WARNINGS)
					{
						SendAnticheat(COLOR_RED, "%s(%d) has possibly used weapon hacks (%s), please check /spec this player first!", AccountData[playerid][pName], playerid, ReturnWeaponName(AccountData[playerid][pWeapon]));
						SetWeapons(playerid); 				
					}
					else
					{
						new PlayerIP[16];
						SendClientMessageToAllEx(COLOR_RED, "[ANTICHEAT]: %s"WHITE_E" has been automatically banned by %s, Reason: Weapon hacks", AccountData[playerid][pName], SERVER_BOT);

						GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
						new query[300], tmp[40], ban_time = 0;
						format(tmp, sizeof (tmp), "Weapon Hack (%s)", ReturnWeaponName(AccountData[playerid][pWeapon]));
						mysql_format(g_SQL, query, sizeof(query), "INSERT INTO player_bans(name, ip, admin, reason, ban_date, ban_expire) VALUES ('%s', '%s', '%s', '%s', %i, %d)", AccountData[playerid][pUCP], PlayerIP, SERVER_BOT, tmp, gettime(), ban_time);
						mysql_tquery(g_SQL, query);
						KickEx(playerid);
					}
				}
			}
		}
	}
    return 1;
}