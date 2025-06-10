from affichage import *

def confirmer_suppression(entity_type, entity_id):
    """Fonction pour confirmer une suppression"""
    print(f"\n ATTENTION : Suppression définitive")
    print(f"   Type : {entity_type}")
    print(f"   ID : {entity_id}")

    while True:
        confirmation = input("\n Êtes-vous sûr de vouloir supprimer ? (oui/non) : ").lower().strip()
        if confirmation in ['oui', 'o', 'yes', 'y']:
            return True
        elif confirmation in ['non', 'n', 'no']:
            return False
        else:
            print(" Répondez par 'oui' ou 'non'")

def confirmer_suppression_table(table_name):
    """Fonction pour confirmer la suppression complète d'une table"""
    print(f"\n🚨 ATTENTION : SUPPRESSION COMPLÈTE DE LA TABLE {table_name}")
    print("   Cette action supprimera TOUTES les données de la table !")
    print("   Cette action est IRRÉVERSIBLE !")

    while True:
        confirmation1 = input(f"\n Tapez le nom de la table '{table_name}' pour confirmer : ").strip()
        if confirmation1 != table_name:
            print(" Nom de table incorrect. Suppression annulée.")
            return False

        confirmation2 = input("\n Confirmez une dernière fois (oui/non) : ").lower().strip()
        if confirmation2 in ['oui', 'o', 'yes', 'y']:
            return True
        elif confirmation2 in ['non', 'n', 'no']:
            print(" Suppression annulée")
            return False
        else:
            print(" Répondez par 'oui' ou 'non'")

def choisir_entite_pour_suppression(cur, table_name, field_name="ID"):
    """Fonction pour choisir une entité à supprimer"""
    print(f"\n {table_name.upper()} existants :")
    AfficherTable(cur, table_name.upper())

    while True:
        entity_id = input(f"\n🗑️ {field_name} du {table_name.upper()} à supprimer (ou 'annuler') : ").strip()

        if entity_id.lower() == 'annuler':
            return None

        if not entity_id:
            print(" Veuillez saisir un ID")
            continue

        # Vérifier si l'entité existe
        cur.execute(f"SELECT id FROM {table_name.upper()} WHERE id = %s", (entity_id,))
        if cur.fetchone():
            return entity_id
        else:
            print(f" Ce {table_name.upper()} n'existe pas")

def supprimer_CWE_1(cur):
    """Suppression d'un CWE spécifique avec validation"""
    print("*** Suppression d'un CWE ***")

    cwe_id = choisir_entite_pour_suppression(cur, "CWE")
    if not cwe_id:
        print("️ Suppression annulée")
        return

    if not confirmer_suppression("CWE", cwe_id):
        print("️ Suppression annulée")
        return

    try:
        # Suppression en cascade - nouveau schéma
        print(" Suppression des références CVE (champ cwe)...")
        cur.execute("DELETE FROM CVE WHERE cwe::jsonb ? %s", (cwe_id,))
        rows_cve = cur.rowcount

        print(" Suppression des références CAPEC (champ cwe)...")
        cur.execute("DELETE FROM CAPEC WHERE cwe::jsonb ? %s", (cwe_id,))
        rows_capec = cur.rowcount

        print(" Suppression du CWE...")
        cur.execute("DELETE FROM CWE WHERE id = %s", (cwe_id,))
        rows_cwe = cur.rowcount

        if rows_cwe > 0:
            print(f" CWE '{cwe_id}' supprimé avec succès")
            print(f"    CVE affectés : {rows_cve}")
            print(f"    CAPEC affectés : {rows_capec}")
        else:
            print(f" CWE '{cwe_id}' n'existait pas")

    except Exception as e:
        print(f" Erreur lors de la suppression : {e}")
        raise

def supprimer_CAPEC_1(cur):
    """Suppression d'un CAPEC spécifique avec validation"""
    print("*** Suppression d'un CAPEC ***")

    capec_id = choisir_entite_pour_suppression(cur, "CAPEC")
    if not capec_id:
        print(" Suppression annulée")
        return

    if not confirmer_suppression("CAPEC", capec_id):
        print(" Suppression annulée")
        return

    try:
        # Dans le nouveau schéma, CAPEC n'a plus de tables de liaison
        # Les relations sont gérées par les champs JSON cwe et cve
        print(" Suppression du CAPEC...")
        cur.execute("DELETE FROM CAPEC WHERE id = %s", (capec_id,))
        rows_capec = cur.rowcount

        if rows_capec > 0:
            print(f" CAPEC '{capec_id}' supprimé avec succès")
        else:
            print(f"ℹ CAPEC '{capec_id}' n'existait pas")

    except Exception as e:
        print(f" Erreur lors de la suppression : {e}")
        raise

def supprimer_CVE_1(cur):
    """Suppression d'un CVE spécifique avec validation"""
    print("*** Suppression d'un CVE ***")

    cve_id = choisir_entite_pour_suppression(cur, "CVE")
    if not cve_id:
        print(" Suppression annulée")
        return

    if not confirmer_suppression("CVE", cve_id):
        print(" Suppression annulée")
        return

    try:
        # Mise à jour des CAPEC qui référencent ce CVE
        print(" Mise à jour des références CAPEC...")
        cur.execute("UPDATE CAPEC SET cve = cve::jsonb - %s WHERE cve::jsonb ? %s", (cve_id, cve_id))
        rows_capec_updated = cur.rowcount

        print(" Suppression du CVE...")
        cur.execute("DELETE FROM CVE WHERE id = %s", (cve_id,))
        rows_cve = cur.rowcount

        if rows_cve > 0:
            print(f" CVE '{cve_id}' supprimé avec succès")
            print(f"    CAPEC mis à jour : {rows_capec_updated}")
        else:
            print(f" CVE '{cve_id}' n'existait pas")

    except Exception as e:
        print(f" Erreur lors de la suppression : {e}")
        raise

def supprimer_CWE(conn):
    """Suppression de tous les CWE avec confirmation"""
    print("*** Suppression de TOUS les CWE ***")

    if not confirmer_suppression_table("CWE"):
        return

    try:
        with conn.cursor() as cur:
            print(" Suppression de tous les CVE (dépendants)...")
            cur.execute("DELETE FROM CVE;")
            rows_cve = cur.rowcount

            print(" Suppression de tous les CAPEC (dépendants)...")
            cur.execute("DELETE FROM CAPEC;")
            rows_capec = cur.rowcount

            print(" Suppression de tous les CWE...")
            cur.execute("DELETE FROM CWE;")
            rows_cwe = cur.rowcount

        conn.commit()
        print(f" Suppression terminée :")
        print(f"    CWE supprimés : {rows_cwe}")
        print(f"    CVE supprimés : {rows_cve}")
        print(f"    CAPEC supprimés : {rows_capec}")
    except Exception as e:
        conn.rollback()
        print(f" Erreur lors de la suppression des CWE : {e}")

def supprimer_CAPEC(conn):
    """Suppression de tous les CAPEC avec confirmation"""
    print("*** Suppression de TOUS les CAPEC ***")

    if not confirmer_suppression_table("CAPEC"):
        return

    try:
        with conn.cursor() as cur:
            print(" Suppression de tous les CAPEC...")
            cur.execute("DELETE FROM CAPEC;")
            rows_deleted = cur.rowcount

        conn.commit()
        print(f" Tous les CAPEC ont été supprimés ({rows_deleted} enregistrements)")
    except Exception as e:
        conn.rollback()
        print(f" Erreur lors de la suppression des CAPEC : {e}")

def supprimer_CVE(conn):
    """Suppression de tous les CVE avec confirmation"""
    print("*** Suppression de TOUS les CVE ***")

    if not confirmer_suppression_table("CVE"):
        return

    try:
        with conn.cursor() as cur:
            print(" Mise à jour des CAPEC (suppression des références CVE)...")
            cur.execute("UPDATE CAPEC SET cve = '[]'::json;")
            rows_capec_updated = cur.rowcount

            print(" Suppression de tous les CVE...")
            cur.execute("DELETE FROM CVE;")
            rows_deleted = cur.rowcount

        conn.commit()
        print(f" Suppression terminée :")
        print(f"    CVE supprimés : {rows_deleted}")
        print(f"    CAPEC mis à jour : {rows_capec_updated}")
    except Exception as e:
        conn.rollback()
        print(f" Erreur lors de la suppression des CVE : {e}")