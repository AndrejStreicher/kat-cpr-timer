/*
 * Formats whole seconds as "1 minute and 15 seconds" (localized).
 * Plural forms: One (1), Few (2-4), Many (0, 5+) - Czech rules; English uses
 * the same text for Few and Many.
 *
 * Arguments:
 * 0: Duration in seconds <NUMBER>
 *
 * Return Value:
 * Formatted duration <STRING>
 */
params ["_total"];

private _fnc_unit = {
    params ["_count", "_unit"];
    private _form = switch (true) do {
        case (_count == 1): {"One"};
        case (_count in [2, 3, 4]): {"Few"};
        default {"Many"};
    };
    format [localize format ["STR_cprtimer_main_%1_%2", _unit, _form], _count]
};

private _minutes = floor (_total / 60);
private _seconds = _total % 60;

if (_minutes == 0) exitWith {[_seconds, "Seconds"] call _fnc_unit};
if (_seconds == 0) exitWith {[_minutes, "Minutes"] call _fnc_unit};

format [
    localize "STR_cprtimer_main_Join",
    [_minutes, "Minutes"] call _fnc_unit,
    [_seconds, "Seconds"] call _fnc_unit
]
