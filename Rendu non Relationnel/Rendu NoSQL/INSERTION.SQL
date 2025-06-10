-- Insertions pour la table CWE
INSERT INTO cwe (id, description, nom, relations, plateformes) VALUES
(
  'CWE-79',
  'Cross-Site Scripting (XSS) permet l''injection de scripts malveillants dans des pages web.',
  'Cross-Site Scripting',
  '[{"id_cwe2":"CWE-89","rel_entre_cwe":"PeerOf"},{"id_cwe2":"CWE-20","rel_entre_cwe":"ParentOf"}]',
  '[{"id_plateforme":"PLAT-001","description":"Serveur Linux x86_64","language_prog":"C"},{"id_plateforme":"PLAT-003","description":"Module ESP32 embarqué","language_prog":"C++"}]'
),
(
  'CWE-89',
  'SQL Injection permet l''injection de requêtes SQL malveillantes au sein d''une application.',
  'SQL Injection',
  '[{"id_cwe2":"CWE-79","rel_entre_cwe":"PeerOf"},{"id_cwe2":"CWE-119","rel_entre_cwe":"CanFollow"}]',
  '[{"id_plateforme":"PLAT-002","description":"Serveur Windows Server 2019","language_prog":"C#"},{"id_plateforme":"PLAT-005","description":"Service cloud AWS Lambda","language_prog":"Python"}]'
),
(
  'CWE-200',
  'Information Exposure permet la divulgation non intentionnelle d''informations sensibles.',
  'Information Exposure',
  '[{"id_cwe2":"CWE-20","rel_entre_cwe":"ChildOf"}]',
  '[{"id_plateforme":"PLAT-001","description":"Serveur Linux x86_64","language_prog":"C"},{"id_plateforme":"PLAT-004","description":"Application Android","language_prog":"Java"}]'
),
(
  'CWE-20',
  'Improper Input Validation survient lorsque l''entrée utilisateur n''est pas correctement validée avant traitement.',
  'Improper Input Validation',
  '[{"id_cwe2":"CWE-200","rel_entre_cwe":"ParentOf"}]',
  '[{"id_plateforme":"PLAT-002","description":"Serveur Windows Server 2019","language_prog":"C#"},{"id_plateforme":"PLAT-004","description":"Application Android","language_prog":"Java"}]'
),
(
  'CWE-119',
  'Buffer Overflow se produit lorsqu''un tampon mémoire est débordé et écrase des données critiques.',
  'Buffer Overflow',
  '[]',
  '[{"id_plateforme":"PLAT-001","description":"Serveur Linux x86_64","language_prog":"C"},{"id_plateforme":"PLAT-003","description":"Module ESP32 embarqué","language_prog":"C++"}]'
);


-- Insertions pour la table CVE
INSERT INTO cve (id, description, date_publi, niveau_de_severite, cvss, statut_mitigation, ref_ext, id_cwe) VALUES
('CVE-2023-1234', 'Vulnérabilité XSS dans l''application web.', '2023-10-01', 'Moyen', 5.3, 
'En cours d''investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2023-1234', '["CWE-79"]'),
('CVE-2023-2345', 'Erreur de validation menant à une injection SQL.', '2023-11-15', 'Élevé', 9.1, 
'Correctif publié', 'https://nvd.nist.gov/vuln/detail/CVE-2023-2345', '["CWE-89","CWE-20"]'),
('CVE-2023-3456', 'Divulgation d''informations sensibles via une configuration incorrecte.', '2023-09-20', 'Faible', 3.2, 
'Atténuation disponible', 'https://example.com/CVE-2023-3456', '["CWE-200"]'),
('CVE-2023-4567', 'Buffer overflow dans le traitement d''une entrée utilisateur.', '2023-12-05', 'Élevé', 8.7, 
'Correctif publié', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4567', '["CWE-119"]'),
('CVE-2023-5678', 'Entrée non validée permettant une attaque XXE.', '2023-08-30', 'Moyen', 6.5, 
'En cours d''investigation', 'https://example.com/CVE-2023-5678', '["CWE-20","CWE-200"]');

-- Insertions pour la table CAPEC
INSERT INTO capec (id, description, nom, competence_attaque, ressource, cwe, cve) VALUES
('CAPEC-55', 'Bypass d''authentification en contournant le mécanisme de session.', 
'Bypass d''authentification', 'Intermédiaire', 'Moyen', '["CWE-79"]', '["CVE-2023-1234"]')
('CAPEC-66', 'Injection SQL pour exfiltrer la base de données.', 
'SQL Injection', 'Avancé', 'Élevé', '["CWE-89"]', '["CVE-2023-2345"]'),
('CAPEC-77', 'Exploitation de XSS pour voler des cookies de session.',
'Vol de session via XSS', 'Intermédiaire', 'Moyen', '["CWE-200"]', '["CVE-2023-3456"]'),
('CAPEC-88', 'Utilisation d''une mauvaise configuration pour exposer des fichiers sensibles.', 
'Exposition de fichiers', 'Débutant', 'Faible', '["CWE-119"]', '["CVE-2023-4567"]'),
('CAPEC-99', 'Débordement de tampon pour exécution de code arbitraire.', 
'Buffer Overflow Exploitation', 'Avancé', 'Élevé', '["CWE-20"]', '["CVE-2023-5678"]');
