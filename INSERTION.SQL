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
('NFC', '1.0', 'AES-128', 0.424, 13.56, 0.01, 'Très courte'),
('WiFi', '5', 'WPA2', 6.9, 2400, 20, 'Moyenne'),
('BLE', '4.2', 'AES-128', 1, 2400, 1, 'Courte'),
('BLE', '5.0', 'AES-128', 2, 2400, 2, 'Courte'),
('LoRaWAN', '1.0.2', 'AES-128', 0.05, 868, 0.5, 'Longue'),
('Thread', '1.1', 'AES-CCM', 0.25, 2400, 1, 'Moyenne'),
('Z-Wave', '700', 'S2', 0.1, 908.4, 0.1, 'Moyenne'),
('Sigfox', 'RC1', 'Custom', 0.1, 868, 0.1, 'Longue');

INSERT INTO dispositif_iot_protocole_de_com (id_dispositif_iot, id_protocole, version_protocole)
VALUES 
('Temp-IoT-001', 'BLE', '5.2'),
('Light-IoT-004', 'WiFi', '6'),
('Therm-IoT-005', 'WiFi', '6'),
('Smoke-IoT-006', 'ZigBee', '3.0'),
('Door-IoT-007', 'NFC', '1.0'),
('Temp-IoT-001', 'BLE', '4.2'),
('Temp-IoT-002', 'BLE', '5.0'),
('Cam-IoT-003', 'WiFi', '5'),
('Cam-IoT-003', 'Thread', '1.1'),
('Light-IoT-004', 'ZigBee', '3.0'),
('Smoke-IoT-006', 'LoRaWAN', '1.0.2'),
('IOT-008', 'Z-Wave', '700'),
('IOT-009', 'Sigfox', 'RC1');

INSERT INTO scenario_attaque_model (id, description, id_cwe, id_capec)
VALUES 
('MSA-1', 'Un attaquant peut injecter des paquets BLE malveillants pour provoquer un déni de service via une consommation excessive de ressources.', 'CWE-405', 'CAPEC-153'),
('MSA-2', 'Une faille de mot de passe codé en dur dans un dispositif permet l accès non autorisé.', 'CWE-798', 'CAPEC-242'),
('MSA-3', 'Un attaquant envoie des entités XML malicieuses afin de lire des fichiers sur le système cible.', 'CWE-611', 'CAPEC-170'),
('MSA-4', 'Exploitation d’une faille de dépassement de tampon pour exécuter du code arbitraire.', 'CWE-119', 'CAPEC-21'),
('MSA-5', 'Exploitation d’un défaut d’authentification pour obtenir un accès non autorisé.', 'CWE-287', 'CAPEC-100'),
('MSA-6', 'Une désérialisation non sécurisée dans un microservice permet une exécution de code arbitraire.', 'CWE-502', 'CAPEC-111'),
('MSA-7', 'Une attaque de type brute force est menée contre un dispositif avec une authentification faible.', 'CWE-287', 'CAPEC-100'),
('MSA-8', 'Injection XML provoquant une fuite d’informations sensibles.', 'CWE-611', 'CAPEC-170'),
('MSA-9', 'Utilisation de mots de passe codés en dur permet un accès non autorisé à un service critique.', 'CWE-798', 'CAPEC-242'),
('MSA-10', 'Exploitation d’un dépassement de tampon dans un firmware IoT pour prendre le contrôle à distance.', 'CWE-119', 'CAPEC-21'),
('MSA-11', 'Une faille CSRF permet de modifier les paramètres du dispositif sans authentification.', 'CWE-352', 'CAPEC-137'),
('MSA-12', 'Une entité XML externe injectée permet une attaque de type XXE.', 'CWE-611', 'CAPEC-170'),
('MSA-13', 'Une interface web non sécurisée permet la collecte de données via l’exposition d’informations.', 'CWE-200', 'CAPEC-272'),
('MSA-14', 'Un manque de contrôle de flux entraîne un déni de service par saturation de requêtes.', 'CWE-400', 'CAPEC-360'),
('MSA-15', 'Une validation insuffisante des données mène à l’injection de charge utile et à l’instabilité du système.', 'CWE-405', 'CAPEC-310');


INSERT INTO mitigation_potentiel (id, description)
VALUES 
('MMP-101', 'S''assurer que toute défaillance dans l''allocation des ressources place le système dans une posture sûre.'),
('MMP-201', 'S’assurer la mise en œuvre de mécanismes d''authentification et de contrôle d''accès robustes pour empêcher de telles attaques.'),
('MMP-113', 'Envisager de suivre le taux de demandes reçues des autres composantes et de bloquer les demandes qui dépassent un seuil de taux défini.'),
('MMP-301', 'Éviter l''utilisation de mots de passe codés en dur dans les logiciels et firmwares.'),
('MMP-401', 'Restreindre l''accès aux entités XML externes dans les parseurs XML.'),
('MMP-501', 'Activer l’authentification forte pour les interfaces web'),
('MMP-502', 'Filtrer les paquets entrants à la passerelle réseau'),
('MMP-503', 'Désactiver les ports inutiles et interfaces de debug'),
('MMP-504', 'Mettre en place des IDS pour réseaux IoT'),
('MMP-505', 'Appliquer le principe du moindre privilège sur les OS embarqués'),
('MMP-506', 'Chiffrement de bout en bout des communications'),
('MMP-507', 'Mise à jour régulière des firmwares'),
('MMP-508', 'Validation des entrées utilisateurs côté client et serveur'),
('MMP-509', 'Utiliser des bibliothèques sécurisées pour la sérialisation'),
('MMP-510', 'Stocker les clés de chiffrement dans du matériel sécurisé');

INSERT INTO cve (id, description, date_publi, niveau_de_severite, cvss, statut_mitigation, ref_ext, id_cwe)
VALUES 
('CVE-2024-3332', 'Un composant BLE-5.2 malveillant peut envoyer un ordre spécifique de séquences de paquets pour provoquer une attaque de type Denial of Service (DoS) sur le capteur', '2024-03-12', 'Élevé', 8, 'En cours d investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2024-3332', 'CWE-400'),
('CVE-2023-4567', 'La caméra IoT Cam-IoT-002 est vulnérable à une attaque où un acteur distant non authentifié peut déclencher une surcharge mémoire par l’envoi de flux vidéo manipulés.', '2023-09-15', 'Moyen', 6, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4567', 'CWE-730'),
('CVE-2022-1234', 'Un exploit de dépassement de tampon affecte le dispositif Therm-IoT-005', '2022-11-20', 'Élevé', 7.5, 'Atténuation en développement', 'https://nvd.nist.gov/vuln/detail/CVE-2022-1234', 'CWE-119'),
('CVE-2023-4321', 'Une vulnérabilité dans le protocole ZigBee permet à un attaquant de déclencher une attaque de type DoS sur le dispositif Smoke-IoT-006', '2023-05-10', 'Moyen', 6.2, 'Mitigation proposée', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4321', 'CWE-405'),
('CVE-2024-1111', 'Une désérialisation incorrecte dans un firmware de caméra permet l’exécution de code à distance.', '2024-01-15', 'Élevé', 8.5, 'En cours d investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2024-1111', 'CWE-502'),
('CVE-2024-2222', 'Des mots de passe codés en dur sont présents dans l’interface d’administration.', '2024-02-12', 'Élevé', 7.8, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2024-2222', 'CWE-798'),
('CVE-2024-3333', 'Dépassement de tampon dans le module réseau d’un capteur connecté.', '2024-03-10', 'Critique', 9.1, 'Mitigation proposée', 'https://nvd.nist.gov/vuln/detail/CVE-2024-3333', 'CWE-119'),
('CVE-2024-4444', 'Une interface utilisateur est vulnérable aux attaques de type CSRF.', '2024-04-02', 'Moyen', 6.2, 'Atténuation en développement', 'https://nvd.nist.gov/vuln/detail/CVE-2024-4444', 'CWE-352'),
('CVE-2024-5555', 'Les entités XML ne sont pas correctement filtrées, provoquant une attaque XXE.', '2024-03-22', 'Élevé', 7.6, 'En cours d investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2024-5555', 'CWE-611'),
('CVE-2024-6666', 'Fuite de mémoire due à une consommation excessive de ressources dans un module critique.', '2024-05-01', 'Élevé', 8.0, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2024-6666', 'CWE-400'),
('CVE-2023-7777', 'Un protocole de communication ZigBee mal configuré permet une collecte d’informations.', '2023-11-28', 'Faible', 4.5, 'Mitigation proposée', 'https://nvd.nist.gov/vuln/detail/CVE-2023-7777', 'CWE-200'),
('CVE-2023-8888', 'Une API vulnérable permet une surcharge mémoire par demande continue.', '2023-12-30', 'Moyen', 6.7, 'En cours d investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2023-8888', 'CWE-405'),
('CVE-2022-9999', 'Un attaquant peut forcer l’accès via brute force faute de verrouillage après tentatives.', '2022-09-15', 'Élevé', 7.2, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2022-9999', 'CWE-287'),
('CVE-2022-0001', 'Le composant de chargement de fichiers ne vérifie pas correctement les entités XML.', '2022-03-04', 'Moyen', 5.4, 'Mitigation proposée', 'https://nvd.nist.gov/vuln/detail/CVE-2022-0001', 'CWE-611');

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
('Temp-IoT-001', 'CVE-2022-5678'),
('Door-IoT-007', 'CVE-2023-6789'),
('Light-IoT-004', 'CVE-2024-0001'),
('Smoke-IoT-006', 'CVE-2023-8765'),
('Therm-IoT-005', 'CVE-2024-1111'),
('Cam-IoT-003', 'CVE-2024-2222'),
('Cam-IoT-003', 'CVE-2023-3333'),
('Door-IoT-007', 'CVE-2024-4444'),
('Light-IoT-004', 'CVE-2023-5555'),
('Temp-IoT-001', 'CVE-2024-9999');;

INSERT INTO protocole_de_com_cve (id_protocole, version_protocole, id_cve)
VALUES 
('BLE', '5.2', 'CVE-2024-3332'),
('ZigBee', '3.0', 'CVE-2023-4321'),
('BLE', '5.2', 'CVE-2022-1234'),
('BLE', '5.2', 'CVE-2023-4567'),
('WiFi', '6', 'CVE-2024-3332'),
('WiFi', '6', 'CVE-2022-1234'),
('ZigBee', '3.0', 'CVE-2022-1234'),
('ZigBee', '3.0', 'CVE-2024-3332'),
('LoRaWAN', '1.0', 'CVE-2023-4321'),
('LoRaWAN', '1.0', 'CVE-2023-4567'),
('NFC', '1.0', 'CVE-2023-4321'),
('NFC', '1.0', 'CVE-2024-3332');


INSERT INTO scenario_attaque_reel (id, description, proba_de_real, severite, statut, id_scenario_attaque_model, id_cve, id_capec)
VALUES 
('IMSA-1.1', 'Attaque DoS via BLE-5.2 sur Temp-IoT-001 exploitant CVE-2024-3332 et CAPEC-153.', 'Élevé', 'Élevé', TRUE, 'MSA-1', 'CVE-2024-3332', 'CAPEC-153'),
('IMSA-2.1', 'Exploitation de mots de passe codés en dur sur Cam-IoT-003 utilisant CVE-2023-4567 et CAPEC-242.', 'Moyenne', 'Moyen', TRUE, 'MSA-2', 'CVE-2023-4567', 'CAPEC-242'),
('IMSA-3.1', 'Dépassement de tampon sur Therm-IoT-005', 'Élevée', 'Élevé', TRUE, 'MSA-4', 'CVE-2022-1234', 'CAPEC-21'),
('IMSA-4.1', 'DoS sur Smoke-IoT-006 via ZigBee', 'Moyenne', 'Moyen', TRUE, 'MSA-1', 'CVE-2023-4321', 'CAPEC-360'),
('IMSA-5.1', 'Désérialisation sur Cam-IoT-003', 'Moyenne', 'Élevé', TRUE, 'MSA-1', 'CVE-2023-4567', 'CAPEC-111'),
('IMSA-6.1', 'Collecte d’info via ZigBee', 'Faible', 'Faible', TRUE, 'MSA-1', 'CVE-2023-4321', 'CAPEC-272'),
('IMSA-7.1', 'Injection XML via LoRaWAN', 'Élevée', 'Moyen', TRUE, 'MSA-1', 'CVE-2023-4321', 'CAPEC-170'),
('IMSA-8.1', 'Mot de passe codé en dur sur Door-IoT-007', 'Élevée', 'Élevé', TRUE, 'MSA-2', 'CVE-2023-4567', 'CAPEC-242'),
('IMSA-9.1', 'Brute force sur Cam-IoT-003', 'Moyenne', 'Élevé', TRUE, 'MSA-2', 'CVE-2023-4567', 'CAPEC-100'),
('IMSA-10.1', 'XXE sur Smoke-IoT-006', 'Élevée', 'Élevé', TRUE, 'MSA-3', 'CVE-2023-4321', 'CAPEC-170'),
('IMSA-11.1', 'Charge utile sur Temp-IoT-001', 'Élevée', 'Élevé', TRUE, 'MSA-1', 'CVE-2024-3332', 'CAPEC-310'),
('IMSA-12.1', 'Épuisement ressource sur Therm-IoT-005', 'Élevée', 'Élevé', TRUE, 'MSA-1', 'CVE-2022-1234', 'CAPEC-360');

INSERT INTO scenario_attaque_reel_mitigation (id_scenario_attaque_reel, id_mitigation_potentiel)
VALUES 
('IMSA-3.1', 'MMP-101'),
('IMSA-4.1', 'MMP-113'),
('IMSA-5.1', 'MMP-401'),
('IMSA-6.1', 'MMP-201'),
('IMSA-7.1', 'MMP-401'),
('IMSA-8.1', 'MMP-301'),
('IMSA-9.1', 'MMP-201'),
('IMSA-10.1', 'MMP-401'),
('IMSA-11.1', 'MMP-113'),
('IMSA-12.1', 'MMP-101');

INSERT INTO scenario_attaque_reel_domaine_attaque (id_s_a_r, id_domaine_attaque)
VALUES 
('IMSA-1.1', 'Logiciel'),
('IMSA-2.1', 'Matériel'),
('IMSA-3.1', 'Logiciel'),
('IMSA-4.1', 'Communication'),
('IMSA-5.1', 'Logiciel'),
('IMSA-6.1', 'Communication'),
('IMSA-7.1', 'Communication'),
('IMSA-8.1', 'Chaine dalimentation'),
('IMSA-9.1', 'Logiciel'),
('IMSA-10.1', 'Logiciel'),
('IMSA-11.1', 'Logiciel'),
('IMSA-12.1', 'Materiel');

INSERT INTO plateforme_applicable (id, description, language_prog)
VALUES 
('PA-001', 'Microcontrôleur ARM Cortex-M compatible avec le capteur Temp-IoT-001', 'C'),
('PA-002', 'Plateforme X86 compatible avec Cam-IoT-003', 'Python'),
('PA-003', 'Microcontrôleur ESP32 utilisé pour Light-IoT-004', 'C++'),
('PA-004', 'Module ARM Cortex-A7 utilisé dans Cam-IoT-003', 'Python'),
('PA-005', 'SoC compatible ZigBee utilisé par Smoke-IoT-006', 'C'),
('PA-006', 'Système embarqué LoRa pour Therm-IoT-005', 'C++'),
('PA-007', 'Dispositif embarqué basé sur STM32', 'Rust'),
('PA-008', 'Device NFC Door-IoT-007 (Mifare)', 'C'),
('PA-009', 'Environnement de test BLE', 'Python'),
('PA-010', 'Caméra AI basée sur Jetson Nano', 'Python'),
('PA-011', 'Routeur WiFi intégré', 'C'),
('PA-012', 'Système de passerelle IoT', 'C++');

INSERT INTO cwe_plateforme_applicable (id_cwe, id_plateforme_applicable)
VALUES 
('CWE-400', 'PA-001'),
('CWE-119', 'PA-002'),
('CWE-400', 'PA-003'),
('CWE-119', 'PA-004'),
('CWE-730', 'PA-005'),
('CWE-502', 'PA-006'),
('CWE-611', 'PA-007'),
('CWE-287', 'PA-008'),
('CWE-798', 'PA-009'),
('CWE-200', 'PA-010'),
('CWE-352', 'PA-011'),
('CWE-405', 'PA-012');

