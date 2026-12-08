////////////////////////////////////////////////////////////////////////////////////////
/// Glass subtypes and whatnot, for bartender drinking glasses, see drinkingglass.dm ///
/// Unlike any other reagent container, these can and will break on impact (isGlass) ///
////////////////////////////////////////////////////////////////////////////////////////

/obj/item/reagent_containers/cup/glass
	abstract_type = /obj/item/reagent_containers/cup/glass
	name = "Glass of anything and nothing"
	desc = "The glass across time and space, if you see this report it to the NT anonimous anomalous alcoholic for inspection (no you cannot drink out of this, after all it's nothing)."
	icon = 'icons/obj/drinks/drinks.dmi'
	icon_state = null
	possible_transfer_amounts = list(5,10,15,20,25) /// no more one tap dump
	resistance_flags = NONE
	custom_price = 15	// We dont yet have a way to calculate price based on contents
	isGlass = TRUE

/obj/item/reagent_containers/cup/glass/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	. = ..()
	if(!.) //if the bottle wasn't caught
		smash(hit_atom, throwingdatum?.get_thrower(), throwingdatum)

/obj/item/reagent_containers/cup/glass/proc/smash(atom/target, atom/thrower, datum/thrownthing/throwingdatum)
	if(!isGlass)
		return FALSE
	if(QDELING(src) || !target) //Invalid loc
		return FALSE
	if(ismob(thrower) && bartender_check(target, thrower) && throwingdatum)
		return FALSE
	var/splash_target = QDELETED(target) ? target.drop_location() : target
	splash_reagents(splash_target, astype(thrower, /mob), allow_closed_splash = TRUE)
	var/obj/item/broken_bottle/broken = new (loc)
	broken.mimic_broken(src, target)
	qdel(src)
	return TRUE

/obj/item/reagent_containers/cup/glass/bullet_act(obj/projectile/P)
	. = ..()
	if(!(P.nodamage) && P.damage_type == BRUTE && !QDELETED(src))
		var/atom/T = get_turf(src)
		smash(T)

		
