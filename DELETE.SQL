-- Supprimer les triggers
DROP TRIGGER IF EXISTS check_domaine_min_1 ON scenario_attaque_reel;

-- Supprimer les fonctions
DROP FUNCTION IF EXISTS check_domaine();
DROP FUNCTION IF EXISTS calcul_contrainte(INT, INT, FLOAT);

-- Supprimer les tables d’associations (en premier car elles dépendent des autres)
DROP TABLE IF EXISTS scenario_attaque_reel_domaine_attaque;
DROP TABLE IF EXISTS scenario_attaque_reel_mitigation_potentiel;
DROP TABLE IF EXISTS capec_cwe;
DROP TABLE IF EXISTS capec_cve;
DROP TABLE IF EXISTS typerelation;
DROP TABLE IF EXISTS cwe_plateforme_applicable;
DROP TABLE IF EXISTS dispositif_iot_protocole_de_com;
DROP TABLE IF EXISTS protocole_de_com_cve;
DROP TABLE IF EXISTS dispositif_iot_cve;

-- Supprimer les entités principales (ordre inverse des dépendances)
DROP TABLE IF EXISTS scenario_attaque_reel;
DROP TABLE IF EXISTS scenario_attaque_model;
DROP TABLE IF EXISTS mitigation_potentiel;
DROP TABLE IF EXISTS domaine_attaque;
DROP TABLE IF EXISTS plateforme_applicable;
DROP TABLE IF EXISTS protocole_de_com;
DROP TABLE IF EXISTS dispositif_iot;
DROP TABLE IF EXISTS capec;
DROP TABLE IF EXISTS cve;
DROP TABLE IF EXISTS cwe;

-- Supprimer les types ENUM
DROP TYPE IF EXISTS niv_enum;
DROP TYPE IF EXISTS competence_enum;
DROP TYPE IF EXISTS statue_enum;
DROP TYPE IF EXISTS relation_enum;
DROP TYPE IF EXISTS portee_enum;
DROP TYPE IF EXISTS domaine_enum;
