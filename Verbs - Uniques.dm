mob/verb
	Scan(mob/M in oview())
		set category = "Unique Abilities"
		var/die = "1d2"
		var/die2 = "1d4"
		var/die3 = "1d6"
		if(M.Pl <= usr.MaxPl)
			usr << "<b>You examin [M] closely.<p>Powerlevel: [M.Pl]<br>Health: [M.Hp]<p>NOTE: All information reflects [M]'s CURRENT state. These may change.<br>"
			M << "<b>[usr] scanned you."
		if(M.Pl <= usr.MaxPl - 5000 && M.MaxPl > usr.MaxPl)
			usr << "<b>HA! [M] is a push over!<p>Powerlevel: [M.Pl]<br>Health: [M.Hp]<p>NOTE: All information reflects [M]'s CURRENT state. These may change.<br>"
			M << "<b>[usr]	think's you're a push over.	He he he...<br>"
		if(M.Pl == usr.MaxPl && M.Pl <= usr.MaxPl - 5000)
			usr << "<b>You examin [M] closely.<p>Powerlevel: [M.Pl]<br>Health: [M.Hp]<p>NOTE: All information reflects [M]'s CURRENT state. These may change.<br>"
			M << "<b>You notice [usr] casualy looking you over.<br>"
		if(M.Pl > usr.MaxPl && M.Pl < usr.MaxPl + 100000)
			var/h = roll(die)
			if(h == 1)
				usr << "<b>You are a little imtimidated by [M], but you scan him anyway.<p>Powerlevel: [M.Pl]<br>Health: [M.Hp]<p>NOTE: All information reflects [M]'s CURRENT state. These may change.<br>"
				M << "<b>[usr] scans you, almost fearlessly.<br>"
			if(h == 2)
				usr << "<b>You are too nervous to scan [M]."
		if(M.Pl > usr.MaxPl + 100000&& M.Pl < usr.MaxPl + 500000)
			var/i = roll(die2)
			if(i == 1)
				usr << "<b>You are very imtimidated by [M], but you scan him anyway.<p>Powerlevel: [M.Pl]<br>Health: [M.Hp]<p>NOTE: All information reflects [M]'s CURRENT state. These may change.<br>"
				M << "<b>[usr] is scanning you...<br>"
			if(i == 2)
				usr << "<b>[M] says \"Boo!\" and you cry like a little girl.<br>"
				M << "<b>You notice [usr] look at you, you say \"Boo!\" and he crys like a little girl.<br>"
			if(i == 3)
				usr << "<b>You start to check [M] but your knees start to shake from your terror and your concentration is ruined.<br>"
				M << "<b>You hear a loud rattling sound and look around for the source. You discover it's none other than [usr]'s knees!<br>"
			if(i == 4)
				usr << "<b>You scan [M] with a big smirk on your face, once you start to feel his Powerlevel the smirk is gone and you almost start to cry!<br>"
				M << "<b>[usr] starts to scan you with a big smirk on his face, slowly the smirk fades away and his eyes well up with tears!<br>"

		if(M.Pl > usr.MaxPl + 500000&& M.Pl < usr.MaxPl + 1000000)
			var/j = roll(die3)
			if(j == 1)
				usr << "<b>You are EXTREMELY imtimidated by [M], but you manage to scan him anyway.<p>Powerlevel: [M.Pl]<br>Health: [M.Hp]<p>NOTE: All information reflects [M]'s CURRENT state. These may change.<br>"
				M << "<b>[usr] pulls up his skirt and manages to scan you.<br>"
			if(j == 2)
				usr << "<b>You are frozen with terror at the sight of [M]."
				M << "<b>You can't help but smirk proudly at the sight of [usr] cowering in fear at you!<br>"
			if(j == 3)
				usr << "<b>You give [M] a quick look over and determin you better not mess with him.<br>"
				M << "<b>you notice [usr] looking at you, you glance at him and scare him a bit.<br>"
			if(j == 4)
				usr << "<b>No chance. He might hurt you if you try that!<br>"
				M << "<b>[usr] is afraid you're going to hurt him.  :)<br>"
			if(j == 5)
				usr << "<b>You just stand there slack jawed, staring at [M].<br>"
				M << "<b>[usr] is staring at you slack jawed. I think he's surprised!<br>"
			if(j == 6)
				usr << "<b>You know what... No. Let's not.<br>"
				M << "<b>[usr] decides against scanning you.<br>"

