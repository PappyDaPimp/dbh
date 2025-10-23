/*mob

//==========================================================================================
	icon = 'kame.dmi'

	var
		datum/Trail/trail

		// Used to show an example of icon setting for trail markers
		icon/demoIcon
		demoAlternateIcons = FALSE as num
		demoIconSwitcher = 0 as num

	New()
		// This is just to make a new icon for use in the trail marker icon setting demo.
		// Also used to show that different icons can be used when creating a trail.
		demoIcon  = 'kame.dmi'
		icon_state = "kame"
		..()

//==========================================================================================
//------------------------------------------------------------------------------------------
	Move(NewLoc,Dir=0)
		if (trail != null)

			// This is just for use in the trail marker icon setting demo
			if (demoAlternateIcons)
				demoIconSwitcher ^= 1
				if (demoIconSwitcher)
					trail.LayTrail(loc,Dir, icon = demoIcon)
				else
					trail.LayTrail(loc,Dir, icon = 'kame trail.dmi')
			else
			// This is what happens when not running that demo
				trail.LayTrail(loc,Dir)

		..(NewLoc,Dir)
*/
