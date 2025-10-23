obj
	ki
	icon = 'ki.dmi'

obj/Senzu
	name = "Senzu Bean"
	icon = 'senzu.dmi'
	verb/Eat()
		usr.Pl = usr.MaxPl
		usr.Hp = usr.MaxHp
		del(src)
		return 1
	verb/Drop()
		src.loc = locate(usr.x,usr.y,usr.z)
		return 1
	verb/Get()
		set src in oview(1)
		usr.contents += new/obj/Senzu
		del(src)
		return 1

obj/sword
	name = "GM Item: Trunks' Sword"
	icon = 'sword.dmi'
	verb/Drop()
		src.loc = locate(usr.x,usr.y,usr.z)
		return 1
	verb/Get()
		set src in oview(1)
		usr.contents += new/obj/sword
		del(src)
		return 1
	verb/Weild()
		if(usr.ss == 0 && usr.sword == 0 && usr.uss == 0 && usr.char == 3)
			usr.sword = 1
			usr.overlays += 'sword2.dmi'
			usr.MaxPl = round(usr.MaxPl * 2.5,1)
			usr.Str = round(usr.Str * 2.5,1)
			usr.Def = round(usr.Def * 2.5,1)
			usr.KIA = round(usr.KIA * 2.5,1)
		else
			usr << "<b>The sword refuses to come out of the sheath."
	verb/Sheath()
		if(usr.sword == 1)
			usr.overlays -= 'sword2.dmi'
			usr.sword = 0
			usr.MaxPl = round(usr.MaxPl / 2.5,1)
			usr.Str = round(usr.Str / 2.5,1)
			usr.Def = round(usr.Def / 2.5,1)
			usr.KIA = round(usr.KIA / 2.5,1)

obj/orb
	name = "GM Item: Stone Orb"
	icon = 'orb.dmi'
	icon_state = "1"
	verb/Get()
		set src in oview(1)
		usr.contents += new/obj/orb
		usr << "<b>There's something unusual about this Orb..."
		del(src)
	verb/Rub()
		usr << "<b>You close your eyes and slowly rub the orb in circles."
		sleep(20)
		usr << "<b>The orb starts to shake and then begins to pulsate!"
		src.name = "GM Item: Pulsating Orb"
		src.icon_state = "2"
		usr.orb = 1
		orb()
	verb/Drop()
		if(usr.orb == 1)
			usr << "<b>When you let go of the orb it instantly returns to it's stony state, and the glowing fades."
			src.name = "GM Item: Stone Orb"
			src.icon_state = "1"
			usr.orb = 0
			src.loc = locate(usr.x, usr.y, usr.z)
			return
		if(usr.orb == 0)
			src.icon_state = "1"
			src.name = "GM Item: Stone Orb"
			src.loc = locate(usr.x, usr.y, usr.z)
			return


obj/down
	icon = 'triceratops.dmi'
	icon_state = "down"
	layer = MOB_LAYER
	density = 1
	New()
		pixel_y = -32

obj/up
	icon = 'triceratops.dmi'
	icon_state = "up"
	layer = MOB_LAYER
	density = 1
	New()
		pixel_y = 32

obj/right
	icon = 'triceratops.dmi'
	icon_state = "right"
	layer = MOB_LAYER
	density = 1
	New()
		pixel_x = 32

obj/left
	icon = 'triceratops.dmi'
	icon_state = "left"
	layer = MOB_LAYER
	density = 1
	New()
		pixel_x = -32

obj/bb
	icon = 'bb.dmi'

obj/masenko
	icon = 'masenko.dmi'

obj/sb
	icon = 'sb.dmi'
	layer = 2
	pixel_y = 64

obj/sb2
	icon = 'sb.dmi'
	layer = 2
	pixel_y = 32
	pixel_x = 32

obj/sb3
	icon = 'sb.dmi'
	layer = 2
	pixel_x = 32

obj/sb4
	icon = 'sb.dmi'

obj/energy
	icon = 'energy.dmi'
	layer = 2
	pixel_y = 32

obj/kame
	icon = 'kame.dmi'

obj/kame2
	icon = 'kame.dmi'
	icon_state = "2"
	pixel_x = 32

obj/kame3
	icon = 'kame.dmi'
	icon_state = "3"
	pixel_x = -32

obj/buster
	icon = 'buster.dmi'

obj/halo
	icon = 'halo.dmi'
