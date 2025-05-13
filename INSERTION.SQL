INSERT INTO domaine_attaque (type)
VALUES ('Logiciel'), ('Materiel'), ('Communication'), ('Chaine dalimentation'), ('Ingenierie sociale'), ('Securite physique');

INSERT INTO cwe (id, description, nom)
VALUES 
('CWE-400', 'exploitation excessive des ressources système peut entraver les performances ou rendre le système inopérant', 'Épuisement des ressources'),
('CWE-405', 'Consommation incontrôlée des ressources', 'Consommation incontrôlée des ressources'),
('CWE-730', 'Allocation de ressource insuffisante', 'Allocation de ressource insuffisante'),
('CWE-119', 'Mauvaise gestion des limites de mémoire tampon', 'Dépassement de tampon'),
('CWE-200', 'Exposition d informations sensibles à des acteurs non autorisés', 'Exposition d informations'),
('CWE-287', 'Authentification incorrecte', 'Authentification incorrecte'),
('CWE-352', 'Absence de vérification de la validité des requêtes côté serveur', 'CSRF'),
('CWE-502', 'Désérialisation d objets non fiables', 'Désérialisation non fiable'),
('CWE-611', 'Traitement incorrect des entités XML externes', 'XXE'),
('CWE-798', 'Utilisation de mots de passe codés en dur', 'Mots de passe codés en dur');

INSERT INTO typerelation (id_cwe1, id_cwe2, rel_entre_cwe)
VALUES 
('CWE-405', 'CWE-400', 'ParentOf'),
('CWE-405', 'CWE-730', 'CanAlsoBe'),
('CWE-119', 'CWE-400', 'CanAlsoBe'),
('CWE-200', 'CWE-287', 'ChildOf'),
('CWE-287', 'CWE-798', 'CanAlsoBe'),
('CWE-352', 'CWE-287', 'CanAlsoBe'),
('CWE-502', 'CWE-400', 'CanAlsoBe'),
('CWE-611', 'CWE-502', 'ChildOf'),
('CWE-798', 'CWE-287', 'ChildOf'),
('CWE-730', 'CWE-400', 'CanAlsoBe');

INSERT INTO capec (id, description, nom, competence_attaque, ressource)
VALUES 
('CAPEC-153', 'Un attaquant exploite une faiblesse dans la validation des entrées en contrôlant le format, la structure et la composition des données vers une interface de traitement des entrées.', 'Manipulation des données dentrée', 'Avancé', 'Moyen'),
('CAPEC-21', 'Exploitation d une faille de dépassement de tampon pour exécuter du code arbitraire.', 'Dépassement de tampon', 'Avancé', 'Élevé'),
('CAPEC-100', 'Exploitation d une faille d authentification pour accéder à des ressources protégées.', 'Brute Force', 'Intermédiaire', 'Moyen'),
('CAPEC-111', 'Exploitation d une faille de désérialisation pour exécuter du code malveillant.', 'Désérialisation malveillante', 'Avancé', 'Élevé'),
('CAPEC-137', 'Exploitation d une faille de type CSRF pour effectuer des actions non autorisées.', 'CSRF', 'Intermédiaire', 'Moyen'),
('CAPEC-170', 'Injection de commandes via des entités XML externes.', 'XXE', 'Avancé', 'Élevé'),
('CAPEC-242', 'Utilisation de mots de passe codés en dur pour accéder à des systèmes.', 'Exploitation de mots de passe codés en dur', 'Débutant', 'Faible'),
('CAPEC-272', 'Exploitation d une faille d exposition d informations pour collecter des données sensibles.', 'Collecte d informations', 'Débutant', 'Faible'),
('CAPEC-310', 'Exploitation d une faille de validation des entrées pour provoquer un déni de service.', 'Injection de charge utile', 'Intermédiaire', 'Moyen'),
('CAPEC-360', 'Exploitation d une faille de gestion des ressources pour provoquer une consommation excessive.', 'Épuisement des ressources', 'Avancé', 'Élevé');

INSERT INTO capec_cwe (id_capec, id_cwe)
VALUES 
('CAPEC-153', 'CWE-400'),
('CAPEC-153', 'CWE-405'),
('CAPEC-21', 'CWE-119'),
('CAPEC-100', 'CWE-287'),
('CAPEC-111', 'CWE-502'),
('CAPEC-137', 'CWE-352'),
('CAPEC-170', 'CWE-611'),
('CAPEC-242', 'CWE-798'),
('CAPEC-272', 'CWE-200'),
('CAPEC-310', 'CWE-400'),
('CAPEC-360', 'CWE-405');

INSERT INTO dispositif_iot (id, nom, fabricant, ram, cpu, conso)
VALUES 
('Temp-IoT-001', 'Capteur Temp-IoT-001', 'TechSensors Inc', 64, 8, 0.9),
('Temp-IoT-002', 'Capteur Temp-IoT-002', 'TechSensors Inc', 64, 8, 0.5),
('Cam-IoT-003', 'Caméra IoT de sécurité Cam-IoT-002', 'SecureVision Ltd', 256, 48, 1.2),
('Light-IoT-004', 'Lampe intelligente Light-IoT-004', 'BrightHome', 128, 16, 0.7),
('Therm-IoT-005', 'Thermostat intelligent Therm-IoT-005', 'SmartTemp', 128, 16, 0.6),
('Smoke-IoT-006', 'Détecteur de fumée Smoke-IoT-006', 'SafeHome', 32, 4, 0.4),
('Door-IoT-007', 'Serrure intelligente Door-IoT-007', 'SecureLock', 64, 8, 0.8),
('Cam-IoT-008', 'Caméra de surveillance Cam-IoT-008', 'VisionSecurity', 128, 16, 1.0);

INSERT INTO protocole_de_com (id, version, type_chiffre, debit, freq, bande_passante, portee)
VALUES 
('BLE', '5.2', 'AES-128', 1, 2400, 2, 'Courte'),
('WiFi', '6', 'WPA3', 9.6, 2400, 20, 'Moyenne'),
('ZigBee', '3.0', 'AES-128', 0.25, 2400, 0.25, 'Courte'),
('LoRaWAN', '1.0', 'AES-128', 0.03, 868, 0.5, 'Longue'),
('NFC', '1.0', 'AES-128', 0.424, 13.56, 0.01, 'Très courte');

INSERT INTO dispositif_iot_protocole_de_com (id_dispositif_iot, id_protocole, version_protocole)
VALUES 
('Temp-IoT-001', 'BLE', '5.2'),
('Light-IoT-004', 'WiFi', '6'),
('Therm-IoT-005', 'WiFi', '6'),
('Smoke-IoT-006', 'ZigBee', '3.0'),
('Door-IoT-007', 'NFC', '1.0');

INSERT INTO scenario_attaque_model (id, description, id_cwe, id_capec)
VALUES 
('MSA-1', 'Un attaquant peut injecter des paquets BLE malveillants pour provoquer un déni de service via une consommation excessive de ressources.', 'CWE-405', 'CAPEC-153'),
('MSA-2', 'Une faille de mot de passe codé en dur dans un dispositif permet l accès non autorisé.', 'CWE-798', 'CAPEC-242'),
('MSA-3', 'Un attaquant envoie des entités XML malicieuses afin de lire des fichiers sur le système cible.', 'CWE-611', 'CAPEC-170'),
('MSA-4', 'Exploitation d’une faille de dépassement de tampon pour exécuter du code arbitraire.', 'CWE-119', 'CAPEC-21'),
('MSA-5', 'Exploitation d’un défaut d’authentification pour obtenir un accès non autorisé.', 'CWE-287', 'CAPEC-100');

INSERT INTO mitigation_potentiel (id, description)
VALUES 
('MMP-101', 'S''assurer que toute défaillance dans l''allocation des ressources place le système dans une posture sûre.'),
('MMP-201', 'S’assurer la mise en œuvre de mécanismes d''authentification et de contrôle d''accès robustes pour empêcher de telles attaques.'),
('MMP-113', 'Envisager de suivre le taux de demandes reçues des autres composantes et de bloquer les demandes qui dépassent un seuil de taux défini.'),
('MMP-301', 'Éviter l''utilisation de mots de passe codés en dur dans les logiciels et firmwares.'),
('MMP-401', 'Restreindre l''accès aux entités XML externes dans les parseurs XML.');

INSERT INTO cve (id, description, date_publi, niveau_de_severite, cvss, statut_mitigation, ref_ext, id_cwe)
VALUES 
('CVE-2024-3332', 'Un composant BLE-5.2 malveillant peut envoyer un ordre spécifique de séquences de paquets pour provoquer une attaque de type Denial of Service (DoS) sur le capteur', '2024-03-12', 'Élevé', 8, 'En cours d investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2024-3332', 'CWE-400'),
('CVE-2023-4567', 'La caméra IoT Cam-IoT-002 est vulnérable à une attaque où un acteur distant non authentifié peut déclencher une surcharge mémoire par l’envoi de flux vidéo manipulés.', '2023-09-15', 'Moyen', 6, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4567', 'CWE-730'),
('CVE-2022-1234', 'Un exploit de dépassement de tampon affecte le dispositif Therm-IoT-005', '2022-11-20', 'Élevé', 7.5, 'Atténuation en développement', 'https://nvd.nist.gov/vuln/detail/CVE-2022-1234', 'CWE-119'),
('CVE-2023-4321', 'Une vulnérabilité dans le protocole ZigBee permet à un attaquant de déclencher une attaque de type DoS sur le dispositif Smoke-IoT-006', '2023-05-10', 'Moyen', 6.2, 'Mitigation proposée', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4321', 'CWE-405');

INSERT INTO capec_cve (id_capec, id_cve)
VALUES 
('CAPEC-153', 'CVE-2024-3332'),
('CAPEC-21', 'CVE-2022-1234'),
('CAPEC-100', 'CVE-2023-4567'),
('CAPEC-111', 'CVE-2022-1234'),
('CAPEC-137', 'CVE-2023-4321'),
('CAPEC-170', 'CVE-2023-4321'),
('CAPEC-242', 'CVE-2023-4567'),
('CAPEC-272', 'CVE-2023-4321'),
('CAPEC-310', 'CVE-2024-3332'),
('CAPEC-360', 'CVE-2024-3332');

INSERT INTO dispositif_iot_cve (id_dispositif_iot, id_cve)
VALUES 
('Temp-IoT-001', 'CVE-2024-3332'),
('Cam-IoT-003', 'CVE-2023-4567'),
('Therm-IoT-005', 'CVE-2022-1234'),
('Smoke-IoT-006', 'CVE-2023-4321');

INSERT INTO protocole_de_com_cve (id_protocole, version_protocole, id_cve)
VALUES 
('BLE', '5.2', 'CVE-2024-3332'),
('ZigBee', '3.0', 'CVE-2023-4321');

INSERT INTO scenario_attaque_reel (id, description, proba_de_real, severite, statut, id_scenario_attaque_model, id_cve, id_capec)
VALUES 
('IMSA-1.1', 'Attaque DoS via BLE-5.2 sur Temp-IoT-001 exploitant CVE-2024-3332 et CAPEC-153.', 'Élevé', 'Élevé', TRUE, 'MSA-1', 'CVE-2024-3332', 'CAPEC-153'),
('IMSA-2.1', 'Exploitation de mots de passe codés en dur sur Cam-IoT-003 utilisant CVE-2023-4567 et CAPEC-242.', 'Moyenne', 'Moyen', TRUE, 'MSA-2', 'CVE-2023-4567', 'CAPEC-242');

INSERT INTO scenario_attaque_reel_mitigation (id_scenario_attaque_reel, id_mitigation_potentiel)
VALUES 
('IMSA-1.1', 'MMP-113'),
('IMSA-2.1', 'MMP-301');

INSERT INTO scenario_attaque_reel_domaine_attaque (id_s_a_r, id_domaine_attaque)
VALUES 
('IMSA-1.1', 'Logiciel'),
('IMSA-2.1', 'Matériel');

INSERT INTO plateforme_applicable (id, description, language_prog)
VALUES 
('PA-001', 'Microcontrôleur ARM Cortex-M compatible avec le capteur Temp-IoT-001', 'C'),
('PA-002', 'Plateforme X86 compatible avec Cam-IoT-003', 'Python');

INSERT INTO cwe_plateforme_applicable (id_cwe, id_plateforme_applicable)
VALUES 
('CWE-400', 'PA-001'),
('CWE-119', 'PA-002');

