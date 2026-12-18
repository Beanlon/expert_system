% Non-interactive demo — run with:
%   swipl -q -s demo.pl
%
% Prints sample diagnose/2 results for the assignment.

:- initialization(main, main).
:- [expert_system].

main :-
    format("~n=== Computer Expert System — sample queries ===~n~n", []),

    format("1) Single symptom [wont_turn_on]:~n", []),
    forall(diagnose([wont_turn_on], D),
           format("   -> ~w~n", [D])),
    nl,

    format("2) Complex: [overheating, fan_loud]:~n", []),
    forall(diagnose([overheating, fan_loud], D),
           format("   -> ~w~n", [D])),
    nl,

    format("3) Complex: [slow_performance, high_cpu_usage, frequent_crashes]:~n", []),
    forall(diagnose([slow_performance, high_cpu_usage, frequent_crashes], D),
           format("   -> ~w~n", [D])),
    nl,

    format("4) Unique diagnoses for [blue_screen, frequent_crashes]:~n", []),
    all_diagnoses([blue_screen, frequent_crashes], Results),
    format("   -> ~w~n~n", [Results]),

    format("Done.~n", []).
