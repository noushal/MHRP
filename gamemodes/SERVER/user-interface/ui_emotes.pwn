stock AnimationChecks(playerid)
{
	return (GetPlayerState(playerid) == PLAYER_STATE_ONFOOT && !AccountData[playerid][pCuffed] && !AccountData[playerid][pTazer] && !AccountData[playerid][ActivityTime]);
}

stock PlayAnimation(playerid, const animlib[], const animname[])
{
	ApplyAnimation(playerid, animlib, animname, 4.0, 1, 0, 0, 0, 0);
	return 1;
}

//#define Anim:: anim_
enum Anim::e_AnimStuff
{
    Anim::e_AnimationName[32],
    Anim::e_AnimLib[32],
    Anim::e_AnimName[32],
    Float:Anim::e_AnimDelta,
    bool:Anim::e_AnimLoop,
    bool:Anim::e_AnimLX,
    bool:Anim::e_AnimLY,
    bool:Anim::e_AnimFreeze,
    Anim::e_AnimTime
};
new animPage[MAX_PLAYERS] = {1, ...};

new Anim::g_AnimDetails[][Anim::e_AnimStuff] =
{
    {"Baseball 1", "BASEBALL", "Bat_1", 4.1, false, true, true, false, 0},
    {"Baseball 2", "BASEBALL", "Bat_2", 4.1, false, true, true, false, 0},
    {"Baseball 3", "BASEBALL", "Bat_3", 4.1, false, true, true, false, 0},
    {"Baseball 4", "BASEBALL", "Bat_4", 4.1, false, true, true, false, 0},
    {"Baseball Idle", "BASEBALL", "Bat_IDLE", 4.1, true, false, false, false, 0},

    {"Bar 1", "BAR", "Barserve_bottle", 4.1, false, false, false, false, 0},
	{"Bar 2", "BAR", "Barserve_give", 4.1, false, false, false, false, 0},
	{"Bar 3", "BAR", "Barserve_glass", 4.1, false, false, false, false, 0},
	{"Bar 4", "BAR", "Barserve_in", 4.1, false, false, false, false, 0},
	{"Bar 5", "BAR", "Barserve_order", 4.1, false, false, false, false, 0},
	{"Bar 6", "BAR", "BARman_idle", 4.1, true, false, false, false, 0},
	{"Bar 7", "BAR", "dnk_stndM_loop", 4.1, false, false, false, false, 0},
	{"Bar 8", "BAR", "dnk_stndF_loop", 4.1, false, false, false, false, 0},

    {"Berbaring 1", "BEACH", "bather", 4.1, true, false, false, false, 0},
	{"Berbaring 2", "BEACH", "Lay_Bac_Loop", 4.1, true, false, false, false, 0},
	{"Berbaring 3", "BEACH", "ParkSit_M_loop", 4.1, true, false, false, false, 0},
	{"Berbaring 4", "BEACH", "ParkSit_W_loop", 4.1, true, false, false, false, 0},
	{"Berbaring 5", "BEACH", "SitnWait_loop_W", 4.1, true, false, false, false, 0},

    {"Cuci Tangan", "BD_FIRE", "wash_up", 4.1, true, true, true, true, 0},

    {"Car 1", "CAR", "Fixn_Car_Out", 4.1, false, true, true, true, 1},
    {"Car 2", "CAR", "Fixn_Car_Loop", 4.0, true, false, false, false, 0},
    {"Car 3", "CAR", "flag_drop", 4.1, false, true, true, true, 1},

    {"Cop 1", "POLICE","CopTraf_Come", 4.0, true, false, false, false, 0},
	{"Cop 2", "POLICE","CopTraf_Away", 4.0, true, false, false, false, 0},
	{"Cop 3", "POLICE","CopTraf_Stop", 4.0, true, false, false, false, 0},
	{"Cop 4", "POLICE","CopTraf_Left", 4.0, true, false, false, false, 0},

    {"Crossarms 1", "COP_AMBIENT", "Coplook_loop", 4.1, false, true, true, true, 0},
	{"Crossarms 2", "GRAVEYARD", "prst_loopa", 4.1, true, false, false, false, 0},
	{"Crossarms 3", "GRAVEYARD", "mrnM_loop", 4.1, true, false, false, false, 0},
	{"Crossarms 4", "DEALER", "DEALER_IDLE", 4.1, false, true, true, true, 0},

    {"Cium 1", "KISSING", "Grlfrd_Kiss_01", 4.1, false, false, false, false, 0},
	{"Cium 2", "KISSING", "Grlfrd_Kiss_02", 4.1, false, false, false, false, 0},
	{"Cium 3", "KISSING", "Grlfrd_Kiss_03", 4.1, false, false, false, false, 0},
	{"Cium 4", "KISSING", "Playa_Kiss_01", 4.1, false, false, false, false, 0},
	{"Cium 5", "KISSING", "Playa_Kiss_02", 4.1, false, false, false, false, 0},
	{"Cium 6", "KISSING", "Playa_Kiss_03", 4.1, false, false, false, false, 0},

    {"Bom", "BOMBER", "BOM_Plant", 4.1, false, false, false, false, 0},

    {"Crack", "CRACK", "crckdeth1", 4.1, false, false, false, true, 0},
	{"Crack", "CRACK", "crckdeth2", 4.1, true, false, false, false, 0},
	{"Crack", "CRACK", "crckdeth3", 4.1, false, false, false, true, 0},
	{"Crack", "CRACK", "crckidle1", 4.1, false, false, false, true, 0},
	{"Crack", "CRACK", "crckidle2", 4.1, false, false, false, true, 0},
	{"Crack", "CRACK", "crckidle3", 4.1, false, false, false, true, 0},

    {"Deal 1", "DEALER", "DEALER_DEAL", 4.1, false, false, false, false, 0},
	{"Deal 2", "DEALER", "DRUGS_BUY", 4.1, false, false, false, false, 0},
	{"Deal 3", "DEALER", "shop_pay", 4.1, false, false, false, false, 0},
	{"Deal 4", "DEALER", "DEALER_IDLE_01", 4.1, true, false, false, false, 0},
	{"Deal 5", "DEALER", "DEALER_IDLE_02", 4.1, true, false, false, false, 0},
	{"Deal 6", "DEALER", "DEALER_IDLE_03", 4.1, true, false, false, false, 0},

    {"Duduk 1", "CRIB", "PED_Console_Loop", 4.1, true, false, false, false, 0},
	{"Duduk 2", "INT_HOUSE", "LOU_In", 4.1, false, false, false, true, 1},
	{"Duduk 3", "MISC", "SEAT_LR", 4.1, true, false, false, false, 0},
	{"Duduk 4", "MISC", "Seat_talk_01", 4.1, true, false, false, false, 0},
	{"Duduk 5", "MISC", "Seat_talk_02", 4.1, true, false, false, false, 0},
	{"Duduk 6", "ped", "SEAT_down", 4.1, false, false, false, true, 1},

    {"Mabuk", "PED", "WALK_drunk", 4.1, true, true, true, true, 1},
    {"Makan Burger", "FOOD", "EAT_Burger", 4.1, false, false, false, false, 0},
	{"Makan Ayam", "FOOD", "EAT_Chicken", 4.1, false, false, false, false, 0},
	{"Makan Pizza", "FOOD", "EAT_Pizza", 4.1, false, false, false, false, 0},

    {"Menangis", "GRAVEYARD", "mrnF_loop", 4.1, true, false, false, false, 0},
    {"Lelah 1", "PED", "IDLE_tired", 4.1, true, false, false, false, 0},
    {"Lelah 2", "FAT", "IDLE_tired", 4.1, true, false, false, false, 0},

    {"Melambai 1", "PED", "endchat_03", 4.1, false, false, false, false, 0},
	{"Melambai 2", "KISSING", "gfwave2", 4.1, false, false, false, false, 0},
	{"Melambai 3", "ON_LOOKERS", "wave_loop", 4.1, true, false, false, false, 0},

    {"Merokok 1", "SMOKING", "M_smk_drag", 4.1, false, false, false, false, 0},
	{"Merokok 2", "SMOKING", "M_smklean_loop", 4.1, true, false, false, false, 0},
	{"Merokok 3", "SMOKING", "M_smkstnd_loop", 4.1, false, false, false, false, 0},

    {"Menggores 1", "SCRATCHING", "scdldlp", 4.1, true, false, false, false, 0},
	{"Menggores 2", "SCRATCHING", "scdlulp", 4.1, true, false, false, false, 0},
	{"Menggores 3", "SCRATCHING", "scdrdlp", 4.1, true, false, false, false, 0},
	{"Menggores 4", "SCRATCHING", "scdrulp", 4.1, true, false, false, false, 0},

    {"Menari 1", "DANCING", "dance_loop", 4.1, true, false, false, false, 0},
	{"Menari 2", "DANCING", "DAN_Left_A", 4.1, true, false, false, false, 0},
	{"Menari 3", "DANCING", "DAN_Right_A", 4.1, true, false, false, false, 0},
	{"Menari 4", "DANCING", "DAN_Loop_A", 4.1, true, false, false, false, 0},
	{"Menari 5", "DANCING", "DAN_Up_A", 4.1, true, false, false, false, 0},
	{"Menari 6", "DANCING", "DAN_Down_A", 4.1, true, false, false, false, 0},
	{"Menari 7", "DANCING", "dnce_M_a", 4.1, true, false, false, false, 0},
	{"Menari 8", "DANCING", "dnce_M_e", 4.1, true, false, false, false, 0},
	{"Menari 9", "DANCING", "dnce_M_b", 4.1, true, false, false, false, 0},
	{"Menari 0", "DANCING", "dnce_M_c", 4.1, true, false, false, false, 0},

    {"Membawa 1", "CARRY", "liftup", 4.1, false, false, false, false, 0},
	{"Membawa 2", "CARRY", "liftup05", 4.1, false, false, false, false, 0},
	{"Membawa 3", "CARRY", "liftup105", 4.1, false, false, false, false, 0},
	{"Membawa 4", "CARRY", "putdwn", 4.1, false, false, false, false, 0},
	{"Membawa 5", "CARRY", "putdwn05", 4.1, false, false, false, false, 0},
	{"Membawa 6", "CARRY", "putdwn105", 4.1, false, false, false, false, 0},

    {"Mengobrol 1", "GANGS", "prtial_gngtlkA", 4.1, false, false, false, false, 0},
	{"Mengobrol 2", "GANGS", "prtial_gngtlkB", 4.1, false, false, false, false, 0},
	{"Mengobrol 3", "GANGS", "prtial_gngtlkE", 4.1, false, false, false, false, 0},
	{"Mengobrol 4", "GANGS", "prtial_gngtlkF", 4.1, false, false, false, false, 0},
	{"Mengobrol 5", "GANGS", "prtial_gngtlkG", 4.1, false, false, false, false, 0},
	{"Mengobrol 6", "GANGS", "prtial_gngtlkH", 4.1, false, false, false, false, 0},

    {"Medis", "MEDIC", "CPR", 4.1, false, false, false, false, 0},
    {"Ketakutan", "PED", "cower", 4.1, false, false, false, true, 0},
    {"Jari Tengah", "PED", "fucku", 4.1, false, false, false, false, 0},

    {"Muntah", "FOOD", "EAT_Vomit_P", 4.1, false, false, false, false, 0},
    {"Salut", "GHANDS", "gsign5LH", 4.1, false, false, false, false, 0},

    {"Olahraga 1", "benchpress", "gym_bp_celebrate", 4.1, false, false, false, false, 0},
	{"Olahraga 2", "benchpress", "gym_bp_down", 4.1, false, false, false, true, 0},
	{"Olahraga 3", "benchpress", "gym_bp_getoff", 4.1, false, false, false, false, 0},
	{"Olahraga 4", "benchpress", "gym_bp_geton", 4.1, false, false, false, true, 0},
	{"Olahraga 5", "benchpress", "gym_bp_up_A", 4.1, false, false, false, true, 0},
	{"Olahraga 6", "benchpress", "gym_bp_up_B", 4.1, false, false, false, true, 0},
	{"Olahraga 7", "benchpress", "gym_bp_up_smooth", 4.1, false, false, false, true, 0},

    {"Point 1", "PED", "ARRESTgun", 4.1, false, false, false, true, 0},
	{"Point 2", "SHOP", "ROB_Loop_Threat", 4.1, true, false, false, false, 0},
    {"Point 3", "ON_LOOKERS", "point_loop", 4.1, true, false, false, false, 0},
	{"Point 4", "ON_LOOKERS", "Pointup_loop", 4.1, true, false, false, false, 0},

    {"Kacamata", "goggles", "goggles_put_on", 4.1, false, false, false, false, 0},
    {"Semprot", "GRAFFITI", "spraycan_fire", 4.1, true, false, false, false, 0},
    {"Melemparkan", "GRENADE", "WEAPON_throw", 4.1, false, false, false, false, 0},

    {"Teriak 1", "ON_LOOKERS", "shout_01", 4.1, false, false, false, false, 0},
	{"Teriak 2", "ON_LOOKERS", "shout_02", 4.1, false, false, false, false, 0},

    {"Taichi", "PARK", "Tai_Chi_Loop", 4.1, true, false, false, false, 0},

    {"Wank 1", "PAULNMAC", "wank_loop", 4.1, true, false, false, false, 0},
	{"Wank 2", "PAULNMAC", "wank_in", 4.1, false, false, false, false, 0},
	{"Wank 3", "PAULNMAC", "wank_out", 4.1, false, false, false, false, 0},

    {"Tidur 1", "CRACK", "crckdeth4", 4.1, false, false, false, true, 0},
	{"Tidur 2", "CRACK", "crckidle4", 4.1, false, false, false, true, 0},
    {"Tamparan", "BASEBALL", "Bat_M", 4.1, false, false, false, false, 0},

    {"Lompat", "DODGE", "Crush_Jump", 4.1, false, true, true, false, 0},

    {"Seks Oral 1", "BLOWJOBZ", "BJ_COUCH_LOOP_W", 4.1, true, false, false, false, 0},
	{"Seks Oral 2", "BLOWJOBZ", "BJ_COUCH_LOOP_P", 4.1, true, false, false, false, 0},
	{"Seks Oral 3", "BLOWJOBZ", "BJ_STAND_LOOP_W", 4.1, true, false, false, false, 0},
	{"Seks Oral 4", "BLOWJOBZ", "BJ_STAND_LOOP_P", 4.1, true, false, false, false, 0},

    {"Strips 1", "STRIP", "strip_A", 4.1, true, false, false, false, 0},
	{"Strips 1", "STRIP", "strip_B", 4.1, true, false, false, false, 0},
	{"Strips 1", "STRIP", "strip_C", 4.1, true, false, false, false, 0},
	{"Strips 1", "STRIP", "strip_D", 4.1, true, false, false, false, 0},
	{"Strips 1", "STRIP", "strip_E", 4.1, true, false, false, false, 0},
	{"Strips 1", "STRIP", "strip_F", 4.1, true, false, false, false, 0},
	{"Strips 1", "STRIP", "strip_G", 4.1, true, false, false, false, 0},

    {"Gsign 1", "GHANDS", "gsign1", 4.1, false, false, false, false, 0},
	{"Gsign 2", "GHANDS", "gsign1LH", 4.1, false, false, false, false, 0},
	{"Gsign 3", "GHANDS", "gsign2", 4.1, false, false, false, false, 0},
	{"Gsign 4", "GHANDS", "gsign2LH", 4.1, false, false, false, false, 0},
	{"Gsign 5", "GHANDS", "gsign3", 4.1, false, false, false, false, 0},
	{"Gsign 6", "GHANDS", "gsign3LH", 4.1, false, false, false, false, 0},
	{"Gsign 7", "GHANDS", "gsign4", 4.1, false, false, false, false, 0},
	{"Gsign 8", "GHANDS", "gsign4LH", 4.1, false, false, false, false, 0},
	{"Gsign 9", "GHANDS", "gsign5", 4.1, false, false, false, false, 0},
	{"Gsign 10", "GHANDS", "gsign5", 4.1, false, false, false, false, 0},
	{"Gsign 11", "GHANDS", "gsign5LH", 4.1, false, false, false, false, 0},
	{"Gsign 12", "GANGS", "Invite_No", 4.1, false, false, false, false, 0},
	{"Gsign 13", "GANGS", "Invite_Yes", 4.1, false, false, false, false, 0},
	{"Gsign 14", "GANGS", "prtial_gngtlkD", 4.1, false, false, false, false, 0},
	{"Gsign 15", "GANGS", "smkcig_prtl", 4.1, false, false, false, false, 0},

    {"Pisau 1", "KNIFE", "knife_1", 4.1, false, true, true, false, 0},
	{"Pisau 2", "KNIFE", "knife_2", 4.1, false, true, true, false, 0},
	{"Pisau 3", "KNIFE", "knife_3", 4.1, false, true, true, false, 0},
	{"Pisau 4", "KNIFE", "knife_4", 4.1, false, true, true, false, 0},
	{"Pisau 5", "KNIFE", "WEAPON_knifeidle", 4.1, true, false, false, false, 0},
	{"Pisau 6", "KNIFE", "KILL_Knife_Player", 4.1, false, false, false, false, 0},
	{"Pisau 7", "KNIFE", "KILL_Knife_Ped_Damage", 4.1, false, false, false, false, 0},
	{"Pisau 8", "KNIFE", "KILL_Knife_Ped_Die", 4.1, false, false, false, false, 0},

    {"Kantor 1", "INT_OFFICE", "OFF_Sit_Bored_Loop", 4.1, true, false, false, false, 0},
    {"Kantor 2", "INT_OFFICE", "OFF_Sit_Crash", 4.1, true, false, false, false, 0},
    {"Kantor 3", "INT_OFFICE", "OFF_Sit_Drink", 4.1, true, false, false, false, 0},
    {"Kantor 4", "INT_OFFICE", "OFF_Sit_Read", 4.1, true, false, false, false, 0},
    {"Kantor 5", "INT_OFFICE", "OFF_Sit_Type_Loop", 4.1, true, false, false, false, 0},
    {"Kantor 6", "INT_OFFICE", "OFF_Sit_Watch", 4.1, true, false, false, false, 0},

    {"Jalan Fat", "FAT", "FatWalk", 4.1, true, true, true, true, 1},
	{"Jalan Muscle", "MUSCULAR", "MuscleWalk", 4.1, true, true, true, true, 1},
	{"Jalan Armed", "PED", "WALK_armed", 4.1, true, true, true, true, 1},
	{"Jalan Civil", "PED", "WALK_civi", 4.1, true, true, true, true, 1},
	{"Jalan Gang 1", "PED", "WALK_gang1", 4.1, true, true, true, true, 1},
	{"Jalan Gang 2", "PED", "WALK_gang2", 4.1, true, true, true, true, 1},
	{"Jalan Player", "PED", "WALK_player", 4.1, true, true, true, true, 1},
	{"Jalan Old", "PED", "WALK_old", 4.1, true, true, true, true, 1},
	{"Jalan Wuzi", "PED", "WALK_wuzi", 4.1, true, true, true, true, 1},
	{"Jalan Busy", "PED", "WOMAN_walkbusy", 4.1, true, true, true, true, 1},
	{"Jalan Fat Old", "PED", "WOMAN_walkfatold", 4.1, true, true, true, true, 1},
	{"Jalan Normal", "PED", "WOMAN_walknorm", 4.1, true, true, true, true, 1},
	{"Jalan Sexy", "PED", "WOMAN_walksexy", 4.1, true, true, true, true, 1},
	{"Jalan Shop", "PED", "WOMAN_walkshop", 4.1, true, true, true, true, 1}
};

SyncAnimPages(playerid) {
    new ePage = animPage[playerid];
    new totalAnimDetails = sizeof(Anim::g_AnimDetails);
    new maxVisibleEmotes = 10;
    for(new i = 19; i < 29; i++) {
        if(i < maxVisibleEmotes && i < totalAnimDetails)
		{
            PlayerTextDrawShow(playerid, emoteList[playerid][i]);
        } else {
            PlayerTextDrawHide(playerid, emoteList[playerid][i]);
        }
    }
    PlayerTextDrawShow(playerid, emoteList[playerid][6]);
    PlayerTextDrawSetString(playerid, emoteList[playerid][6], va_return("%d / 18", ePage));
    return 1;
}
CMD:emotemenu(playerid, const params[])
{
    new i;
    if (isnull(params)) {
        for(i = 0; i < 35; i++) {
            if(i < 19 || i > 28) {
                //new totalAnimDetails = sizeof(Anim::g_AnimDetails);
                PlayerTextDrawShow(playerid, emoteList[playerid][i]);
                PlayerTextDrawSetString(playerid, emoteList[playerid][6], va_return("%d / 18", animPage[playerid]));
            } else {
                if(i - 19 < 10) {
                    PlayerTextDrawSetString(playerid, emoteList[playerid][i], Anim::g_AnimDetails[i - 19][Anim::e_AnimationName]);
                    PlayerTextDrawShow(playerid, emoteList[playerid][i]);
                }
            }
        }
        animPage[playerid] = 1;
        SelectTextDraw(playerid, -1);
    }
	else
	{
        if(!strcmp("x", params, true))
        {
            if(AnimationChecks(playerid))
            {
               // if(IsPlayerAttachedObjectSlotUsed(playerid, g_animPropIndex[playerid])) RemovePlayerAttachedObject(playerid, g_animPropIndex[playerid]);
                ClearAnimations(playerid);
                SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
            }
        }
  		else
		{
            for(new index = 0; index < sizeof(Anim::g_AnimDetails); index ++)
            {
                if(!strcmp(Anim::g_AnimDetails[index][Anim::e_AnimationName], params, true))
                {
                    ApplyAnimationEx(playerid, Anim::g_AnimDetails[index][Anim::e_AnimLib], Anim::g_AnimDetails[index][Anim::e_AnimName], Anim::g_AnimDetails[index][Anim::e_AnimDelta], Anim::g_AnimDetails[index][Anim::e_AnimLoop], Anim::g_AnimDetails[index][Anim::e_AnimLX], Anim::g_AnimDetails[index][Anim::e_AnimLY], Anim::g_AnimDetails[index][Anim::e_AnimFreeze], Anim::g_AnimDetails[index][Anim::e_AnimTime]);
                    return 1;
                }
            }
        }
    }
    return 1;
}
