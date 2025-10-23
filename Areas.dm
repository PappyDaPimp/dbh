area/HBTC
	Entered()
		if(usr.radditz == 1)
			if(usr.hbtc <= 1)
				usr.no = 1
				usr.nofly = 1
				usr.peace = 1
				usr.hbtc += 1
				usr.loc = locate(21,58,1)
				usr << "<b>You have entered a peaceful area."
				usr << "<b>You may only enter twice."
				return 1
			if(usr.hbtc	>= 2)
				usr << "<b>You may only enter twice. Sorry."
				return 1
		if(usr.radditz == 0)
			usr << "<b>You may only enter after defeating Radditz! Train at Master Roshi's until you beat Radditz."

area/Peaceful
	Entered()
		usr.peace = 1
		usr.no = 1
		usr << "<b>You have entered a peaceful area."
		usr.no = 1
	Exited()
		usr.peace = 0
		usr.no = 0
		usr << "<b>You no longer have the peaceful feeling."

area/rocky
	Entered()
		usr.land = 1
		usr << "<b>Rocky Plains"

area/lake
	Entered()
		usr.land = 3
		usr << "<b>Quiet Lake"

area/kami
	Entered()
		usr << "<b>Dende's Lookout. Fly up the pole to reach it."

area/kamis
	Entered()
		usr.verbs -= /mob/verb/Land
		usr.verbs += /mob/verb/Super_Saiyan
		var/die1 = "1d31"
		var/die2 = "1d23"
		Roll
			var/a = roll(die1)
			var/b = roll(die2)
			if(a >= 13 && a <=31 && b >= 10 && b <= 23)
				usr.loc = locate(a,b,1)
				usr.icon_state = "norm"
				usr.land = 0
				usr.ss = 0
			else
				goto Roll

area/kame
	Entered()
		usr << "<b>Turtle Island."
		usr.land = 2

area/tocorins
	Enter()
		usr.loc = locate(42,48,3)

area/tokamis
	Enter()
		usr.loc = locate(13,16,1)

area/water1
	Enter()
		usr.loc = locate(60, usr.y, 5)

area/water2
	Enter()
		usr.loc = locate(1,usr.y,6)

area/radditz
	Entered()
		usr << "<b>Mysterious Crash Site"
		usr.land = 4

area/vegeta
	Entered()
		if(usr.vegeta==5)
			usr << "<b>Rocky Canyon - Fight Vegeta!"
			usr.land = 5
			return
		else
			usr << "<b>Rocky Canyon"
			usr.land = 5

area/radditz2
	Entered()
		if(usr.radditz == 0)
			usr.pup = 1
			usr.blast = 1
			usr << "<b>Radditz: Well well well. What do we have here. If it isn't little [usr], come to fight me no doubt."
			sleep(50)
			if(usr.MaxPl >= 1500)
				usr << "Radditz scans you"
				sleep(25)
				usr << "<b>Radditz: Well, you're stronger than I thought. No matter, you shall DIE!!"
				sleep(40)
				usr.verbs -= /mob/verb/Fly
				usr.radditz = 3
				usr.pup = 0
				usr.blast = 0
			if(usr.MaxPl < 1500)
				usr << "Radditz scans you"
				sleep(25)
				usr << "<b>Radditz: Pathetic."
				sleep(25)
				usr << "<b>Radditz: You must be kidding me, You want to try and fight me like that? I shall let you leave if you want, if you take a step closer, I will attack."
				usr.radditz = 2
				usr.pup = 0
area/radditz3
	Entered()
		if(usr.radditz == 2)
			usr << "<b>Radditz: Alright! You asked for it!!"
			usr.verbs -= /mob/verb/Fly
			usr.blast = 0
