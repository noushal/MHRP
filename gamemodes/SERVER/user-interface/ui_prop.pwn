enum e_AnimPropStuff
{
    e_AnimationPropName[32],
    e_AnimPropLib[32],
    e_AnimPropName[32],
    Float:e_AnimPropDelta,
    bool:e_AnimPropLoop,
    bool:e_AnimPropLX,
    bool:e_AnimPropLY,
    bool:e_AnimPropFreeze,
    e_AnimPropTime,

    //prop object
    e_AnimPropIndex,
    e_AnimPropModel,
    e_AnimPropBone,
    Float:e_AnimPropoffX,
    Float:e_AnimPropoffy,
    Float:e_AnimPropoffz,
    Float:e_AnimPropRotX,
    Float:e_AnimPropRotY,
    Float:e_AnimPropRotz,
    Float:e_AnimPropScaX,
    Float:e_AnimPropScaY,
    Float:e_AnimPropScaz,
    e_AnimPropMatCole,
    e_AnimPropMatCol1
};
new propPage[MAX_PLAYERS] = {1, ...};

new g_AnimPropDetails[][e_AnimPropStuff] =
{
    {"Flower", "KISSING", "gift_give", 5.33, false, false, false, false, 0, 9, 325, 6, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Dildo", "PAULNMAC", "WANK_LOOP", 4.0, true, false, false, true, 0, 9, 321, 5, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Dildo2", "PAULNMAC", "WANK_LOOP", 4.0, true, false, false, true, 0, 9, 322, 5, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Bat", "CRACK", "Bbalbat_Idle_01", 6.67, true, false, false, true, 0, 9, 336, 6, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Bat2", "CRACK", "Bbalbat_Idle_02", 10.00, true, false, false, true, 0, 9, 336, 6, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Baton", "CRACK", "Bbalbat_Idle_01", 6.67, true, false, false, true, 0, 9, 334, 6, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Baton2", "CRACK", "Bbalbat_Idle_02", 10.00, true, false, false, true, 0, 9, 334, 6, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Skate", "ped","Jetpack_Idle", 4.1, false, false, false, true, 0, 9, 19878, 5, 0.016000, 0.028000, 0.456000, 0.400000, 91.400108, -1.100000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Mic", "ped","Jetpack_Idle", 4.1, false, false, false, true, 0, 9, 19610, 5, 0.051999, 0.028999, -0.020000, -84.299865, -0.799999, 10.899998, 1.000000, 1.000000, 1.000000, 0, 0}, // Already in English
    {"Flag", "ped","Jetpack_Idle", 4.1, false, false, false, true, 0, 9, 11245, 5, -0.097999, 0.039000, 0.091999, 1.500000, 103.000022, -2.900001, 0.384999, 0.204000, 0.276000, 0, 0},
    {"Guitar", "CRACK", "Bbalbat_Idle_01", 6.67, true, false, false, true, 0, 9, 19317, 1, -0.145000, 0.356999, 0.211999, -9.399999, 25.299961, 154.199905, 1.000000, 1.051999, 1.000000, 0, 0},
    {"Chair", "ped", "SEAT_down", 4.1, false, false, false, true, 0, 9, 1369, 1, -0.207000, 0.101999, -0.010000, -88.599967, 100.600143, -94.200103, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Chair2",  "ped", "SEAT_down", 4.1, false, false, false, true, 0, 9, 2121, 1, -0.324999, 0.050000, -0.015000, -128.700027, 94.600151, -55.500225, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Camera", "CAMERA", "piccrch_take", 1.0, true, false, false, false, 0, 9, 19623, 6, 0.074999, 0.112999, 0.079999, 0.000000, 0.000000, 96.599990, 1.000000, 1.000000, 1.000000, 0, 0}, // Already in English
    {"Camera2", "CAMERA", "picstnd_take", 1.0, true, false, false, false, 0, 9, 19623, 6, 0.152000, 0.068999, 0.037999, 3.899933, -0.499996, 91.399879, 1.000000, 1.000000, 1.000000, 0, 0}, // Already in English
    {"Umbrella", "ped","Jetpack_Idle", 4.1, false, false, false, true, 0, 9, 642, 5, -0.279000, 0.126000, -0.356999, 19.699987, -134.099990, 1.599998, 0.368000, 0.371000, 0.470999, 0xFF3A3B3C, 0xFF3A3B3C},
    {"Basketball", "BSKTBALL","BBALL_idleloop", 0.67, true, false, false, true, 0, 9, 2114, 6, 0.300000, 0.000000, 0.039999, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Basketball2", "BSKTBALL","BBALL_run", 0.90, true, true, true, true, 0, 9, 2114, 6, 0.300000, 0.000000, 0.039999, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Basketball3", "BSKTBALL","BBALL_walk", 1.07, true, true, true, true, 0, 9, 2114, 6, 0.300000, 0.000000, 0.039999, 0.000000, 0.000000, 0.000000, 1.000000, 1.000000, 1.000000, 0, 0},
    {"Medbox", "CAMERA", "camcrch_idleloop", 2.0, true, false, false, false, 0, 9, 11738, 1, -0.522999, 0.668999, 0.550999, 74.799995, 76.100028, -21.699998, 1.473999, 1.431999, 1.212000, 0, 0}
};

new g_animPropIndex[MAX_PLAYERS];

stock SyncPropPages(playerid)
{
    new ePage = propPage[playerid];
    new totalAnimDetails = sizeof(g_AnimPropDetails);
    new maxVisibleEmotes = 10;
    for(new i = 19; i < 29; i++)
	{
        if(i < maxVisibleEmotes && i < totalAnimDetails)
		{
            PlayerTextDrawShow(playerid, EpropList[playerid][i]);
        }
		else
		{
            PlayerTextDrawHide(playerid, EpropList[playerid][i]);
        }
    }
    PlayerTextDrawShow(playerid, EpropList[playerid][6]);
    PlayerTextDrawSetString(playerid, EpropList[playerid][6], va_return("%d / 2", ePage));
    return 1;
}

CMD:epropmenu(playerid, const params[])
{
    forex(i, 35)
	{
 		PlayerTextDrawShow(playerid, EpropList1[playerid][i]);
 	}
	SelectTextDraw(playerid, -1);
    return 1;
}

CMD:eprops(playerid, params[])
{
    new name[32];
    if(sscanf(params, "s[32]", name))
	    return Info(playerid, "/eprop [animation name]");

    if(!strcmp("x", name, true))
    {
        if(AnimationChecks(playerid))
        {
            if(IsPlayerAttachedObjectSlotUsed(playerid, g_animPropIndex[playerid])) RemovePlayerAttachedObject(playerid, g_animPropIndex[playerid]);

            ClearAnimations(playerid, true);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
            Info(playerid, "You have stopped any animations."); // Already in English
        }
        return 1;
    }
    else
    {
        for(new index = 0; index < sizeof(g_AnimPropDetails); index ++)
        {
            if(!strcmp(g_AnimPropDetails[index][e_AnimationPropName], name, true))
            {
                ApplyAnimationEx(playerid, g_AnimPropDetails[index][e_AnimPropLib], g_AnimPropDetails[index][e_AnimationPropName], g_AnimPropDetails[index][e_AnimPropDelta], g_AnimPropDetails[index][e_AnimPropLoop], g_AnimPropDetails[index][e_AnimPropLX], g_AnimPropDetails[index][e_AnimPropLY], g_AnimPropDetails[index][e_AnimPropFreeze], g_AnimPropDetails[index][e_AnimPropTime]);
                SetPlayerAttachedObject(playerid, g_AnimPropDetails[index][e_AnimPropIndex], g_AnimPropDetails[index][e_AnimPropModel], g_AnimPropDetails[index][e_AnimPropBone], g_AnimPropDetails[index][e_AnimPropoffX], g_AnimPropDetails[index][e_AnimPropoffy], g_AnimPropDetails[index][e_AnimPropoffz], g_AnimPropDetails[index][e_AnimPropRotX], g_AnimPropDetails[index][e_AnimPropRotY], g_AnimPropDetails[index][e_AnimPropRotz], g_AnimPropDetails[index][e_AnimPropScaX], g_AnimPropDetails[index][e_AnimPropScaY], g_AnimPropDetails[index][e_AnimPropScaz], g_AnimPropDetails[index][e_AnimPropMatCole], g_AnimPropDetails[index][e_AnimPropMatCol1]);
                g_animPropIndex[playerid] = g_AnimPropDetails[index][e_AnimPropIndex];
                return 1;
            }
        }
    }
    Error(playerid, "Eprop is not available!");
    return 1;
}

CMD:mic(playerid, params[]) {
    for(new index = 0; index < sizeof(g_AnimPropDetails); index ++) {
        ApplyAnimationEx(playerid, g_AnimPropDetails[index][e_AnimPropLib], g_AnimPropDetails[index][e_AnimPropName], g_AnimPropDetails[index][e_AnimPropDelta], g_AnimPropDetails[index][e_AnimPropLoop], g_AnimPropDetails[index][e_AnimPropLX], g_AnimPropDetails[index][e_AnimPropLY], g_AnimPropDetails[index][e_AnimPropFreeze], g_AnimPropDetails[index][e_AnimPropTime]);
        SetPlayerAttachedObject(playerid, g_AnimPropDetails[index][e_AnimPropIndex], g_AnimPropDetails[index][e_AnimPropModel], g_AnimPropDetails[index][e_AnimPropBone], g_AnimPropDetails[index][e_AnimPropoffX], g_AnimPropDetails[index][e_AnimPropoffy], g_AnimPropDetails[index][e_AnimPropoffz], g_AnimPropDetails[index][e_AnimPropRotX], g_AnimPropDetails[index][e_AnimPropRotY], g_AnimPropDetails[index][e_AnimPropRotz], g_AnimPropDetails[index][e_AnimPropScaX], g_AnimPropDetails[index][e_AnimPropScaY], g_AnimPropDetails[index][e_AnimPropScaz], g_AnimPropDetails[index][e_AnimPropMatCole], g_AnimPropDetails[index][e_AnimPropMatCol1]);
        g_animPropIndex[playerid] = g_AnimPropDetails[index][e_AnimPropIndex];
    }
    return 1;
}
