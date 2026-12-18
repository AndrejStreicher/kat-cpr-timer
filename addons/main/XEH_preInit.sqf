cprtimer_main_fnc_start = compileScript ["\x\cprtimer\addons\main\functions\fnc_start.sqf", true];
cprtimer_main_fnc_formatDuration = compileScript ["\x\cprtimer\addons\main\functions\fnc_formatDuration.sqf", true];

cprtimer_main_session = 0;

// isGlobal = 0: each player chooses; server/mission can still force a value.
[
    "cprtimer_main_enabled",
    "CHECKBOX",
    [localize "STR_cprtimer_main_Setting_Enabled", localize "STR_cprtimer_main_Setting_Enabled_Tooltip"],
    localize "STR_cprtimer_main_Category",
    true,
    0
] call CBA_fnc_addSetting;

[
    "cprtimer_main_size",
    "SLIDER",
    [localize "STR_cprtimer_main_Setting_Size", localize "STR_cprtimer_main_Setting_Size_Tooltip"],
    localize "STR_cprtimer_main_Category",
    [1, 3, 1.5, 1],
    0
] call CBA_fnc_addSetting;
