/obj/item/reagent_containers/cup/bucket
	name = "bucket"
	desc = "This, is a bucket."
	icon = 'icons/obj/janitor.dmi'
	worn_icon = 'icons/mob/clothing/head/utility.dmi'
	icon_state = "bucket"
	inhand_icon_state = "bucket"
	lefthand_file = 'icons/mob/inhands/equipment/custodial_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/custodial_righthand.dmi'
	custom_materials = list(/datum/material/iron=200)
	w_class = WEIGHT_CLASS_LARGE /// ok why the hell the bucket was 70u and why the hell we didn't filter it to chemdispensers and chemmasters to begin with?
	amount_per_transfer_from_this = 20
	possible_transfer_amounts = list(5,10,15,20,25,30,50,70)
	volume = 200 //TWO LITERS OF WATER MMM
	flags_inv = HIDEHAIR
	slot_flags = ITEM_SLOT_HEAD
	resistance_flags = NONE
	armor_type = /datum/armor/cup_bucket
	slot_equipment_priority = list(
		ITEM_SLOT_BACK, ITEM_SLOT_ID,
		ITEM_SLOT_ICLOTHING, ITEM_SLOT_OCLOTHING,
		ITEM_SLOT_MASK, ITEM_SLOT_HEAD, ITEM_SLOT_NECK,
		ITEM_SLOT_FEET, ITEM_SLOT_GLOVES,
		ITEM_SLOT_EARS, ITEM_SLOT_EYES,
		ITEM_SLOT_BELT, ITEM_SLOT_SUITSTORE,
		ITEM_SLOT_LPOCKET, ITEM_SLOT_RPOCKET,
		ITEM_SLOT_DEX_STORAGE
	)

/datum/armor/cup_bucket
	melee = 10
	fire = 75
	acid = 50

/obj/item/reagent_containers/cup/bucket/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/mop))
		if(reagents.total_volume < 1)
			user.balloon_alert(user, "empty!")
			return ITEM_INTERACT_BLOCKING
		reagents.trans_to(tool, 5, transfered_by = user)
		user.balloon_alert(user, "doused [tool]")
		playsound(src, 'sound/effects/slosh.ogg', 25, TRUE)
		return ITEM_INTERACT_SUCCESS
	if(isprox(tool)) //This works with wooden buckets for now. Somewhat unintended, but maybe someone will add sprites for it soon(TM)
		to_chat(user, span_notice("You add [tool] to [src]."))
		qdel(tool)
		var/obj/item/bot_assembly/cleanbot/new_cleanbot_ass = new()
		user.put_in_hands(new_cleanbot_ass)
		return ITEM_INTERACT_SUCCESS

	return ..()

/obj/item/reagent_containers/cup/bucket/equipped(mob/user, slot)
	. = ..()
	if (slot & ITEM_SLOT_HEAD)
		if(reagents.total_volume)
			to_chat(user, span_userdanger("[src]'s contents spill all over you!"))
			reagents.expose(user, TOUCH)
			reagents.clear_reagents()
		update_container_flags(NONE)

/obj/item/reagent_containers/cup/bucket/dropped(mob/user)
	. = ..()
	reset_container_flags()

/obj/item/reagent_containers/cup/bucket/equip_to_best_slot(mob/M)
	if(reagents.total_volume) //If there is water in a bucket, don't quick equip it to the head
		var/index = slot_equipment_priority.Find(ITEM_SLOT_HEAD)
		slot_equipment_priority.Remove(ITEM_SLOT_HEAD)
		. = ..()
		slot_equipment_priority.Insert(index, ITEM_SLOT_HEAD)
		return
	return ..()

/obj/item/pestle
	name = "pestle"
	desc = "An ancient, simple tool used in conjunction with a mortar to grind or juice items."
	icon = 'icons/obj/chemical.dmi'
	icon_state = "pestle"
	force = 7

/obj/item/reagent_containers/cup/mortar
	name = "mortar"
	desc = "A specially formed bowl of ancient design. It is possible to crush or juice items placed in it using a pestle; however the process, unlike modern methods, is slow and physically exhausting."
	desc_controls = "Alt click to eject the item."
	icon_state = "mortar"
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5, 10, 15, 20, 25, 30, 50, 100)
	volume = 100
	custom_materials = list(/datum/material/wood = MINERAL_MATERIAL_AMOUNT)
	initial_reagent_flags = OPENCONTAINER
	var/obj/item/grinded

/obj/item/reagent_containers/cup/mortar/click_alt(mob/user)
	if(!grinded)
		return CLICK_ACTION_BLOCKING
	grinded.forceMove(drop_location())
	grinded = null
	balloon_alert(user, "ejected")
	return CLICK_ACTION_SUCCESS

/obj/item/reagent_containers/cup/mortar/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	. = ..()
	if(. & ITEM_INTERACT_ANY_BLOCKER)
		return

	if(istype(tool, /obj/item/pestle))
		if(!grinded)
			to_chat(user, span_warning("There is nothing to grind!"))
			return ITEM_INTERACT_BLOCKING
		if(HAS_TRAIT(user, TRAIT_EXHAUSTED))
			to_chat(user, span_warning("You are too tired to work!"))
			return ITEM_INTERACT_BLOCKING

		to_chat(user, span_notice("You start grinding..."))
		if(!do_after(user, 2.5 SECONDS, target = src))
			return ITEM_INTERACT_BLOCKING

		user.stamina.adjust(-40, TRUE)

		//food and pills
		grinded.reagents?.trans_to(src, grinded.reagents.total_volume, transfered_by = user)
		if(grinded.juice_typepath) //prioritize juicing
			grinded.on_juice()
			reagents.add_reagent_list(grinded.juice_typepath)
			to_chat(user, span_notice("You juice [grinded] into a fine liquid."))
		else
			grinded.on_grind()
			reagents.add_reagent_list(grinded.grind_results)
			to_chat(user, span_notice("You break [grinded] into powder."))

		QDEL_NULL(grinded)
		return ITEM_INTERACT_SUCCESS

	if(grinded)
		to_chat(user, span_warning("There is something inside already!"))
		return ITEM_INTERACT_BLOCKING

	if(HAS_TRAIT(tool, TRAIT_NO_GRINDING))
		to_chat(user, span_danger("You can't grind this!"))
		return ITEM_INTERACT_BLOCKING

	if((length(tool.grind_results) || tool.reagents?.total_volume || tool.is_grindable()) && user.transferItemToLoc(tool, src))
		grinded = tool
		return ITEM_INTERACT_SUCCESS
	return NONE

/obj/item/reagent_containers/cup/saline
	name = "saline canister"
	volume = 5000
	list_reagents = list(/datum/reagent/medicine/salglu_solution = 5000)

/obj/item/reagent_containers/cup/saline/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change = TRUE)
	if (loc && !istype(loc, /obj/machinery/iv_drip/saline))
		qdel(src)
		return
	return ..()

//A cup made from coconuts harvested in botany
/obj/item/reagent_containers/cup/coconutcup
	name = "coconut cup"
	desc = "A showy form of cup typically intended for both use and display."
	icon = 'icons/obj/drinks/drinks.dmi'
	icon_state = "coconutcup_empty"
	possible_transfer_amounts = list(5, 10, 15, 20, 25, 30, 50, 100)
	volume = 50
	resistance_flags = ACID_PROOF
	obj_flags = UNIQUE_RENAME
	drop_sound = 'sound/items/handling/drink/drinkglass_drop.ogg'
	pickup_sound =  'sound/items/handling/drink/drinkglass_pickup.ogg'

/obj/item/reagent_containers/cup/coconutcup/on_reagent_change(changetype)
	if (reagents && reagents.total_volume > 0)
		icon_state = "coconutcup_full"
	else
		icon_state = "coconutcup_empty"
