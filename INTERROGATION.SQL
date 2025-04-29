SELECT nom, COUNT(*)
FROM dispositif_iot
INNER JOIN dispositif_iot_cve
ON dispositif_iot_cve.id_dispositif_iot = dispositif_iot.id
INNER JOIN cve
ON dispositif_iot_cve.id_cve = cve.id 
AND NOT cve.statut_mitigation = 'Correctif publié'
GROUP BY nom
ORDER BY COUNT(*) DESC;



/* protocole courte portée IoT associé au plus grand nombre de modèles de scénarios d'attaque */
SELECT *, MAX(scenarios.num)
FROM (SELECT COUNT(*) AS num
    FROM 
) scenarios

SELECT * 
FROM cve
INNER JOIN protocole_de_com_cve
ON cve.id = protocole_de_com_cve.id_cve
INNER JOIN protocole_de_com
ON protocole_de_com_cve.id_protocole = protocole_de_com.id
AND portee = 'Courte'

protocole -> cve -> cwe -> scenario attaque modele