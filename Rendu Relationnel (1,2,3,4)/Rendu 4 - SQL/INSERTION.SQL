

INSERT INTO cwe (id,description,nom) VALUES
('CWE-79','Failure to neutralize inputs leading to script injection','Cross-site Scripting'),
('CWE-89','Improper sanitisation leading to SQL injection','SQL Injection'),
('CWE-119','Accesses memory locations outside buffer bounds','Buffer Overflow'),
('CWE-352','Cross-site request forgery vulnerability','CSRF'),
('CWE-200','Exposure of Sensitive Information','Information Exposure'),
('CWE-787','Write past the end of the intended buffer','Out-of-Bounds Write'),
('CWE-502','Deserialization of untrusted data leading to arbitrary execution','Unsafe Deserialization'),
('CWE-330','Use of insufficiently random values for security-sensitive ops','Predictable Values'),
('CWE-400','Uncontrolled resource consumption leading to DoS','Resource Exhaustion'),
('CWE-416','Use after deallocation of memory','Use-After-Free');


INSERT INTO capec (id,description,nom,competence_attaque,ressource) VALUES
('CAPEC-242','Pattern describing stored XSS attacks','Stored XSS','Intermédiaire','Moyen'),
('CAPEC-148','SQL Injection Attack Pattern','SQL Injection','Intermédiaire','Moyen'),
('CAPEC-100','Exploitation of classic buffer overflow','Buffer Overflow Attack','Avancé','Élevé'),
('CAPEC-116','Cross-Site Request Forgery pattern','CSRF Exploit','Débutant','Faible'),
('CAPEC-118','Sniffing sensitive data in transit','Sniffing Sensitive Data','Intermédiaire','Moyen'),
('CAPEC-302','Technique that poisons shared caches','Cache Poisoning','Intermédiaire','Moyen'),
('CAPEC-93','Injects arguments into downstream components','Argument Injection','Débutant','Faible'),
('CAPEC-115','XML injection targeting poorly parsed documents','XML Injection','Intermédiaire','Moyen'),
('CAPEC-203','Exploits request smuggling between intermediaries','HTTP Request Smuggling','Avancé','Élevé'),
('CAPEC-633','Use-after-free exploitation pattern','Use-After-Free Exploit','Avancé','Élevé');


INSERT INTO dispositif_iot (id,nom,fabricant,ram,cpu,conso) VALUES
('IOT-1','Smart Bulb','BrightHome',64,8,0.08),
('IOT-2','Smart Thermostat','HeatWave',256,32,0.30),
('IOT-3','Security Camera','Watchful',1024,150,2.00),
('IOT-4','Industrial Sensor','SenseCorp',128,16,0.10),
('IOT-5','Wearable Tracker','FitLife',512,64,0.40),
('IOT-6','Smart Door Lock','SecureHome',256,32,0.15),
('IOT-7','Agricultural Sensor','AgriSense',128,16,0.05),
('IOT-8','Smart TV','Visionary',2048,300,5.00),
('IOT-9','Medical Wearable','MediTrack',512,64,0.25),
('IOT-10','Autonomous Drone','SkyBot',1024,200,12.00);


INSERT INTO protocole_de_com (id,version,type_chiffre,debit,freq,bande_passante,portee) VALUES
('BLE','5.0','AES-CCM',2.00,2.4,2.0,'Courte'),
('WiFi','6','WPA3',9.60,5.0,160.0,'Longue'),
('Zigbee','3.0','AES-128',0.25,2.4,0.25,'Courte'),
('LoRaWAN','1.0','AES-128',0.05,0.868,0.125,'Longue'),
('Thread','1.3','AES-CCM',0.25,2.4,0.25,'Courte'),
('BLE','4.2','AES-CCM',1.00,2.4,1.0,'Courte'),
('WiFi','6E','WPA3',9.60,5.0,160.0,'Longue'),
('Z-Wave','700','S2',0.10,0.9,0.1,'Courte'),
('NB-IoT','13','AES-128',0.05,0.80,0.25,'Longue'),
('UWB','1.1','AES-128',27.0,6.5,500.0,'Courte');


INSERT INTO plateforme_applicable (id,description,language_prog) VALUES
('PLT-1','Embedded Linux on ARMv7','C'),
('PLT-2','FreeRTOS on Cortex-M','C'),
('PLT-3','Android Things','Java'),
('PLT-4','Zephyr RTOS','C++'),
('PLT-5','ESP-IDF on ESP32','C++'),
('PLT-6','RIOT OS on Cortex-M','C'),
('PLT-7','Windows 10 IoT Core','C#'),
('PLT-8','Yocto Linux on ARM64','C++'),
('PLT-9','TinyOS on MSP430','nesC'),
('PLT-10','FreeBSD on x86','C');


INSERT INTO domaine_attaque (type) VALUES
('Logiciel'),
('Materiel'),
('Communication'),
('Chaine dalimentation'),
('Ingenierie sociale'),
('Securite physique');


INSERT INTO mitigation_potentiel (id,description) VALUES
('MIT-1','Apply input validation and output encoding'),
('MIT-2','Use parameterized queries'),
('MIT-3','Enable ASLR and stack canaries'),
('MIT-4','Use anti-CSRF tokens'),
('MIT-5','Disable debug interfaces and enforce authentication'),
('MIT-6','Implement strict whitelisting for allowed arguments'),
('MIT-7','Validate XML schemas and enforce hardening'),
('MIT-8','Use safe deserialization libraries with allow-lists'),
('MIT-9','Apply rate limiting to resource-intensive operations'),
('MIT-10','Adopt smart pointers and automatic memory management');


INSERT INTO cve (id,description,date_publi,niveau_de_severite,cvss,statut_mitigation,ref_ext,id_cwe) VALUES
('CVE-2025-10001','XSS in IoT bulb web interface','2025-02-10','Moyen',6.5,'Correctif publié','https://nvd.nist.gov/vuln/detail/CVE-2025-10001','CWE-79'),
('CVE-2024-12345','SQL injection in thermostat cloud API','2024-11-15','Élevé',8.8,'Correctif publié','https://nvd.nist.gov/vuln/detail/CVE-2024-12345','CWE-89'),
('CVE-2023-5678','Buffer overflow in camera firmware','2023-06-20','Élevé',9.1,'Atténuation disponible','https://nvd.nist.gov/vuln/detail/CVE-2023-5678','CWE-119'),
('CVE-2022-9876','CSRF token bypass in sensor portal','2022-03-05','Faible',4.3,'Correctif publié','https://nvd.nist.gov/vuln/detail/CVE-2022-9876','CWE-352'),
('CVE-2025-2222','Information exposure via debug interface','2025-01-12','Moyen',5.7,'En cours d''investigation','https://nvd.nist.gov/vuln/detail/CVE-2025-2222','CWE-200'),
('CVE-2025-30001','Out-of-bounds write in door lock BLE stack','2025-03-14','Élevé',8.2,'Correctif publié','https://nvd.nist.gov/vuln/detail/CVE-2025-30001','CWE-787'),
('CVE-2024-56789','Unsafe deserialization in Smart TV backend','2024-08-20','Élevé',8.8,'Correctif publié','https://nvd.nist.gov/vuln/detail/CVE-2024-56789','CWE-502'),
('CVE-2023-7777','Predictable nonce in agricultural sensor','2023-12-01','Moyen',6.0,'Atténuation disponible','https://nvd.nist.gov/vuln/detail/CVE-2023-7777','CWE-330'),
('CVE-2022-65432','Resource exhaustion on Z-Wave devices','2022-10-18','Moyen',5.5,'Correctif publié','https://nvd.nist.gov/vuln/detail/CVE-2022-65432','CWE-400'),
('CVE-2021-88888','Use-after-free in drone control firmware','2021-09-09','Élevé',9.3,'En cours d''investigation','https://nvd.nist.gov/vuln/detail/CVE-2021-88888','CWE-416');


INSERT INTO scenario_attaque_model (id,description,id_cwe,id_capec) VALUES
('SAM-1','Model of XSS exploitation path','CWE-79','CAPEC-242'),
('SAM-2','Model of SQL injection attack','CWE-89','CAPEC-148'),
('SAM-3','Model of buffer overflow exploitation','CWE-119','CAPEC-100'),
('SAM-4','Model of CSRF against admin interface','CWE-352','CAPEC-116'),
('SAM-5','Model of data sniffing in transit','CWE-200','CAPEC-118'),
('SAM-6','Model of cache poisoning attack','CWE-787','CAPEC-302'),
('SAM-7','Model of argument injection attack','CWE-502','CAPEC-93'),
('SAM-8','Model of XML injection attack','CWE-330','CAPEC-115'),
('SAM-9','Model of HTTP request smuggling','CWE-400','CAPEC-203'),
('SAM-10','Model of use-after-free exploitation path','CWE-416','CAPEC-633');

BEGIN;

INSERT INTO scenario_attaque_reel (
    id,description,proba_de_real,severite,statut,
    id_scenario_attaque_model,id_cve,id_capec,
    id_dispositif_iot,id_protocole,version_protocole) VALUES
('SAR-1','Observed XSS on smart bulb mobile app','Élevé','Moyen',TRUE,'SAM-1','CVE-2025-10001','CAPEC-242','IOT-1','BLE','5.0'),
('SAR-2','SQL injection on thermostat cloud API','Moyen','Élevé',FALSE,'SAM-2','CVE-2024-12345','CAPEC-148','IOT-2','WiFi','6'),
('SAR-3','Buffer overflow exploited in security camera','Faible','Élevé',TRUE,'SAM-3','CVE-2023-5678','CAPEC-100','IOT-3','WiFi','6'),
('SAR-4','CSRF against industrial sensor portal','Moyen','Moyen',FALSE,'SAM-4','CVE-2022-9876','CAPEC-116','IOT-4','Zigbee','3.0'),
('SAR-5','Sensitive data sniffed from wearable tracker','Élevé','Faible',TRUE,'SAM-5','CVE-2025-2222','CAPEC-118','IOT-5','Thread','1.3'),
('SAR-6','Cache poisoning on smart door lock','Élevé','Élevé',TRUE,'SAM-6','CVE-2025-30001','CAPEC-302','IOT-6','BLE','4.2'),
('SAR-7','Argument injection against Smart TV backend','Moyen','Élevé',FALSE,'SAM-7','CVE-2024-56789','CAPEC-93','IOT-8','WiFi','6E'),
('SAR-8','XML injection in agricultural sensor gateway','Moyen','Moyen',TRUE,'SAM-8','CVE-2023-7777','CAPEC-115','IOT-7','NB-IoT','13'),
('SAR-9','Request smuggling detected on medical wearable','Faible','Moyen',FALSE,'SAM-9','CVE-2022-65432','CAPEC-203','IOT-9','UWB','1.1'),
('SAR-10','Use-after-free exploited in autonomous drone','Élevé','Élevé',TRUE,'SAM-10','CVE-2021-88888','CAPEC-633','IOT-10','Z-Wave','700');

INSERT INTO scenario_attaque_reel_domaine_attaque (id_s_a_r,id_domaine_attaque) VALUES
('SAR-1','Logiciel'),
('SAR-2','Logiciel'),
('SAR-3','Materiel'),
('SAR-4','Communication'),
('SAR-5','Communication'),
('SAR-6','Materiel'),       
('SAR-7','Logiciel'),        
('SAR-8','Communication'),   
('SAR-9','Materiel'),       
('SAR-10','Ingenierie sociale'); 

COMMIT;

INSERT INTO dispositif_iot_cve (id_dispositif_iot,id_cve) VALUES
('IOT-1','CVE-2025-10001'),('IOT-2','CVE-2024-12345'),('IOT-3','CVE-2023-5678'),
('IOT-4','CVE-2022-9876'),('IOT-5','CVE-2025-2222'),('IOT-6','CVE-2025-30001'),
('IOT-7','CVE-2023-7777'),('IOT-8','CVE-2024-56789'),('IOT-9','CVE-2022-65432'),
('IOT-10','CVE-2021-88888');

INSERT INTO protocole_de_com_cve (id_protocole,version_protocole,id_cve) VALUES
('BLE','5.0','CVE-2025-10001'),('WiFi','6','CVE-2024-12345'),('WiFi','6','CVE-2023-5678'),
('Zigbee','3.0','CVE-2022-9876'),('Thread','1.3','CVE-2025-2222'),('BLE','4.2','CVE-2025-30001'),
('WiFi','6E','CVE-2024-56789'),('NB-IoT','13','CVE-2023-7777'),('Z-Wave','700','CVE-2022-65432'),
('UWB','1.1','CVE-2021-88888');

INSERT INTO dispositif_iot_protocole_de_com (id_dispositif_iot,id_protocole,version_protocole) VALUES
('IOT-1','BLE','5.0'),('IOT-2','WiFi','6'),('IOT-3','WiFi','6'),('IOT-4','Zigbee','3.0'),
('IOT-5','Thread','1.3'),('IOT-6','BLE','4.2'),('IOT-7','NB-IoT','13'),
('IOT-8','WiFi','6E'),('IOT-9','UWB','1.1'),('IOT-10','Z-Wave','700');

INSERT INTO cwe_plateforme_applicable (id_cwe,id_plateforme_applicable) VALUES
('CWE-79','PLT-1'),('CWE-89','PLT-2'),('CWE-119','PLT-3'),('CWE-352','PLT-4'),('CWE-200','PLT-5'),
('CWE-787','PLT-6'),('CWE-502','PLT-7'),('CWE-330','PLT-8'),('CWE-400','PLT-9'),('CWE-416','PLT-10');

INSERT INTO typerelation (id_cwe1,id_cwe2,rel_entre_cwe) VALUES
('CWE-79','CWE-352','CanAlsoBe'),('CWE-89','CWE-79','ParentOf'),
('CWE-119','CWE-89','CanPreceede'),('CWE-200','CWE-352','PeerOf'),
('CWE-119','CWE-200','ChildOf'),('CWE-787','CWE-119','CanPreceede'),
('CWE-502','CWE-79','PeerOf'),('CWE-330','CWE-200','ChildOf'),
('CWE-400','CWE-352','CanAlsoBe'),('CWE-416','CWE-787','PeerOf');

INSERT INTO capec_cve (id_capec,id_cve) VALUES
('CAPEC-242','CVE-2025-10001'),('CAPEC-148','CVE-2024-12345'),('CAPEC-100','CVE-2023-5678'),
('CAPEC-116','CVE-2022-9876'),('CAPEC-118','CVE-2025-2222'),('CAPEC-302','CVE-2025-30001'),
('CAPEC-93','CVE-2024-56789'),('CAPEC-115','CVE-2023-7777'),('CAPEC-203','CVE-2022-65432'),
('CAPEC-633','CVE-2021-88888');

INSERT INTO capec_cwe (id_capec,id_cwe) VALUES
('CAPEC-242','CWE-79'),('CAPEC-148','CWE-89'),('CAPEC-100','CWE-119'),
('CAPEC-116','CWE-352'),('CAPEC-118','CWE-200'),('CAPEC-302','CWE-787'),
('CAPEC-93','CWE-502'),('CAPEC-115','CWE-330'),('CAPEC-203','CWE-400'),
('CAPEC-633','CWE-416');

INSERT INTO scenario_attaque_reel_mitigation_potentiel (id_scenario_attaque_reel,id_mitigation_potentiel) VALUES
('SAR-1','MIT-1'),('SAR-2','MIT-2'),('SAR-3','MIT-3'),('SAR-4','MIT-4'),('SAR-5','MIT-5'),
('SAR-6','MIT-6'),('SAR-7','MIT-7'),('SAR-8','MIT-8'),('SAR-9','MIT-9'),('SAR-10','MIT-10');
