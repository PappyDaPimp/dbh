mob/player
	icon= 'player.dmi'

mob/Tester
	icon = 'trunks.dmi'
	icon_state = "norm"

mob/Triceratops //mob
	enemy = 1
	icon = 'triceratops.dmi' //defines the icon
	icon_state = "main" //defines the icon state
	Login() //Login() Proc
		usr.overlays += new /obj/down //creates the new obj as an overlay
		usr.overlays += new/obj/up
		usr.overlays += new/obj/left
		usr.overlays += new/obj/right
		//..() //call parent Login() proc

mob/Dende
	icon='Dende.dmi'
	Hp = 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 * 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	enemy = 2
	land = 0
	nofly = 0
	var/add
	Click()
		usr << "<b>Don't forget to visit Corin! He's just down the ladder on the left side of the lookout!"
		switch(input("Hello! What would you like?","Dende")in list("Select Ability","Cancel"))
			if("Select Ability")
				if(usr.char == 1)
					switch(input("Choose your ability!","Gohan's Abilities!")in list("Saiyan Rage (800 AP)","Cancel"))
						if("Saiyan Rage (800 AP)")
							switch(alert("Are you sure you want to purchase Saiyan Rage?",,"Yes","No"))
								if("Yes")
									if(usr.Ap >= 800)
										usr.Ap -= 800
										usr.verbs += /mob/verb/Saiyan_Rage
										usr << "<b>Enjoy!"
									else
										usr << "<b>You don't have enough Ap.  :("
								if("Cancel")
									usr << "<b>Ok."
									return 1
						if("Cancel")
							usr << "<b>Ok."
							return 1
				if(usr.char == 4)
					switch(input("Choose your ability!","Vegeta's Abilities!")in list("Saiyan Pride (Free)","Cancel"))
						if("Saiyan Pride (Free)")
							switch(alert("Are you sure you want to purchase Saiyan Pride?",,"Yes","No"))
								if("Yes")
									usr.verbs += /mob/verb/Saiyan_Pride
									usr << "<b>Enjoy!"
								if("Cancel")
									usr << "<b>Ok."
									return 1
						if("Cancel")
							usr << "<b>Ok."
							return 1
				else
					usr << "<b>I'm sorry. I have nothing for you."

mob/
	Blop
		Hp = 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 * 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
		nofly = 1
		icon = 'blode-r.dmi'
		Click()
			usr << "<font color=red face=artistik font size=4>HelOoO! King Kai isn't hOoOme. My name is Mr. BlOoOp! How can I help yOoOu?"
			sleep(20)
			switch(input("What do you want to do?","Do what?")in list("Learn Kaioken", "Leave","Instant Transmission"))
				if("Learn Kaioken")
					usr << "<font color=red face=artistik font size=4>OoOk! Why dOoOn't yOoOu gOoO train for a while?</font>"
					sleep(6000)
					usr << "<font color=red face=artistik font size=4>cOoOngratulatiOoOns!! YOoO nOoO have KaiOoOken!!!</font>"
					usr.verbs += /mob/verb/Kaioken
				if("Leave")
					usr << "<font color=red face=artistik size = 4>OoOk!! I will let yOoO leave, but nOoOt right away cause i'm weird like that!!"
					sleep(600)
					usr << "<font color=red face=artistik size = 4>Get OoOut!!"
					usr.overlays -= /obj/halo
					usr.loc = locate(23,16,1)
				if("Instant Transmission")
					usr << "<font color=red face=artistik size = 4>Fine, but you must train a bit more. I like to watch your buttocks shake!!"
					sleep(9000)
					usr << "<font color=red face=artistik size = 4>There! Now you have Instant Transmission. I suppose you'll be wanting to leave me now won't you..."
					usr.verbs += /mob/verb/Instant_Transmission

mob/Kame
	Hp = 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 * 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	land = 2
	nofly = 0
	icon = 'kame2.dmi'
	Click()
		usr << "<font color=red>LOOK AT MY ISLAND!! My house was destroyed and my island is overgrown with grass! All because of that stupid Mystic Water Mouse!! What do you want!"
		sleep(30)
		switch(input("WHAT DO YOU WANT!","AHHH!!")in list("Kamehameha","Masenko","Nothing"))
			if("Kamehameha")
				if(usr.char == 1)
					usr.verbs += /mob/verb/Kamehameha
					usr << "<font color=red>Fine!! Now just go away before something else get's destroyed!"
					return 1
				else
					usr << "<font color=red>You can't learn Kamehameha!! Ahhh!!"
					return 1
			if("Masenko")
				if(usr.char == 1)
					usr.verbs += /mob/verb/Masenko
					usr << "<font color=red>Fine!! Now just go away before something else get's destroyed!"
					return 1
				else
					usr << "<font color=red>You can't learn Masenko!! Ahhh!!"
					return 1
			if("Nothing")
				usr << "<font color=red>THEN GO AWAY!!"
				return 1

mob/Corin
	Hp = 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 * 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	icon = 'corin.dmi'
	land = 0
	nofly = 0
	Click()
		switch(input("What can I do for you today?","Welcome to Corin's Shop!")in list("Senzu Bean - 200","Scouter - 2000","Nothing"))
			if("Senzu Bean - 200")
				if(usr.zenni >= 200)
					usr.zenni -= 200
					usr.contents += new/obj/Senzu
					return 1
				else
					usr << "<b>I'm sorry friend, you don't have enough."
			//if("Scouter - 2000")
			//	if(usr.zenni >= 2000)
			//		usr.zenni -= 2000
			//		usr.contents += new/obj/Scouter
			//		return 1
			//	else
			//		usr << "<b>I'm sorry friend, you don't have enough."
			if("Nothing")
				usr << "<b>As you wish. Come again."
				return 1


mob/Pbag
	name = "Hyperbolic Time Chamber Training Bag"
	icon='pbag.dmi'
	Pl = 1000000001
	Hp = 1000000000
	Def = 5000
	enemy = 1
	it = 1
	t_exp = 12.5
	var/die = "1d25"
	var/die2 = "1d100"
	var/broken = 0
	Click(mob/M)
		set src in oview(1)
		if(usr.blast == 0)
			if(src.broken == 0)
				usr.blast = 1
				if(usr.ss == 0)
					flick("punch",usr)
				if(usr.ss == 1)
					flick("sspunch",usr)
				flick("hit",src)
				var/h = roll(die)
				usr.Pl += h
				usr.MaxPl += h
				usr.Exp += h
				Level()
				src.Hp -= usr.Str/25
				sleep(3)
				usr.blast = 0
				var/j = roll(die2)
				if(j == 77)
					usr << "<b>A Zenni falls out of the Pbag! You quickly pick it up and pocket it without anyone knowing."
					usr.zenni += 1
				if(src.Hp <= 0)
					src.broken = 1
					flick("break",src)
					icon_state = "broken"
					view(src) << "[M] broke the Pbag!!"
					sleep(3000)

			else
				usr << "<b>It is broken!"

mob/Pbag2
	name = "King Blops Bloperiffic Bloping Bag!"
	icon='pbag.dmi'
	Pl = 1000000001
	Hp = 1000000000
	Def = 5000
	enemy = 1
	it = 1
	t_exp = 7.5
	var/die = "1d15"
	var/broken = 0
	Click(mob/M in world)
		set src in oview(1)
		if(usr.blast == 0)
			if(src.broken == 0)
				usr.blast = 1
				if(usr.ss == 0)
					flick("punch",usr)
				if(usr.ss == 1)
					flick("sspunch",usr)
				flick("hit",src)
				var/h = roll(die)
				usr.Pl += h
				usr.MaxPl += h
				usr.Exp += h
				Level()
				src.Hp -= usr.Str/25
				sleep(3)
				usr.blast = 0
				if(src.Hp <= 0)
					src.broken = 1
					flick("break",src)
					icon_state = "broken"
					view(src) << "[M] broke the Pbag!!"
					sleep(3000)
			else
				usr << "<b>It is broken!"


mob/Pbag3
	name = "Master Roshi's Training Bag"
	icon = 'pbag.dmi'
	icon_state = "2"
	Hp = 99999999999999999999999999999999999999999
	Def = 9999999999999999999999999999999999999999
	enemy = 1
	t_exp = 1
	var/die = "1d3"
	Click(mob/M in world)
		set src in oview(1)
		if(usr.blast == 0)
			usr.blast = 1
			if(usr.ss == 0)
				flick("punch",usr)
			if(usr.ss == 1)
				flick("sspunch",usr)
			var/h = roll(die)
			usr.Pl += h
			usr.MaxPl += h
			usr.Exp += h
			Level()
			sleep(3)
			usr.blast = 0

mob/Pl_110000
	icon = 'player.dmi'
	Pl = 110000

mob/Pl_490000
	icon = 'player.dmi'
	Pl = 490000

mob/Pl_110000000
	icon = 'player.dmi'
	Pl = 900000

mob/Tiger_Bandit
	enemy = 10
	icon = 'bobcat.dmi'
	Hp = 100
	Def = 20
	Exp = 50
	Pl = 800
	zenni = 10
	var/die = "1d4"
	var/tmp
		next_walk_time			// When is the next time for us to walk?
		walking_delay = 10		// How long between movement?
		movement_percent = 50	// What percentage of the time should it move?


	base_EventCycle()
		// This gets called once each tick.

		if (next_walk_time <= world.time)
			// It's time to walk if we want to.
			// There is a movement_percent chance that we will walk.
			if (prob(movement_percent))
				step_rand(src)

			// Set the next walk time.
			next_walk_time = world.time + walking_delay
		return

mob/Trunks
	enemy = 2
	icon = 'trunks.dmi'
	icon_state = "norm"
	Hp = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	Def = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	IT = 1
	Pl = "Do you smell bacon?"
	Click()
		if(usr.char == 3)
			if(usr.level >= 425)
				if(usr.ultimate == 0)
					switch(input("Wow, you look strong. Can you transform into Ultimate form yet?","Wow, you look strong!")in list("Yes!","No."))
						if("Yes!")
							usr << "<b>Oh, me too!"
							return 1
						if("No.")
							usr << "<b>Oh. Let me teach you then!"
							usr.verbs += /mob/verb/Ultimate_Super_Saiyan
							usr.ultimate = 1
							return 1
				else
					switch(input("Hello friend, what would you like?","Hello there!")in list("Finish Buster","Cancel"))
						if("Finish Buster")
							if(usr.level >= 150)
								usr << "<b>Ok, be careful with that!"
								usr.verbs += /mob/verb/Finish_Buster
								return 1
							else
								usr << "<b>I'm sorry [usr], I don't think you could handle it yet."
								return 1
			else
				switch(input("Hello friend, what would you like?","Hello there!")in list("Finish Buster","Cancel"))
					if("Finish Buster")
						if(usr.level >= 150)
							usr << "<b>Ok, be careful with that!"
							usr.verbs += /mob/verb/Finish_Buster
							return 1
						else
							usr << "<b>I'm sorry [usr], I don't think you could handle it yet."
							return 1
		else
			usr << "<b>Hello there [usr], how is your training going?"

mob/Prince_Vegeta
	name = "Prince Vegeta"
	land = 0
	enemy = 2
	icon = 'vegeta.dmi'
	icon_state = "super1"
	Hp = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	Def = 999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
	Pl = "Ungodly High"
	Click()
		if(usr.char == 4)
			if(pride == 0)
				switch(input("Well well well, what do we have here. You are a disgrace to all the Saiyans, have you no Pride!!?","You are a disgrace!")in list("Yes!","No!"))
					if("Yes!")
						usr << "<b>Then show it! Now get out of my face!"
						return 1
					if("No!")
						usr << "<b>The Saiyans are the most powerful race in the universe! We are better than anyone else! Feel your Pride, the Pride of the Saiyan race!"
						usr.verbs += /mob/verb/Saiyan_Pride
						usr.pride = 1
						return 1
			else
				switch(input("I see you're showing your Pride well now, what can I do for you?","What do you want?")in list("Learn Big Bang","Cancel"))
					if("Learn Big Bang")
						if(usr.level >= 150)
							usr << "<b>There, take your knowledge and use it well."
							usr.verbs += /mob/verb/Big_Bang
							return 1
						else
							usr << "<b>You? Learn Big Bang? Rediculous! Get out of my face, weakling!"
							return 1
					if("Cancel")
						usr << "<b>Stop wasting my time!!"
						return 1
		else
			usr << "<b>Buzz off, pest!"

mob/Radditz
	land = 4
	enemy = 01
	IT = 2
	icon = 'radditz.dmi'
	Pl = 1500
	Hp = 900
	Str = 60
	Def = 60
	KIA = 60
	ss = 2
	zenni = 1200
	t_exp = 5
	Exp = 800