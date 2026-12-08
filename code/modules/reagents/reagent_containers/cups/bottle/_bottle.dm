//Not to be confused with /obj/item/reagent_containers/cup/glass/bottle

/obj/item/reagent_containers/cup/bottle
	name = "bottle"
	desc = "A small bottle."
	icon_state = "bottle"
	fill_icon_state = "bottle"
	inhand_icon_state = "atoxinbottle"
	possible_transfer_amounts = list(5,10,15,25,30)
	volume = 30
	fill_icon_thresholds = list(1, 10, 20, 40, 60, 80, 100)
	label_icon = "label_bottle"
	isGlass = TRUE
	throwforce = 10
	custom_price = 20
	pickup_sound = 'sound/items/handling/beaker/beaker_pickup.ogg'
	drop_sound = 'sound/items/handling/beaker/beaker_place.ogg'


/obj/item/reagent_containers/cup/bottle/Initialize(mapload)
	. = ..()
	if(!icon_state)
		icon_state = "bottle"
	update_appearance()

/obj/item/reagent_containers/cup/bottle/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	. = ..()
	if(. || QDELETED(src))
		return
	if(isGlass)
		var/obj/item/shard/shard = new(loc)
		hit_atom.Bumped(shard)
		playsound(loc, /datum/sound_effect/shatter, 100, TRUE)
		qdel(src)
	else
		hit_atom.Bumped(src)

/obj/item/reagent_containers/cup/bottle/vial
	name = "vial"
	desc = "A very small recipent for the strongest potions for going into battle."
	icon_state = "vial_potion"
	fill_icon_state = null
	custom_materials = list(/datum/material/glass=2500)
	volume = 15
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5,10,15)
	label_icon = "label_vial_potion"

/obj/item/reagent_containers/cup/bottle/small_potion
	name = "small potion"
	desc = "A small recipent for the strongest potions for going into battle."
	icon_state = "small_potion"
	fill_icon_state = null
	custom_materials = list(/datum/material/glass=2500)
	volume = 30
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5,10,15,20,25,30)
	label_icon = "label_small_potion"

/obj/item/reagent_containers/cup/bottle/big_potion
	name = "potion"
	desc = "A recipent for the strongest potions for going into battle." ///https://www.youtube.com/watch?v=R_FQU4KzN7A
	icon_state = "potion"
	fill_icon_state = null
	custom_materials = list(/datum/material/glass=2500)
	volume = 75
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5,10,15,20,25,30,50,75)
	label_icon = "label_potion"
