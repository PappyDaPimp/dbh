world
	name = "DragonBall Hyperactive: Reborn! - The Mystic Water Mouse Edition!"
	Repop()





mob/var
	Pl = 1000
	MaxPl = 1000
	zenni = 0
	Str = 10
	Def = 10
	Hp = 100
	MaxHp = 100
	Exp = 0
	MaxExp = 200
	Ap = 0
	KIA = 10
	char = 0
	level=0
	peace = 0
	kills = 0
	kaio = 0
	ss = 0
	uss = 0
	tfm = 0
	pup = 0
	ss1 = 0
	ss2 = 0
	ss3 = 0
	ss4 = 0
	speeding = 0
	no = 0
	nofly = 0
	land = 0
	it = 0
	gm = 0
	attack = 0
	enemy = 0
	rage = 0
	sword = 0
	blast = 0
	orb = 1
	pride = 0
	ultimate = 0
	IT = 0
	hbtc = 0
	//Quest vars
	radditz = 0
	vegeta = 0

	//Training vars
	t_exp = 0

mob/Stat()
	statpanel("[usr.name]")
	stat("Power level","[src.Pl]")
	stat("Health","[src.Hp]/[src.MaxHp]")
	stat("Strength",Str)
	stat("Defense",Def)
	stat("KI Attack",KIA)
	stat("Zenni",zenni)
	stat("Ability Points",Ap)
	statpanel("Inventory",usr.contents)


client/Move()
	if(mob.speeding <= 0)
		if(mob.ss == 0)
			mob.speeding = 1
			..()
			sleep(4)
			mob.speeding = 0
		if(mob.ss == 1)
			if(mob.uss == 0)
				mob.speeding = 1
				..()
				sleep(3)
				mob.speeding = 0
			if(mob.uss == 1)
				mob.speeding = 1
				..()
				sleep(5)
				mob.speeding = 0
		if(mob.ss == 2)
			mob.speeding = 1
			..()
			sleep(2)
			mob.speeding = 0
		if(mob.ss == 3)
			mob.speeding = 1
			..()
			sleep(1)
			mob.speeding = 0
		if(mob.ss == 4)
			mob.speeding = 1
			..()
			mob.speeding = 0
	else
		return

client
  North()
    if(mob.pup == 1) return 0
    ..()
  South()
    if(mob.pup == 1) return 0
    ..()
  East()
    if(mob.pup == 1) return 0
    ..()
  West()
    if(mob.pup == 1) return 0
    ..()
  Northeast()
    if(mob.pup == 1) return 0
    ..()
  Northwest()
    if(mob.pup == 1) return 0
    ..()
  Southeast()
    if(mob.pup == 1) return 0
    ..()
  Southwest()
    if(mob.pup == 1) return 0
    ..()

client/var/obj/radar  // This client var will point to the radar object on the player's screen (handy because we'll need to reference to it later!)





mob/Logout()
	usr.pup = 0
	usr.blast = 0
	if(usr.ss == 1)
		usr.MaxPl = round(usr.MaxPl / 4,1)
		usr.Str = round(usr.Str / 4,1)
		usr.Def = round(usr.Def / 4,1)
		usr.KIA = round(usr.KIA / 4,1)
		usr.icon_state = "norm"
		usr.ss = 0
		if(usr.Pl >= usr.MaxPl)
			usr.Pl = usr.MaxPl
			return
	if(usr.uss == 1)
		usr.MaxPl = round(usr.MaxPl / 4,1)
		usr.Str = round(usr.Str / 8,1)
		usr.Def = round(usr.Def / 4,1)
		usr.KIA = round(usr.KIA / 4,1)
		usr.icon_state = "norm"
		usr.uss = 0
		if(usr.Pl >= usr.MaxPl)
			usr.Pl = usr.MaxPl
			return

mob/Login()
	world << "<b><font color=blue>[key] has logged in! - DBH"
	usr << "I got bored and published this. It is far from complete. This version is around 0.9. Check the Log for more info."