/obj/item/reagent_containers/cup/trophy
	name = "pewter cup"
	desc = "Everyone gets a trophy."
	icon = 'icons/obj/drinks/bottles.dmi'
	icon_state = "pewter_cup"
	w_class = WEIGHT_CLASS_TINY
	force = 1
	throwforce = 1
	amount_per_transfer_from_this = 5
	custom_materials = list(/datum/material/iron=100)
	has_variable_transfer_amount = FALSE
	volume = 5
	obj_flags = parent_type::obj_flags | CONDUCTS_ELECTRICITY
	resistance_flags = FIRE_PROOF
	isGlass = FALSE

/obj/item/reagent_containers/cup/trophy/bronze_cup
	name = "bronze cup"
	desc = "At least you ranked!"
	icon = 'icons/obj/drinks/bottles.dmi'
	icon_state = "bronze_cup"
	w_class = WEIGHT_CLASS_SMALL
	force = 5
	throwforce = 4
	amount_per_transfer_from_this = 10
	custom_materials = list(/datum/material/iron=400)
	volume = 25

/obj/item/reagent_containers/cup/trophy/silver_cup
	name = "silver cup"
	desc = "Best loser!"
	icon = 'icons/obj/drinks/bottles.dmi'
	icon_state = "silver_cup"
	w_class = WEIGHT_CLASS_NORMAL
	force = 10
	throwforce = 8
	amount_per_transfer_from_this = 15
	custom_materials = list(/datum/material/silver=800)
	volume = 100

/obj/item/reagent_containers/cup/trophy/gold_cup
	name = "gold cup"
	desc = "You're winner!"
	icon = 'icons/obj/drinks/bottles.dmi'
	icon_state = "golden_cup"
	w_class = WEIGHT_CLASS_LARGE
	force = 14
	throwforce = 10
	amount_per_transfer_from_this = 20
	custom_materials = list(/datum/material/gold=1000)
	volume = 150
