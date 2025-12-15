new RandomMSG[18][] =
{
    "{FBFF00}Tips:{FFFFFF} Don't forget to drink, so your character's stamina doesn't drop!",
    "{FBFF00}Tips:{FFFFFF} Don't forget to pray when you play roleplay",
    "{FBFF00}Admin:{FFFFFF} If you tear my heart, there's only MHRP RP inside",
    "{FBFF00}Admin:{FFFFFF} Make yourselves at home in this city, don't move to another city ;)",
    "{FBFF00}Admin:{FFFFFF} Let's create content about this city and make it as interesting as possible",
    "{FBFF00}Admin:{FFFFFF} Whether it's dark RP or mommy-daddy RP, it's all still part of the roleplay you create",
    "{FBFF00}Admin:{FFFFFF} Alhamdulillah, thank God for the simple blessings given today",
    "{FBFF00}Tips:{FFFFFF} Use roleplay drive when driving!",
    "{FBFF00}Tips:{FFFFFF} Message for today: Don't be extravagant buying expensive cars, save up for business!",
    "{FBFF00}Tips:{FFFFFF} Don't use {FFD700}/ask {FFFFFF}to report something because that's for asking questions!",
    "{FBFF00}Tips:{FFFFFF} Use the command {FFD700}/admins {FFFFFF}to see admin on duty",
    "{FBFF00}Tips:{FFFFFF} Make your roleplay as interesting as possible!",
    "{FBFF00}Tips:{FFFFFF} Always exercise to keep your body healthy!",
    "{FBFF00}Tips:{FFFFFF} Call a mechanic if your vehicle is damaged!",
    "{FBFF00}Tips:{FFFFFF} Call a medic if your friend is in a coma!",
    "{FBFF00}Tips:{FFFFFF} Call a taxi if you need one!",
    "{FBFF00}Tips:{FFFFFF} If you are stressed, please go to the carnival, which is near the old market!",
    "{FBFF00}Tips:{FFFFFF} If you want to donate, please check {E5FF00}MHRP's {FFFFFF}Discord!"
};

stock RandomSendMSG()
{
    new randMSG = random(sizeof(RandomMSG));
    SendClientMessageToAll(X11_TOMATO, RandomMSG[randMSG]);
}

hook OnGameModeInit()
{
    SetTimer("RandomSendMSG", 210000, true);
    return 1;
}
