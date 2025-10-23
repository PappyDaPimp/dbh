mob
	verb
		Kaioken()
			set category = "Attacks"
			if(usr.ss == 0)
				if(usr.kaio == 0)
					usr.Str *= 2
					usr.Def *= 2
					usr.MaxPl *= 2
					usr.KIA *= 2
					usr.kaio = 1
					usr.overlays += 'kaioken.dmi'
					return 1
				if(usr.kaio == 1)
					usr.Str = round(usr.Str / 2,1)
					usr.Def = round(usr.Def / 2,1)
					usr.MaxPl = round(usr.MaxPl / 2,1)
					usr.KIA = round(usr.KIA / 2,1)
					usr.kaio = 0
					usr.overlays -= 'kaioken.dmi'
					if(usr.Pl > usr.MaxPl)
						usr.Pl = usr.MaxPl
					return 1
			if(usr.ss == 1)
				usr << "<b>My, aren't we power hungry!"

		Power_Up()
			set category = "Attacks"
			var/p
			if(usr.ss == 0)
				if(usr.pup == 0)
					if(usr.Pl < usr.MaxPl)
						usr.pup = 1
						flick("pup",usr)
						icon_state = "pup2"
						p = 1
						usr.Pl += p
					if(usr.Pl > usr.MaxPl)
						usr.Pl = usr.MaxPl
						icon_state = "norm"
						usr.pup = 0
						return 1
					Q
					if(usr.Pl < usr.MaxPl)
						usr.pup = 1
						p = round(p * 1.5,1)
						usr.Pl += p
						usr << "[p]"
						if(usr.Pl >= usr.MaxPl)
							usr.Pl = usr.MaxPl
							icon_state = "norm"
							usr.pup = 0
							return 1
						else
							sleep(10)
							goto Q
			if(usr.ss == 1)
				if(usr.pup == 0 && usr.uss == 0)
					if(usr.Pl < usr.MaxPl)
						usr.pup = 1
						icon_state = "sspup"
						p = 10
						usr.Pl += p
					if(usr.Pl > usr.MaxPl)
						usr.Pl = usr.MaxPl
						icon_state = "super1"
						usr.pup = 0
						return 1
					W
					if(usr.Pl < usr.MaxPl)
						usr.pup = 1
						p = round(p * 1.2,1)
						usr.Pl += p
						usr << "[p]"
						if(usr.Pl >= usr.MaxPl)
							usr.Pl = usr.MaxPl
							icon_state = "super1"
							usr.pup = 0
							return 1
						else
							sleep(5)
							goto W
				if(usr.pup == 0 && usr.uss == 1)
					if(usr.Pl < usr.MaxPl)
						usr.pup = 1
						icon_state = "usspup"
						p = 10
						usr.Pl += p
					if(usr.Pl > usr.MaxPl)
						usr.Pl = usr.MaxPl
						icon_state = "usssuper"
						usr.pup = 0
						return 1
					W
					if(usr.Pl < usr.MaxPl)
						usr.pup = 1
						p = round(p * 1.2,1)
						usr.Pl += p
						usr << "[p]"
						if(usr.Pl >= usr.MaxPl)
							usr.Pl = usr.MaxPl
							icon_state = "usssuper"
							usr.pup = 0
							return 1
						else
							sleep(5)
							goto W

		Super_Saiyan()
			set category = "Transformations"
			if(usr.no == 0)
				if(usr.kaio == 0)
					if(usr.ss == 0 && usr.rage == 0 && usr.sword == 0)
						if(usr.Pl >= 10)
							usr.verbs -= /mob/verb/Spirit_Bomb
							flick("SS",usr)
							Explode(new /Effect/BasicBoom(src.loc,1,4))
							usr.ss1 = 1
							usr.MaxPl *= 4
							usr.Str *= 4
							usr.Def *= 4
							usr.KIA *= 4
							usr.ss = 1
							usr.icon_state = "super1"
							if(usr.tfm < 10)
								a
								if(usr.Pl >= 10)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 10
										goto a
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 10 && usr.tfm < 20)
								b
								if(usr.Pl >= 9)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 9
										goto b
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 20 && usr.tfm < 30)
								c
								if(usr.Pl >= 8)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 8
										goto c
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 30 && usr.tfm < 40)
								d
								if(usr.Pl >= 7)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 7
										goto d
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 40 && usr.tfm < 50)
								e
								if(usr.Pl >= 6)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 6
										goto e
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 50 && usr.tfm < 60)
								f
								if(usr.Pl >= 5)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 5
										goto f
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 60 && usr.tfm < 70)
								g
								if(usr.Pl >= 4)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 4
										goto g
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 70 && usr.tfm < 80)
								h
								if(usr.Pl >= 3)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 3
										goto h
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 80 && usr.tfm < 90)
								i
								if(usr.Pl >= 2)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 2
										goto i
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 90 && usr.tfm < 100)
								j
								if(usr.Pl >= 1)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 1
										goto j
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm == 100)
								usr << "<b>You channel your efferts and ascend perfectly with no wasted energy."
								return 1
				if(usr.ss == 1)
					usr.verbs += /mob/verb/Spirit_Bomb
					usr.ss = 0
					revert()
					return 1
			if(usr.no == 1)
				if(usr.kaio == 0)
					if(usr.ss == 0 && usr.rage == 0 && usr.sword == 0)
						if(usr.Pl >= 10)
							usr.verbs -= .mob/verb/Spirit_Bomb
							flick("SS",usr)
							usr.ss1 = 1
							usr.MaxPl *= 4
							usr.Str *= 4
							usr.Def *= 4
							usr.KIA *= 4
							usr.ss = 1
							usr.icon_state = "super1"
							if(usr.tfm < 10)
								a
								if(usr.Pl >= 10)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 10
										goto a
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 10 && usr.tfm < 20)
								b
								if(usr.Pl >= 9)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 9
										goto b
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 20 && usr.tfm < 30)
								c
								if(usr.Pl >= 8)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 8
										goto c
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 30 && usr.tfm < 40)
								d
								if(usr.Pl >= 7)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 7
										goto d
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 40 && usr.tfm < 50)
								e
								if(usr.Pl >= 6)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 6
										goto e
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 50 && usr.tfm < 60)
								f
								if(usr.Pl >= 5)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 5
										goto f
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 60 && usr.tfm < 70)
								g
								if(usr.Pl >= 4)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 4
										goto g
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 70 && usr.tfm < 80)
								h
								if(usr.Pl >= 3)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 3
										goto h
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 80 && usr.tfm < 90)
								i
								if(usr.Pl >= 2)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 2
										goto i
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 90 && usr.tfm < 100)
								j
								if(usr.Pl >= 1)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 1
										goto j
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm == 100)
								usr << "<b>You channel your efferts and ascend perfectly with no wasted energy."
								return 1
				if(usr.ss == 1)
					usr.verbs += /mob/verb/Spirit_Bomb
					usr.ss = 0
					revert()
					return 1

		Ultimate_Super_Saiyan()
			set category = "Transformations"
			if(usr.no == 0)
				if(usr.kaio == 0)
					if(usr.uss == 0 && usr.ss == 0 && usr.sword == 0)
						if(usr.Pl >= 10)
							usr.verbs -= /mob/verb/Spirit_Bomb
							flick("USS",usr)
							Explode(new /Effect/BasicBoom(src.loc,1,6))
							usr.ss1 = 1
							usr.MaxPl *= 4
							usr.Str *= 8
							usr.Def *= 4
							usr.KIA *= 4
							usr.ss = 1
							usr.uss = 1
							usr.icon_state = "usssuper"
							if(usr.tfm < 10)
								a
								if(usr.Pl >= 10)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 10
										goto a
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 10 && usr.tfm < 20)
								b
								if(usr.Pl >= 9)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 9
										goto b
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 20 && usr.tfm < 30)
								c
								if(usr.Pl >= 8)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 8
										goto c
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 30 && usr.tfm < 40)
								d
								if(usr.Pl >= 7)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 7
										goto d
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 40 && usr.tfm < 50)
								e
								if(usr.Pl >= 6)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 6
										goto e
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 50 && usr.tfm < 60)
								f
								if(usr.Pl >= 5)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 5
										goto f
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 60 && usr.tfm < 70)
								g
								if(usr.Pl >= 4)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 4
										goto g
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 70 && usr.tfm < 80)
								h
								if(usr.Pl >= 3)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 3
										goto h
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 80 && usr.tfm < 90)
								i
								if(usr.Pl >= 2)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 2
										goto i
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 90 && usr.tfm < 100)
								j
								if(usr.Pl >= 1)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 1
										goto j
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm == 100)
								usr << "<b>You channel your efferts and ascend perfectly with no wasted energy."
								return 1
				if(usr.uss == 1)
					usr.verbs += /mob/verb/Spirit_Bomb
					usr.uss = 0
					ussrevert()
					return 1
			if(usr.no == 1)
				if(usr.kaio == 0)
					if(usr.uss == 0 && usr.ss == 0 && usr.sword == 0)
						if(usr.Pl >= 10)
							usr.verbs -= /mob/verb/Spirit_Bomb
							flick("USS",usr)
							usr.uss = 1
							usr.MaxPl *= 4
							usr.Str *= 8
							usr.Def *= 4
							usr.KIA *= 4
							usr.ss = 1
							usr.uss = 1
							usr.icon_state = "usssuper"
							if(usr.tfm < 10)
								a
								if(usr.Pl >= 10)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 10
										goto a
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 10 && usr.tfm < 20)
								b
								if(usr.Pl >= 9)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 9
										goto b
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 20 && usr.tfm < 30)
								c
								if(usr.Pl >= 8)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 8
										goto c
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 30 && usr.tfm < 40)
								d
								if(usr.Pl >= 7)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 7
										goto d
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 40 && usr.tfm < 50)
								e
								if(usr.Pl >= 6)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 6
										goto e
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 50 && usr.tfm < 60)
								f
								if(usr.Pl >= 5)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 5
										goto f
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 60 && usr.tfm < 70)
								g
								if(usr.Pl >= 4)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 4
										goto g
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 70 && usr.tfm < 80)
								h
								if(usr.Pl >= 3)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 3
										goto h
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 80 && usr.tfm < 90)
								i
								if(usr.Pl >= 2)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 2
										goto i
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm >= 90 && usr.tfm < 100)
								j
								if(usr.Pl >= 1)
									if(usr.ss == 1)
										sleep(10)
										usr.Pl -= 1
										goto j
								else
									if(usr.Pl < 0)
										usr.Pl = 0
										revert()
							if(usr.tfm == 100)
								usr << "<b>You channel your efferts and ascend perfectly with no wasted energy."
								return 1
				if(usr.uss == 1)
					usr.verbs += /mob/verb/Spirit_Bomb
					usr.uss = 0
					ussrevert()
					return 1

		Saiyan_Rage()
			set category = "Transformations"
			if(usr.ss == 0 && usr.kaio == 0 && usr.rage == 0 && usr.no == 0)
				usr.pup = 1
				usr.rage = 1
				flick("rage",usr)
				usr.MaxPl = round(usr.MaxPl * 3,1)
				usr.Str = round(usr.Str * 3,1)
				usr.Def = round(usr.Def * 3,1)
				usr.KIA = round(usr.KIA * 3,1)
				usr.icon_state = "pup2"
				sleep(50)
				Explode(new/Effect/BasicBoom(usr.loc,1,2))
				sleep(3)
				usr.icon_state = "norm"
				usr.pup = 0
				return 1
			if(usr.ss == 0 && usr.kaio == 0 && usr.rage == 0 && usr.no == 1)
				usr.pup = 1
				usr.rage = 1
				flick("rage",usr)
				usr.MaxPl = round(usr.MaxPl * 3,1)
				usr.Str = round(usr.Str * 3,1)
				usr.Def = round(usr.Def * 3,1)
				usr.KIA = round(usr.KIA * 3,1)
				usr.icon_state = "pup2"
				sleep(50)
				usr.icon_state = "norm"
				usr.pup = 0
				return 1
			if(usr.rage == 1)
				usr.rage = 0
				usr.MaxPl = round(usr.MaxPl / 3,1)
				usr.Str = round(usr.Str / 3,1)
				usr.Def = round(usr.Def / 3,1)
				usr.KIA = round(usr.KIA / 3,1)
				if(usr.Pl > usr.MaxPl)
					usr.Pl = usr.MaxPl
					return 1
				return 1

		Saiyan_Pride()
			set category = "Transformations"
			if(usr.ss == 0 && usr.kaio == 0 && usr.rage == 0)
				usr.pup = 1
				usr.rage = 1
				usr.icon_state = "pride"
				viewers(9) << "<b>[usr] glances around and cackles, \"Ha ha ha ha! I am a Saiyan!! FEAR MY POWER!!\""
				usr.MaxPl = round(usr.MaxPl * 1.5,1)
				usr.Str = round(usr.Str * 1.5,1)
				usr.Def = round(usr.Def * 1.5,1)
				usr.KIA = round(usr.KIA * 1.5,1)
				sleep(50)
				usr.icon_state = "norm"
				usr.pup = 0
				return 1
			if(usr.ss >= 1 && usr.ss <= 2 && usr.kaio == 0 && usr.rage == 0)
				usr.pup = 1
				usr.rage = 1
				usr.icon_state = "sspride"
				viewers(9) << "<b>[usr] glances around and cackles, \"Ha ha ha ha! I am a Saiyan!! FEAR MY POWER!!\""
				usr.MaxPl = round(usr.MaxPl * 1.5,1)
				usr.Str = round(usr.Str * 1.5,1)
				usr.Def = round(usr.Def * 1.5,1)
				usr.KIA = round(usr.KIA * 1.5,1)
				sleep(50)
				usr.icon_state = "super1"
				usr.pup = 0
				return 1
			if(usr.rage == 1)
				usr.rage = 0
				usr.MaxPl = round(usr.MaxPl / 1.5,1)
				usr.Str = round(usr.Str / 1.5,1)
				usr.Def = round(usr.Def / 1.5,1)
				usr.KIA = round(usr.KIA / 1.5,1)
				if(usr.Pl > usr.MaxPl)
					usr.Pl = usr.MaxPl
					return 1
				return 1