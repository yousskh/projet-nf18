/* ENUMS */
CREATE TYPE niv_enum        AS ENUM ('Faible','Moyen','Élevé');
CREATE TYPE competence_enum AS ENUM ('Débutant','Intermédiaire','Avancé');
CREATE TYPE status_enum     AS ENUM ('Non disponible',
                                     'En cours d''investigation',
                                     'Atténuation disponible',
                                     'Correctif publié');
CREATE TYPE relation_enum   AS ENUM ('PeerOf','MemberOf','ParentOf',
                                     'CanFollow','CanPreceede','ChildOf','CanAlsoBe');
CREATE TYPE portee_enum      AS ENUM ('Courte','Longue');
CREATE TYPE domaine_enum      AS ENUM ('Logiciel', 'Materiel', 'Communication', 'Chaine dalimentation', 'Ingenierie sociale', 'Securite physique');

/* MENACES (héritage par classe fille) */
CREATE TABLE cwe (
    id  VARCHAR(100) PRIMARY KEY,
    description TEXT,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE cve (
    id                 VARCHAR(100) PRIMARY KEY,
    description        TEXT,
    date_publi         DATE NOT NULL,
    niveau_de_severite niv_enum   NOT NULL,
    cvss               FLOAT    NOT NULL CHECK (cvss > 0 AND cvss < 10),
    statut_mitigation  status_enum NOT NULL,
    ref_ext            TEXT NOT NULL,
    id_cwe             VARCHAR(100) NOT NULL REFERENCES cwe(id)
);

CREATE TABLE capec (
    id                 VARCHAR(100) PRIMARY KEY,
    description        TEXT,
    nom                VARCHAR(100) NOT NULL,
    competence_attaque competence_enum NOT NULL,
    ressource          niv_enum NOT NULL
);

/* COMPOSANTS IOT (héritage par classe fille) */
CREATE TABLE dispositif_iot (
    id        VARCHAR(100) PRIMARY KEY,
    nom       VARCHAR(100) NOT NULL,
    fabricant VARCHAR(100) NOT NULL,
    ram       INTEGER NOT NULL CHECK (ram  > 0),
    cpu       INTEGER NOT NULL CHECK (cpu  > 0),
    conso     FLOAT NOT NULL CHECK (conso > 0) 
);

CREATE FUNCTION calcul_contrainte(ram INT, cpu INT, conso FLOAT)
RETURNS TEXT AS $$
BEGIN
    IF ram <= 128 AND cpu <= 16 AND conso <= 0.1 THEN
        RETURN 'Très contraints';
    ELSIF ram <= 512 AND ram >= 128 AND cpu <= 100 AND cpu >=16 AND conso <= 0.5 AND conso >=0.1 THEN
        RETURN 'Moyennement contraints';
    ELSE
        RETURN 'Non contraints';
    END IF;
END;
$$ LANGUAGE plpgsql;

/*Pour appeler la fonction*/
SELECT id, nom, calcul_contrainte(ram, cpu, conso) AS niveau_contrainte
FROM dispositif_iot;

/* Protocole_de_com : héritage par classe mère (portee = discriminant) */
CREATE TABLE protocole_de_com (
    id             VARCHAR(100) NOT NULL,
    version        VARCHAR(100) NOT NULL,
    type_chiffre   VARCHAR(100) NOT NULL,
    debit          FLOAT NOT NULL CHECK (debit          > 0),
    freq           FLOAT NOT NULL CHECK (freq           > 0),
    bande_passante FLOAT NOT NULL CHECK (bande_passante > 0),
    portee          portee_enum NOT NULL,
    PRIMARY KEY (id, version)
);

/* AUTRES ENTITÉS */
CREATE TABLE plateforme_applicable (
    id            VARCHAR(100) PRIMARY KEY,
    description   TEXT NOT NULL,
    language_prog VARCHAR(100) NOT NULL
);

CREATE TABLE domaine_attaque (
    type domaine_enum PRIMARY KEY
);

CREATE TABLE mitigation_potentiel (
    id           VARCHAR(100) PRIMARY KEY,
    description  TEXT
);

/* SCÉNARIOS */
CREATE TABLE scenario_attaque_model (
    id          VARCHAR(100) PRIMARY KEY,
    description TEXT,
    id_cwe      VARCHAR(100) NOT NULL REFERENCES cwe(id),
    id_capec    VARCHAR(100) NOT NULL REFERENCES capec(id)
);

CREATE TABLE scenario_attaque_reel (
    id                        VARCHAR(100) PRIMARY KEY,
    description               TEXT,
    proba_de_real             niv_enum NOT NULL,
    severite                  niv_enum NOT NULL,
    statut                    BOOLEAN  NOT NULL,
    id_scenario_attaque_model VARCHAR(100) NOT NULL REFERENCES scenario_attaque_model(id),
    id_cve                    VARCHAR(100) NOT NULL REFERENCES cve(id),
    id_capec                  VARCHAR(100) NOT NULL REFERENCES capec(id),
    id_dispositif_iot         VARCHAR(100) NOT NULL REFERENCES dispositif_iot(id),
    id_protocole              VARCHAR(100) NOT NULL,
    version_protocole         VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_protocole, version_protocole) REFERENCES protocole_de_com(id,version)
);


/* ASSOCIATIONS */
CREATE TABLE dispositif_iot_cve (
    id_dispositif_iot VARCHAR(100) NOT NULL REFERENCES dispositif_iot(id),
    id_cve            VARCHAR(100) NOT NULL REFERENCES cve(id),
    PRIMARY KEY (id_dispositif_iot, id_cve)
);

CREATE TABLE protocole_de_com_cve (
    id_protocole      VARCHAR(100) NOT NULL,
    version_protocole VARCHAR(100) NOT NULL,
    id_cve            VARCHAR(100) NOT NULL REFERENCES cve(id),
    PRIMARY KEY (id_protocole, version_protocole, id_cve),
    FOREIGN KEY (id_protocole, version_protocole)
        REFERENCES protocole_de_com(id, version)
);

CREATE TABLE dispositif_iot_protocole_de_com (
    id_dispositif_iot VARCHAR(100) NOT NULL REFERENCES dispositif_iot(id),
    id_protocole      VARCHAR(100) NOT NULL,
    version_protocole VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_dispositif_iot, id_protocole, version_protocole),
    FOREIGN KEY (id_protocole, version_protocole)
        REFERENCES protocole_de_com(id, version)
);

CREATE TABLE cwe_plateforme_applicable (
    id_cwe                   VARCHAR(100) NOT NULL REFERENCES cwe(id),
    id_plateforme_applicable VARCHAR(100) NOT NULL REFERENCES plateforme_applicable(id),
    PRIMARY KEY (id_cwe, id_plateforme_applicable)
);

CREATE TABLE typerelation (
    id_cwe1       VARCHAR(100) NOT NULL REFERENCES cwe(id),
    id_cwe2       VARCHAR(100) NOT NULL REFERENCES cwe(id),
    rel_entre_cwe relation_enum NOT NULL,
    PRIMARY KEY (id_cwe1, id_cwe2, rel_entre_cwe)
);

CREATE TABLE capec_cve (
    id_capec VARCHAR(100) NOT NULL REFERENCES capec(id),
    id_cve   VARCHAR(100) NOT NULL REFERENCES cve(id),
    PRIMARY KEY (id_capec, id_cve)
);

CREATE TABLE capec_cwe (
    id_capec VARCHAR(100) NOT NULL REFERENCES capec(id),
    id_cwe   VARCHAR(100) NOT NULL REFERENCES cwe(id),
    PRIMARY KEY (id_capec, id_cwe)
);

CREATE TABLE scenario_attaque_reel_mitigation_potentiel (
    id_scenario_attaque_reel VARCHAR(100) NOT NULL REFERENCES scenario_attaque_reel(id),
    id_mitigation_potentiel  VARCHAR(100) NOT NULL REFERENCES mitigation_potentiel(id),
    PRIMARY KEY (id_scenario_attaque_reel, id_mitigation_potentiel)
);

CREATE TABLE scenario_attaque_reel_domaine_attaque (
    id_s_a_r          VARCHAR(100) NOT NULL REFERENCES scenario_attaque_reel(id),
    id_domaine_attaque domaine_enum NOT NULL REFERENCES domaine_attaque(type),
    PRIMARY KEY (id_s_a_r, id_domaine_attaque)  
);

/*Regarde s'il y a bien le scénario d'attaque réel*/
SELECT sar.id
FROM scenario_attaque_reel sar
LEFT JOIN scenario_attaque_reel_domaine_attaque sarda
  ON sar.id = sarda.id_s_a_r
WHERE sarda.id_s_a_r IS NULL;

CREATE FUNCTION check_domaine()
RETURNS trigger AS $$
BEGIN
    PERFORM 1 FROM scenario_attaque_reel_domaine_attaque
    WHERE id_s_a_r = NEW.id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Un scénario d''attaque réel (%s) doit être associé à au moins un domaine d''attaque.', NEW.id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE CONSTRAINT TRIGGER check_domaine_min_1
AFTER INSERT ON scenario_attaque_reel
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION check_domaine();
