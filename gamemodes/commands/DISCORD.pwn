new TempDiscordName[DCC_USERNAME_SIZE];

forward DCC_DM(str[]);
public DCC_DM(str[])
{
    new DCC_Channel:PM;
	PM = DCC_GetCreatedPrivateChannel();
	DCC_SendChannelMessage(PM, str);
	return 1;
}
forward DCC_DM_EMBED(str[], pin, id[]);
public DCC_DM_EMBED(str[], pin, id[])
{
	new DCC_Channel: PM, query[255];
	PM = DCC_GetCreatedPrivateChannel();
	new DCC_Embed:embed = DCC_CreateEmbed(.title="KCRP ROLEPLAY", .image_url="https://media.discordapp.net/attachments/1159376834337701941/1160296311287988325/A4.png?ex=65342525&is=6521b025&hm=287210874fb4c4797d73e750d1c9da1d9a8c39f9873617d5f1a38e56127a2c9b&=&width=607&height=607", .footer_text = "KCRP Roleplay Ticket Notification");

	new shstr[1218];
	format(shstr, sizeof(shstr), "Dear, %s.\
	\n\nPlease be advised, the Ticket has been successfully retrieved.\
	\nUse the UCP to log in to the server!\
	\nEnter the City immediately **(login in-game)** and enter the verification code below!\
	\n\n** UCP: **\
	\n```%s```\
	\n** Verification Code: **\
	\n```%d```\
	\n** IP Server: **\
	\n```PRIVATE:7777```", TempDiscordName, str, pin);

	DCC_SetEmbedDescription(embed, shstr);
	DCC_SetEmbedColor(embed, 0xf0635e);

	DCC_SendChannelEmbedMessage(PM, embed);

	mysql_format(g_SQL, query, sizeof query, "INSERT INTO `player_characters` (`Char_Name`, `Char_VerifyCode`, `Char_DiscordID`) VALUES ('%e', '%d', '%e')", str, pin, id);
	mysql_tquery(g_SQL, query);
	return 1;
}

forward DCC_DM_LUPAPW(pin, id[]);
public DCC_DM_LUPAPW(pin, id[])
{
	new DCC_Channel:PM;
	PM = DCC_GetCreatedPrivateChannel();

	new DCC_Embed:embed = DCC_CreateEmbed(.title="Account Recovery - KCRP Roleplay", .image_url="https://media.discordapp.net/attachments/1159376834337701941/1160296311287988325/A4.png?ex=65342525&is=6521b025&hm=287210874fb4c4797d73e750d1c9da1d9a8c39f9873617d5f1a38e56127a2c9b&=&width=669&height=669", .footer_text = "KCRP Roleplay #1");
	new str1[1000];

	format(str1, sizeof str1, "âš  **Warning**\nYou have requested the forgot password service.\nIf this was not your request, please ignore this message!\n\n**Recovery Code**:\n```\n%d\n```\nEnter the server and input the Recovery Code to\ncreate a new password!\n**#KCRPRoleplay**\n_~Our beloved server_", pin);
	
	DCC_SetEmbedDescription(embed, str1);
	DCC_SetEmbedColor(embed, 0xff9999);

	DCC_SendChannelEmbedMessage(PM, embed);

	mysql_tquery(g_SQL, sprintf("UPDATE player_characters SET Char_VerifyCode='%d', Char_Password='', Char_Salt='' WHERE Char_DiscordID='%s'", pin, id));
	// mysql_format(g_SQL, query, sizeof query, "INSERT INTO `playerucp` (`ucp`, `verifycode`, `DiscordID`) VALUES ('%e', '%d', '%e')", str, pin, id);
	// mysql_tquery(g_SQL, query);
	return 1;
}

forward CheckAccountUCP(DiscordID[]);
public CheckAccountUCP(DiscordID[])
{
	new verifycode = RandomEx(11111, 99999);
	new dc[512];
	new DCC_Channel:registchannel, DCC_User: user;
	registchannel = DCC_FindChannelById("1160993063234179102");
	new DCC_Embed:regist = DCC_CreateEmbed(.footer_text = "KCRP Roleplay City Guard", .thumbnail_url = "https://media.discordapp.net/attachments/1159376834337701941/1160296311287988325/A4.png?ex=65342525&is=6521b025&hm=287210874fb4c4797d73e750d1c9da1d9a8c39f9873617d5f1a38e56127a2c9b&=&width=669&height=669");
	format(dc, sizeof dc, "> :white_check_mark: UCP password has been successfully reset!\nPlease check your Direct Messages!");

	user = DCC_FindUserById(DiscordID);
	DCC_SetEmbedDescription(regist, dc);
	DCC_SetEmbedColor(regist, 0xff9999);
	DCC_SendChannelEmbedMessage(registchannel, regist);
	DCC_CreatePrivateChannel(user, "DCC_DM_LUPAPW", "ds", verifycode, DiscordID);

	//mysql_tquery(g_SQL, sprintf("UPDATE playerucp SET `password`='' WHERE DiscordID = '%s'", DiscordID));
	return 1;
}

forward CheckDiscordUCP(DiscordID[], Nama_UCP[]);
public CheckDiscordUCP(DiscordID[], Nama_UCP[])
{
	new VerifCode = RandomEx(111111, 999999);
	if(cache_num_rows())
	{
		SendEmbedMessage("KCRP ROLEPLAY", "> :x1: That **UCP Name** already exists in the Database!\n> Use another **UCP Name**", "#KCRPROLEPLAY", "", "", "1159376835772153862", 0xf0635e);
		return 1;
	}
	else 
	{
		new DCC_Guild: GuildID = DCC_FindGuildById("1159376831758221383");
		new DCC_Role: WargaRole = DCC_FindRoleById("1159376832227983456");
		new DCC_User: UserID = DCC_FindUserById(DiscordID);
		DCC_SetGuildMemberNickname(GuildID, UserID, sprintf("Warga | %s", Nama_UCP));
		DCC_AddGuildMemberRole(GuildID, UserID, WargaRole);
		
		SendEmbedMessage("KCRP ROLEPLAY", sprintf("> :white_check_mark: UCP **%s** has been successfully registered!\n> Please check your direct messages from the Bot", Nama_UCP), "#KCRPROLEPLAY", "", "", "1159376835772153862", 0xf0635e);
		DCC_CreatePrivateChannel(UserID, "DCC_DM_EMBED", "sds", Nama_UCP, VerifCode, DiscordID);
	}
	return 1;
}

forward CheckDiscordPlayer(DiscordID[]);
public CheckDiscordPlayer(DiscordID[])
{
	if(!cache_num_rows())
	{
		SendEmbedMessage("KCRP ROLEPLAY", "> :x1: You have not created a UCP before!", "KCRP Roleplay City Guard", "", "", "1160993063234179102", 0xff0000);
	}
	else
	{
		new query[200];
		mysql_format(g_SQL, query, sizeof(query), "SELECT `Char_Name` FROM `player_characters` WHERE `Char_DiscordID` = '%e'", DiscordID);
		mysql_tquery(g_SQL, query, "CheckAccountUCP", "s", DiscordID);
	}
	return 1;
}

forward CheckDiscordID(DiscordID[], Nama_UCP[]);
public CheckDiscordID(DiscordID[], Nama_UCP[])
{
	new UCP[24];
	if(cache_num_rows())
	{
		cache_get_value_name(0, "Char_Name", UCP);

		new frmxt[155];
		format(frmxt, sizeof(frmxt), "> :x: You have previously taken a ticket with the name **%s**", UCP);
		SendEmbedMessage("KCRP ROLEPLAY!", frmxt, "#KCRPROLEPLAY", "", "", "1159376835772153862", 0xf0635e);
		return 1;
	}
	else 
	{
		new query[200];
		mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `player_characters` WHERE `Char_Name`='%s'", Nama_UCP);
		mysql_tquery(g_SQL, query, "CheckDiscordUCP", "ss", DiscordID, Nama_UCP);
	}
	return 1;
}

DCMD:resetpassword(user, channel, params[])
{
	new id[21];
	if(channel != DCC_FindChannelById("1160993063234179102"))
		return 1;

	DCC_GetUserId(user, id, sizeof id);

	new characterQuery[178];
	mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "SELECT * FROM `player_characters` WHERE `Char_DiscordID` = '%s'", id);
	mysql_tquery(g_SQL, characterQuery, "CheckDiscordPlayer", "ss", id, params);
	return 1;
}

DCMD:restart(user, channel, params[])
{
	if(channel != DCC_FindChannelById("1141366469909827696"))
		return 1;
	
	new dcname[DCC_USERNAME_SIZE];
	DCC_GetUserName(user, dcname, sizeof(dcname));

	SendClientMessageToAllEx(X11_YELLOW, ""RED"%s"ARWIN1" From Discord: The server will restart in 20 seconds!", dcname);
	SetTimer("KickPlayerAll", 20000, false);
	DCC_SendChannelMessage(channel, "Successfully used discord command /restart");
	return 1;
}

forward KickPlayerAll();
public KickPlayerAll()
{
	foreach(new i : Player)
	{
		UpdatePlayerData(i);
		SendClientMessage(i, X11_YELLOW, "[AdmCmd] All your databases have been successfully saved to the central server!");
		KickEx(i);

		SendRconCommand("Exit");
	}
	return 1;
}

DCMD:icmsg(user, channel, params[])
{
	new shstr[128], discordName[DCC_USERNAME_SIZE];

	DCC_GetUserName(user, discordName, sizeof discordName);

	if(sscanf(params, "s[128]", shstr))
	{
		SendEmbedMessage("SYNTAX USAGE", "!icmsg [message]", "KCRP Roleplay #1", "", "", "1159376834337701941", 0x707371);
		return 1;
	}

	if(strlen(shstr) > 64)
	{
		SendClientMessageToAllEx(X11_YELLOW, "[Announcement From Discord]: Message from "RED"%s.", discordName);
		SendClientMessageToAllEx(X11_YELLOW, "-> %.64s ...", shstr);
		SendClientMessageToAllEx(X11_YELLOW, "... %s", shstr[64]);
	}
	else 
	{
		SendClientMessageToAllEx(X11_YELLOW, "[Announcement From Discord]: Message from "RED"%s.", discordName);
		SendClientMessageToAllEx(X11_YELLOW, "-> %s", shstr);
	}

	SendEmbedMessage("MESSAGE TO SERVER", shstr, "KCRP Roleplay #1", "", "", "1159376834337701941", 0x707371);
	return 1;
}

DCMD:update(user, channel, params[])
{
	new shstr[1218];
	new id[21];
	DCC_GetUserId(user, id, sizeof id);

	if (strcmp(id, "844446272273383425", true) != 0)
    {
        SendEmbedMessage("ERROR", "Only the Founder can use this discord command!", "KCRP Roleplay #Updates", "", "", "1010976548326756422", 0x3bd17c);
        return 1;
    }
	
	if(isnull(params))
	{
		return SendEmbedMessage("SYNTAX USAGE", "!update [update list]", "KCRP Roleplay #Updates", "", "", "1010976548326756422", 0x3bd17c);
	}

	format(shstr, sizeof(shstr), "%s", params);
	SendEmbedMessage("UPDATES", shstr, "KCRP Roleplay #Updates", "https://cdn.discordapp.com/attachments/1063836454586962020/1111675562428207165/verona_1.jpg", "", "1010976548326756422", 0x3bd17c);
	return 1;
}

DCMD:players(user, channel, params[])
{
	new dc[555];

	new DCC_Embed:leave = DCC_CreateEmbed(.title = "KCRP Roleplay", .footer_text = "City Gatekeeper #1");
	format(dc, sizeof(dc), "**Players currently in KCRP Roleplay city:**\n**Total:** %d", Iter_Count(Player));
	DCC_SetEmbedDescription(leave, dc);
	DCC_SetEmbedColor(leave, 0xff8fd5);
	DCC_SendChannelEmbedMessage(channel, leave);
	return 1;
}
DCMD:ambiltiket(user, channel, params[])
{
	new userID[21];
	if(channel != DCC_FindChannelById("1159376835772153862"))
		return 1;
	
	DCC_GetUserName(user, TempDiscordName, sizeof(TempDiscordName));
	
	if(isnull(params))
	{
		SendEmbedMessage("KCRP ROLEPLAY", "**Use Format: !ambiltiket [ucp name]**\n**NOTE: Use a valid UCP name, not less than 5 or more than 10 letters!**", "#KCRPROLEPLAY", "", "", "1159376835772153862", 0xf0635e);
		return 1;
	}

	if(!IsValidNameUCP(params))
	{
		SendEmbedMessage("KCRP ROLEPLAY", "> **Use a Valid UCP Name!**\n\n:white_check_mark:**Valid UCP Examples**: _**Cecep**_, _**Pragos**_\n:x:**Invalid UCP Examples**: _**Banteng_Merah**_, _**Ucok?**_\n\n>>> **NOTE: Do not use symbols in your UCP name like `#`, `&` or anything else**\n**Try to make the UCP Name not too difficult to remember**", "#KCRPROLEPLAY", "", "", "1159376835772153862", 0xf0635e);
		return 1;
	}

	DCC_GetUserId(user, userID, sizeof(userID));

	new cQuery[200];
	mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `player_characters` WHERE `Char_DiscordID`='%s'", userID);
	mysql_tquery(g_SQL, cQuery, "CheckDiscordID", "ss", userID, params);
	return 1;
}