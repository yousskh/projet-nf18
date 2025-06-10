import json
from datetime import datetime
from affichage import *
from requetes import *

def saisir_date():
    """Fonction pour saisir une date avec validation"""
    while True:
        print("\n Saisie de date")
        print("Formats acceptés:")
        print("  - YYYY-MM-DD (ex: 2001-09-26)")
        print("  - DD/MM/YYYY (ex: 26/09/2001)")
        print("  - Appuyez sur Entrée pour garder la valeur actuelle")

        date_str = input("Date de publication : ").strip()

        # Si vide, garder la valeur actuelle
        if not date_str:
            return None

        try:
            # Essayer format YYYY-MM-DD (format PostgreSQL)
            if '-' in date_str and len(date_str) == 10:
                datetime.strptime(date_str, '%Y-%m-%d')
                return date_str

            # Essayer format DD/MM/YYYY (format français)
            elif '/' in date_str and len(date_str) == 10:
                date_obj = datetime.strptime(date_str, '%d/%m/%Y')
                return date_obj.strftime('%Y-%m-%d')

            else:
                print(" Format de date invalide")

        except ValueError:
            print(" Date invalide. Vérifiez le format et les valeurs")

def saisir_enum_value(field_name, valid_values, current_value=None):
    """Fonction pour saisir une valeur d'énumération avec validation"""
    while True:
        print(f"\n {field_name}")
        if current_value:
            print(f"Valeur actuelle : {current_value}")
        print("Valeurs possibles :")
        for i, value in enumerate(valid_values, 1):
            print(f"  {i}. {value}")

        choice = input(
            f"Votre choix (1-{len(valid_values)}) ou tapez directement la valeur (Entrée pour garder actuel) : ").strip()

        # Si vide, garder la valeur actuelle
        if not choice:
            return None

        try:
            # Si c'est un numéro
            if choice.isdigit() and 1 <= int(choice) <= len(valid_values):
                return valid_values[int(choice) - 1]

            # Si c'est directement la valeur
            elif choice in valid_values:
                return choice

            else:
                print(f" Valeur invalide. Choisissez parmi : {', '.join(valid_values)}")

        except ValueError:
            print(" Entrée invalide")

def saisir_cvss(current_value=None):
    """Fonction pour saisir le score CVSS avec validation"""
    while True:
        try:
            prompt = f"\n🎯 Score CVSS (0.1 - 9.9)"
            if current_value:
                prompt += f" [actuel: {current_value}]"
            prompt += " : "

            cvss_input = input(prompt).strip()

            # Si vide, garder la valeur actuelle
            if not cvss_input:
                return None

            cvss = float(cvss_input)
            if 0.0 < cvss < 10.0:
                return cvss
            else:
                print(" Le score CVSS doit être entre 0.1 et 9.9")
        except ValueError:
            print(" Veuillez entrer un nombre décimal valide")

def saisir_champ_optionnel(field_name, current_value=None):
    """Fonction pour saisir un champ optionnel"""
    prompt = f"\n {field_name}"
    if current_value:
        prompt += f" [actuel: {current_value}]"
    prompt += " : "

    value = input(prompt).strip()
    return value if value else None

def saisir_json_optionnel(field_name, current_value=None):
    """Fonction pour saisir un champ JSON optionnel"""
    while True:
        prompt = f"\n {field_name} (format JSON)"
        if current_value:
            prompt += f" [actuel: {current_value}]"
        prompt += " : "

        value = input(prompt).strip()

        # Si vide, garder la valeur actuelle
        if not value:
            return None

        try:
            # Valider le JSON
            json.loads(value)
            return value
        except json.JSONDecodeError:
            print(" Format JSON invalide")
            continue

def choisir_entite(curseur, table_name, field_name="ID"):
    """Fonction pour choisir une entité existante"""
    print(f"\n📋 {table_name.upper()} existants :")
    AfficherTable(curseur, table_name.upper())

    while True:
        entity_id = input(f"\n🔍 {field_name} du {table_name.upper()} à modifier : ").strip()

        if not entity_id:
            print(" Veuillez saisir un ID")
            continue

        # Vérifier si l'entité existe
        curseur.execute(f"SELECT id FROM {table_name.upper()} WHERE id = %s", (entity_id,))
        if curseur.fetchone():
            return entity_id
        else:
            print(f" Ce {table_name.upper()} n'existe pas")

def modifierCWE(conn, curseur):
    """Modification d'un CWE avec validation"""
    print("*** Modification d'un CWE ***")

    # Choisir le CWE à modifier
    cwe_id = choisir_entite(curseur, "CWE")

    # Récupérer les valeurs actuelles
    curseur.execute("SELECT description, nom, relations, plateformes FROM CWE WHERE id = %s", (cwe_id,))
    current = curseur.fetchone()
    current_desc, current_nom, current_relations, current_plateformes = current

    print(f"\n🔧 Modification du CWE {cwe_id}")
    print("💡 Appuyez sur Entrée pour garder la valeur actuelle")

    # Saisie des nouveaux valeurs
    description = saisir_champ_optionnel("Description", current_desc)
    nom = saisir_champ_optionnel("Nom", current_nom)
    relations = saisir_json_optionnel("Relations", current_relations)
    plateformes = saisir_json_optionnel("Plateformes", current_plateformes)

    # Construire la requête dynamiquement
    updates = []
    values = []

    if description is not None:
        updates.append("description = %s")
        values.append(description)
    if nom is not None:
        updates.append("nom = %s")
        values.append(nom)
    if relations is not None:
        updates.append("relations = %s")
        values.append(relations)
    if plateformes is not None:
        updates.append("plateformes = %s")
        values.append(plateformes)

    if not updates:
        print("️ Aucune modification effectuée")
        return

    values.append(cwe_id)
    sql = f"UPDATE CWE SET {', '.join(updates)} WHERE id = %s"

    try:
        curseur.execute(sql, values)
        conn.commit()
        print(" CWE mis à jour avec succès")
    except Exception as e:
        conn.rollback()
        print(f" Erreur lors de la mise à jour : {e}")

def modifierCAPEC(conn, curseur):
    """Modification d'un CAPEC avec validation"""
    print("*** Modification d'un CAPEC ***")

    # Valeurs d'énumération
    competences = ['Débutant', 'Intermédiaire', 'Avancé']
    ressources = ['Faible', 'Moyen', 'Élevé']

    # Choisir le CAPEC à modifier
    capec_id = choisir_entite(curseur, "CAPEC")

    # Récupérer les valeurs actuelles
    curseur.execute("SELECT description, nom, competence_attaque, ressource, cwe, cve FROM CAPEC WHERE id = %s", (capec_id,))
    current = curseur.fetchone()
    current_desc, current_nom, current_comp, current_ress, current_cwe, current_cve = current

    print(f"\n Modification du CAPEC {capec_id}")
    print(" Appuyez sur Entrée pour garder la valeur actuelle")

    # Saisie des nouveaux valeurs
    description = saisir_champ_optionnel("Description", current_desc)
    nom = saisir_champ_optionnel("Nom", current_nom)
    competence_attaque = saisir_enum_value("Compétence d'attaque", competences, current_comp)
    ressource = saisir_enum_value("Ressource", ressources, current_ress)
    cwe = saisir_json_optionnel("CWE associés", current_cwe)
    cve = saisir_json_optionnel("CVE associés", current_cve)

    # Construire la requête dynamiquement
    updates = []
    values = []

    if description is not None:
        updates.append("description = %s")
        values.append(description)
    if nom is not None:
        updates.append("nom = %s")
        values.append(nom)
    if competence_attaque is not None:
        updates.append("competence_attaque = %s")
        values.append(competence_attaque)
    if ressource is not None:
        updates.append("ressource = %s")
        values.append(ressource)
    if cwe is not None:
        updates.append("cwe = %s")
        values.append(cwe)
    if cve is not None:
        updates.append("cve = %s")
        values.append(cve)

    if not updates:
        print(" Aucune modification effectuée")
        return

    values.append(capec_id)
    sql = f"UPDATE CAPEC SET {', '.join(updates)} WHERE id = %s"

    try:
        curseur.execute(sql, values)
        conn.commit()
        print(" CAPEC mis à jour avec succès")
    except Exception as e:
        conn.rollback()
        print(f" Erreur lors de la mise à jour : {e}")

def modifierCVE(conn, curseur):
    """Modification d'un CVE avec validation"""
    print("*** Modification d'un CVE ***")

    # Valeurs d'énumération
    niveaux_severite = ['Faible', 'Moyen', 'Élevé']
    statuts = ['Non disponible', 'En cours d\'investigation', 'Atténuation disponible', 'Correctif publié']

    # Choisir le CVE à modifier
    cve_id = choisir_entite(curseur, "CVE")

    # Récupérer les valeurs actuelles
    curseur.execute(
        "SELECT description, date_publi, niveau_de_severite, cvss, statut_mitigation, ref_ext, cwe FROM CVE WHERE id = %s",
        (cve_id,))
    current = curseur.fetchone()
    current_desc, current_date, current_niveau, current_cvss, current_statut, current_ref, current_cwe = current

    print(f"\n Modification du CVE {cve_id}")
    print(" Appuyez sur Entrée pour garder la valeur actuelle")

    # Saisie des nouveaux valeurs
    description = saisir_champ_optionnel("Description", current_desc)
    date_publi = saisir_date()
    niveau_de_severite = saisir_enum_value("Niveau de sévérité", niveaux_severite, current_niveau)
    cvss = saisir_cvss(current_cvss)
    statut_mitigation = saisir_enum_value("Statut de mitigation", statuts, current_statut)
    ref_ext = saisir_champ_optionnel("Référence externe", current_ref)
    cwe = saisir_json_optionnel("CWE associés", current_cwe)

    # Construire la requête dynamiquement
    updates = []
    values = []

    if description is not None:
        updates.append("description = %s")
        values.append(description)
    if date_publi is not None:
        updates.append("date_publi = %s")
        values.append(date_publi)
    if niveau_de_severite is not None:
        updates.append("niveau_de_severite = %s")
        values.append(niveau_de_severite)
    if cvss is not None:
        updates.append("cvss = %s")
        values.append(cvss)
    if statut_mitigation is not None:
        updates.append("statut_mitigation = %s")
        values.append(statut_mitigation)
    if ref_ext is not None:
        updates.append("ref_ext = %s")
        values.append(ref_ext)
    if cwe is not None:
        updates.append("cwe = %s")
        values.append(cwe)

    if not updates:
        print("️ Aucune modification effectuée")
        return

    values.append(cve_id)
    sql = f"UPDATE CVE SET {', '.join(updates)} WHERE id = %s"

    try:
        curseur.execute(sql, values)
        conn.commit()
        print(" CVE mis à jour avec succès")
    except Exception as e:
        conn.rollback()
        print(f" Erreur lors de la mise à jour : {e}")