#include <YSI\y_hooks>

hook OnGameModeInit()
{
    CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" MHRP Government", -1, 1480.9910, -1803.2869, 13.6628, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    // CreateDynamic3DTextLabel(""GREEN"[Y]"WHITE" Create ID Card", -1, 1376.7292, 1573.6344, 17.0003, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
    return 1;
}

Dialog:DISNAKER_MENU(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(!IsPlayerInRangeOfPoint(playerid, 2.0, 1480.9910, -1803.2869, 13.6628)) return ShowTDN(playerid, NOTIFICATION_ERROR, "You are not in the employment office area!");
        switch(listitem)
        {
            case 0: // Get Job
            {
                /*new string[666], countpenambang, countpenebang, countbus, countayam, countpenjahit, countminyak, countnelayan, countpemerah, countpetani, countkargo, countrecycler,countmixers;
                foreach(new i : Player) 
                {
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_MINER) {
                        countpenambang++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_LUMBERJACK) {
                        countpenebang++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_BUS) {
                        countbus++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_BUTCHER) {
                        countayam++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_TAILOR) {
                        countpenjahit++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_OILMAN) {
                        countminyak++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_FISHERMAN) {
                        countnelayan++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_MILKER) {
                        countpemerah++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_FARMER) {
                        countpetani++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_KARGO) {
                        countkargo++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_RECYCLER) {
                        countrecycler++;
                    }
                    if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_DRIVER_MIXERS) {
                        countmixers++;
                    }
                }
                format(string, sizeof(string), "Job\tPeWork\
                \nPenambang\t"YELLOW"%d Orang\
                \n"GRAY"Tukang Kayu\t"YELLOW"%d Orang\
                \nSupir Bus\t"YELLOW"%d Orang\
                \n"GRAY"Tukang Ayam\t"YELLOW"%d Orang\
                \nTukang Jahit\t"YELLOW"%d Orang\
                \n"GRAY"Tukang Minyak\t"YELLOW"%d Orang\
                \nNelayan\t"YELLOW"%d Orang\
                \n"GRAY"Pemerah Susu\t"YELLOW"%d Orang\
                \nPetani\t"YELLOW"%d Orang\
                \n"GRAY"Kargo\t"YELLOW"%d Orang\
                \nRecycler/Pendaur Ulang\t"YELLOW"%d Orang\
                \nDriver Mixer\t"YELLOW"%d Orang",
                countpenambang, 
                countpenebang, 
                countbus, 
                countayam, 
                countpenjahit, 
                countminyak, 
                countnelayan, 
                countpemerah, 
                countpetani, 
                countkargo, 
                countrecycler,
				countmixers);
                ShowPlayerDialog(playerid, DIALOG_DISNAKER, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Disnaker", string, "Select", "Cancel");*/
                forex(i, 69)
                {
                    PlayerTextDrawShow(playerid, JoinJobTD[playerid][i]);
                    SelectTextDraw(playerid, COLOR_LOGS);
                }
            }
            case 1: // Create ID Card
            {
                if(AccountData[playerid][Ktp]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You already have an ID card!");
                if(AccountData[playerid][pMoney] < 1500) return ShowTDN(playerid, NOTIFICATION_ERROR, "You need $1500 to create an ID card!");
                
                new count = 0;
                foreach(new i : Player) if(IsPlayerConnected(i))
                {
                    if(AccountData[i][pDutyPemerintah]) count++;
                }
                if(count >= 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "Cannot create an ID card automatically if there is a Government official in the city!"); 
                
                AccountData[playerid][Ktp] = 1;
                TakePlayerMoneyEx(playerid, 1500);
                ShowTDN(playerid, NOTIFICATION_SUKSES, "Successfully created ID card!");
            }
        }
    }
    else Info(playerid, "You have cancelled the selection");
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(IsPlayerInRangeOfPoint(playerid, 2.0, 1480.9910, -1803.2869, 13.6628))
        {
            Dialog_Show(playerid, DISNAKER_MENU, DIALOG_STYLE_LIST, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Government Menu",
            "Get Job\n"GRAY"Create ID Card", "Select", "Cancel");
        }
        /*if(IsPlayerInRangeOfPoint(playerid, 2.0, 1376.7292, 1573.6344, 17.0003))
        {
            if(AccountData[playerid][Ktp]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda sudah memiliki KTP!");
            if(AccountData[playerid][pMoney] < 1000) return ShowTDN(playerid, NOTIFICATION_ERROR, "Anda membutuhkan $1000 untuk membuat KTP!");
            
            new count = 0;
            foreach(new i : Player) if(IsPlayerConnected(i))
            {
                if(AccountData[i][pDutyPemerintah]) count++;
            }
            if(count >= 1) return ShowTDN(playerid, NOTIFICATION_ERROR, "No dapat membuat KTP otomatis jika ada Pemerintah di kota!"); 
            
            AccountData[playerid][Ktp] = 1;
            TakePlayerMoneyEx(playerid, 1000);
            ShowTDN(playerid, NOTIFICATION_SUKSES, "Berhasil membuat KTP!");
        }

		if(IsPlayerInRangeOfPoint(playerid, 2.0, 1376.6630, 1576.5830, 17.0003))
		{	
			new string[666], countpenambang, countpenebang, countbus, countayam, countpenjahit, countminyak, countnelayan, countpemerah, countpetani, countkargo, countrecycler;
            foreach(new i : Player) {
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_MINER) {
                    countpenambang++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_LUMBERJACK) {
                    countpenebang++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_BUS) {
                    countbus++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_BUTCHER) {
                    countayam++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_TAILOR) {
                    countpenjahit++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_OILMAN) {
                    countminyak++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_FISHERMAN) {
                    countnelayan++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_MILKER) {
                    countpemerah++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_FARMER) {
                    countpetani++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_KARGO) {
                    countkargo++;
                }
                if(IsPlayerConnected(i) && GetPlayerJob(i) == JOB_RECYCLER) {
                    countrecycler++;
                }
            }
            format(string, sizeof(string), "Job\tPeWork\
            \nPenambang\t"YELLOW"%d Orang\
            \n"GRAY"Tukang Kayu\t"YELLOW"%d Orang\
            \nSupir Bus\t"YELLOW"%d Orang\
            \n"GRAY"Tukang Ayam\t"YELLOW"%d Orang\
            \nTukang Jahit\t"YELLOW"%d Orang\
            \n"GRAY"Tukang Minyak\t"YELLOW"%d Orang\
            \nNelayan\t"YELLOW"%d Orang\
            \n"GRAY"Pemerah Susu\t"YELLOW"%d Orang\
            \nPetani\t"YELLOW"%d Orang\
            \n"GRAY"Kargo\t"YELLOW"%d Orang\
            \nRecycler/Pendaur Ulang\t"YELLOW"%d Orang", 
            countpenambang, 
            countpenebang, 
            countbus, 
            countayam, 
            countpenjahit, 
            countminyak, 
            countnelayan, 
            countpemerah, 
            countpetani, 
            countkargo, 
            countrecycler);
            ShowPlayerDialog(playerid, DIALOG_DISNAKER, DIALOG_STYLE_TABLIST_HEADERS, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Disnaker", string, "Select", "Cancel");
		}*/
    }
    return 1;
}
hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch(dialogid)
    {
        case DIALOG_DISNAKER:
        {
            /*if(!response) return 1; // This is a comment, not user-facing text.
            switch(listitem)
            {
                case 0:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_MINER;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Penambang!");
                    MinerJobStuffs(playerid);
                }
                case 1:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_LUMBERJACK;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Tukang Kayu!");
                    LoadVarsLumber(playerid);
                    
                }
                case 2:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_BUS;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Supir Bus!");
                    LoadVarsBus(playerid);
                }
                case 3:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_BUTCHER;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Tukang Ayam!");
                    LoadVarsButcher(playerid);
                }
                case 4:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_TAILOR;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Tukang Jahit!");
                    LoadVarsTailor(playerid);
                }
                case 5:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_OILMAN;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Tukang Minyak!");
                    LoadVarsOilman(playerid);
                }
                case 6:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_FISHERMAN;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Nelayan!");
                    LoadVarsFisherman(playerid);
                }
                case 7:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_MILKER;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Pemerah Susu!");
                    LoadVarsMilker(playerid);
                }
                case 8:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_FARMER;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Petani!");
                    LoadVarsFarmer(playerid);
                }
                case 9:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_KARGO;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan Kargo!");
                    LoadVarsKargo(playerid);
                }
                case 10:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_RECYCLER;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Recycler!");
                    LoadVarsDaur(playerid);
                }
                case 11:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_DRIVER_MIXERS;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Driver Mixer!");
                }
                case 12:// // This is a comment, not user-facing text.
                {
                    UnloadVarsPlayerJob(playerid);
                    AccountData[playerid][pJob] = JOB_NONE;
                    ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil menjadi seorang Pengangguran!");
                }
                case 13:// // This is a comment, not user-facing text.
                {
                    ShowTDN(playerid, NOTIFICATION_WARNING, "Sedang dalam perbaikan!");
                    // UnloadVarsPlayerJob(playerid);
                    // AccountData[playerid][pJob] = JOB_TRASHMASTER;
                    // ShowTDN(playerid, NOTIFICATION_SUKSES, "Anda berhasil mengambil peWorkan menjadi seorang Tukang Sampah!");
                    // LoadVarsTrashmaster(playerid);
                }
            }*/
        }
    }
    return 1;
}
