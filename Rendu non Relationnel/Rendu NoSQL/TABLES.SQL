/* ENUMS */
CREATE TYPE niv_enum        AS ENUM ('Faible','Moyen','Élevé');
CREATE TYPE competence_enum AS ENUM ('Débutant','Intermédiaire','Avancé');
CREATE TYPE status_enum     AS ENUM ('Non disponible',
                                     'En cours d''investigation',
                                     'Atténuation disponible',
                                     'Correctif publié');
                                     
-- 1) Table CWE avec imbrication des plateformes applicables (relation *–*)
CREATE TABLE CWE (
    id          VARCHAR(100) PRIMARY KEY,
    description TEXT,
    nom         VARCHAR(100) NOT NULL,
    relations   JSON NOT NULL,    /* tableau JSON d’objets { "id_cwe2": "...", "rel_entre_cwe": "..." } */
    plateformes JSON NOT NULL     /* tableau JSON d’objets { "id_plateforme": "...", "description": "...", "language_prog": "..." } */
);

-- 2) Table CVE (inchangée concernant la relation avec CWE, toujours JSON pour id_cwe)
CREATE TABLE CVE (
    id                 VARCHAR(100) PRIMARY KEY,
    description        TEXT,
    date_publi         DATE        NOT NULL,
    niveau_de_severite niv_enum    NOT NULL,
    cvss               FLOAT       NOT NULL CHECK (cvss > 0 AND cvss < 10),
    statut_mitigation  status_enum NOT NULL,
    ref_ext            TEXT        NOT NULL,
    id_cwe             JSON        NOT NULL   /* JSON contenant l’identifiant (ou un tableau d’identifiants) CWE associés */
);

-- 3) Table CAPEC (pas de changement ici)
CREATE TABLE CAPEC (
    id                 VARCHAR(100)      PRIMARY KEY,
    description        TEXT,
    nom                VARCHAR(100)      NOT NULL,
    competence_attaque competence_enum    NOT NULL,
    ressource          niv_enum          NOT NULL
);

-- pas de changement pour les tables de relations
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

