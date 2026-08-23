% incident-triage — Incident triage rule system.
:- module(main, [main/0]).
:- use_module(library(readutil)).

normalize(Input, Output) :-
    split_string(Input, "\s\t\n", "\s\t\n", Parts),
    atomics_to_string(Parts, ' ', Output).

main :-
    read_string(user_input, _, Input),
    normalize(Input, Output),
    string_length(Output, Length),
    format("project=incident-triage status=ready chars=~d~n", [Length]).
