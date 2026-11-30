% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Daniel Quijada
%  Carnet: 20-10518
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)

comprimir([], []).
comprimir([A | L], [A-N | C]) :-
    comprimir(L, [A-M | C]),
    N is M+1.
comprimir([A | L], [A-1 | C]) :-
    comprimir(L, C),
    (C = []; C = [B-_ | _], A \== B).

% expandir(+Comprimida, ?Lista)
expandir([], []).
expandir([A-1 | C], [A | L]) :-
    expandir(C, L).
expandir([A-N | C], [A | L]) :-
    N > 1,
    M is N-1,
    expandir([A-M | C], L).