INSERT INTO cwe (id, description, nom)
VALUES 
('CWE-400', 'exploitation excessive des ressources système peut entraver les performances ou rendre le système inopérant', 'Épuisement des ressources'),
('CWE-405', 'Consommation incontrôlée des ressources', 'Consommation incontrôlée des ressources'),
('CWE-730', 'Allocation de ressource insuffisante', 'Allocation de ressource insuffisante');

INSERT INTO typerelation (id_cwe1, id_cwe2, rel_entre_cwe)
VALUES 
('CWE-405', 'CWE-400', 'ParentOf'),
('CWE-405', 'CWE-730', 'CanAlsoBe');

INSERT INTO capec (id, description, nom, competence_attaque, ressource)
VALUES 
('CAPEC-153', 'Un attaquant exploite une faiblesse dans la validation des entrées en contrôlant le format, la structure et la composition des données vers une interface de traitement des entrées.', 'Manipulation des données dentrée', 'Avancé', 'Moyen');

INSERT INTO capec_cwe (id_capec, id_cwe)
VALUES 
('CAPEC-153', 'CWE-400'),
('CAPEC-153', 'CWE-405');

INSERT INTO dispositif_iot (id, nom, fabricant, ram, cpu, conso)
VALUES 
('Temp-IoT-001', 'Capteur Temp-IoT-001', 'TechSensors Inc', 64, 8, 0.9),
('Temp-IoT-002', 'Capteur Temp-IoT-002', 'TechSensors Inc', 64, 8, 0.5),
('Cam-IoT-003', 'Caméra IoT de sécurité Cam-IoT-002', 'SecureVision Ltd', 256, 48, 1.2);

INSERT INTO protocole_de_com (id, version, type_chiffre, debit, freq, bande_passante, portee)
VALUES 
('BLE', '5.2', 'AES-128', 1, 2400, 2, 'Courte');

INSERT INTO dispositif_iot_protocole_de_com (id_dispositif_iot, id_protocole, version_protocole)
VALUES 
('Temp-IoT-001', 'BLE', '5.2');

INSERT INTO cve (id, description, date_publi, niveau_de_severite, cvss, statut_mitigation, ref_ext, id_cwe)
VALUES 
('CVE-2024-3332', 'Un composant BLE-5.2 malveillant peut envoyer un ordre spécifique de séquences de paquets pour provoquer une attaque de type Denial of Service (DoS) sur le capteur', '2024-03-12', 'Élevé', 8, 'En cours d''investigation', 'https://nvd.nist.gov/vuln/detail/CVE-2024-3332', 'CWE-400'),
('CVE-2023-4567', 'La caméra IoT Cam-IoT-002 est vulnérable à une attaque où un acteur distant non authentifié peut déclencher une surcharge mémoire par l’envoi de flux vidéo manipulés.', '2023-09-15', 'Moyen', 6, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4567', 'CWE-730');
('CVE-2022-4567', 'La caméra IoT Cam-IoT-002 est vulnérable à une attaque où un acteur distant non authentifié peut déclencher une surcharge mémoire par l’envoi de flux vidéo manipulés.', '2023-09-15', 'Moyen', 9, 'Atténuation disponible', 'https://nvd.nist.gov/vuln/detail/CVE-2023-4567', 'CWE-730');


INSERT INTO dispositif_iot_cve (id_dispositif_iot, id_cve)
VALUES 
('Temp-IoT-001', 'CVE-2024-3332'),
('Temp-IoT-001', 'CVE-2023-4567'),
('Temp-IoT-002', 'CVE-2023-4567'),
('Cam-IoT-003', 'CVE-2023-4567');

INSERT INTO protocole_de_com_cve (id_protocole, version_protocole, id_cve)
VALUES 
('BLE', '5.2', 'CVE-2024-3332');

INSERT INTO capec_cve (id_capec, id_cve)
VALUES 
('CAPEC-153', 'CVE-2024-3332');

INSERT INTO scenario_attaque_model (id, description, id_cwe, id_capec)
VALUES 
('MSA-1', 'Un attaquant peut injecter des paquets BLE malveillants pour provoquer un déni de service via une consommation excessive de ressources.', 'CWE-405', 'CAPEC-153');

INSERT INTO scenario_attaque_reel (id, description, proba_de_real, severite, statut, id_scenario_attaque_model, id_cve, id_capec)
VALUES 
('IMSA-1.1', 'Attaque DoS via BLE-5.2 sur Temp-IoT-001 exploitant CVE-2024-3332 et CAPEC-153.', 'Élevé', 'Élevé', TRUE, 'MSA-1', 'CVE-2024-3332', 'CAPEC-153');

INSERT INTO domaine_attaque (type)
VALUES ('Logiciel'), ('Materiel'), ('Communication'), ('Chaine dalimentation'), ('Ingenierie sociale'), ('Securite physique');

INSERT INTO scenario_attaque_reel_domaine_attaque (id_s_a_r, id_domaine_attaque)
VALUES 
('IMSA-1.1', 'Logiciel'),
('IMSA-1.1', 'Communication');

INSERT INTO mitigation_potentiel (id, description)
VALUES 
('MMP-101', 'S''assurer que toute défaillance dans l''allocation des ressources place le système dans une posture sûre.'),
('MMP-201', 'S’assurer la mise en œuvre de mécanismes d''authentification et de contrôle d''accès robustes pour empêcher de telles attaques.'),
('MMP-113', 'Envisager de suivre le taux de demandes reçues des autres composantes et de bloquer les demandes qui dépassent un seuil de taux défini.');

INSERT INTO scenario_attaque_reel_mitigation_potentiel (id_scenario_attaque_reel, id_mitigation_potentiel)
VALUES 
('IMSA-1.1', 'MMP-101'),
('IMSA-1.1', 'MMP-201'),
('IMSA-1.1', 'MMP-113');

INSERT INTO plateforme_applicable (id, description, language_prog)
VALUES 
('PA-001', 'Microcontrôleur ARM Cortex-M compatible avec le capteur Temp-IoT-001', 'C');

INSERT INTO cwe_plateforme_applicable (id_cwe, id_plateforme_applicable)
VALUES 
('CWE-400', 'PA-001'),
('CWE-405', 'PA-001');