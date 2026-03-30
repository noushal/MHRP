
new shotTime[MAX_PLAYERS];
new shot[MAX_PLAYERS];

hook OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
    // anti rapid fire
    if(weaponid != 38)
    {
        if((gettime() - shotTime[playerid]) < 1)
        {
            shot[playerid]++;
        }
        else
        {
            shot[playerid]=0;
        }
        if(shot[playerid] > 10)
        {
            format(Strcmd1, sizeof(Strcmd1), "{FFFFFF}Hello, {FF000E}%s\n\n{FFFFFF}You have been kicked for suspected: {FF000E}Rapid Fire\n\n{FFFFFF}Note: If this violation continues, the punishment will be more severe. If this is a mistake\nplease contact an Admin!",  AccountData[playerid][pName]);
            ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, "KCRP | Anti-Cheater", Strcmd1, "Okay", "");
            KickEx(playerid);
        }
        shotTime[playerid] = gettime();
    }

    return 1;
}

