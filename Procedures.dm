proc/Level()
	if(usr.Exp >= usr.MaxExp)
		if(usr.char == 1)
			usr.Hp += 5
			usr.MaxHp += 5
			usr.Str += 2
			usr.Def += 2
			usr.KIA += 3
			usr.Ap += 20
			usr.level += 1
			if(usr.level <= 25)
				usr.MaxExp = round(usr.MaxExp * 1.05,1)
			if(usr.level == 250)
				usr.verbs += /mob/verb/Super_Saiyan
			if(usr.level >= 26 && usr.level <= 50)
				usr.MaxExp *= 1.5
				usr.MaxExp = round(usr.MaxExp/2,1)
			if(usr.level >= 51 && usr.level <=1100)
				usr.MaxExp *= 1.8
			if(usr.level <= 150 && usr.level >= 101)
				usr.MaxExp *= 2
			if(usr.level <=300 && usr.level>=151)
				usr.MaxExp *= 1.2
			if(usr.level <= 500 && usr.level >= 301)
				usr.MaxExp *= 1.5
			else
				usr.MaxExp *= 1.2
		if(usr.char == 3)
			usr.Hp += 5
			usr.MaxHp += 5
			usr.Str += 3
			usr.Def += 0
			usr.KIA += 1
			usr.Ap += 20
			usr.level += 1
			if(usr.level <= 25)
				usr.MaxExp = round(usr.MaxExp*1.05,1)
			if(usr.level == 250)
				usr.verbs += /mob/verb/Super_Saiyan
			if(usr.level >= 26 && usr.level <= 50)
				usr.MaxExp *= 1.5
			if(usr.level >= 51 && usr.level <=1100)
				usr.MaxExp *= 1.8
			if(usr.level <= 150 && usr.level >= 101)
				usr.MaxExp *= 2
			if(usr.level <=300 && usr.level>=151)
				usr.MaxExp *= 1.2
			if(usr.level <= 500 && usr.level >= 301)
				usr.MaxExp *= 1.5
			else
				usr.MaxExp *= 1.2
		if(usr.char == 4)
			usr.Hp += 7
			usr.MaxHp += 7
			usr.Str += 3
			usr.Def += 4
			usr.KIA += 1
			usr.Ap += 40
			usr.level += 1
			if(usr.level <= 25)
				usr.MaxExp = round(usr.MaxExp*1.1,1)
			if(usr.level == 250)
				usr.verbs += /mob/verb/Super_Saiyan
			if(usr.level >= 26 && usr.level <= 50)
				usr.MaxExp = round(usr.MaxExp*1.7,1)
			if(usr.level >= 51 && usr.level <=1100)
				usr.MaxExp = round(usr.MaxExp*2,1)
			if(usr.level <= 150 && usr.level >= 101)
				usr.MaxExp = round(usr.MaxExp*2.2,1)
			if(usr.level <=300 && usr.level>=151)
				usr.MaxExp = round(usr.MaxExp*1.4,1)
			if(usr.level <= 500 && usr.level >= 301)
				usr.MaxExp = round(usr.MaxExp*1.7,1)
			else
				usr.MaxExp = round(usr.MaxExp*1.4,1)


proc/ss()
	if(usr.tfm < 10)
		a
		if(usr.Pl >= 10)
			if(usr.ss == 1)
				usr.Pl -= 10
				goto a
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 10 && usr.tfm < 20)
		b
		if(usr.Pl >= 9)
			if(usr.ss == 1)
				usr.Pl -= 9
				goto b
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 20 && usr.tfm < 30)
		c
		if(usr.Pl >= 8)
			if(usr.ss == 1)
				usr.Pl -= 8
				goto c
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 30 && usr.tfm < 40)
		d
		if(usr.Pl >= 7)
			if(usr.ss == 1)
				usr.Pl -= 7
				goto d
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 40 && usr.tfm < 50)
		e
		if(usr.Pl >= 6)
			if(usr.ss == 1)
				usr.Pl -= 6
				goto e
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 50 && usr.tfm < 60)
		f
		if(usr.Pl >= 5)
			if(usr.ss == 1)
				usr.Pl -= 5
				goto f
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 60 && usr.tfm < 70)
		g
		if(usr.Pl >= 4)
			if(usr.ss == 1)
				usr.Pl -= 4
				goto g
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 70 && usr.tfm < 80)
		h
		if(usr.Pl >= 3)
			if(usr.ss == 1)
				usr.Pl -= 3
				goto h
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm >= 80 && usr.tfm < 90)
		i
		if(usr.Pl >= 2)
			if(usr.ss == 1)
				usr.Pl -= 2
				goto i
		else
			if(usr.Pl < 0)
				usr.Pl = 0
				return 1
	if(usr.tfm == 100)
		return 1

proc/revert()
	flick("rev",usr)
	usr.MaxPl = round(usr.MaxPl / 4,1)
	usr.Str = round(usr.Str / 4,1)
	usr.Def = round(usr.Def / 4,1)
	usr.KIA = round(usr.KIA / 4,1)
	usr.ss = 0
	usr.icon_state = "norm"
	if(usr.Pl > usr.MaxPl)
		usr.Pl = usr.MaxPl
		return 1

proc/ussrevert()
	flick("ussrev",usr)
	usr.MaxPl = round(usr.MaxPl / 4,1)
	usr.Str = round(usr.Str / 8,1)
	usr.Def = round(usr.Def / 4,1)
	usr.KIA = round(usr.KIA / 4,1)
	usr.ss = 0
	usr.uss = 0
	usr.icon_state = "norm"
	if(usr.Pl > usr.MaxPl)
		usr.Pl = usr.MaxPl
		return 1

proc/die(mob/M)
	if(M.enemy == 0)
		M.loc = locate(2,2,2)
		M.Hp = M.MaxHp
		world << "<font color=blue>[M] was <font color=red>KILLED<font color=blue> by [usr]!"
		usr.kills += 1
		return 1
	if(M.enemy == 01)
		usr.zenni += 1200
		usr.kills += 1
		usr << "<b>We will have our revenge!!"
		world << "<b><font color=blue>[usr] has <font color=red>destroyed <font color=blue>Radditz!"
		del(M)
		return 1
	if(M.enemy == 1)
		usr.zenni += 10
		usr.kills += 1
		del(M)
		return 1



proc
	quake(mob/M in oview())
		M.client.eye = locate(M.x, M.y+0.5, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y-0.5, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y+0.5, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y-0.5, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y+1, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y-1, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y+1, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y-1, M.z)
		sleep(3)
		M.client.eye = locate(M.x, M.y, M.z)

proc/Moon(mob/M)
	spawn while(1)
		sleep(80)
		world << "<b><font color=blue>A full moon is visibly shining in the sky!</font>"
		if(M.char == 3)
			M << "<b>You can transform into oozaru form now!"
			M.verbs += /mob/verb/Oozaru
		sleep(30)
		world << "<b><font color=blue>The moon slowly disappears.</font>"
		if(M.char == 6)
			M.verbs -= /mob/verb/Oozaru
			M.Pl/=8
			M.Str/=8
			M.Def/=8
			M.KIA/=8
			M << "<b>You revert back to your normal form."

proc/orb()
	A
	if(usr.orb == 1)
		if(usr.Pl <= usr.MaxPl && usr.Hp <= usr.MaxHp)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			usr.Hp += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			if(usr.Hp > usr.MaxHp)
				usr.Hp = usr.MaxHp
			goto A
		if(usr.Pl <= usr.MaxPl && usr.Hp >= usr.MaxHp)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			sleep(50)
			usr.Pl += 5
			if(usr.Pl > usr.MaxPl)
				usr.Pl = usr.MaxPl
			goto A
		if(usr.Pl >= usr.MaxPl && usr.Hp <= usr.MaxHp)
			sleep(200)
			usr.Hp += 5
			if(usr.Hp > usr.MaxHp)
				usr.Hp = usr.MaxHp
			goto A
