/*
   Example of creating a character using the html form library, and saving it
   using the CharacterHandling library.

   This demo saves the player and their last location on the map.

   The library is a part of BaseCamp, Deadron's game infrastructure system.

   Full documentation for the library can be found by looking at the
   characterhandling.dm file.

   If you have questions or suggestions, please email ron@deadron.com.

   BaseCamp: From here you can reach Everest!
*/
#include <C:\Users\Zanep\Documents\BYOND\DBH Reborn\deadron\characterhandling>
#include <C:\Users\Zanep\Documents\BYOND\DBH Reborn\dantom\htmllib>


/*
   How many characters is a player allowed to have?
   Change this to whatever number you want for your game.
*/
client/base_num_characters_allowed = 4


/*
   Turning off automatic features
   ------------------------------
   By default, the CharacterHandling library automatically loads and saves characters
   for you. There are settings that will turn off the automatic behavior if you wish.

   client/base_autoload_character = 0
   ----------------------------------
   This turns off auto-loading when a player logs in.
   Whenever you do want the player to load a character, call that player's
   client.base_ChooseCharacter() function.

   client/base_autosave_character = 0
   ----------------------------------
   This turns off auto-saving when a player logs out.
   If you turn off auto-saving or also want to save at other times, use
   the player's client.base_SaveMob() function, as shown in the save_me()
   verb below.

   client/base_autodelete_mob = 0
   ------------------------------
   This stops the library from deleting the player's mob after they log out.
   Without this, the mob will stay in the game until you delete it yourself.

   mob/base_save_location = 0
   ------------------------------
   This turns off the location saving, which means you will need to manually
   place the mob after it is read in from the savefile.

   Uncomment one or more of the following lines to turn off a feature.
*/
// client/base_autoload_character = 0
// client/base_autosave_character = 0
// client/base_autodelete_mob = 0
// mob/base_save_location = 0


/*
   Customizing the choosing menus
   ------------------------------
   If you'd like something that looks better than the default menus for
   choosing and deleting characters, you can override ChooseCharacterMenu()
   and DeleteCharacterMenu(). In each case the list of standard menu items
   is passed in, and you can choose to display them however you want; you
   then return the player's choice by calling ChooseCharacterResult() or
   DeleteCharacterResult(). In our case we'll make each menu item a link on
   an HTML page.

   You could also choose to add extra options to the menu here and respond
   to them. If you'd like even more control over the menus, then copy the
   ChooseCharacter() and DeleteCharacter() procs from the implementation.dm
   file and override them for your game. DON'T change them in the
   implementation.dm file, though, because your changes will be lost the next
   time the library is upgraded.
*/
mob/BaseCamp/ChoosingCharacter
	ChooseCharacterMenu(list/menu)
		// For each menu item, we'll create an HTML link in a table.
		// The Topic() proc gets called when a link is clicked.
		// The src setting tells it to call Topic() for this object.
		var/menu_rows = ""
		alert("There is a 1 in 50 chance the character loader will freeze when loading. If the screen doesn't change in 10 seconds, log back into the game again.  :)")
		for (var/item in menu)
			menu_rows += {"<tr><td align="center"><a href="?menu=choosing_character;choice=[item];src=\ref[src]">\[[item]]</a></td></tr>"}

		var/page = {"
		<body bgcolor=black scroll=no>
		<center>
		<h2><font color="red" face = "artistik">Now accessing DBH Reborn...</font></h2>
		<b><font color="red" face = artistik>Please create your character</font></i></b><br><br>
		<table border=1 cellpadding=3>
			[menu_rows]
		</table>
		</center>
		"}

		// Send them the page.
		src << browse(page, "window=CharacterMenu;titlebar=0;can_close=0;can_minimize=0;size=600x400")

	DeleteCharacterMenu(list/menu)
		var/menu_rows = ""
		for (var/item in menu)
			menu_rows += {"<tr><td align="center"><a href="?menu=deleting_character;choice=[item];src=\ref[src]">\[[item]]</a></td></tr>"}

		var/page = {"
		<body bgcolor=black scroll=no>
		<center>
		<h2><font color="red" face=artistik>Player eradication...</font></h2>
		<b><i><font color=red face=artistikWho would you like to remove?</font></i></b><br><br>
		<table border=1 cellpadding=3>
			[menu_rows]
		</table>
		</center>
		"}

		// Send them the page.
		src << browse(page, "window=CharacterMenu;titlebar=0;can_close=0;can_minimize=0;size=600x400")


	Topic(href, href_list[])
		// This is called when the user clicks on a link from the HTML page.
		// We need to let the library know which choice was made.
		var/menu = href_list["menu"]
		switch(menu)
			if ("choosing_character")
				// Close the menu window.
				src << browse(null, "window=CharacterMenu")

				var/choice = href_list["choice"]
				ChooseCharacterResult(choice)
				return

			if ("deleting_character")
				// Close the menu window.
				src << browse(null, "window=CharacterMenu")

				var/choice = href_list["choice"]
				DeleteCharacterResult(choice)
				return

		// If we got this far, this didn't come from one of our links, so let superclass handle.
		return ..()

/*
   Specifying the mob type
   -----------------------
   When a new character needs to be created, the CharacterHandling library
   creates a mob of type world.mob and logs the player into it.

   You can choose any mob type and anything you want with this mob.

   This example sets the default mob to /mob/creating_character.
   When the player is logged into the creating_character class, they are
   sent an HTML form to fill out for their character. When they are done, their
   character is created.

   To make sure that the player can't interact with the rest of the game while
   filling out this form, the /mob/creating_character removes any verbs it has
   and overrides Stat() to keep statpanels from showing up.
*/
world/mob = /mob/creating_character

mob/creating_character
	base_save_allowed = 0	// If player quits before choosing, don't want to save this mob.

	var
		Form/NewCharacter/char_form = new()
		error_text = ""		// For error text if they fill out the form wrong.

	Login()
		// Spawn here to avoid problems with calling prompts during login.
		spawn()
			src.char_form.DisplayForm()

		// Don't want any verbs accessible.
		RemoveVerbs()
		return

	Stat()
		// No statpanels.
		return

	proc/RemoveVerbs()
		for (var/item in verbs)
			verbs -= item
		return

/*
   Character creation form
   -----------------------
   This is the form object that defines the web page where they set their
   character attributes.

   You tell the form object what kind of controls to use (radio buttons, popup menu,
   text area, etc) by adding specially named variables to the object. To see the complete
   list of possible controls, in the file tree on the left go to Lib/Dantom.htmllib and
   look at the documentation.
*/
Form/NewCharacter
	/*
	   The form_window variable provides the browse() options that the form will use.
	   We want the form to show up in its own window (not the built-in browser view).
	*/
	form_window = "window=NewCharacter;titlebar=0;can_close=0;can_minimize=0;size=600x400"

	var
		name

		/*
		   To create radio buttons for a variable, specify the radio button options
		   by creating variables named variablename_1, variablename_2, etc.
		*/

		/*
		   To create a popup menu they can choose from, put the options in a list
		   called variablename_values.
		*/
		class
		class_values = list("Gohan", "Piccolo","Trunks","Vegeta")

		race
		race_values = list("","Hightened Senses (Piccolo only)","Namekian Regrowth (Piccolo only)","Namekian Growth (Piccolo only)")

		ability
		ability_values = list("","Saiyan Rage (Gohan only)","Namekian Regeneration (Piccolo only)","Ultimate Super Saiyan (Trunks only)","Saiyan Pride (Vegeta only)","Oozaru (Vegeta only)")

	Initialize()
		/*
		   This sets the initial values for the form each time before it is displayed.
		   The browse_rsc() calls sends an image to the player that is used
		   in the web page.
		*/
		if (!name)	 name = usr.key
		if (!class)	 class = "Gohan"
		usr << browse_rsc('dbh-banner.gif', "dbh-banner.gif")

	HtmlLayout()
		/*
		   You control the appearance of the form here.

		   We have added an error_text variable to the creating character mob, so we
		   can display an error if the form wasn't filled out correctly and needs to
		   be redisplayed with a message.  The error_text variable can't be part of
		   the form object, because then the form tries to let the player edit it.

		   When you embed a variable such as [name], the html library automatically
		   puts in the HTML for the text field or radio button or whatever is needed.
		   In the case of radio buttons, you place the numbered variables where each
		   should be displayed.

		   The [submit] variable puts in the necessary submit button at that spot.
		   You can also place a [reset] button if you want.

		   There is an image here, which was sent to the player in Initialize()
		   to put it on their system so it would show up on the page.

		   This example puts everything in table to make layout control easier.
		   Some of the table rows are blank to provide extra space between options.
		   You can change the HTML in any way you like for your game.
		*/
		var/mob/creating_character/player = usr

		var/page = {"<body bgcolor=black>
		<center><img src="dbh-banner.gif"></center>
		<font color=red><b>[player.error_text]</b></font><br>
		<table>
		  <tr><td><b><center><font face=artistik><a href=http://www.dbh.tripod.com/info.htm target=_blank>Character Info</a></center></td></tr>
		  <tr><td><b><font color=red face=artistik>Name:</b></td><td>[name]</td></tr>
		  <tr><td>&nbsp;</td><td>&nbsp</td></tr>
		  <tr><td><b><font color=red face=artistik>Character:</b></td><td>[class]</td>
		  <tr><td>&nbsp;</td><td>&nbsp</td></tr>
		  <tr><td>&nbsp;</td><td>&nbsp</td></tr>
		  <tr><td>&nbsp;</td><td>[submit]</td></tr>
		</table>
		"}
		return page

	ProcessForm()
		/*
		   This is called when the player submits the form.
		   Make sure everything is valid; if not, send them back to the
		   form with an error message.

		   If everything is okay, create their character and log them
		   into it, then blank out the web page.

		   This checks the ckey() version of the name they chose, to make
		   sure it has actual letters and isn't just punctuation.
		*/
		var/mob/creating_character/player = usr

		var/ckey_name = ckey(name)
		if (!ckey_name || ckey_name == "")
			player.error_text = "ERROR: Your name may only consist of letters and/or numbers."
			DisplayForm()
			return

		// Everything is okay, so create the new mob based on the class they chose.
		var/mob/new_mob
		switch(class)
			if ("Gohan")
				usr.char = 1
				new_mob = new /mob/gohan()
			if ("Piccolo")
				usr.char = 2
				new_mob = new /mob/piccolo()
			if ("Trunks")
				usr.char = 3
				new_mob = new /mob/trunks()
			if ("Vegeta")
				usr.char = 4
				new_mob = new /mob/vegeta()

		//switch(race)
		//	if("Heightened Senses (Piccolo only)")
			//	if(usr.char == 3)

		switch(ability)
			if("Saiyan Rage (Gohan only)")
				if(usr.char == 1)
					usr.verbs += /mob/verb/Saiyan_Rage
					usr << "<b>You have choosen Saiyan Rage"
					return 1
				else
					player.error_text = "ERROR: Only Gohan may choose Saiyan Rage!"
					DisplayForm()
					return
			//if("Namekian Regeneration")
			//	if(usr.char == 2)
				//	usr.verbs += mob/verb/Namekian Regeneration
				//	usr << "<b>You have choosen Namekian Regeneration."
				//else
					//player.error_text = "ERROR: Only Piccolo may choose Namekian Regeneration!"
				//	DisplayForm()
				//	return
				if("Ultimate Super Saiyan (Trunks only)")
					if(usr.char == 3)
						//usr.verbs += /mob/verb/Ultimate_Super_Saiyan
						usr << "<b>You have choosen Ultimate Super Saiyan."
						return 1
					else
						player.error_text = "ERROR: Only Trunks may choose Ultimate Super Saiyan!"
						DisplayForm()
						return
				if("Saiyan Pride (Vegeta only)")
					if(usr.char	== 4)
						//usr.verbs += /mob/verb/Saiyan_Pride
						usr << "<b>You have choosen Saiyan Pride."
						return 1
					else
						player.error_text = "ERROR: Only Vegeta may choose Saiyan Pride!"
						DisplayForm()
						return
				if("Oozaru (Vegeta only)")
					if(usr.char	== 4)
						//usr.verbs += /mob/verb/Oozaru
						usr << "<b>You have choosen Saiyan Pride."
						return 1
					else
						player.error_text = "ERROR: Only Vegeta may choose oozaru!"
						DisplayForm()
						return


		// Set the new mob's attributes.
		new_mob.name = name
		// Log their client into the new mob.
		usr.client.mob = new_mob

		// And finally, blank out their web page since they don't need it now.
		new_mob << browse(null, "window=NewCharacter")
		return


mob
//	Login()
		//..()
		//AddGMVerbs()
	//	world << "<b>/red [usr] has logged in! - create"


	verb
		Save()
			// This demonstrates how to manually save the mob whenever you want.
			src.client.base_SaveMob()
			src << "\red You have been saved."

	proc
		sample_report()
			src << "<BR><BR>"
			src << "\blue You are a [gender] [name]."
			src << "\blue Your class is [type]."

mob/gohan
	icon = 'gohan.dmi'
	icon_state = "norm"
	Str = 12
	Def = 12
	KIA = 13
	Hp = 120
	MaxHp = 120
	char = 1
	Ap = 20
	Login()
		if(usr.key == "Mystic Water Mouse"|"NewVegeta4"|"NewVegeta3")
			usr.loc=locate(23,16,1)
			usr.AddGMVerbs()
			return 1
			usr.loc = locate(23,16,1)
	/*	if(usr.key == "Goku_Ct00"|"Tallgeese3")
			usr.loc = locate(23,16,1)
			return 1 */
		else
			usr.verbs -= /mob/verb/Saiyan_Pride
			usr.verbs -= /mob/verb/Finish_Buster
			usr.verbs -= /mob/verb/Ultimate_Super_Saiyan
			usr.verbs -= /mob/verb/Oozaru
			usr.verbs -= /mob/verb/Spirit_Bomb
			usr.verbs -= /mob/verb/Land
			usr.verbs -= /mob/verb/Saiyan_Rage
			usr.verbs -= /mob/verb/Big_Bang
			usr.verbs -= /mob/verb/Kaioken
			usr.verbs -= /mob/verb/Masenko
			usr.verbs -= /mob/verb/Kamehameha
			usr.verbs -= /mob/verb/Super_Saiyan
			usr.verbs -= /mob/verb/Instant_Transmission
			usr.loc=locate(23,16,1)

mob/piccolo
	icon = 'dust.dmi'

mob/trunks
	icon = 'trunks.dmi'
	icon_state = "norm"
	Str = 13
	Def = 13
	KIA = 10
	Hp = 120
	MaxHp = 120
	char = 3
	Ap = 20
	Login()
		if(usr.key == "Mystic Water Mouse"|"NewVegeta4"|"NewVegeta3")
			usr.AddGMVerbs()
			usr.loc = locate(23,16,1)
			return 1
		if(usr.key == "Goku_Ct00"|"Tallgeese3")
			usr.loc = locate(23,16,1)
			return 1
		else
			usr.loc=locate(23,16,1)
			usr.verbs -= /mob/verb/Saiyan_Pride
			usr.verbs -= /mob/verb/Finish_Buster
			usr.verbs -= /mob/verb/Ultimate_Super_Saiyan
			usr.verbs -= /mob/verb/Oozaru
			usr.verbs -= /mob/verb/Spirit_Bomb
			usr.verbs -= /mob/verb/Land
			usr.verbs -= /mob/verb/Saiyan_Rage
			usr.verbs -= /mob/verb/Big_Bang
			usr.verbs -= /mob/verb/Kaioken
			usr.verbs -= /mob/verb/Super_Saiyan
			usr.verbs -= /mob/verb/Masenko
			usr.verbs -= /mob/verb/Kamehameha
			usr.verbs -= /mob/verb/Instant_Transmission


mob/vegeta
	icon = 'vegeta.dmi'
	icon_state = "norm"
	Str = 13
	Def = 13
	KIA = 14
	Hp = 150
	tfm = 10
	MaxHp = 150
	char = 4
	Ap = 40
	Login()
		if(usr.key == "Mystic Water Mouse")
			usr.AddGMVerbs()
			usr.loc = locate(23,16,1)
			return 1
	/*	if(usr.key == "Goku_Ct00"|"Tallgeese3")
			usr.loc = locate(23,16,1)
			return 1 */
		else
			usr.loc=locate(23,16,1)
			usr.verbs -= /mob/verb/Saiyan_Pride
			usr.verbs -= /mob/verb/Finish_Buster
			usr.verbs -= /mob/verb/Ultimate_Super_Saiyan
			usr.verbs -= /mob/verb/Oozaru
			usr.verbs -= /mob/verb/Spirit_Bomb
			usr.verbs -= /mob/verb/Land
			usr.verbs -= /mob/verb/Saiyan_Rage
			usr.verbs -= /mob/verb/Big_Bang
			usr.verbs -= /mob/verb/Kaioken
			usr.verbs -= /mob/verb/Super_Saiyan
			usr.verbs -= /mob/verb/Masenko
			usr.verbs -= /mob/verb/Kamehameha
			usr.verbs -= /mob/verb/Instant_Transmission



