from affichage import *

def supprimer_dispositif_iot_1(cur):
    AfficherTable(cur, "dispositif_iot")
    id_dispositif = int(input("Veuillez choisir un id qui se trouve dans la table"))
    cur.execute("DELETE FROM dispositif_iot_protocole_de_com WHERE id = %s", (id_dispositif,))
    cur.execute("DELETE FROM dispositif_iot_cve WHERE id = %s", (id_dispositif,))
    cur.execute("DELETE FROM dispositif_iot WHERE id = %s", (id_dispositif,))
    print(f"Dispositif IoT '{id_dispositif}' supprimé.(ou n'existait pas)")

def supprimer_protocole_de_com_1(cur):
    AfficherTable(cur, "protocole_de_com")
    id_protocole = int(input("Veuillez choisir un id qui se trouve dans la table"))
    version = int(input("Veuillez choisir une version qui se trouve dans la table"))
    cur.execute("""
        DELETE FROM dispositif_iot_protocole_de_com
        WHERE id = %s AND version = %s
    """, (id_protocole, version))
    cur.execute("""
        DELETE FROM protocole_de_com_cve
        WHERE id = %s AND version = %s
    """, (id_protocole, version))
    cur.execute("""
        DELETE FROM protocole_de_com
        WHERE id = %s AND version = %s
    """, (id_protocole, version))
    print(f"Protocole '{id_protocole} {version}' supprimé. (ou n'existait pas)")

def supprimer_dispositif_iot(conn):
    try:
        with conn.cursor() as cur:
            cur.execute("DELETE FROM dispositif_iot_protocole_de_com;")
            cur.execute("DELETE FROM dispositif_iot_cve;")
            cur.execute("DELETE FROM dispositif_iot;")
        conn.commit()
        print("Tous les dispositifs IoT ont été supprimés.")
    except Exception as e:
        conn.rollback()
        print("Erreur lors de la suppression des dispositifs :", e)

def supprimer_protocole_de_com(conn):
    try:
        with conn.cursor() as cur:
            cur.execute("DELETE FROM dispositif_iot_protocole_de_com;")
            cur.execute("DELETE FROM protocole_de_com_cve;")
            cur.execute("DELETE FROM protocole_de_com;")
        conn.commit()
        print("Tous les protocoles de communication ont été supprimés.")
    except Exception as e:
        conn.rollback()
        print("Erreur lors de la suppression des protocoles :", e)
