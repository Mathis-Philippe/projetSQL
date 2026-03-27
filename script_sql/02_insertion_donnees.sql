INSERT INTO Etudiant (nom, prenom, email) VALUES
('Dupont', 'Alice', 'alice.dupont@email.com'),
('Martin', 'Lucas', 'lucas.martin@email.com'),
('Durand', 'Emma', 'emma.durand@email.com'),
('Lefebvre', 'Hugo', 'hugo.lefebvre@email.com'),
('Moreau', 'Chloe', 'chloe.moreau@email.com');

INSERT INTO Formation (nom_formation, duree_prevue_h) VALUES
('Développeur Web Full Stack', 4),
('Data Analyst', 3),
('Expert Cybersécurité', 5); 

INSERT INTO Intervenant (nom, prenom) VALUES
('Bernard', 'Julien'),
('Thomas', 'Sophie'),
('Richard', 'Antoine');

INSERT INTO Module (nom_module, duree_h, id_formation, id_intervenant) VALUES
('Algorithmique', 50, 1, 1),
('Bases de données SQL', 70, 1, 2),
('Développement Frontend', 100, 1, 1),
('Python pour la Data', 80, 2, 3),
('Machine Learning', 120, 2, 3),
('Ethical Hacking', 90, 3, NULL); 

INSERT INTO Inscription (id_etudiant, id_formation, statut) VALUES
(1, 1, 'réussite'),
(2, 1, 'échec'),
(3, 2, 'en cours'),
(4, 2, 'réussite'),
(5, 1, 'en cours'),
(1, 2, 'en cours'); 

INSERT INTO Evaluation (id_etudiant, id_module, note) VALUES
(1, 1, 15.5),
(1, 2, 18.0),
(1, 3, 14.0),
(2, 1, 8.5),
(2, 2, 9.0),
(3, 4, 12.0),
(4, 4, 16.0),
(4, 5, 17.5),
(5, 1, 11.0);