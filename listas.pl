% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Daniel Quijada
%  Carnet: 20-10518
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)

comprimir([], []).
comprimir([A | L], C) :- comprimir([A | L], C, A).
comprimir([], [], _).
comprimir([A | L], [A-N | C], A) :-
    comprimir(L, [A-M | C], A),
    number(M),
    N is M+1.
comprimir([A | L], [A-1 | C], A) :-
    comprimir(L, C, B),
    A \== B.


% expandir(+Comprimida, ?Lista)
