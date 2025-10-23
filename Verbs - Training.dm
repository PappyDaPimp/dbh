mob/verb
	\+\1_Strength()
		set category = "Spend AP"
		if(usr.Ap < 1)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 1)
			if(usr.Str +1 > usr.level * 10)
				usr << "<b>You cannot improve your Strength anymore at this time."
			else
				usr.Ap -= 1
				usr.Str += 1
				usr << "<b>Your strength increases by 1. It is now [usr.Str]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\1_Defense()
		set category = "Spend AP"
		if(usr.Ap < 1)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 1)
			if(usr.Def +1 > usr.level * 10)
				usr << "<b>You cannot improve your Defense anymore at this time."
			else
				usr.Ap -= 1
				usr.Def += 1
				usr << "<b>Your defense increases by 1. It is now [usr.Def]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\1_Hit_Point()
		set category = "Spend AP"
		if(usr.Ap < 1)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 1)
			if(usr.Hp +1 > usr.level * 20)
				usr << "<b>You cannot improve your Health anymore at this time."
			else
				usr.Ap -= 1
				usr.Hp += 1
				usr.MaxHp += 1
				usr << "<b>Your hp increases by 1. It is now [usr.Hp]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\1_KI_Attack()
		set category = "Spend AP"
		if(usr.Ap < 1)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 1)
			if(usr.KIA +1 > usr.level * 10)
				usr << "<b>You cannot improve your KI Attack anymore at this time."
			else
				usr.Ap -= 1
				usr.KIA += 1
				usr << "<b>Your KI attack increases by 1. It is now [usr.KIA]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\5_Strength()
		set category = "Spend AP"
		if(usr.Ap < 5)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 5)
			if(usr.Str +5 > usr.level * 10)
				usr << "<b>You cannot improve your Strength anymore at this time."
			else
				usr.Ap -= 5
				usr.Str += 5
				usr << "<b>Your strength increases by 5. It is now [usr.Str]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\5_Defense()
		set category = "Spend AP"
		if(usr.Ap < 5)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 5)
			if(usr.Def +5 > usr.level * 10)
				usr << "<b>You cannot improve your Defense anymore at this time."
			else
				usr.Ap -= 5
				usr.Def += 5
				usr << "<b>Your defense increases by 5. It is now [usr.Def]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\5_Hit_Point()
		set category = "Spend AP"
		if(usr.Ap < 5)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 5)
			if(usr.Hp +5 > usr.level * 20)
				usr << "<b>You cannot improve your Health anymore at this time."
			else
				usr.Ap -= 5
				usr.Hp += 5
				usr.MaxHp += 5
				usr << "<b>Your hp increases by 5. It is now [usr.Hp]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"

	\+\5_KI_Attack()
		set category = "Spend AP"
		if(usr.Ap < 5)
			usr << "<b>You do not have enough AP."
		if(usr.Ap >= 5)
			if(usr.KIA +5 > usr.level * 10)
				usr << "<b>You cannot improve your KI Attack anymore at this time."
			else
				usr.Ap -= 5
				usr.KIA += 5
				usr << "<b>Your KI attack increases by 5. It is now [usr.KIA]. You have [usr.Ap] AP left. All your stats are as follows:<br>Hp: [usr.Hp]<br>Str: [usr.Str]<br>Def: [usr.Def]<br>KI Attack: [usr.KIA]"
