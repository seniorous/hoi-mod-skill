# Vanilla Source Examples

These examples come from the local install:
`G:\SteamLibrary\steamapps\common\Hearts of Iron IV`

Use them as structure references, then rename IDs/tokens for your mod.

## Event: namespace + `is_triggered_only`

Source: `events/Decisions_Events.txt`

```txt
add_namespace = decisions

country_event = {
	id = decisions.1
	title = decisions.1.t
	desc = decisions.1.desc
	picture = GFX_report_event_generic_handshake

	is_triggered_only = yes
```

## Focus Tree: `shared_focus`, `mutually_exclusive`, `relative_position_id`

Source: `common/national_focus/argentina.txt`

```txt
focus_tree = {
	id = argentine_focus_tree
	shared_focus = SMB_army
	shared_focus = SMB_air_force
	shared_focus = SMB_navy
```

```txt
focus = {
	id = ARG_roberto_maria_ortiz
	x = 13
	y = 0
	cost = 10
	mutually_exclusive = { focus = ARG_a_call_to_reform focus = ARG_the_clean_election }
```

```txt
focus = {
	id = ARG_defense_and_democracy
	prerequisite = { focus = ARG_roberto_maria_ortiz }
	relative_position_id = ARG_roberto_maria_ortiz
	mutually_exclusive = { focus = ARG_work_with_the_nationalists }
```

## Country History: `capital`, DLC split, `recruit_character`

Source: `history/countries/AFG - Afghanistan.txt`

```txt
capital = 267

if = {
	limit = { NOT = { has_dlc = "No Step Back" } }
	set_oob = "AFG_1936"
}
if = {
	limit = { has_dlc = "No Step Back" }
	set_oob = "AFG_1936_nsb"
}
```

```txt
IF = {
	limit = { has_dlc = "Graveyard of Empires" }
	recruit_character = AFG_mohammed_zahir_shah
	recruit_character = AFG_mohammad_hashim_khan
	recruit_character = AFG_sardar_shah_wali_khan
```

## Character System: leader + commander + advisor roles

Source: `common/characters/AFG.txt`

```txt
AFG_mohammad_hashim_khan={
	name = AFG_mohammad_hashim_khan
	portraits={
		civilian={
			large = GFX_portrait_AFG_mohammad_hashim_khan
			small = GFX_portrait_AFG_mohammad_hashim_khan_small
		}
	}
	country_leader={
		ideology=oligarchism
		expire="1965.1.1.1"
		traits = { IRQ_nationalist }
		id=-1
	}
}
```

```txt
AFG_sardar_shah_wali_khan={
	...
	corps_commander={
		traits={ desert_fox }
		skill=4
		attack_skill=5
		defense_skill=2
		planning_skill=3
		logistics_skill=3
		legacy_id=-1
	}
}
```

```txt
AFG_asadullah_seraj_khan={
	advisor = {
		slot = army_chief
		idea_token = AFG_asadullah_seraj_khan
		traits = { army_chief_defensive_2 }
		cost = 100
	}
}
```

## Decisions and Missions: timeout + complete/remove effects

Source: `common/decisions/GER.txt`

```txt
GER_mefo_bills_mission = {
	days_mission_timeout = 180
	fire_only_once = yes
	days_remove = GER_extend_mefo_bills_days?0
	remove_effect = { }
	complete_effect = { }
	timeout_effect = {
		...
		activate_mission = GER_mefo_bills_mission
	}
}
```

```txt
GER_cancel_mefos = {
	cost = 0
	fire_only_once = no
	complete_effect = {
		retire_character = GER_hjalmar_schacht
		GER_stop_rearmament = yes
	}
}
```

## Equipment: archetype vs concrete type with `parent`

Source: `common/units/equipment/infantry.txt`

```txt
infantry_equipment = {
	is_archetype = yes
	type = infantry
	group_by = archetype
}
```

```txt
infantry_equipment_1 = {
	year = 1936
	archetype = infantry_equipment
	parent = infantry_equipment_0
	priority = 10
	visual_level = 1
}
```

## On Actions: startup hook

Source: `common/on_actions/00_on_actions.txt`

```txt
on_actions = {
	on_startup = {
		effect = {
			IF = {
				limit = { has_dlc = "Gotterdammerung" }
				58 = { add_building_construction = { type = canal_kiel level = 1 instant_build = yes province = 6389 } }
			}
		}
	}
}
```

## Scripted GUI: context + dirty + AI

Source: `common/scripted_guis/USA_congress_scripted_gui.txt`

```txt
scripted_gui = {
	usa_congress_decision_ui = {
		context_type = decision_category
		window_name = "usa_congress_decision_ui_window"
	}
}
```

Source: `common/scripted_guis/_documentation.md`

```txt
dirty = var_name
ai_enabled = { always = yes }
ai_test_interval = 24
ai_check = { always = yes }
```

## Map Definition Format

Source: `map/definition.csv`

```txt
0;0;0;0;land;false;unknown;0
1;230;81;119;lake;false;lakes;7
2;0;0;55;land;false;forest;1
4;0;0;232;sea;true;ocean;0
```

## Localization Encoding Evidence

Source: first bytes of `localisation/english/aat_bop_l_english.yml`

```txt
EF BB BF 6C 5F 65 6E 67 6C 69 73 68 3A ...
```

`EF BB BF` confirms UTF-8 BOM.
