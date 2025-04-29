SELECT nom, COUNT(*)
FROM dispositif_iot
INNER JOIN dispositif_iot_cve
ON dispositif_iot_cve.id_dispositif_iot = dispositif_iot.id
INNER JOIN cve
ON dispositif_iot_cve.id_cve = cve.id 
AND NOT cve.statut_mitigation = 'Correctif publié'
GROUP BY id_dispositif_iot
ORDER BY COUNT(*) DESC;