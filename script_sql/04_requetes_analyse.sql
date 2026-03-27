SELECT 
    (SELECT COUNT(*) FROM Etudiant) AS total_etudiants,
    (SELECT COUNT(*) FROM Formation) AS total_formations,
    (SELECT COUNT(*) FROM Module) AS total_modules;


SELECT f.nom_formation, ROUND(AVG(ev.note), 2) AS moyenne_generale
FROM Formation f
JOIN Module m ON f.id_formation = m.id_formation
JOIN Evaluation ev ON m.id_module = ev.id_module
GROUP BY f.nom_formation;


SELECT statut, COUNT(id_etudiant) AS nombre_etudiants
FROM Inscription
GROUP BY statut;


SELECT f.nom_formation, m.nom_module, ROUND(AVG(ev.note), 2) AS moyenne_module
FROM Formation f
JOIN Module m ON f.id_formation = m.id_formation
LEFT JOIN Evaluation ev ON m.id_module = ev.id_module
GROUP BY f.nom_formation, m.nom_module, m.id_module
ORDER BY f.nom_formation, moyenne_module DESC;


SELECT f.nom_formation, COUNT(i.id_etudiant) AS total_inscrits
FROM Formation f
JOIN Inscription i ON f.id_formation = i.id_formation
GROUP BY f.nom_formation;


SELECT e.nom, e.prenom, ROUND(AVG(ev.note), 2) AS moyenne_etudiant,
    CASE 
        WHEN AVG(ev.note) >= 15 THEN 'Excellent'
        WHEN AVG(ev.note) >= 10 THEN 'Moyen'
        ELSE 'Insuffisant'
    END AS categorie
FROM Etudiant e
JOIN Evaluation ev ON e.id_etudiant = ev.id_etudiant
GROUP BY e.id_etudiant, e.nom, e.prenom
ORDER BY moyenne_etudiant DESC;


SELECT f.nom_formation, ROUND(AVG(ev.note), 2) AS moyenne
FROM Formation f
JOIN Module m ON f.id_formation = m.id_formation
JOIN Evaluation ev ON m.id_module = ev.id_module
GROUP BY f.id_formation, f.nom_formation
HAVING AVG(ev.note) < 12;


SELECT m.nom_module, ROUND(AVG(ev.note), 2) AS moyenne_module
FROM Module m
JOIN Evaluation ev ON m.id_module = ev.id_module
GROUP BY m.id_module, m.nom_module
HAVING AVG(ev.note) < 10;