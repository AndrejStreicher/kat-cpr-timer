/*
 * Starts the CPR timer for the local medic.
 *
 * Mirrors the pass loop in KAM/addons/circulation/functions/fnc_CPRStart.sqf:
 * first pass at CPR_ChanceInterval + 2.5 s, then every CPR_ChanceInterval
 * seconds, until the patient's CPR provider is cleared. KAT's activity log
 * measures duration from start + 2.5 s, so labels share its zero point.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 */
params ["_medic", "_patient"];

// A new start invalidates any timer left over from a previous CPR session.
cprtimer_main_session = cprtimer_main_session + 1;
private _session = cprtimer_main_session;

// Same zero point as KAT's activity log duration.
private _startTime = CBA_missionTime + 2.5;

[{
    params ["_medic", "_patient", "_session", "_startTime"];

    private _interval = missionNamespace getVariable ["kat_circulation_CPR_ChanceInterval", 15];

    [{
        params ["_args", "_idPFH"];
        _args params ["_medic", "_patient", "_session", "_startTime", "_interval"];

        if (
            cprtimer_main_session != _session
            || {(_patient getVariable ["ace_medical_CPR_provider", objNull]) != _medic}
            || {!(_medic getVariable ["kat_circulation_isPerformingCPR", false])}
        ) exitWith {
            [_idPFH] call CBA_fnc_removePerFrameHandler;
        };

        if (!cprtimer_main_enabled) exitWith {};

        // Snap measured time to the pass grid so frame jitter never shows "29 seconds".
        private _passes = (round ((CBA_missionTime - _startTime) / _interval)) max 1;
        private _text = format [localize "STR_cprtimer_main_Message", [round (_passes * _interval)] call cprtimer_main_fnc_formatDuration];
        [_text, cprtimer_main_size, _medic] call ace_common_fnc_displayTextStructured;
    }, _interval, [_medic, _patient, _session, _startTime, _interval]] call CBA_fnc_addPerFrameHandler;
}, [_medic, _patient, _session, _startTime],
   (missionNamespace getVariable ["kat_circulation_CPR_ChanceInterval", 15]) + 2.5] call CBA_fnc_waitAndExecute;
