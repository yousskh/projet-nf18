SELECT * FROM CWE;
SELECT * FROM CVE;
SELECT * FROM CAPEC;

/*1) Afficher, pour chaque CWE, la liste des plateformes applicables*/
SELECT
  cwe.id                                   AS cwe_id,
  plateforme_elem ->> 'id_plateforme'      AS id_plateforme,
  plateforme_elem ->> 'description'        AS description_plateforme,
  plateforme_elem ->> 'language_prog'      AS language_prog
FROM cwe
-- Déplier le tableau JSON "plateformes" pour chaque cwe
CROSS JOIN LATERAL
  json_array_elements(cwe.plateformes) AS plateforme_elem;

/*2) Retrouver toutes les CWE disponibles sur la plateforme “PLAT-001”*/

SELECT
  id     AS cwe_id,
  nom    AS cwe_nom
FROM cwe
WHERE
  (plateformes::jsonb) @> '[{"id_plateforme":"PLAT-001"}]';


/*3) Afficher, pour chaque CVE, la liste des CWE associées*/

SELECT
  cve.id       AS cve_id,
  cwe.id       AS cwe_id,
  cwe.nom      AS cwe_nom
FROM cve
-- Déplier le tableau JSON id_cwe en one row per CWE_ID
CROSS JOIN LATERAL
  json_array_elements_text(cve.id_cwe) AS extracted_cwe_id
-- Joindre à la table cwe pour récupérer cwe.nom
JOIN cwe
  ON cwe.id = extracted_cwe_id;

