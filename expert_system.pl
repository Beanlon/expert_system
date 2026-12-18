% =============================================================================
% M1|F3: Prolog Fundamentals — Simple Expert System
% Domain: Computer problem diagnosis
% =============================================================================
%
% This expert system:
%   1. Declares symptom facts for a computer
%   2. Maps single symptoms to diagnoses
%   3. Exposes diagnose/2 to match a symptom list to a diagnosis
%   4. Uses multi-symptom rules for more specific diagnoses
%
% Load in SWI-Prolog:  ?- [expert_system].
% Or from the shell:   swipl -s expert_system.pl
% =============================================================================

% -----------------------------------------------------------------------------
% 1. Facts — known symptoms of the subject (a computer)
% -----------------------------------------------------------------------------

symptom(computer, wont_turn_on).
symptom(computer, no_display).
symptom(computer, overheating).
symptom(computer, slow_performance).
symptom(computer, frequent_crashes).
symptom(computer, unusual_noise).
symptom(computer, blue_screen).
symptom(computer, fan_loud).
symptom(computer, high_cpu_usage).
symptom(computer, disk_full).
symptom(computer, keyboard_unresponsive).
symptom(computer, wifi_disconnected).

% -----------------------------------------------------------------------------
% 2. Simple diagnosis rules — one symptom → one suggested fix
% -----------------------------------------------------------------------------

diagnosis(wont_turn_on, check_power_supply).
diagnosis(no_display, check_monitor_cable).
diagnosis(overheating, clean_dust_and_check_fans).
diagnosis(slow_performance, close_background_apps).
diagnosis(frequent_crashes, update_drivers_and_check_ram).
diagnosis(unusual_noise, inspect_hard_drive_or_fan).
diagnosis(blue_screen, check_recent_software_or_drivers).
diagnosis(fan_loud, clear_vents_and_replace_thermal_paste).
diagnosis(high_cpu_usage, scan_for_malware_or_limit_startup).
diagnosis(disk_full, free_disk_space).
diagnosis(keyboard_unresponsive, reconnect_or_replace_keyboard).
diagnosis(wifi_disconnected, reset_network_adapter).

% -----------------------------------------------------------------------------
% 3. diagnose/2 — given a list of observed symptoms, return a diagnosis
%
%    diagnose(+Symptoms, -Result)
%    Symptoms is a list of atoms, e.g. [wont_turn_on] or
%    [overheating, fan_loud].
%    Result is a diagnosis atom explaining what to check or fix.
% -----------------------------------------------------------------------------

% Prefer a multi-symptom (complex) rule when enough symptoms match.
diagnose(Symptoms, Result) :-
    complex_diagnosis(Required, Result),
    symptoms_include(Required, Symptoms).

% Fall back to a single-symptom diagnosis for any listed symptom.
diagnose(Symptoms, Result) :-
    member(S, Symptoms),
    diagnosis(S, Result).

% -----------------------------------------------------------------------------
% 4. Complex rules — several symptoms together → a more specific diagnosis
% -----------------------------------------------------------------------------

% Overheating + loud fan → cooling system failure (more specific than either alone)
complex_diagnosis([overheating, fan_loud], cooling_system_failure).

% Slow performance + high CPU + frequent crashes → possible malware / runaway process
complex_diagnosis([slow_performance, high_cpu_usage, frequent_crashes],
                  suspected_malware_or_runaway_process).

% Won't turn on + no display → likely motherboard or PSU failure
complex_diagnosis([wont_turn_on, no_display],
                  check_motherboard_or_power_supply).

% Blue screen + frequent crashes → unstable drivers or bad RAM
complex_diagnosis([blue_screen, frequent_crashes],
                  unstable_drivers_or_faulty_ram).

% Slow performance + disk full → storage bottleneck
complex_diagnosis([slow_performance, disk_full],
                  free_space_and_defragment_or_upgrade_ssd).

% Unusual noise + overheating → failing fan bearings / blocked airflow
complex_diagnosis([unusual_noise, overheating],
                  failing_fan_or_blocked_airflow).

% -----------------------------------------------------------------------------
% Helpers & demo queries
% -----------------------------------------------------------------------------

% True when every required symptom appears in the observed list.
symptoms_include([], _).
symptoms_include([H|T], Observed) :-
    member(H, Observed),
    symptoms_include(T, Observed).

% Convenience: list every diagnosis that fits the given symptoms.
all_diagnoses(Symptoms, Results) :-
    findall(R, diagnose(Symptoms, R), Raw),
    sort(Raw, Results).

% Optional interactive helper: ask about one known symptom atom.
ask_about(Symptom, Result) :-
    symptom(computer, Symptom),
    diagnose([Symptom], Result).
