/*Quels sont les composants IoT ayant le plus grand nombre de CVE non mitigées ?*/
SELECT nom, COUNT(*)
FROM dispositif_iot
INNER JOIN dispositif_iot_cve
ON dispositif_iot_cve.id_dispositif_iot = dispositif_iot.id
INNER JOIN cve
ON dispositif_iot_cve.id_cve = cve.id 
AND NOT cve.statut_mitigation = 'Correctif publié'
GROUP BY nom
ORDER BY COUNT(*) DESC
LIMIT 10;



/* protocole courte portée IoT associé au plus grand nombre de modèles de scénarios d'attaque */
SELECT id, MAX(protocoles.num)
FROM (
    SELECT protocole_de_com.id, COUNT(*) AS num
    FROM protocole_de_com, protocole_de_com_cve, cve, cwe
    WHERE protocole_de_com.portee = 'Courte'
    AND protocole_de_com_cve.id_protocole = protocole_de_com.id
    AND cve.id = protocole_de_com_cve.id_cve
    AND cve.id_cwe = cwe.id
    GROUP BY protocole_de_com.id 
) protocoles
GROUP BY id
ORDER BY num



/*Quels sont les trois événements de menace (CAPEC) les plus fréquents dans les implémentations de scénarios réels associés à des vulnérabilités critiques (CVSS > 8) ?*/

SELECT id, nom 
FROM capec
JOIN scenario_attaque_reel ON scenario_attaque_reel.id_capec = capec.id.capec 
JOIN cve ON scenario_attaque_reel.id_cve = cve.id 
WHERE cve.cvss > 8 
GROUP BY capec.nom 
ORDER BY COUNT(*) DESC
LIMIT 3;


