class CfgPatches {
    class cprtimer_main {
        name = "KAT CPR Timer";
        author = "AndrejStreicher";
        url = "https://github.com/AndrejStreicher/kat-cpr-timer";
        requiredVersion = 2.18;
        requiredAddons[] = {"cba_main", "ace_common", "ace_medical_treatment", "kat_circulation"};
        units[] = {};
        weapons[] = {};
        version = 1.0;
        versionStr = "1.0.0";
        versionAr[] = {1, 0, 0};
    };
};

class Extended_PreInit_EventHandlers {
    class cprtimer_main {
        init = "call compileScript ['\x\cprtimer\addons\main\XEH_preInit.sqf']";
    };
};

class Extended_PostInit_EventHandlers {
    class cprtimer_main {
        init = "call compileScript ['\x\cprtimer\addons\main\XEH_postInit.sqf']";
    };
};
