/*
	Here's how an effect works.  Everytime an explosion moves onto a tile
the explosion calls the effects Apply proc.  The Apply proc is where you
program in your own explosion effects which can be  whatever you want.
When you exit out of the proc you return the current power of the explosion
which will be passed on to the next explosion segment so you usually want the
power to be less than what it was when it came in.  If the power drops to zero
or below that segment of the explosion ends.  So you can have explosions not
go through walls by dropping the power to zero if the tile under the explosion
is a wall.

*/

Effect
{

	var
	{
		atom/orig				// The point of origin for the explosion
		speed = 20				// The rate at which the explosion expands in ticks
		basepower = 10			// The strength of the explosion at ground zero
	}

	proc
	{
		Apply(x,y,power,dir)
		{
			return power
		}
	}

	New(atom/p_orig, p_speed, p_basepower)
	{
		orig = p_orig
		speed = p_speed
		basepower = p_basepower
	}
	//------------------------
	//Example Effects
	//------------------------

	//------------------------
	//Standard Explosion
	//------------------------

	BasicBoom
	{
		Apply(x,y,power,dir)
		{
			var/i
			var/turf/T
			T = locate(x,y,orig.z)
			//Doesn't go through walls so kill the trail if there is a wall
			if(T.density)
				T.icon_state = "destroyed"
				return 0

			//Show the fire
			i = image('dust.dmi',locate(x,y,orig.z))
			world << i
			spawn(1)
				del(i)

			//Damage the terrain
			T.overlays += 'dirt.dmi'

			//Use the base expansion algorithm except reduce the
			//power by one so it doesn't go forever
			return ..(x,y,power-1,dir)
		}
	}

	//------------------------
	//Wierd Explosion
	//------------------------

	WierdBoom
	{
		Apply(x,y,power,dir)
		{
			var/i
			var/turf/T
			T = locate(x,y,orig.z)
			//Doesn't go through walls so kill the trail if there is a wall
			if(T.density)
				return 0

			//Show the fire
			i = image('dust.dmi',locate(x,y,orig.z))
			world << i
			spawn(1)
				del(i)

			//Damage the terrain
			T.icon = 'dirt.dmi'

			//There is a chance based on the current power that the explosion just dies
			if(!prob(power/basepower*100))
				return 0

			//Use the base expansion algorithm except reduce the
			//power by one so it doesn't go forever

			return ..(x,y,power-1,dir)
		}
	}

}