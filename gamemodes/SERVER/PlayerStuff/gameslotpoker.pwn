#define MAX_SLOT_ROUNDS (10)
new SlotMachineStarted[MAX_PLAYERS],SlotTimert[MAX_PLAYERS],SlotRunde[MAX_PLAYERS];
new SlotRes1[MAX_PLAYERS][16],SlotRes2[MAX_PLAYERS][16],SlotRes3[MAX_PLAYERS][16];
new SlotRandom[][]=
{
        "LD_POKE:cd10c",
        "LD_POKE:cd10d",
        "LD_POKE:cd10h",
        "LD_POKE:cd10s",
        "LD_POKE:cd11c",
        "LD_POKE:cd11d",
        "LD_POKE:cd11h",
        "LD_POKE:cd11s",
        "LD_POKE:cd12c",
        "LD_POKE:cd12d",
        "LD_POKE:cd12h",
        "LD_POKE:cd12s",
        "LD_POKE:cd13c",
        "LD_POKE:cd13d",
        "LD_POKE:cd13h",
        "LD_POKE:cd13s",
        "LD_POKE:cd1c",
        "LD_POKE:cd1d",
        "LD_POKE:cd1h",
        "LD_POKE:cd1s",
        "LD_POKE:cd2c",
        "LD_POKE:cd2d",
        "LD_POKE:cd2h",
        "LD_POKE:cd2s",
        "LD_POKE:cd3c",
        "LD_POKE:cd3d",
        "LD_POKE:cd3h",
        "LD_POKE:cd3s",
        "LD_POKE:cd4c",
        "LD_POKE:cd4d",
        "LD_POKE:cd4h",
        "LD_POKE:cd4s",
        "LD_POKE:cd5c",
        "LD_POKE:cd5d",
        "LD_POKE:cd5h",
        "LD_POKE:cd5s",
        "LD_POKE:cd6c",
        "LD_POKE:cd6d",
        "LD_POKE:cd6h",
        "LD_POKE:cd6s",
        "LD_POKE:cd7c",
        "LD_POKE:cd7d",
        "LD_POKE:cd7h",
        "LD_POKE:cd7s",
        "LD_POKE:cd8c",
        "LD_POKE:cd8d",
        "LD_POKE:cd8h",
        "LD_POKE:cd8s",
        "LD_POKE:cd9c",
        "LD_POKE:cd9d",
        "LD_POKE:cd9h",
        "LD_POKE:cd9s"
};

forward SlotRoll(playerid);
public SlotRoll(playerid)
{
        new Res1[16],Res2[16],Res3[16];
        new SlotRan1=random(sizeof(SlotRandom));
        new SlotRan2=random(sizeof(SlotRandom));
        new SlotRan3=random(sizeof(SlotRandom));
        if(SlotRunde[playerid]==MAX_SLOT_ROUNDS)
        {
	        KillTimer(SlotTimert[playerid]);
	        SlotTimert[playerid]=0;
	        SlotRunde[playerid]=0;
	        SlotMachineStarted[playerid]=0;
	        if(strcmp(SlotRes1[playerid],SlotRes2[playerid],false)==0)
	        {
	            if(strcmp(SlotRes1[playerid],SlotRes3[playerid],false)==0)
	            {
	                if(strcmp(SlotRes2[playerid],SlotRes3[playerid],false)==0)
	                {
	                    PlayerPlaySound(playerid,5449,0,0,0);
	                    PlayerTextDrawSetString(playerid,HandphonePoker[playerid][34],"You Win!");
	                    PlayerTextDrawShow(playerid,HandphonePoker[playerid][34]);
	                    GivePlayerMoneyEx(playerid, 25000);
	                }
	                else
	                {
	                            PlayerPlaySound(playerid,5454,0,0,0);
	                            PlayerTextDrawSetString(playerid,HandphonePoker[playerid][34],"You Lose!");
	                            PlayerTextDrawShow(playerid,HandphonePoker[playerid][34]);
	                }
	            }
	            else
	            {
	                    PlayerPlaySound(playerid,5454,0,0,0);
	                    PlayerTextDrawSetString(playerid,HandphonePoker[playerid][34],"You Lose!");
	                    PlayerTextDrawShow(playerid,HandphonePoker[playerid][34]);
	            }
	        }
	        else
	        {
	            PlayerPlaySound(playerid,5454,0,0,0);
	            PlayerTextDrawSetString(playerid,HandphonePoker[playerid][34],"You Lose!");
	            PlayerTextDrawShow(playerid,HandphonePoker[playerid][34]);
	        }
        }
        else
        {
            SlotRunde[playerid]++;
            format(Res1,sizeof(Res1),"%s",SlotRandom[SlotRan1]);
            format(Res2,sizeof(Res1),"%s",SlotRandom[SlotRan2]);
            format(Res3,sizeof(Res1),"%s",SlotRandom[SlotRan3]);
	        SlotRes1[playerid]=Res1;
	        SlotRes2[playerid]=Res2;
	        SlotRes3[playerid]=Res3;
	        PlayerTextDrawSetString(playerid,HandphonePoker[playerid][31],SlotRes1[playerid]);
	        PlayerTextDrawShow(playerid,HandphonePoker[playerid][31]);
            PlayerTextDrawSetString(playerid,HandphonePoker[playerid][32],SlotRes2[playerid]);
            PlayerTextDrawShow(playerid,HandphonePoker[playerid][32]);
            PlayerTextDrawSetString(playerid,HandphonePoker[playerid][33],SlotRes3[playerid]);
            PlayerTextDrawShow(playerid,HandphonePoker[playerid][33]);
        }
        return 1;
}
