
from connexion import *

#  ERREUR: Connexion globale (problématique)
# conn, curseur = connexion()

def composantIoT_CVE():
    conn, curseur = connexion()
    try:
        sql = """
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
        """
        curseur.execute(sql)
        composant = curseur.fetchall()
        for row in composant:
            print(f"Composant: {row[0]}, nombre: {row[1]}")
    finally:
        close(conn)

def protocoleIoT_Attaque():
    conn, curseur = connexion()
    try:
        sql = """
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
        GROUP BY id, num
        ORDER BY num
        """
        curseur.execute(sql)
        protocole = curseur.fetchall()
        for row in protocole:
            print(f"Protocole de com: {row[0]}, nombre: {row[1]}")
    finally:
        close(conn)

def CAPEC_ScenarioReel():
    conn, curseur = connexion()
    try:
        sql = """
        SELECT capec.id, nom 
        FROM capec
        JOIN scenario_attaque_reel ON scenario_attaque_reel.id_capec = capec.id
        JOIN cve ON scenario_attaque_reel.id_cve = cve.id 
        WHERE cve.cvss > 8 
        GROUP BY capec.id, capec.nom 
        ORDER BY COUNT(*) DESC
        LIMIT 3;
        """
        curseur.execute(sql)
        capec = curseur.fetchall()
        for row in capec:
            print(f"id du CAPEC: {row[0]}, nom du CAPEC: {row[1]}")
    finally:
        close(conn)

def getCWE(curseur):
    sql = "SELECT id FROM CWE"
    curseur.execute(sql)
    cwe = curseur.fetchall()
    return cwe

def getCAPEC(curseur):
    sql = "SELECT id FROM CAPEC"
    curseur.execute(sql)
    capec = curseur.fetchall()
    return capec

def getCVE(curseur):
    sql = "SELECT id FROM CVE"
    curseur.execute(sql)
    cve = curseur.fetchall()
    return cve