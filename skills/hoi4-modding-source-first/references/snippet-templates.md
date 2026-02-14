# HOI4 Snippet Templates (Refined)

Use these as starter blocks after confirming an equivalent vanilla pattern.

## Event (`is_triggered_only` pattern)

```txt
add_namespace = my_mod

country_event = {
    id = my_mod.1
    title = my_mod.1.t
    desc = my_mod.1.desc
    picture = GFX_report_event_generic
    is_triggered_only = yes

    option = {
        name = my_mod.1.a
        add_political_power = 50
    }
}
```

## Focus Node (branching)

```txt
focus = {
    id = TAG_example_focus
    icon = GFX_goal_generic_political_pressure
    x = 0
    y = 0
    cost = 10
    prerequisite = { focus = TAG_previous_focus }
    mutually_exclusive = { focus = TAG_other_branch_focus }
    completion_reward = {
        add_stability = 0.05
    }
}
```

## Decision + Mission Timer

```txt
my_decision_category = {
    icon = generic_political_actions

    my_repeatable_decision = {
        cost = 50
        days_remove = 30
        fire_only_once = no
        ai_will_do = { base = 0 }
        available = { has_political_power > 49 }
        complete_effect = { add_war_support = 0.02 }
    }

    my_mission = {
        icon = generic_research
        days_mission_timeout = 180
        timeout_effect = { add_stability = -0.05 }
    }
}
```

## Character Activation

```txt
# common/characters/TAG.txt
characters = {
    TAG_example_character = {
        name = TAG_example_character
        country_leader = { ideology = neutrality id = -1 }
    }
}

# history/countries/TAG - Country.txt
recruit_character = TAG_example_character
```

## Equipment Archetype + Variant

```txt
equipments = {
    my_equipment = {
        is_archetype = yes
        type = infantry
        group_by = archetype
    }
    my_equipment_1 = {
        archetype = my_equipment
        parent = infantry_equipment_1
        year = 1939
        visual_level = 1
    }
}
```

## On Actions Hook

```txt
on_actions = {
    on_startup = {
        effect = {
            every_country = {
                limit = { has_government = democratic }
                add_political_power = 5
            }
        }
    }
}
```

## Scripted GUI Skeleton with AI

```txt
scripted_gui = {
    my_category_ui = {
        context_type = decision_category
        window_name = "my_category_ui_window"
        dirty = my_ui_dirty_counter
        ai_enabled = { always = yes }
        ai_test_interval = 24
        ai_check = { always = yes }
        ai_weights = {
            my_button_click = { weight = 10 }
        }
    }
}
```
