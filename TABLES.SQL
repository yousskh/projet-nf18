/* ENUMS */
CREATE TYPE niv_enum        AS ENUM ('Faible','Moyen','Élevé');
CREATE TYPE competence_enum AS ENUM ('Débutant','Intermédiaire','Avancé');
CREATE TYPE statue_enum     AS ENUM ('Non disponible',
                                     'En cours d''investigation',
                                     'Atténuation disponible',
                                     'Correctif publié');
CREATE TYPE relation_enum   AS ENUM ('PeerOf','MemberOf','ParentOf',
                                     'CanFollow','CanPreceede','ChildOf','CanAlsoBe');
CREATE TYPE porte_enum      AS ENUM ('Courte','Longue');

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
    cvss               INTEGER    NOT NULL CHECK (cvss > 0 AND cvss < 10),
    statut_mitigation  statue_enum NOT NULL,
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
    conso     INTEGER NOT NULL CHECK (conso > 0)
);

/* Protocole_de_com : héritage par classe mère (porte = discriminant) */
CREATE TABLE protocole_de_com (
    id             VARCHAR(100) NOT NULL,
    version        VARCHAR(100) NOT NULL,
    type_chiffre   VARCHAR(100) NOT NULL,
    debit          INTEGER NOT NULL CHECK (debit          > 0),
    freq           INTEGER NOT NULL CHECK (freq           > 0),
    bande_passante INTEGER NOT NULL CHECK (bande_passante > 0),
    porte          porte_enum NOT NULL,
    PRIMARY KEY (id, version)
);

/* AUTRES ENTITÉS */
CREATE TABLE plateforme_applicable (
    id            VARCHAR(100) PRIMARY KEY,
    description   TEXT NOT NULL,
    language_prog VARCHAR(100) NOT NULL
);

CREATE TABLE domaine_attaque (
    type VARCHAR(100) PRIMARY KEY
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
    id_capec    VARCHAR(100) NOT NULL REFERENCES capec(id),
);

CREATE TABLE scenario_attaque_reel (
    id                        VARCHAR(100) PRIMARY KEY,
    description               TEXT,
    proba_de_real             niv_enum NOT NULL,
    severite                  niv_enum NOT NULL,
    statut                    BOOLEAN  NOT NULL,
    id_scenario_attaque_model VARCHAR(100) NOT NULL REFERENCES scenario_attaque_model(id),
    id_cve                    VARCHAR(100) NOT NULL REFERENCES cve(id),
    id_capec                  VARCHAR(100) NOT NULL REFERENCES capec(id)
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
    id_domaine_attaque VARCHAR(100) NOT NULL REFERENCES domaine_attaque(type),
    PRIMARY KEY (id_s_a_r, id_domaine_attaque)
);
/*SELECT COUNT(*) FROM scenario_attaque_reel_domaine_attaque GROUP BY id_s_a_r HAVING COUNT(*) <= 6*/
/*Nous utiliserons cette requête en pyhton pour gérer la contrainte de cardinalité)*/

