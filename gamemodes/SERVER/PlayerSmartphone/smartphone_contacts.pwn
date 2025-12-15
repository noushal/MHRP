#define MAX_CONTACTS	100

enum contactData {
	contactID,
	contactExists,
	contactName[32],
	contactNumber[64],
	contactOwnerID,
	contactUnread,
	contactBlocked
};
new ContactData[MAX_PLAYERS][MAX_CONTACTS][contactData];
new ListedContacts[MAX_PLAYERS][MAX_CONTACTS];
new PlayerContactPage[MAX_PLAYERS];

#define index_kotak_kontak 41
#define index_bulat_besar 55
#define index_bulat_kepala 62
#define index_bulat_badan 69
#define index_nama_kontak 76
#define index_status_kontak 48

#define index_kotak_whatsapp 41
#define index_status_whatsapp 48
#define index_bulat_besar 55
#define index_bulat_kepala 62
#define index_bulat_badan 69
#define index_nama_whatsapp 76
#define index_baca_whatsapp 83

ShowContactList(playerid)
{
	new page = PlayerContactPage[playerid];

	new count = 0;

	new start_index = page * 7;
	new end_index = start_index + 7;

	for(new i = 0; i < 36; i++) PlayerTextDrawShow(playerid, HandphoneKontak[playerid][i]);
	for (new i = start_index; i < end_index && i < MAX_CONTACTS; i ++) if (ContactData[playerid][i][contactExists] && ContactData[playerid][i][contactOwnerID] == AccountData[playerid][pID])
	{
        new numberowner = GetNumberOwner(ContactData[playerid][i][contactNumber]);

		// jika i di halaman 1 = bisa jadi 42, maka 49 itu adalah 7
		// start_index - start_index = 0
		// jika 49 - start_index = 42
		
        PlayerTextDrawSetString(playerid, HandphoneKontak[playerid][index_nama_kontak + (i - start_index)], sprintf("~w~%s", ContactData[playerid][i][contactName]));
        PlayerTextDrawSetString(playerid, HandphoneKontak[playerid][index_status_kontak + (i - start_index)], sprintf("~w~%s", IsPlayerConnected(numberowner) ? "~w~Online" : "~w~Offline"));

        PlayerTextDrawShow(playerid, HandphoneKontak[playerid][index_kotak_kontak + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneKontak[playerid][index_bulat_besar + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneKontak[playerid][index_bulat_kepala + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneKontak[playerid][index_bulat_badan + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneKontak[playerid][index_nama_kontak + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneKontak[playerid][index_status_kontak + (i - start_index)]);

        ListedContacts[playerid][count ++] = i;
    }
	if(count)
	{
		if(count == 7)
		{
			PlayerTextDrawShow(playerid, HandphoneKontak[playerid][39]);
			PlayerTextDrawShow(playerid, HandphoneKontak[playerid][37]);
		}
		else
		{
			PlayerTextDrawHide(playerid, HandphoneKontak[playerid][39]);
			PlayerTextDrawHide(playerid, HandphoneKontak[playerid][37]);
		}
	}

	if(page != 0)
	{
		PlayerTextDrawShow(playerid, HandphoneKontak[playerid][40]);
		PlayerTextDrawShow(playerid, HandphoneKontak[playerid][38]);
	}
	else
	{
		PlayerTextDrawHide(playerid, HandphoneKontak[playerid][40]);
		PlayerTextDrawHide(playerid, HandphoneKontak[playerid][38]);
	}
	return 1;
}
ShowWhatsappList(playerid)
{
	new page = PlayerContactPage[playerid];

	new count = 0;

	new start_index = page * 7;
	new end_index = start_index + 7;

	for(new i = 0; i < 36; i++) PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][i]);
	for (new i = start_index; i < end_index && i < MAX_CONTACTS; i ++) if (ContactData[playerid][i][contactExists] && ContactData[playerid][i][contactOwnerID] == AccountData[playerid][pID])
	{
        new numberowner = GetNumberOwner(ContactData[playerid][i][contactNumber]);

		// jika i di halaman 1 = bisa jadi 42, maka 49 itu adalah 7
		// start_index - start_index = 0
		// jika 49 - start_index = 42

        PlayerTextDrawSetString(playerid, HandphoneWhatsapp[playerid][index_nama_kontak + (i - start_index)], sprintf("%s", ContactData[playerid][i][contactName]));
        PlayerTextDrawSetString(playerid, HandphoneWhatsapp[playerid][index_status_kontak + (i - start_index)], sprintf("%s", IsPlayerConnected(numberowner) ? "~w~Online" : "~w~Offline"));
        PlayerTextDrawSetString(playerid, HandphoneWhatsapp[playerid][index_baca_whatsapp + (i - start_index)], sprintf("%d unread", ContactData[playerid][i][contactUnread])); // "%d belum terbaca"
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_kotak_whatsapp + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_bulat_besar + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_bulat_kepala + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_bulat_badan + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_nama_whatsapp + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_status_whatsapp + (i - start_index)]);
        PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][index_baca_whatsapp + (i - start_index)]);

        ListedContacts[playerid][count ++] = i;
    }
	if(count)
	{
		if(count == 7)
		{
			PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][39]);
			PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][37]);
		}
		else
		{
			PlayerTextDrawHide(playerid, HandphoneWhatsapp[playerid][39]);
			PlayerTextDrawHide(playerid, HandphoneWhatsapp[playerid][37]);
		}
	}

	if(page != 0)
	{
		PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][40]);
		PlayerTextDrawShow(playerid, HandphoneWhatsapp[playerid][38]);
	}
	else
	{
		PlayerTextDrawHide(playerid, HandphoneWhatsapp[playerid][40]);
		PlayerTextDrawHide(playerid, HandphoneWhatsapp[playerid][38]);
	}
	return 1;
}
/*ShowWhatsappChatList(playerid, ownernumber)
{
    HideAllSmartphone(playerid);
    new cidt = AccountData[playerid][pContact];
    new page = PlayerWhatsappPage[playerid];
	new count = 0;
	new start_indexw = page * 4;
//	new end_indexw = start_indexw + 4;
	new query[525], harlem[128];
	new ownernumbers = GetNumberOwner(ContactData[playerid][cidt][contactNumber]);

    mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `whatsapp_chats` WHERE `ID`=%d ORDER BY `chatTimestamp` ASC LIMIT 30", AccountData[playerid][pMaskID]+AccountData[ownernumber][pMaskID]);
   	mysql_query(g_SQL, query);
    if(cache_num_rows() >= 30)
    {
   		mysql_format(g_SQL, harlem, sizeof(harlem), "DELETE FROM `new query[128];` WHERE `ID`=%d", AccountData[playerid][pMaskID]+AccountData[ownernumber][pMaskID]);
   		mysql_tquery(g_SQL, harlem);
    }
	new date[64], issuer[24], watext[128];
	ContactData[playerid][cidt][contactUnread] = 0;
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `contacts` SET `contactUnread`= 0 WHERE `contactID`=%d", ContactData[playerid][cidt][contactID]);
	mysql_tquery(g_SQL, query);
	PlayerTextDrawSetString(playerid, HandphoneWhatsappChat[playerid][33], sprintf("(%d)", ContactData[playerid][cidt][contactNumber]));
	PlayerTextDrawSetString(playerid, HandphoneWhatsappChat[playerid][32], sprintf("%s", ContactData[playerid][cidt][contactName]));
	for(new i = 0; i < 34; i++) PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][i]);
	for(new i = 38; i < 47; i++) PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][i]);
	for(new i; i < cache_num_rows(); ++i)
	{
		cache_get_value_name(i, "chatTimestamp", date);
		cache_get_value_name(i, "chatSender", issuer);
		cache_get_value_name(i, "chatMessage", watext);
		if(ContactData[playerid][cidt][contactID] == AccountData[playerid][pID])
  		{
                switch(count)
                {
                    case 0:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 541.000, 330.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 542.000, 332.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 619.000, 0.000);
                    }
                    case 1:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 540.000, 330.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 542.000, 332.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 619.000, 0.000);
                    }
                    case 2:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 540.000, 270.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 542.000, 273.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 619.000, 0.000);
                    }
                    case 3:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 540.000, 240.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 542.000, 244.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 619.000, 0.000);
                    }
                }
		}
		else
  		{
                switch(count)
                {
                    case 0:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 530.000, 330.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 532.000, 332.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 608.000, 0.000);
                    }
                    case 1:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 530.000, 300.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 532.000, 303.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 608.000, 0.000);
                    }

                    case 2:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 530.000, 270.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 532.000, 273.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 608.000, 0.000);
                    }
                    case 3:
                    {
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)], 530.000, 240.000);
                        PlayerTextDrawSetPos(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 532.000, 244.000);
                        PlayerTextDrawTextSize(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], 608.000, 0.000);
                    }
                }
		}
		PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][index_kotak_whatsapp_chat + (i - start_indexw)]);
		PlayerTextDrawSetString(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)], sprintf("%s", watext));
 		PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][index_whatsapp_chat + (i - start_indexw)]);
	}
	if(count)
	{
		if(count == 7)
		{
			PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][47]);
			PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][50]);
		}
		else
		{
			PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][47]);
			PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][50]);
		}
	}

	if(page != 0)
	{
		PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][48]);
		PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][49]);
	}
	else
	{
		PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][48]);
		PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][49]);
	}
	AccountData[playerid][CurrentlyReadWA] = true;
	return 1;
}
*/
// ShowContactList2(playerid)
// {
// 	new page = PlayerContactPage[playerid];

// 	new sha[1046], shstr[1046];
// 	new count = 0;

// 	new start_index = page * 15;
// 	new end_index = start_index + 15;

// 	strcat(sha, "Nama\tNomor\tStatus\tBlokir\n");
// 	for (new i = start_index; i < end_index && i < MAX_CONTACTS; i ++) if (ContactData[playerid][i][contactExists] && ContactData[playerid][i][contactOwnerID] == AccountData[playerid][pID])
// 	{
// 		new numberowner = GetNumberOwner(ContactData[playerid][i][contactNumber]);
// 		if(!ContactData[playerid][i][contactUnread])
// 		{
// 			format(shstr, sizeof(shstr), "%s\t%s\t%s\t%s\n",
// 				ContactData[playerid][i][contactName],
// 				ContactData[playerid][i][contactNumber],
// 				IsPlayerConnected(numberowner) ? ""LIGHTGREEN"(Online)" : ""ORANGE"(Offline)",
// 				(ContactData[playerid][i][contactBlocked] == 1) ? ""RED"Diblokir" : ""LIGHTGREEN"-");
			
// 			strcat(sha, shstr);
// 		}
// 		else
// 		{
// 			format(shstr, sizeof(shstr), "%s\t%s\t%s "LIGHTGREY"[%d belum dibaca]\t%s\n",
// 				ContactData[playerid][i][contactName],
// 				ContactData[playerid][i][contactNumber],
// 				IsPlayerConnected(numberowner) ? ""LIGHTGREEN"(Online)" : ""ORANGE"(Offline)",
// 				ContactData[playerid][i][contactUnread],
// 				(ContactData[playerid][i][contactBlocked] == 1) ? ""RED"Diblokir" : ""LIGHTGREEN"-");
			
// 			strcat(sha, shstr);
// 		}
// 		ListedContacts[playerid][count ++] = i;
// 	}

// 	if(count)
// 	{
// 		if(count == 15)  strcat(sha, ""LIGHTGREEN">> Halaman Selanjutnya\t\n");
// 		if(page != 0) strcat(sha, ""RED"<< Halaman Sebelumnya\t\n");
// 		ShowPlayerDialog(playerid, DialogContact, DIALOG_STYLE_TABLIST_HEADERS, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak (%d/100)", CountPlayerContact(playerid)), sha, "Select", "Cancel");
// 		return 1;
// 	}
// 	else ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak (%d/100)", CountPlayerContact(playerid)), "Anda No memiliki kontak tersimpan!", "Close", ""), PlayerContactPage[playerid] = 0;
// 	return 1;
// }

/*ShowContactList(playerid)
{
	for (new ix = 0; ix != MAX_CONTACTS; ix ++) 
	{
		ContactData[playerid][ix][contactExists] = false;
	}

	new page = PlayerContactPage[playerid];
	new frmtstring[188], sha[1046], shstr[255];
	new count = 0, rowcount, Cache: result;
	
	mysql_format(g_SQL, frmtstring, sizeof(frmtstring), "SELECT * FROM `contacts` WHERE `ID`=%d ORDER BY ID ASC LIMIT %d, 15", AccountData[playerid][pID], page * 15);
	result = mysql_query(g_SQL, frmtstring, true);

	rowcount = cache_num_rows();
	for (new i = 0; i < rowcount && i < MAX_CONTACTS; i ++)
	{
		if(!ContactData[playerid][i][contactExists])
		{
			ContactData[playerid][i][contactExists] = true;
			cache_get_value_name_int(i, "contactID", ContactData[playerid][i][contactID]);
			cache_get_value_name(i, "contactName", ContactData[playerid][i][contactName]);
			cache_get_value_name(i, "contactNumber", ContactData[playerid][i][contactNumber]);
			cache_get_value_name_int(i, "contactUnread", ContactData[playerid][i][contactUnread]);
			cache_get_value_name_int(i, "contactBlocked", ContactData[playerid][i][contactBlocked]);
			cache_get_value_name_int(i, "contactOwner", ContactData[playerid][i][contactOwnerID]);
		}
	}

	strcat(sha, "Nama\tNomor\tStatus\tBlokir\n");
	for (new i = 0; i < MAX_CONTACTS; i ++) if (ContactData[playerid][i][contactExists] && ContactData[playerid][i][contactOwnerID] == AccountData[playerid][pID])
	{
		new numberowner = GetNumberOwner(ContactData[playerid][i][contactNumber]);
		if(!ContactData[playerid][i][contactUnread])
		{
			format(shstr, sizeof(shstr), "%s\t%s\t%s\t%s\n",
				ContactData[playerid][i][contactName],
				ContactData[playerid][i][contactNumber],
				IsPlayerConnected(numberowner) ? ""LIGHTGREEN"(Online)" : ""ORANGE"(Offline)",
				(ContactData[playerid][i][contactBlocked] == 1) ? ""RED"Diblokir" : ""LIGHTGREEN"-");
			
			strcat(sha, shstr);
		}
		else
		{
			format(shstr, sizeof(shstr), "%s\t%s\t%s "LIGHTGREY"[%d belum dibaca]\t%s\n",
				ContactData[playerid][i][contactName],
				ContactData[playerid][i][contactNumber],
				IsPlayerConnected(numberowner) ? ""LIGHTGREEN"(Online)" : ""ORANGE"(Offline)",
				ContactData[playerid][i][contactUnread],
				(ContactData[playerid][i][contactBlocked] == 1) ? ""RED"Diblokir" : ""LIGHTGREEN"-");
			
			strcat(sha, shstr);
		}
		ListedContacts[playerid][count ++] = i;
	}
	
	if(count)
	{
		cache_delete(result);
		if(rowcount == 15) strcat(sha, ""LIGHTGREEN">> Halaman Selanjutnya\t\n");
		if(page != 0) strcat(sha, ""RED"<< Halaman Sebelumnya\t\n");
		ShowPlayerDialog(playerid, DialogContact, DIALOG_STYLE_TABLIST_HEADERS, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak | Halaman (%d)", PlayerContactPage[playerid] + 1), sha, "Select", "Cancel");
		return 1;
	}
	else ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak | Halaman (%d)", PlayerContactPage[playerid] + 1), "Anda No memiliki kontak tersimpan!", "Close", ""), PlayerContactPage[playerid] = 0;
	return 1;
}

ShowContactList(playerid)
{
	new 
		count = 0
	;

	AccountData[playerid][CurrentlyReadWA] = false;
	AccountData[playerid][pContact] = -1;

	ClearDialogListitems(playerid);

	AddDialogListitem(playerid, "Nama\tNomor\tStatus\tBlokir");
	for (new i; i < MAX_CONTACTS; i ++) if (ContactData[playerid][i][contactExists] && ContactData[playerid][i][contactOwnerID] == AccountData[playerid][pID])
	{
		new numberowner = GetNumberOwner(ContactData[playerid][i][contactNumber]);
		if(!ContactData[playerid][i][contactUnread])
		{
			AddDialogListitem(playerid, "%s\t%s\t%s\t%s", 
				ContactData[playerid][i][contactName], 
				ContactData[playerid][i][contactNumber], 
				IsPlayerConnected(numberowner) ? ""LIGHTGREEN"(Online)" : ""ORANGE"(Offline)", 
				ContactData[playerid][i][contactBlocked] ? ""RED"Diblokir" : ""LIGHTGREEN"-");
		}
		else
		{
			AddDialogListitem(playerid, "%s\t%s\t%s "LIGHTGREY"[%d belum dibaca]\t%s", 
				ContactData[playerid][i][contactName], 
				ContactData[playerid][i][contactNumber], 
				IsPlayerConnected(numberowner) ? ""LIGHTGREEN"(Online)" : ""ORANGE"(Offline)", 
				ContactData[playerid][i][contactUnread], 
				ContactData[playerid][i][contactBlocked] ? ""RED"Diblokir" : ""LIGHTGREEN"-");
		}
		ListedContacts[playerid][count ++] = i;
	}
	if(count != 0)
		ShowPlayerDialogPages(playerid, "ContactListDialog", DIALOG_STYLE_TABLIST_HEADERS, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak (%d/100)", CountPlayerContact(playerid)), "Select", "Cancel", 15, ""LIGHTGREEN">> Next Page", ""RED"<< Previous Page");
	else
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak (0/100)", "Anda No memiliki kontak tersimpan!", "Close", "");
	return 1;
}*/

/*ShowContactList(playerid)
{
	new 
		count = 0,
		shstr[5255]
	;

	AccountData[playerid][CurrentlyReadWA] = false;
	AccountData[playerid][pContact] = -1;

	format(shstr, sizeof(shstr), "Nama\tNomor\tStatus | Pesan\tBlokir\n");
	for (new i; i < MAX_CONTACTS; i++) if (ContactData[playerid][i][contactExists] && ContactData[playerid][i][contactOwnerID] == AccountData[playerid][pID])
	{
		new numberowner = GetNumberOwner(ContactData[playerid][i][contactNumber]);
		if(!ContactData[playerid][i][contactUnread])
		{
			format(shstr, sizeof(shstr), "%s%s\t%s\t%s\t%s\n", shstr, ContactData[playerid][i][contactName], ContactData[playerid][i][contactNumber], IsPlayerConnected(numberowner) ? ""GREEN"(Online)" : ""ORANGE"(Offline)", ContactData[playerid][i][contactBlocked] ? ""RED"Diblokir" : ""GREEN"-");
			// format(shstr, sizeof(shstr), "%s%s | %s %s\n", shstr, ContactData[playerid][i][contactName], ContactData[playerid][i][contactNumber], IsPlayerConnected(numberowner) ? ""GREEN"(Online)" : ""ORANGE"(Offline)");
		}
		else
		{
			format(shstr, sizeof(shstr), "%s%s\t%s\t%s "LIGHTGREY"[%d belum dibaca]\t%s\n", shstr, ContactData[playerid][i][contactName], ContactData[playerid][i][contactNumber], IsPlayerConnected(numberowner) ? ""GREEN"(Online)" : ""ORANGE"(Offline)", ContactData[playerid][i][contactUnread], ContactData[playerid][i][contactBlocked] ? ""RED"Diblokir" : ""GREEN"-");
			// format(shstr, sizeof(shstr), "%s%s | %s %s "LIGHTGREY"[%d belum dibaca]\n", shstr, ContactData[playerid][i][contactName], ContactData[playerid][i][contactNumber], IsPlayerConnected(numberowner) ? ""GREEN"(Online)" : ""ORANGE"(Offline)", ContactData[playerid][i][contactUnread]);
		}
		ListedContacts[playerid][count ++] = i;
	}
	if(count > 0)
		ShowPlayerDialog(playerid, DialogContact, DIALOG_STYLE_TABLIST_HEADERS, sprintf(""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak (%d/100)", CountPlayerContact(playerid)), shstr, "Select", "Cancel");
	else 
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""NEXODUS"Mallu Hub Roleplay "WHITE"- Daftar Kontak (0/100)", "Anda No memiliki kontak tersimpan!", "Close", "");
	return 1;
}*/

stock GetNumberOwner(const number[])
{
	foreach(new i : Player) if (IsPlayerConnected(i))
	{
		if(!strcmp(AccountData[i][pPhone], number, false) && PlayerHasItem(i, "Smartphone"))
		{
			return i;
		}
	}
	return INVALID_PLAYER_ID;
}

forward OnContactEditName(playerid, contactIndex, const newname[]);
public OnContactEditName(playerid, contactIndex, const newname[])
{
	static oldname[125];
	format(oldname, sizeof(oldname), ContactData[playerid][contactIndex][contactName]);
	strcpy(ContactData[playerid][contactIndex][contactName], newname);
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Anda mengedit nama kontak %s menjadi %s", oldname, newname));
	
	mysql_tquery(g_SQL, sprintf("UPDATE `contacts` SET `contactName`='%s' WHERE `contactID`=%d", newname, ContactData[playerid][contactIndex][contactID]));
	return 1;
}

forward OnContactEditNumber(playerid, contactIndex, const newnumber[]);
public OnContactEditNumber(playerid, contactIndex, const newnumber[])
{
	static oldnum[125];
	format(oldnum, sizeof(oldnum), ContactData[playerid][contactIndex][contactNumber]);
	strcpy(ContactData[playerid][contactIndex][contactNumber], newnumber);
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Anda mengedit nomor kontak %s menjadi %s", ContactData[playerid][contactIndex][contactName], newnumber));
	
	mysql_tquery(g_SQL, sprintf("UPDATE `contacts` SET `contactNumber`='%s' WHERE `contactID`=%d", newnumber, ContactData[playerid][contactIndex][contactID]));
	return 1;
}

IsNumberAlreadySaved(playerid, const number[])
{
	for(new cid; cid < MAX_CONTACTS; cid ++)
	{
		if(ContactData[playerid][cid][contactExists])
		{
			if(!strcmp(ContactData[playerid][cid][contactNumber], number, false))
				return true;
		}
	}
	return false;
}

CheckNumberBlocked(playerid, const number[])
{
	for(new cid; cid < MAX_CONTACTS; cid ++)
	{
		if(ContactData[playerid][cid][contactExists])
		{
			if(!strcmp(ContactData[playerid][cid][contactNumber], number, false))
			{
				if(ContactData[playerid][cid][contactBlocked])
					return true;
				else
					break;
			}
		}
	}
	return false;
}

GetMySavedContactName(targetid, number[])
{
	new frmtname[24];
	format(frmtname, sizeof(frmtname), "%s", number);
	for(new cid; cid < MAX_CONTACTS; cid ++) 
	{
		if(ContactData[targetid][cid][contactExists])
		{
			if(!strcmp(ContactData[targetid][cid][contactNumber], number, false))
			{
				format(frmtname, sizeof(frmtname), "%s", ContactData[targetid][cid][contactName]);
			}
		}
	}
	return frmtname;
}

CountPlayerContact(playerid)
{
	new count;
	for (new x; x < MAX_CONTACTS; x ++)
	{
		if(ContactData[playerid][x][contactExists])
		{
			count++;
		}
	}
	return count;
}

forward OnContactAdded(playerid, cid);
public OnContactAdded(playerid, cid)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("You have successfully added %s to your contacts", ContactData[playerid][cid][contactName]));
	ShowContactList(playerid);
	return 1;
}

forward OnContactAdd(playerid, id);
public OnContactAdd(playerid, id) // "You have successfully added %s to your contacts"
{
	ContactData[playerid][id][contactID] = cache_insert_id();
	return 1;
}

forward LoadPlayerContact(playerid);
public LoadPlayerContact(playerid)
{
	if(cache_num_rows())
	{
		for(new i = 0; i < cache_num_rows() && i < MAX_CONTACTS; i++)
		{
			ContactData[playerid][i][contactExists] = true;
			cache_get_value_name_int(i, "contactID", ContactData[playerid][i][contactID]);
			cache_get_value_name(i, "contactName", ContactData[playerid][i][contactName]);
			cache_get_value_name(i, "contactNumber", ContactData[playerid][i][contactNumber]);
			cache_get_value_name_int(i, "contactUnread", ContactData[playerid][i][contactUnread]);
			cache_get_value_name_int(i, "contactBlocked", ContactData[playerid][i][contactBlocked]);
			cache_get_value_name_int(i, "contactOwner", ContactData[playerid][i][contactOwnerID]);
		}
	}
	return 1;
}

forward LoadContact(playerid);
public LoadContact(playerid)
{
	new count = cache_num_rows();
	if(count)
  	{
		for (new i = 0; i < count && i < MAX_CONTACTS; i ++)
		{
			ContactData[playerid][i][contactExists] = true;
			cache_get_value_name(i, "contactName", ContactData[playerid][i][contactName]);
		    cache_get_value_name_int(i, "contactID", ContactData[playerid][i][contactID]);
		    cache_get_value_name_int(i, "contactOwner", ContactData[playerid][i][contactOwnerID]);
		    cache_get_value_name_int(i, "contactUnread", ContactData[playerid][i][contactUnread]);
			cache_get_value_name_int(i, "contactBlocked", ContactData[playerid][i][contactBlocked]);
		    cache_get_value_name(i, "contactNumber", ContactData[playerid][i][contactNumber]);
		}
		printf("Contacts loaded by %s: %d", AccountData[playerid][pName], count);
	}
}

forward OnWhatsappSent(playerid, targetid, contactSelected, serverid);
public OnWhatsappSent(playerid, targetid, contactSelected, serverid)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, sprintf("Message successfully sent to %s", ContactData[playerid][contactSelected][contactName]));
	ShowTDN(targetid, NOTIFICATION_WARNING, sprintf("You have a new WhatsApp message from %s!", GetMySavedContactName(targetid, AccountData[playerid][pPhone])));

	new cidt = AccountData[targetid][pContact];
	if(AccountData[targetid][CurrentlyReadWA])
	{
		if(!strcmp(ContactData[targetid][cidt][contactNumber], AccountData[playerid][pPhone], false))
		{
			new query[512], harlem[128], Cache:execute;
			mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `whatsapp_chats` WHERE `ID`=%d ORDER BY `chatTimestamp` ASC LIMIT 30", serverid);
			execute = mysql_query(g_SQL, query, true);
			new rows = cache_num_rows();
			if(rows)
			{
				if(rows >= 30)
				{
					mysql_format(g_SQL, harlem, sizeof(harlem), "DELETE FROM `whatsapp_chats` WHERE `ID`=%d", serverid);
					mysql_tquery(g_SQL, harlem);
				}

				ContactData[targetid][cidt][contactUnread] = 0;
				mysql_format(g_SQL, query, sizeof(query), "UPDATE `contacts` SET `contactUnread`=0 WHERE `contactID`=%d", ContactData[targetid][cidt][contactID]);
				
				new list[2500], date[64], issuer[24], watext[128];
				
				format(list, sizeof(list), "Date\tSender\tMessage\n");
				for(new i; i < rows; ++i)
				{
					cache_get_value_name(i, "chatTimestamp", date);
					cache_get_value_name(i, "chatSender", issuer);
					cache_get_value_name(i, "chatMessage", watext);

					format(list, sizeof(list), "%s%s\t%s\t%s\n", list, date, issuer, watext);
				}
				new title[100];
				format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[targetid][cidt][contactName]);
				ShowPlayerDialog(targetid, DIALOG_WHATSAPP_CHAT, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Send", "Back");
			}
			else 
			{
				new list[208], title[100];
				format(list, sizeof(list), "Date\tSender\tMessage\n");
				format(list, sizeof(list), "%sMessages and calls are end-to-end encrypted.", list);
				format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[targetid][cidt][contactName]);
				ShowPlayerDialog(targetid, DIALOG_WHATSAPP_CHAT_EMPTY, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Send", "Back");
			}

			cache_delete(execute);
		}
	}

	new query[512];
	mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `whatsapp_chats` WHERE `ID`=%d ORDER BY `chatTimestamp` ASC LIMIT 30", serverid);
	mysql_query(g_SQL, query);
	new rows = cache_num_rows();
	if(rows)
	{
		if(rows >= 30)
		{
			mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `whatsapp_chats` WHERE `ID`=%d", serverid);
			mysql_tquery(g_SQL, query);
		}

		ContactData[playerid][contactSelected][contactUnread] = 0;
		mysql_format(g_SQL, query, sizeof(query), "UPDATE `contacts` SET `contactUnread`=0 WHERE `contactID`=%d", ContactData[playerid][contactSelected][contactID]);
		new list[2500], date[64], issuer[24], watext[128];

		format(list, sizeof(list), "Date\tSender\tMessage\n");
		for(new i; i < rows; ++i)
		{
			cache_get_value_name(i, "chatTimestamp", date);
			cache_get_value_name(i, "chatSender", issuer);
			cache_get_value_name(i, "chatMessage", watext);

			format(list, sizeof(list), "%s%s\t%s\t%s\n", list, date, issuer, watext);
		}
		new title[100];
		format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][contactSelected][contactName]);
		ShowPlayerDialog(playerid, DIALOG_WHATSAPP_CHAT, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Send", "Back");
	}
	else 
	{
		new list[208], title[100];
		format(list, sizeof(list), "Date\tSender\tMessage\n");
		format(list, sizeof(list), "%sMessages and calls are end-to-end encrypted.", list);
		format(title, sizeof(title), "WhatsApp Chat - %s", ContactData[playerid][contactSelected][contactName]);
		ShowPlayerDialog(playerid, DIALOG_WHATSAPP_CHAT_EMPTY, DIALOG_STYLE_TABLIST_HEADERS, title, list, "Send", "Back");
	}
	return 1;
}
forward OnPlayerAdvert(playerid);
public OnPlayerAdvert(playerid)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully created an ad");
	ShowPlayerYellowsPage(playerid, true);
	return 1;
}
forward OnPlayerTweet(playerid);
public OnPlayerTweet(playerid)
{
	ShowTDN(playerid, NOTIFICATION_SUKSES, "You have successfully created a tweet");
	ShowPlayerTwitterPage(playerid, true);
	return 1;
}
/*Whatsapp_LogDetails(playerid)
{
//    new cidt = AccountData[playerid][pContact];
//    new ownernumber = GetNumberOwner(ContactData[playerid][cidt][contactNumber]);
    new rows = cache_num_rows();
    if((!rows) && AccountData[playerid][pPage] == 1)
    {
        return 1;
    }
    else if(!rows && AccountData[playerid][pPage] > 1)
    {
        AccountData[playerid][pPage]--;
        return 1;
    }
    else if(!rows && AccountData[playerid][pPage] < 1) AccountData[playerid][pPage] = 1;
    else if(rows)
    {
        SetPVarInt(playerid, "ShowWhatsapp", 1);
        for(new i = 0; i<4; i++)
	    {
	        PlayerTextDrawHide(playerid, WhatsappText[playerid][i]);
	        PlayerTextDrawHide(playerid, WhatsappBox[playerid][i]);
	    }
        new
            string[64],
            count = 0,
            timestamp,
            reason[128],
            sender,
            detector = 0,
            text[64],
            i = 0;
        detector = rows;
        if(rows > 4) rows--;
        while(i < rows)
        {
            //cache_get_value_name(i, "chatSender", issuer);
            cache_get_value_name(i, "chatMessage", reason);
           // cache_get_value_name(i, "chatTimestamp", date);
           // cache_get_value_name(i, "chatSender", issuer);
          // cache_get_value_name(i, "chatMessage", watext);

            //cache_get_value_name_int(i, "timestamp", timestamp);
            //cache_get_value_name_int(i, "sender", sender);

            if(AccountData[ownernumber][pMaskID] == AccountData[playerid][pMaskID])
            {
                switch(count)
                {
                    case 0:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 541.000, 330.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 542.000, 332.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 619.000, 0.000);
                    }
                    case 1:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 540.000, 330.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 542.000, 332.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 619.000, 0.000);
                    }
                    case 2:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 540.000, 270.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 542.000, 273.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 619.000, 0.000);
                    }
                    case 3:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 540.000, 240.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 542.000, 244.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 619.000, 0.000);
                    }
                }
            }
            else
            {
                switch(count)
                {
                    case 0:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 530.000, 330.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 532.000, 332.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 608.000, 0.000);
                    }
                    case 1:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 530.000, 300.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 532.000, 303.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 608.000, 0.000);
                    }

                    case 2:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 530.000, 270.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 532.000, 273.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 608.000, 0.000);
                    }
                    case 3:
                    {
                        PlayerTextDrawSetPos(playerid, WhatsappBox[playerid][i], 530.000, 240.000);
                        PlayerTextDrawSetPos(playerid, WhatsappText[playerid][i], 532.000, 244.000);
                        PlayerTextDrawTextSize(playerid, WhatsappText[playerid][i], 608.000, 0.000);
                    }
                }
            }

            //Other Name
            format(string, sizeof(string), "%s",ContactData[playerid][cidt][contactName]);
            PlayerTextDrawSetString(playerid, HandphoneWhatsappChat[playerid][32], string);
            PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][32]);
            format(string, sizeof(string), "%d",GetNumberOwner(ContactData[playerid][cidt][contactNumber]);
            PlayerTextDrawSetString(playerid, HandphoneWhatsappChat[playerid][33], string);
            PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][33]);

            //Show box
            PlayerTextDrawShow(playerid, WhatsappBox[playerid][i]);

            //Show Text
            format(string, sizeof(string), "%s", reason);
            PlayerTextDrawSetString(playerid, WhatsappText[playerid][i], string);
            PlayerTextDrawShow(playerid, WhatsappText[playerid][i]);
            count++;
            i++;
        }
        if(AccountData[playerid][pPage] > 1)
        {
            PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][43]);
            PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][46]);
        }
        else
        {
            PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][43]);
            PlayerTextDrawShow(playerid, HandphoneWhatsappChat[playerid][46]);
        }
        if(detector > 3)
        {
            PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][44]);
            PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][45]);
        }
        else
        {
            PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][44]);
            PlayerTextDrawHide(playerid, HandphoneWhatsappChat[playerid][45]);
        }
    }
	ContactData[playerid][cidt][contactUnread] = 0;
	mysql_format(g_SQL, query, sizeof(query), "UPDATE `contacts` SET `contactUnread`= 0 WHERE `contactID`=%d", ContactData[playerid][cidt][contactID]);
	mysql_tquery(g_SQL, query);
	AccountData[playerid][CurrentlyReadWA] = true;
	return 1;
}*/
