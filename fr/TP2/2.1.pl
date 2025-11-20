% ---------------------
% Base de connaissances
% ---------------------

% ÉLÈVES
eleve(e1, 'Dupont', 'Alice', date(2000, 5, 14)).
eleve(e2, 'Martin', 'Lucas', date(1999, 8, 22)).
eleve(e3, 'Durand', 'Sophie', date(2001, 1, 30)).
eleve(e4, 'Licour', 'Hugo', date(2002, 8, 11)).

% GROUPES DE PROJET
groupe(g1, 'Projet IA').
groupe(g2, 'Projet Big Data').

% APPARTENANCE DES ÉLÈVES
appartient(g1, e1).
appartient(g1, e3).
appartient(g2, e2).
appartient(g2, e4).

% MODULES
module(m1, 'Programmation', 'Introduction à la programmation en Python').
module(m2, 'Base de Données', 'Conception et SQL').
module(m3, 'Intelligence Artificielle', 'Apprentissage automatique et modèles').

% NOTES
note(e1, m1, 15).
note(e1, m2, 14).
note(e1, m3, 16).
note(e2, m1, 12).
note(e2, m2, 11).
note(e3, m1, 17).
note(e3, m3, 15).
note(e4, m2, 13).

% ---------------------
% RÈGLES
% ---------------------

% Liste des élèves dans un groupe
eleves_dans_groupe(NomGroupe, Nom, Prenom) :-
    groupe(IDGroupe, NomGroupe),
    appartient(IDGroupe, IDEleve),
    eleve(IDEleve, Nom, Prenom, _).

% Liste des modules suivis par un élève
modules_suivis_par_eleve(Nom, Prenom, NomModule) :-
    eleve(IDEleve, Nom, Prenom, _),
    note(IDEleve, IDModule, _),
    module(IDModule, NomModule, _).

% Moyenne d’un élève
moyenne_eleve(Nom, Prenom, Moyenne) :-
    eleve(IDEleve, Nom, Prenom, _),
    findall(Note, note(IDEleve, _, Note), ListeNotes),
    sum_list(ListeNotes, Somme),
    length(ListeNotes, N),
    N > 0,
    Moyenne is Somme / N.