#include <YSI_Coding\y_hooks>

new ShowroomIndex_ID[MAX_PLAYERS] = 0,
    ShowroomBuyType[MAX_PLAYERS];

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys & KEY_YES && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
    {
        if(!AccountData[playerid][pInjured])
		{
            if(IsValidDynamicCP(CarDealerCP) && IsPlayerInDynamicCP(playerid, CarDealerCP))
            {
                AccountData[playerid][pTempValue2] = -1;

                Dialog_Show(playerid, "CardealerCatalog", DIALOG_STYLE_LIST, ""KCRP"KCRP "WHITE"- Cardealer",
                "Light Truck & Vans\n\
                "GRAY"Heavy Truck\n\
                SUV & Wagon\n\
                "GRAY"Motorcycle & Bike\n\
                Lowriders\n\
                "GRAY"2 Doors & Compact\n\
                4 Doors & Luxury", "Select", "Cancel");
            }
        }
    }
    return 1;
}

Dialog:CardealerCatalog(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowTDN(playerid, NOTIFICATION_INFO, "You have canceled the selection!");

    switch(listitem)
    {
        case 0: //truk ringan
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Light_Truck)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Light_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Light_Truck[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Light_Truck[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(Light_Truck[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);

            ////putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
        case 1: //truk Weight
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Heavy_Truck)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Heavy_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Heavy_Truck[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Heavy_Truck[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(Heavy_Truck[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);

            //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
        case 2: //SUV
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(SUVWagon)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(SUVWagon[ShowroomIndex_ID[playerid]][0]), FormatMoney(SUVWagon[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(SUVWagon[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(SUVWagon[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);

            //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
        case 3: //motor
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Motorbike)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Motorbike[ShowroomIndex_ID[playerid]][0]), FormatMoney(Motorbike[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Motorbike[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(Motorbike[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);
            //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
        case 4: //lowrider
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Lowriders)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Lowriders[ShowroomIndex_ID[playerid]][0]), FormatMoney(Lowriders[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Lowriders[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(Lowriders[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);
            //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
        case 5: //2 door
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(TwoDoor_Compact)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0]), FormatMoney(TwoDoor_Compact[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);

            //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
        case 6: //4 door
        {
            ShowroomIndex_ID[playerid] = 0;
            ShowroomBuyType[playerid] = listitem;

            TogglePlayerControllable(playerid, false);

            ShowCarDealerTD(playerid);
            SelectTextDraw(playerid, 0xff91a4cc);

            SetPlayerVirtualWorld(playerid, playerid+1);

            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(FourDoor_Luxury)));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0]), FormatMoney(FourDoor_Luxury[ShowroomIndex_ID[playerid]][1])));
            PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0])));

            ShowroomVeh[playerid] = CreateVehicle(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
            SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
   			SwitchVehicleEngine(ShowroomVeh[playerid], false);
   			SwitchVehicleDoors(ShowroomVeh[playerid], false);
            //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

            SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
            SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
        }
    }
    return 1;
}

hook OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    if(clickedid == CarDealerTD[0]) //prev
    {
        PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);

        if(ShowroomIndex_ID[playerid] > 0)
            ShowroomIndex_ID[playerid]--;

        //EnteringVehID[playerid]= INVALID_VEHICLE_ID;
        DestroyVehicle(ShowroomVeh[playerid]);

        AccountData[playerid][pTempValue2] = 1;

        switch(ShowroomBuyType[playerid])
        {
            case 0: //Light Truck
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Light_Truck)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Light_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Light_Truck[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Light_Truck[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Light_Truck[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 1: //Heavy Truck
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Heavy_Truck)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Heavy_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Heavy_Truck[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Heavy_Truck[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Heavy_Truck[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 2: //SUV
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(SUVWagon)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(SUVWagon[ShowroomIndex_ID[playerid]][0]), FormatMoney(SUVWagon[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(SUVWagon[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(SUVWagon[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 3: //motor
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Motorbike)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Motorbike[ShowroomIndex_ID[playerid]][0]), FormatMoney(Motorbike[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Motorbike[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Motorbike[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);
                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 4: //lowrider
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Lowriders)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Lowriders[ShowroomIndex_ID[playerid]][0]), FormatMoney(Lowriders[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Lowriders[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Lowriders[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 5: //2 door
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(TwoDoor_Compact)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0]), FormatMoney(TwoDoor_Compact[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 6: //4 door
            {
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(FourDoor_Luxury)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0]), FormatMoney(FourDoor_Luxury[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);
                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
        }
    }
    else if(clickedid == CarDealerTD[5]) //next
    {
        PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);

        //EnteringVehID[playerid]= INVALID_VEHICLE_ID;
        DestroyVehicle(ShowroomVeh[playerid]);

        AccountData[playerid][pTempValue2] = 1;

        switch(ShowroomBuyType[playerid])
        {
            case 0: //Light Truck
            {
                if(ShowroomIndex_ID[playerid] < sizeof(Light_Truck) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Light_Truck)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Light_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Light_Truck[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Light_Truck[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Light_Truck[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);

                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 1: //Heavy Truck
            {
                if(ShowroomIndex_ID[playerid] < sizeof(Heavy_Truck) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Heavy_Truck)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Heavy_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Heavy_Truck[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Heavy_Truck[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Heavy_Truck[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);

                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 2: //SUV
            {
                if(ShowroomIndex_ID[playerid] < sizeof(SUVWagon) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(SUVWagon)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(SUVWagon[ShowroomIndex_ID[playerid]][0]), FormatMoney(SUVWagon[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(SUVWagon[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(SUVWagon[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
               	SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);

                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 3: //motor
            {
                if(ShowroomIndex_ID[playerid] < sizeof(Motorbike) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Motorbike)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Motorbike[ShowroomIndex_ID[playerid]][0]), FormatMoney(Motorbike[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Motorbike[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Motorbike[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);

                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 4: //lowrider
            {
                if(ShowroomIndex_ID[playerid] < sizeof(Lowriders) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(Lowriders)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(Lowriders[ShowroomIndex_ID[playerid]][0]), FormatMoney(Lowriders[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(Lowriders[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(Lowriders[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);

                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 5: //2 door
            {
                if(ShowroomIndex_ID[playerid] < sizeof(TwoDoor_Compact) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(TwoDoor_Compact)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0]), FormatMoney(TwoDoor_Compact[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
                SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);
                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
            case 6: //4 door
            {
                if(ShowroomIndex_ID[playerid] < sizeof(FourDoor_Luxury) - 1)
                    ShowroomIndex_ID[playerid]++;

                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][0], sprintf("%02d/%02d", ShowroomIndex_ID[playerid] + 1, sizeof(FourDoor_Luxury)));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][1], sprintf("%s - $%s", GetVehicleModelName(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0]), FormatMoney(FourDoor_Luxury[ShowroomIndex_ID[playerid]][1])));
                PlayerTextDrawSetString(playerid, CarDealerPTD[playerid][2], sprintf("%d Kg Trunk Capacity", GetVehicleWeight(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0])));

                ShowroomVeh[playerid] = CreateVehicle(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0], 378.8723,-1330.8447,15.4398,301.4344, 1, 1, 60000, false);
    			SetVehicleVirtualWorld(ShowroomVeh[playerid], playerid+1);
    			SetValidVehicleHealth(ShowroomVeh[playerid], 1000.0);
                SwitchVehicleEngine(ShowroomVeh[playerid], false);
                SwitchVehicleDoors(ShowroomVeh[playerid], false);

                //putplayerinVehicle(playerid, ShowroomVeh[playerid], 0);

                SetPlayerCameraPos(playerid,387.067169,-1320.811645,17.537054);
                SetPlayerCameraLookAt(playerid,381.067199,-1330.242065,14.817038);
            }
        }
    }
    else if(clickedid == CarDealerTD[24]) //Cancel
    {
        ShowroomIndex_ID[playerid] = 0;
        ShowroomBuyType[playerid] = -1;

        Streamer_Update(playerid, -1);

        SetPlayerPositionEx(playerid, 385.2523,-1326.3335,14.8170,250.5686);
        SetPlayerVirtualWorldEx(playerid, 0);
        SetPlayerInteriorEx(playerid, 0);
        SetCameraBehindPlayer(playerid);
        HideCarDealerTD(playerid);
        CancelSelectTextDraw(playerid);
        DestroyVehicle(ShowroomVeh[playerid]);
    }
    else if(clickedid == CarDealerTD[20]) //PURPLE
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 136, 136);
            AccountData[playerid][pTempValue2] = 136;
        }
    }
    else if(clickedid == CarDealerTD[19]) //GRAY
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 24, 24);
            AccountData[playerid][pTempValue2] = 24;
        }
    }
    else if(clickedid == CarDealerTD[18]) //BLACK
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 0, 0);
            AccountData[playerid][pTempValue2] = 0;
        }
    }
    else if(clickedid == CarDealerTD[17]) //WHITE
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 1, 1);
            AccountData[playerid][pTempValue2] = 1;
        }

    }
    else if(clickedid == CarDealerTD[16]) //cyan
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 163, 163);
            AccountData[playerid][pTempValue2] = 163;
        }
    }
    else if(clickedid == CarDealerTD[15]) //BLUE
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 79, 79);
            AccountData[playerid][pTempValue2] = 79;
        }
    }
    else if(clickedid == CarDealerTD[14]) //GREEN
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 229, 229);
            AccountData[playerid][pTempValue2] = 229;
        }

    }
    else if(clickedid == CarDealerTD[13]) //YELLOW
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 6, 6);
            AccountData[playerid][pTempValue2] = 6;
        }
    }
    else if(clickedid == CarDealerTD[12]) //RED
    {
        if(Iter_Contains(Vehicle, ShowroomVeh[playerid]))
        {
            ChangeVehicleColor(ShowroomVeh[playerid], 3, 3);
            AccountData[playerid][pTempValue2] = 3;
        }

    }
    else if(clickedid == CarDealerTD[21]) //Buy
    {
        new counting = 0;

        foreach(new v : PvtVehicles)
        {
            if(PlayerVehicle[v][pVehOwnerID] == AccountData[playerid][pID])
                counting++;
        }

        if(counting >= GetPlayerVehicleLimit(playerid))
            return ShowTDN(playerid, NOTIFICATION_ERROR, "Your personal vehicle slot is full!");

        new color1 = AccountData[playerid][pTempValue2],
            color2 = AccountData[playerid][pTempValue2];

        switch(ShowroomBuyType[playerid])
        {
            case 0: //Light Truck
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < Light_Truck[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "You don't have enough money!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, Light_Truck[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, Light_Truck[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, Light_Truck[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(Light_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Light_Truck[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, Light_Truck[ShowroomIndex_ID[playerid]][1]);
            }
            case 1: //Heavy Truck
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < Heavy_Truck[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Money anda No cukup!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, Heavy_Truck[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, Heavy_Truck[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, Heavy_Truck[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(Heavy_Truck[ShowroomIndex_ID[playerid]][0]), FormatMoney(Heavy_Truck[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, Heavy_Truck[ShowroomIndex_ID[playerid]][1]);
            }
            case 2: //SUV
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < SUVWagon[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Money anda No cukup!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, SUVWagon[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, SUVWagon[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, SUVWagon[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(SUVWagon[ShowroomIndex_ID[playerid]][0]), FormatMoney(SUVWagon[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, SUVWagon[ShowroomIndex_ID[playerid]][1]);
            }
            case 3: //motor
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < Motorbike[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Money anda No cukup!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, Motorbike[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, Motorbike[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, Motorbike[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(Motorbike[ShowroomIndex_ID[playerid]][0]), FormatMoney(Motorbike[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, Motorbike[ShowroomIndex_ID[playerid]][1]);
            }
            case 4: //lowrider
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < Lowriders[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Money anda No cukup!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, Lowriders[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, Lowriders[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, Lowriders[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(Lowriders[ShowroomIndex_ID[playerid]][0]), FormatMoney(Lowriders[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, Lowriders[ShowroomIndex_ID[playerid]][1]);
            }
            case 5: //2 door
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < TwoDoor_Compact[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Money anda No cukup!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, TwoDoor_Compact[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, TwoDoor_Compact[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, TwoDoor_Compact[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(TwoDoor_Compact[ShowroomIndex_ID[playerid]][0]), FormatMoney(TwoDoor_Compact[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, TwoDoor_Compact[ShowroomIndex_ID[playerid]][1]);
            }
            case 6: //4 door
            {
                if(!TempFreeCar[playerid] && AccountData[playerid][pMoney] < FourDoor_Luxury[ShowroomIndex_ID[playerid]][1]) return ShowTDN(playerid, NOTIFICATION_ERROR, "Money anda No cukup!");

                if(!TempFreeCar[playerid])
                    TakePlayerMoneyEx(playerid, FourDoor_Luxury[ShowroomIndex_ID[playerid]][1]);
                ShowroomVehicle_Create(playerid, FourDoor_Luxury[ShowroomIndex_ID[playerid]][0], 371.4002,-1338.3128,14.3725,211.7149, color1, color2, FourDoor_Luxury[ShowroomIndex_ID[playerid]][1]);
                static shstr[128];
                format(shstr, sizeof(shstr), "Bought vehicle %s for %s", GetVehicleModelName(FourDoor_Luxury[ShowroomIndex_ID[playerid]][0]), FormatMoney(FourDoor_Luxury[ShowroomIndex_ID[playerid]][1]));
                AddPMoneyLog(AccountData[playerid][pName], AccountData[playerid][pUCP], shstr, FourDoor_Luxury[ShowroomIndex_ID[playerid]][1]);
                //VehicleBuy_Create(playerid, FourDoor_Luxury[ShowroomIndex_ID[playerid]][0], FourDoor_Luxury[ShowroomIndex_ID[playerid]][1], 399.8399,-1319.8287,15.2959,211.4821, color1, color2, 0, 0);
            }
        }
        ShowroomIndex_ID[playerid] = 0;
        ShowroomBuyType[playerid] = -1;

        AccountData[playerid][pInDoor] = -1;
        AccountData[playerid][pInHouse] = -1;
        AccountData[playerid][pInBiz] = -1;
        AccountData[playerid][pInRusun] = -1;
        //AccountData[playerid][pInwarehouse] = -1;

        Streamer_Update(playerid, -1);

        SetPlayerPositionEx(playerid, 371.4002,-1338.3128,14.3725,211.7149, 1500);
        SetPlayerVirtualWorldEx(playerid, 0);
        SetPlayerInteriorEx(playerid, 0);
        SetCameraBehindPlayer(playerid);
        HideCarDealerTD(playerid);
        CancelSelectTextDraw(playerid);

        AccountData[playerid][pTempValue2] = -1;
        TempFreeCar[playerid] = false;

        //new jjja[128];
        //mysql_format(g_SQL, jjja, sizeof(jjja), "UPDATE `player_ucp` SET `FreeCar` = '0' WHERE `UCP` = '%e'", AccountData[playerid][pUCP]);
        //mysql_pquery(g_SQL, jjja);
    }
    return 1;
}
ShowCarDealerTD(playerid)
{
    for(new x; x < 27; x++)
    {
        TextDrawShowForPlayer(playerid, CarDealerTD[x]);
    }
    PlayerTextDrawShow(playerid, CarDealerPTD[playerid][0]);
    PlayerTextDrawShow(playerid, CarDealerPTD[playerid][1]);
    PlayerTextDrawShow(playerid, CarDealerPTD[playerid][2]);
}

HideCarDealerTD(playerid)
{
    for(new x; x < 27; x++)
    {
        TextDrawHideForPlayer(playerid, CarDealerTD[x]);
    }
    PlayerTextDrawHide(playerid, CarDealerPTD[playerid][0]);
    PlayerTextDrawHide(playerid, CarDealerPTD[playerid][1]);
    PlayerTextDrawHide(playerid, CarDealerPTD[playerid][2]);
}

GetVehicleWeight(vmodel)
{
    new weight;
    for(new x; x < sizeof(VehicleSpec); x++)
    {
        if(VehicleSpec[x][Model] == vmodel)
        {
            weight = VehicleSpec[x][BaggageWeight];
            return weight;
        }
    }
    return weight;
}
