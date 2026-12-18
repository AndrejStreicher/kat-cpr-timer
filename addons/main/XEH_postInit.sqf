if (!hasInterface) exitWith {};

// KAT's CPR action has a ~0 s progress bar whose callbackSuccess calls
// kat_circulation_fnc_CPRStart, then ACE raises this event in the same frame
// on the medic's machine (KAM/addons/misc/functions/fnc_treatmentSuccess.sqf).
["ace_treatmentSucceded", {
    params ["_medic", "_patient", "", "_classname"];
    if (_classname != "CPR" || {_medic != ACE_player}) exitWith {};
    [_medic, _patient] call cprtimer_main_fnc_start;
}] call CBA_fnc_addEventHandler;
