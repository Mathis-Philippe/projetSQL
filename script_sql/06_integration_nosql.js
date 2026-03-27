use projet_formation_nosql;

// Création de la collection "evaluations_libres" et insertion de documents

db.evaluations_libres.insertMany([
  {
    "id_etudiant_sql": 1,
    "id_module_sql": 3,
    "date_evaluation": new Date("2026-03-27T10:30:00Z"),
    "commentaires_formateur": "Excellente participation. Alice a su aider ses camarades sur le projet final.",
    "points_forts": ["Autonomie", "Esprit d'équipe", "Code propre"],
    "axes_amelioration": "Prendre un peu plus la parole lors des présentations orales."
  },
  {
    "id_etudiant_sql": 2,
    "id_module_sql": 1,
    "date_evaluation": new Date("2026-03-26T14:15:00Z"),
    "commentaires_formateur": "Des difficultés de compréhension sur les boucles complexes, mais une belle persévérance.",
    "points_forts": ["Motivation", "Curiosité"],
    "axes_amelioration": "Revoir les bases de l'algorithmique avant le prochain module."
  }
]);

// Création de la collection "historique_logs" et insertion de documents

db.historique_logs.insertMany([
  {
    "id_utilisateur": 1,
    "role": "etudiant",
    "action": "connexion_plateforme",
    "ip_adresse": "192.168.1.45",
    "date_action": new Date("2026-03-25T08:00:00Z"),
    "details_technique": {
      "navigateur": "Chrome 122.0",
      "os": "MacOS",
      "temps_session_minutes": 120
    }
  },
  {
    "id_utilisateur": 1,
    "role": "intervenant",
    "action": "saisie_note",
    "module_concerne": 3,
    "date_action": new Date("2026-03-26T18:45:00Z"),
    "details": "Note de 14.0 ajoutée pour l'étudiant ID 1"
  }
]);