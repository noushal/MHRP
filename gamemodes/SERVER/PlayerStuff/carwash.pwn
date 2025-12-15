//Carwash
new Text3D:entrancetext;
new entrancegate, exitgate;
new water8, water9, water10, water11, water5, water6, water7;
new usingcarwash = -1;
new unwashable[89][0] = {
{403},{406},{408},{414},{417},
{423},{424},{425},{430},{431},
{432},{433},{435},{437},{441},
{443},{444},{446},{447},{448},
{452},{453},{454},{455},{456},
{457},{460},{461},{462},{463},
{464},{465},{468},{469},{471},
{472},{473},{476},{481},{484},
{485},{486},{487},{488},{493},
{497},{498},{501},{508},{509},
{510},{511},{512},{513},{514},
{515},{519},{520},{521},{522},
{523},{524},{530},{531},{532},
{539},{544},{548},{553},{556},
{557},{563},{564},{568},{571},
{572},{573},{574},{577},{578},
{581},{583},{586},{588},{592},
{593},{594},{595},{609}
};
new entrances;
new extwashcar;
new water1;
new water2;
new water3;
new water4;
new gatest1;
new gatest2;
new gatest3;
new IsInWash[ MAX_PLAYERS ];

function EndWash(playerid)
{
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(GetPlayerVehicleID(i) == GetPlayerVehicleID(playerid))
		{
 			TogglePlayerControllable(i, 1);
			SetCameraBehindPlayer(i);
		}
	}
    usingcarwash = -1;
    Update3DTextLabelText(entrancetext, -1, "{FFFFFF}No one is using the car wash right now.\n{FF8CC0}Price: $15.00 cmd: /carwash");
	return 1;
}

CMD:carwash(playerid, params[])
{
		if(IsPlayerInRangeOfPoint(playerid, 5, 1911.1886,-1784.2952,13.0801))
		{
		    if(IsPlayerInAnyVehicle(playerid))
		    {
		    	if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
   				{
			        for(new x = 0; x < sizeof(unwashable); x++)
			        {
			            if(GetVehicleModel(GetPlayerVehicleID(playerid)) == unwashable[x][0])
			            {
			            	SendClientMessage(playerid, 0xAA3333AA, "This vehicle cannot be washed.");
			            	return 1;
						}
					}
        			if(GetPlayerMoney(playerid) > 4)
			        {
		        		if(usingcarwash == -1)
         				{
         				    GivePlayerMoneyEx(playerid, -1500);
         				    usingcarwash = playerid; // "Someone is using the car wash right now."
   				    		Update3DTextLabelText(entrancetext, 0xB0171FFF, "Someone is using the car wash right now.");
							for(new i = 0; i < MAX_PLAYERS; i++)
							{
								if(GetPlayerVehicleID(i) == GetPlayerVehicleID(playerid))
								{
    								TogglePlayerControllable(i, 0);
								    SetPlayerCameraPos(i,1907.8804,-1790.0590,15);
    								SetPlayerCameraLookAt(i,1911.0471,-1781.6868,13.3828);
								}
								if(GetPlayerSurfingVehicleID(i) == GetPlayerVehicleID(playerid))
								{
    								SetPlayerPos(i,1906.9204,-1786.0435,13.5469);
    								SetPlayerFacingAngle(i, 270);
								}
							}
     						SetVehiclePos(GetPlayerVehicleID(playerid), 1911.1886, -1784.2952, 13.0801);
         					SetVehicleZAngle(GetPlayerVehicleID(playerid), 0);
            				MoveDynamicObject(entrancegate, 1911.21130371, -1780.68151855, 10.50000000, 1);
		            		SetTimerEx("Autocruise",3500,0,"ii",playerid, 1);
						}
						else
						{
			    			SendClientMessage(playerid, 0xAA3333AA, "Someone else is using the car wash right now.");
						}
					}
 					else
    				{
   						SendClientMessage(playerid, 0xAA3333AA, "You don't have enough money.");
        			}
				}
				else
				{
					SendClientMessage(playerid, 0xAA3333AA, "You are not the driver of this vehicle.");
  				}
		    }
		    else
		    {
		    	SendClientMessage(playerid, 0xAA3333AA, "You are not in a car.");
			}
		}
		else
		{
			SendClientMessage(playerid, 0xAA3333AA, "You are not at the car wash entrance.");
		}
		return 1;
}
function Water(playerid, on)
{
	if(on == 0)
	{
		for(new i = 0; i < MAX_PLAYERS; i++)
		{
			if(GetPlayerVehicleID(i) == GetPlayerVehicleID(playerid))
			{
				DestroyPlayerObject(i, water8);
				DestroyPlayerObject(i, water9);
				DestroyPlayerObject(i, water10);
				DestroyPlayerObject(i, water11);
				DestroyPlayerObject(i, water5);
				DestroyPlayerObject(i, water6);
				DestroyPlayerObject(i, water7);
				SetTimerEx("OpenExit",500,0,"i",playerid);
			}
		}
	}
	else
	{
		for(new i = 0; i < MAX_PLAYERS; i++)
		{
			if(GetPlayerVehicleID(i) == GetPlayerVehicleID(playerid))
			{
				water8 = CreatePlayerObject(i, 18747, 1911, -1776, 10, 0, 0, 90);
				water9 = CreatePlayerObject(i, 18747, 1914, -1776, 10, 0, 0, 90);
				water10 = CreatePlayerObject(i, 18739, 1910.1821, -1777.8997, 25, 0, 180, 0);
				water11 = CreatePlayerObject(i, 18739, 1910.1821, -1774.8132, 25, 0, 180, 0);
				water5 = CreatePlayerObject(i, 18739, 1912.1490, -1774.8132, 25, 0, 180, 0);
				water6 = CreatePlayerObject(i, 18739, 1912.1490, -1777.8997, 25, 0, 180, 0);
				water7 = CreatePlayerObject(i, 18739, 1911.2194, -1776.5117, 25, 0, 180, 0);
				SetTimerEx("Water",15000,0,"ii",playerid, 0);
			}
		}
	}
	return 1;
}

function OpenExit(playerid)
{
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(GetPlayerVehicleID(i) == GetPlayerVehicleID(playerid))
		{
			SetPlayerCameraPos(i,1909.0697,-1760.7429,15);
			SetPlayerCameraLookAt(i,1911.2600,-1771.5955,13.3828);
		}
	}
    MoveDynamicObject(exitgate, 1911.21130371, -1771.97814941, 10.50000000, 1);
    SetTimerEx("Autocruise",3500,0,"ii",playerid, 0);
	return 1;
}
function Autocruise(playerid, in)
{
	new Float:vehx, Float:vehy, Float:vehz;
 	GetVehiclePos(GetPlayerVehicleID(playerid), vehx, vehy, vehz);
 	if(in == 1)
 	{
		if(-1777 < vehy)
		{
		    for(new i = 0; i < MAX_PLAYERS; i++)
			{
				if(GetPlayerVehicleID(i) == GetPlayerVehicleID(playerid))
				{
    				SetPlayerCameraPos(i,1910.4637,-1771.8,15);
					SetPlayerCameraLookAt(i,1911.2863,-1775.1614,13.3828);
				}
			}
	     	SetVehicleZAngle(GetPlayerVehicleID(playerid), 0);
	     	TogglePlayerControllable(playerid, 0);
		    MoveDynamicObject(entrancegate, 1911.21130371, -1780.68151855, 14.15972233, 1);
			SetTimerEx("Water",4000,0,"ii",playerid, 1);
		}
		else
		{
	     	if(vehx != 1911.1886)
	     	{
				SetVehiclePos(GetPlayerVehicleID(playerid), 1911.1886, vehy, vehz);
				SetVehicleZAngle(GetPlayerVehicleID(playerid), 0);
			}
			TogglePlayerControllable(playerid, 1);
		    SetVehicleVelocity(GetPlayerVehicleID(playerid), 0, 0.1, 0);
		    SetTimerEx("Autocruise",100,0,"ii",playerid, 1);
		}
	}
	else
	{
		if(-1768 < vehy)
		{
		    SetVehicleZAngle(GetPlayerVehicleID(playerid), 0);
		    TogglePlayerControllable(playerid, 0);
		    MoveDynamicObject(exitgate, 1911.21130371,-1771.97814941,14.15972233, 1);
		    SetTimerEx("EndWash",1000,0,"i",playerid);
		}
		else
		{
			if(vehx != 1911.1886)
	     	{
				SetVehiclePos(GetPlayerVehicleID(playerid), 1911.1886, vehy, vehz);
				SetVehicleZAngle(GetPlayerVehicleID(playerid), 0);
			}
			TogglePlayerControllable(playerid, 1);
		    SetVehicleVelocity(GetPlayerVehicleID(playerid), 0, 0.1, 0);
		    SetTimerEx("Autocruise",100,0,"ii",playerid, 0);
		}
	}
	return 1;
}

CMD:washcar(playerid)
{
		if( !IsPlayerInAnyVehicle( playerid ) )
  		return Error( playerid, "You are not in any vehicle" );
    	if(IsPlayerInRangeOfPoint(playerid, 10.0, 2499.50000000,-1460.00000000,29.70000076))
     	{
		    GivePlayerMoney( playerid, -4000 );

		    Info( playerid,"You paid $4000 to clean the vehicle" );
		    //SendClientMessage( playerid, COLOR_RED, "Mobil Anda Berhasil Di Bersihkan" );
		    MoveObject( entrances, 2496.30004883,-1460.40002441,29.70000076, 1.0, 291.99462891,0.00000000,89.99450684 );
		    SetTimer( "Closeentrances", 5000, 0 );
		    SetPlayerCheckpoint( playerid, 2455.2258, -1461.0040, 24.0000, 3.0 );
	    	return 1;
		}
		else if(!IsPlayerInRangeOfPoint(playerid, 10.0, 2499.50000000,-1460.00000000,29.70000076)) return Error(playerid, "You are not at the car wash");
		return 1;
}
forward Closeentrances();
public Closeentrances()
{
    MoveObject( entrances, 2499.50000000, -1460.00000000, 29.70000076, 1.0, 0.00000000, 0.00000000, 89.99450684 );

    return 1;
}
forward Openextwashcar(playerid);
public Openextwashcar(playerid)
{
	if(IsInWash[ playerid ] == 1)
	{
		MoveObject(extwashcar, 2451.00000000,-1460.59997559,29.70000076, 1.0, 280.00000000,0.00000000,270.00000000);
		SetTimer("Closeextwashcar", 13000, 0);
		SetPlayerPos(playerid, 2439.4900,-1460.9352,24.0000);
		SetPlayerFacingAngle(playerid, 267.6727);
		TogglePlayerControllable(playerid, 1);
		DisablePlayerCheckpoint(playerid);
		SetCameraBehindPlayer(playerid);
		DestroyObject(water1);
		DestroyObject(water2);
		DestroyObject(water3);
		DestroyObject(water4);
		IsInWash[ playerid ] = 0;
		new VehicleID = GetPlayerVehicleID(playerid);
		RepairVehicle(VehicleID);
		return 1;
	}
	return 1;
}
forward Closeextwashcar(playerid);
public Closeextwashcar(playerid)
{
	MoveObject(extwashcar, 2446.50000000,-1460.59997559,29.70000076, 1.0, 0.00000000,0.00000000,270.00000000);
	return 1;
}

forward Closegatest3();
public Closegatest3()
{
    MoveObject(gatest3, 2539.89990234,-1475.59997559,24.39999962, 1.0, 0.00000000,270.00000000,269.99975586);
    return 1;
}
forward Closegatest2();
public Closegatest2()
{
	MoveObject(gatest2, 2540.10009766,-1459.30004883,24.39999962, 1.0 ,0.00000000,90.00000000,269.99636841);
	return 1;
}
forward Closegatest1();
public Closegatest1()
{
	MoveObject(gatest1, 2523.39990234,-1493.50000000,23.89999962, 1.0, 0.00000000,270.00000000,0.00000000);
	return 1;
}
