mob/verb
	Oozaru()
		set category = "Transformations"
		usr.Hp *= 8
		usr.MaxHp *= 8
		usr.Str *= 8
		usr.Def *= 8
		usr.KIA	*= 8

	Kick(mob/M in oview(1))
		set category = "Attacks"
		var/defe
		defe = M.Def / 4
		var/damg
		damg = round(usr.Str / defe , 1)
		if(M.enemy <= 1)
			flick("kick",usr)
			M.Hp -= damg
			usr.Exp += M.t_exp
			usr.Pl += M.t_exp
			usr.MaxPl += M.t_exp
			Level()
			if(M.Hp <= 0)
				M.loc = locate(2,2,2)
				M.Hp = M.MaxHp
				world << "<font color=blue>[M] was <font color=red>KILLED<font color=blue> by [src]!"
				src.kills += 1
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"

	Punch(mob/M in oview(1))
		set category = "Attacks"
		var/defe
		defe = M.Def / 4
		var/damg
		flick("hit",M)
		damg = round(usr.Str / defe , 1)
		if(M.enemy <= 1)
			flick("punch",usr)
			M.Hp -= damg
			usr.Exp += M.t_exp
			usr.Pl += M.t_exp
			usr.MaxPl += M.t_exp
			Level()
			if(M.Hp <= 0)
				M.loc = locate(2,2,2)
				M.Hp = M.MaxHp
				world << "<font color=blue>[M] was <font color=red>KILLED<font color=blue> by [src]!"
				src.kills += 1
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"

	Ki\-\Blast(mob/M in oview(5))
		set category = "Attacks"
		if(usr.ss == 0 && usr.blast == 0)
			if(usr.Pl >= 2)
				if(M.enemy == 2)
					usr << "<b>SHAME ON YOU!!"
					return 1
				else
					sleep(1)
					usr.blast = 1
					usr.Pl -= 2
					flick("norm ki",usr)
					sleep(5)
					hearers(5) << 'ki.wav'
					missile(/obj/ki,usr,M)
					if(M.Pl < usr.Pl)
						M.Hp -= round(usr.KIA/15,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
						M.Hp -= round(usr.KIA/20,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +10000 && M.Pl << usr.Pl + 50000)
						M.Hp -= round(usr.KIA/30,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +50000 && M.Pl << usr.Pl + 100000)
						M.Hp -= round(usr.KIA/60,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +100000 && M.Pl <	usr.Pl + 200000)
						M.Hp -= round(usr.KIA/150,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
		if(usr.ss == 1 && usr.blast == 0)
			if(usr.Pl >= 2)
				if(M.enemy == 2)
					usr << "<b>SHAME ON YOU!!"
					return 1
				else
					sleep(2)
					usr.blast = 1
					usr.Pl -= 2
					flick("sski",usr)
					sleep(5)
					hearers(10) << 'ki.wav'
					missile(/obj/ki,usr,M)
					if(M.Pl < usr.Pl)
						M.Hp -= round(usr.KIA/15,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
						M.Hp -= round(usr.KIA/20,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +10000 && M.Pl <	usr.Pl + 50000)
						M.Hp -= round(usr.KIA/30,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +50000 && M.Pl <	usr.Pl + 100000)
						M.Hp -= round(usr.KIA/60,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +100000 && M.Pl <	usr.Pl + 200000)
						M.Hp -= round(usr.KIA/150,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
		if(usr.uss == 1 && usr.blast == 0)
			if(usr.Pl >= 2)
				if(M.enemy == 2)
					usr << "<b>SHAME ON YOU!!"
					return 1
				else
					sleep(2)
					usr.blast = 1
					usr.Pl -= 2
					flick("sski",usr)
					sleep(5)
					hearers(10) << 'ki.wav'
					missile(/obj/ki,usr,M)
					if(M.Pl < usr.Pl)
						M.Hp -= round(usr.KIA/15,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
						M.Hp -= round(usr.KIA/20,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +10000 && M.Pl <	usr.Pl + 50000)
						M.Hp -= round(usr.KIA/30,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +50000 && M.Pl <	usr.Pl + 100000)
						M.Hp -= round(usr.KIA/60,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +100000 && M.Pl <	usr.Pl + 200000)
						M.Hp -= round(usr.KIA/150,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.blast = 0
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1


	Big_Bang(mob/M in oview(5))
		set category = "Attacks"
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"
			return 1
		else
			if(usr.blast == 0)
				if(usr.ss == 0)
					if(usr.Pl >= 1500)
						usr.blast = 1
						sleep(1)
						usr.Pl -= 1500
						flick("bb",usr)
						sleep(37)
						missile(/obj/bb,usr,M)
						hearers(5) << 'attack1.wav'
						if(M.Pl < usr.Pl)
							M.Hp -= round(usr.KIA/5,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							usr.blast = 0
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
							M.Hp -= round(usr.KIA/10,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
							M.Hp -= round(usr.KIA/20,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(src.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
							M.Hp -= round(usr.KIA/40,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(src.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
							M.Hp -= round(usr.KIA/70,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(src.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
				if(usr.ss == 1)
					if(usr.Pl >= 1500)
						usr.blast = 1
						sleep(1)
						usr.Pl -= 1500
						flick("ssbb",usr)
						sleep(36)
						missile(/obj/bb,usr,M)
						hearers(5) << 'attack1.wav'
						if(M.Pl < usr.Pl)
							M.Hp -= round(usr.KIA/5,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							usr.blast = 0
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
							M.Hp -= round(usr.KIA/10,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
							M.Hp -= round(usr.KIA/20,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
							M.Hp -= round(usr.KIA/40,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
							M.Hp -= round(usr.KIA/70,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1

	Masenko(mob/M in oview(5))
		set category = "Attacks"
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"
			return 1
		else
			if(usr.blast == 0)
				if(usr.ss == 0)
					if(usr.Pl >= 1500)
						usr.blast = 1
						sleep(1)
						usr.Pl -= 1500
						flick("masenko",usr)
						sleep(30)
						missile(/obj/masenko,usr,M)
						hearers(5) << 'attack1.wav'
						if(M.Pl < usr.Pl)
							M.Hp -= round(usr.KIA/5,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							usr.blast = 0
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
							M.Hp -= round(usr.KIA/10,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
							M.Hp -= round(usr.KIA/20,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
							M.Hp -= round(usr.KIA/40,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
							M.Hp -= round(usr.KIA/70,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
				if(usr.ss == 1)
					if(usr.Pl >= 1500)
						usr.blast = 1
						sleep(1)
						usr.Pl -= 1500
						flick("ssmasenko",usr)
						sleep(30)
						missile(/obj/masenko,usr,M)
						hearers(5) << 'attack1.wav'
						if(M.Pl < usr.Pl)
							M.Hp -= round(usr.KIA/5,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							usr.blast = 0
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
							M.Hp -= round(usr.KIA/10,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
							M.Hp -= round(usr.KIA/20,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
							M.Hp -= round(usr.KIA/40,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
							M.Hp -= round(usr.KIA/70,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1

	Finish_Buster(mob/M in oview(5))
		set category = "Attacks"
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"
			return 1
		else
			if(usr.blast == 0)
				if(usr.ss == 0)
					if(usr.Pl >= 1500)
						usr.blast = 1
						sleep(1)
						usr.Pl -= 1500
						usr.icon_state = "buster"
						sleep(30)
						flick("fire",usr)
						usr.icon_state = "norm"
						missile(/obj/buster,usr,M)
						hearers(5) << 'attack1.wav'
						if(M.Pl < usr.Pl)
							M.Hp -= round(usr.KIA/5,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							usr.blast = 0
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
							M.Hp -= round(usr.KIA/10,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
							M.Hp -= round(usr.KIA/20,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
							M.Hp -= round(usr.KIA/40,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
							M.Hp -= round(usr.KIA/70,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
				if(usr.ss == 1)
					if(usr.Pl >= 1500)
						usr.blast = 1
						sleep(1)
						usr.Pl -= 1500
						usr.icon_state = "ssbuster"
						sleep(30)
						flick("ssfire",usr)
						usr.icon_state = "super1"
						missile(/obj/buster,usr,M)
						hearers(5) << 'attack1.wav'
						if(M.Pl < usr.Pl)
							M.Hp -= round(usr.KIA/5,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							usr.blast = 0
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
							M.Hp -= round(usr.KIA/10,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
							M.Hp -= round(usr.KIA/20,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
							M.Hp -= round(usr.KIA/40,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1
						if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
							M.Hp -= round(usr.KIA/70,1)
							sleep(5)
							M.overlays += 'explosion.dmi'
							Explode(new/Effect/BasicBoom(M.loc,1,2))
							sleep(3)
							M.overlays -= 'explosion.dmi'
							if(M.Hp <= 0)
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
									usr.radditz = 1
									del(M)
									return 1
								if(M.enemy == 10)
									usr.zenni += 10
									usr.kills += 1
									del(M)
									return 1

	Instant_Transmission(mob/M in world)
		if(M.it == 0)
			if(M.loc == usr.loc)
				usr << "<b>Hmm... It would appear you're already ontop of yourself, why would you want to IT?"
				return 1
			if(M.IT == 1)
				usr << "<b>Trunks is busy training."
				return 1
			if(M.IT == 2)
				usr << "<b>Rediculous!"
				return 1
			if(usr.ss == 0)
				flick("it",usr)
				if(usr.char == 1)
					if(M.y > 2)
						sleep(8)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(8)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
				if(usr.char == 3)
					if(M.y > 2)
						sleep(13)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(13)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
				if(usr.char == 4)
					if(M.y > 2)
						sleep(15)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(15)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
			if(usr.ss == 1)
				flick("ssit",usr)
				if(usr.char == 1)
					if(M.y > 2)
						sleep(8)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(8)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
				if(usr.char == 3)
					if(M.y > 2)
						sleep(13)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(13)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
				if(usr.char == 4)
					if(M.y > 2)
						sleep(15)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(15)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
			if(usr.uss == 1)
				flick("ussit",usr)
				if(usr.char == 3)
					if(M.y > 2)
						sleep(13)
						usr.loc = locate(M.x,M.y-1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
					if(M.y == 1)
						sleep(13)
						usr.loc = locate(M.x,M.y+1,M.z)
						usr.land = M.land
						usr.nofly = M.nofly
						return 1
		else
			usr << "<b>Tisk tisk. You should know you can't IT to [M]! Silly goose.    ;)"

	Spirit_Bomb(mob/M in oview(5))
		set category = "Attacks"
		var/p = 100
		var/q = usr.MaxPl / 10
		var/r = 0
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"
			return 1
		else
			if(usr.blast == 0)
				if(usr.Pl >= q)
					usr.overlays += /obj/sb
					usr.overlays += /obj/energy
					flick("sb",usr)
					usr.blast = 1
					Q
					if(r < q)
						usr.icon_state = "sbc"
						sleep(5)
						usr.attack = 1
						p = round(p * 1.1,1)
						usr.Pl -= p
						r += p
						usr << "<b>You charge your Spirit Bomb: [p]"
						if(r >= q)
							if(usr.Pl <= 0)
								usr.Pl = 0
								goto A
							A
							usr.icon_state = "norm"
							usr.overlays -= /obj/sb
							usr.overlays -= /obj/energy
							missile(/obj/sb4,usr,M)
							if(M.Pl < usr.Pl)
								M.Hp -= round(usr.KIA,1)
								sleep(5)
								M.overlays += 'explosion.dmi'
								Explode(new/Effect/BasicBoom(M.loc,1,4))
								sleep(3)
								usr.blast = 0
								M.overlays -= 'explosion.dmi'
								if(M.Hp <= 0)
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
										usr.radditz = 1
										del(M)
										return 1
									if(M.enemy == 10)
										usr.zenni += 10
										usr.kills += 1
										del(M)
										return 1
							if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
								M.Hp -= round(usr.KIA/2,1)
								sleep(5)
								M.overlays += 'explosion.dmi'
								Explode(new/Effect/BasicBoom(M.loc,1,4))
								sleep(3)
								usr.blast = 0
								M.overlays -= 'explosion.dmi'
								if(M.Hp <= 0)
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
										usr.radditz = 1
										del(M)
										return 1
									if(M.enemy == 10)
										usr.zenni += 10
										usr.kills += 1
										del(M)
										return 1
							if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
								M.Hp -= round(usr.KIA/5,1)
								sleep(5)
								M.overlays += 'explosion.dmi'
								Explode(new/Effect/BasicBoom(M.loc,1,4))
								sleep(3)
								usr.blast = 0
								M.overlays -= 'explosion.dmi'
								if(M.Hp <= 0)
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
										usr.radditz = 1
										del(M)
										return 1
									if(M.enemy == 10)
										usr.zenni += 10
										usr.kills += 1
										del(M)
										return 1
							if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
								M.Hp -= round(usr.KIA/8,1)
								sleep(5)
								M.overlays += 'explosion.dmi'
								Explode(new/Effect/BasicBoom(M.loc,1,4))
								sleep(3)
								usr.blast = 0
								M.overlays -= 'explosion.dmi'
								if(M.Hp <= 0)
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
										usr.radditz = 1
										del(M)
										return 1
									if(M.enemy == 10)
										usr.zenni += 10
										usr.kills += 1
										del(M)
										return 1
							if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
								M.Hp -= round(usr.KIA/12,1)
								sleep(5)
								M.overlays += 'explosion.dmi'
								Explode(new/Effect/BasicBoom(M.loc,1,24))
								sleep(3)
								usr.blast = 0
								M.overlays -= 'explosion.dmi'
								if(M.Hp <= 0)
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
										usr.radditz = 1
										del(M)
										return 1
									if(M.enemy == 10)
										usr.zenni += 10
										usr.kills += 1
										del(M)
										return 1
							usr.attack = 0
							return 1
						else
							goto Q

				else
					usr << "<b>You need to power up more."

	Kamehameha(mob/M in oview(5))
		set category = "Attacks"
		if(M.enemy == 2)
			usr << "<b>SHAME ON YOU!!"
			return 1
		else
			if(usr.ss == 0)
				if(usr.Pl >= 1500)
					sleep(1)
					usr.Pl -= 2500
					usr.icon_state = "kame"
					sleep(30)
					usr.icon_state = "kame2"
					usr.overlays += /obj/kame2
					usr.overlays += /obj/kame3
					missile(/obj/kame,usr,M)
					hearers(5) << 'kame.wav'
					if(M.Pl <= usr.Pl )
						M.Hp -= round(usr.KIA/4,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "norm"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
						M.Hp -= round(usr.KIA/8,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "norm"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
						M.Hp -= round(usr.KIA/15,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "norm"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
						M.Hp -= round(usr.KIA/30,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "norm"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
						M.Hp -= round(usr.KIA/55,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "norm"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
			if(usr.ss == 1)
				if(usr.Pl >= 1500)
					sleep(1)
					usr.Pl -= 2500
					usr.icon_state = "sskame"
					sleep(30)
					usr.icon_state = "sskame2"
					usr.overlays += /obj/kame2
					missile(/obj/kame,usr,M)
					hearers(5) << 'kame.wav'
					if(M.Pl < usr.Pl)
						M.Hp -= round(usr.KIA/4,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "super1"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl && M.Pl <	usr.Pl + 10000)
						M.Hp -= round(usr.KIA/8,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "super1"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +10000 && M.Pl <	M.Pl + 50000)
						M.Hp -= round(usr.KIA/15,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "super1"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +50000 && M.Pl <	M.Pl + 100000)
						M.Hp -= round(usr.KIA/30,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "super1"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1
					if(M.Pl >= usr.Pl +100000 && M.Pl <	M.Pl + 200000)
						M.Hp -= round(usr.KIA/55,1)
						sleep(5)
						M.overlays += 'explosion.dmi'
						Explode(new/Effect/BasicBoom(M.loc,1,3))
						sleep(3)
						M.overlays -= 'explosion.dmi'
						usr.overlays -= /obj/kame2
						usr.overlays -= /obj/kame3
						usr.icon_state = "super1"
						if(M.Hp <= 0)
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
								usr.radditz = 1
								del(M)
								return 1
							if(M.enemy == 10)
								usr.zenni += 10
								usr.kills += 1
								del(M)
								return 1