#include <YSI\y_hooks>

new pBenangTimer[MAX_PLAYERS] = {-1, ...};
new pClothTimer[MAX_PLAYERS] = {-1, ...};
new pJahitTimer[MAX_PLAYERS] = {-1, ...};

enum E_STUFFTAILOR
{
    STREAMER_TAG_MAP_ICON:TailorIcon,
    STREAMER_TAG_AREA:TailorMakeBenang[4],
    STREAMER_TAG_AREA:TailorMakeKaC[7],
    STREAMER_TAG_OBJECT:TailorCircleObjects[11],
};
new PlayerTailorVars[MAX_PLAYERS][E_STUFFTAILOR];

stock LoadVarsTailor(playerid)
{
    UnloadVarsTailor(playerid);

    PlayerTailorVars[playerid][TailorIcon] = CreateDynamicMapIcon(2348.7112,-82.1600,26.3359, 45, -1, 0, 0, playerid, 9999.0, MAPICON_GLOBAL, -1, 1);

    PlayerTailorVars[playerid][TailorMakeBenang][0] = CreateDynamicSphere(1751.6447, -1565.7729, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeBenang][1] = CreateDynamicSphere(1761.4243, -1562.5488, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeBenang][2] = CreateDynamicSphere(1751.9197, -1557.2681, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeBenang][3] = CreateDynamicSphere(1761.2710, -1557.2679, 18.2049, 1.5, 0, 0, playerid);

    PlayerTailorVars[playerid][TailorMakeKaC][0] = CreateDynamicSphere(1754.3807, -1570.8796, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeKaC][1] = CreateDynamicSphere(1754.1602, -1567.4303, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeKaC][2] = CreateDynamicSphere(1753.6835, -1563.5588, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeKaC][3] = CreateDynamicSphere(1753.9628, -1560.1086, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeKaC][4] = CreateDynamicSphere(1758.3214, -1560.1091, 18.2049, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeKaC][5] = CreateDynamicSphere(1758.5267, -1563.5620, 18.2090, 1.5, 0, 0, playerid);
    PlayerTailorVars[playerid][TailorMakeKaC][6] = CreateDynamicSphere(1755.0879, -1570.8816, 18.2049, 1.5, 0, 0, playerid);

    PlayerTailorVars[playerid][TailorCircleObjects][0] = CreateDynamicObject(1317, 2366.586181, -81.458183, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
    SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][0], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][1] = CreateDynamicObject(1317, 2362.934814, -81.458183, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][1], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][2] = CreateDynamicObject(1317, 2370.116210, -81.458183, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][2], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][3] = CreateDynamicObject(1317, 2373.557861, -81.458183, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][3], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][4] = CreateDynamicObject(1317, 2377.117431, -81.458183, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][4], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][5] = CreateDynamicObject(1317, 2380.678710, -81.458183, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][5], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][6] = CreateDynamicObject(1317, 2384.329101, -81.458183, 25.174983, 0.000000, 0.000007, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][6], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][7] = CreateDynamicObject(1317, 2381.918457, -86.128189, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][7], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][8] = CreateDynamicObject(1317, 2377.718261, -86.128189, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][8], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][9] = CreateDynamicObject(1317, 2372.958007, -86.128189, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][9], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
	PlayerTailorVars[playerid][TailorCircleObjects][10] = CreateDynamicObject(1317, 2368.048095, -86.128189, 25.174983, 0.000000, 0.000000, 0.000000, 0, 0, playerid, 300.00, 300.00); 
	SetDynamicObjectMaterial(PlayerTailorVars[playerid][TailorCircleObjects][10], 0, 10765, "airportgnd_sfse", "white", 0xA5FA6D95);
}

stock UnloadVarsTailor(playerid)
{
    if(IsValidDynamicMapIcon(PlayerTailorVars[playerid][TailorIcon]))
        DestroyDynamicMapIcon(PlayerTailorVars[playerid][TailorIcon]);
    PlayerTailorVars[playerid][TailorIcon] = STREAMER_TAG_MAP_ICON: INVALID_STREAMER_ID;

    for(new i = 0; i < 4; i ++) {
        if(IsValidDynamicArea(PlayerTailorVars[playerid][TailorMakeBenang][i]))
            DestroyDynamicArea(PlayerTailorVars[playerid][TailorMakeBenang][i]);
        PlayerTailorVars[playerid][TailorMakeBenang][i] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    }

    for(new i = 0; i < 7; i ++) {
        if(IsValidDynamicArea(PlayerTailorVars[playerid][TailorMakeKaC][i]))
            DestroyDynamicArea(PlayerTailorVars[playerid][TailorMakeKaC][i]);
        PlayerTailorVars[playerid][TailorMakeKaC][i] = STREAMER_TAG_AREA: INVALID_STREAMER_ID;
    }

    for(new i = 0; i < 11; i ++) {
        if(IsValidDynamicObject(PlayerTailorVars[playerid][TailorCircleObjects][i]))
            DestroyDynamicObject(PlayerTailorVars[playerid][TailorCircleObjects][i]);
        PlayerTailorVars[playerid][TailorCircleObjects][i] = STREAMER_TAG_OBJECT: INVALID_STREAMER_ID;
    }
}

hook OnPlayerConnect(playerid)
{
    pBenangTimer[playerid] = -1;
    pClothTimer[playerid] = -1;
    pJahitTimer[playerid] = -1;
    return 1;
}

stock TailorBenang_Area(playerid)
{
    for(new i = 0; i < 4; i ++) {
        if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorMakeBenang][i]))
            return 1;
    }
    return 0;
}

stock TailorKaC_Area(playerid)
{
    for(new i = 0; i < 7; i ++) {
        if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorMakeKaC][i]))
            return 1;
    }
    return 0;
}

hook OnPlayerEnterDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pJob] == JOB_TAILOR)
    {
        for(new i = 0; i < 4; i ++) {
            if(areaid == PlayerTailorVars[playerid][TailorMakeBenang][i]) {
                ShowKey(playerid, "Make Thread", "Y");
            }
        }

        for(new i = 0; i < 7; i ++) {
            if(areaid == PlayerTailorVars[playerid][TailorMakeKaC][i]) {
                ShowKey(playerid, "Process Material", "Y");
            }
        }
    }
    return 1;
}

hook OnPlayerLeaveDynArea(playerid, STREAMER_TAG_AREA:areaid)
{
    if(AccountData[playerid][pJob] == JOB_TAILOR)
    {
        for(new i = 0; i < 4; i ++) {
            if(areaid == PlayerTailorVars[playerid][TailorMakeBenang][i]) {
                HideShortKey(playerid);
            }
        }

        for(new i = 0; i < 7; i ++) {
            if(areaid == PlayerTailorVars[playerid][TailorMakeKaC][i]) {
                HideShortKey(playerid);
            }
        }
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(TailorBenang_Area(playerid))
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            if(AccountData[playerid][pJob] != JOB_TAILOR) return false;

            AccountData[playerid][ActivityTime] = 1;
            pBenangTimer[playerid] = SetTimerEx("CollectBenang", 1000, true, "d", playerid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "PROCESSING THREAD");
            ShowProgressBar(playerid);
            ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
        }

        if(TailorKaC_Area(playerid))
        {
            if(IsPlayerInjured(playerid)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are unconscious!");
            if(AccountData[playerid][pJob] != JOB_TAILOR) return false;

            Dialog_Show(playerid, DialogOlahTailor, DIALOG_STYLE_TABLIST_HEADERS, "Process Material -"MHRP" Mallu Hub Roleplay",
            "Material\tRequirement\
            \nCloth\t1 Thread\
            \n"LIGHTGREY"Clothes\t1 Cloth", "Process", "Cancel");
        }
    }
    return 1;
}

Dialog:DialogOlahTailor(playerid, response, listitem, inputtext[])
{
    if(!response) return false;
    if(AccountData[playerid][pJob] != JOB_TAILOR) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not a tailor!");
    switch(listitem)
    {
        case 0:// 
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");
            
            AccountData[playerid][ActivityTime] = 1;
            pClothTimer[playerid] = SetTimerEx("CollectCloth", 1000, true, "d", playerid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MAKING CLOTH");
            ShowProgressBar(playerid);
            ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);   
        }
        case 1:// 
        {
            if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "You are currently busy, please wait!");

            AccountData[playerid][ActivityTime] = 1;
            pJahitTimer[playerid] = SetTimerEx("CollectPakaian", 1000, true, "d", playerid);
            PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MAKING CLOTHES");
            ShowProgressBar(playerid);
            ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);  
        }
    }
    return 1;
}

// hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
// {
//     if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
//     {
//         if(AccountData[playerid][pJob] == JOB_TAILOR)
//         {
//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorBenang1]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pBenangTimer[playerid] = SetTimerEx("OlahBenang1", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENGOLAH BENANG");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorBenang2]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pBenangTimer[playerid] = SetTimerEx("OlahBenang2", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENGOLAH BENANG");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorBenang3]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pBenangTimer[playerid] = SetTimerEx("OlahBenang3", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENGOLAH BENANG");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorCloth1]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pClothTimer[playerid] = SetTimerEx("BuatCloth1", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MEMBUAT Cloth");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorCloth2]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pClothTimer[playerid] = SetTimerEx("BuatCloth2", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MEMBUAT Cloth");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorCloth3]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pClothTimer[playerid] = SetTimerEx("BuatCloth3", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MEMBUAT Cloth");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorJahit1]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pJahitTimer[playerid] = SetTimerEx("JahitClothes1", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENJAHIT");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorJahit2]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pJahitTimer[playerid] = SetTimerEx("JahitClothes2", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENJAHIT");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }

//             if(IsPlayerInDynamicArea(playerid, PlayerTailorVars[playerid][TailorJahit3]))
//             {
//                 if(AccountData[playerid][ActivityTime] != 0) return ShowTDN(playerid, NOTIFICATION_WARNING, "Anda sedang melakukan sesuatu, harap tunggu!");
//                 if(AccountData[playerid][pInjured]) return 0;

//                 AccountData[playerid][ActivityTime] = 1;
//                 pJahitTimer[playerid] = SetTimerEx("JahitClothes3", 1000, true, "d", playerid);
//                 PlayerTextDrawSetString(playerid, Nama_Progressbar[playerid], "MENJAHIT");
//                 ShowProgressBar(playerid);
//                 ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
//             }
//         }
//     }
//     return 1;
// }
