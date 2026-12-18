# M1|F3: Prolog Fundamentals — Expert System

A simple **computer diagnosis** expert system in Prolog. It maps observed symptoms to suggested fixes, including multi-symptom rules for more specific diagnoses.

## Requirements covered

| Task | Where |
|------|--------|
| Facts for symptoms | `symptom/2` in `expertSystem.pl` |
| Diagnosis rules from symptoms | `diagnosis/2` |
| `diagnose/2` over a set of symptoms | `diagnose/2` |
| Complex multi-symptom rules | `complex_diagnosis/2` |

## Run it

Install [SWI-Prolog](https://www.swi-prolog.org/download/stable), then either:

```bash
swipl -s expertSystem.pl
```

or the non-interactive demo:

```bash
swipl -q -s demo.pl
```

Online alternatives (same file): [TutorialsPoint Online Prolog](https://www.tutorialspoint.com/execute_prolog_online.php) or [GNU Prolog](http://www.gprolog.org/).

## Sample queries

After loading `expertSystem.pl`:

```prolog
% Load the file (if not opened via double-click)
?- [expertSystem].

% Single symptom (matches the assignment examples)
?- diagnose([wont_turn_on], D).
D = check_power_supply.

% Multiple symptoms → complex rule first, then simpler ones
?- diagnose([overheating, fan_loud], D).
D = cooling_system_failure ;
D = clean_dust_and_check_fans ;
D = clear_vents_and_replace_thermal_paste.

% Collect unique results
?- all_diagnoses([slow_performance, disk_full], Results).
Results = [close_background_apps, free_disk_space,
           free_space_and_defragment_or_upgrade_ssd].
```

Press `;` after an answer to see alternatives, or type `a` for all.

## File layout

- `expertSystem.pl` — facts, rules, and `diagnose/2` (submit this)
- `demo.pl` — prints a few example runs
- `README.md` — this file
