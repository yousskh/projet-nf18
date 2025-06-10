
import json
from datetime import datetime

tables = {"1": "CWE", "2": "CAPEC", "3": "CVE"}
columns = {
    1: {
        "id": "str",
        "description": "str",
        "nom": "str",
        "relations": "JSON",
        "plateformes": "JSON",
    },
    2: {
        "id": "str",
        "description": "str",
        "nom": "str",
        "competence_attaque": "enum",
        "ressource": "enum",
        "cwe": "JSON",
        "cve": "JSON",
    },
    3: {
        "id": "str",
        "description": "str",
        "date_publi": "date",
        "niveau_de_severite": "enum",
        "cvss": "float",
        "statut_mitigation": "enum",
        "ref_ext": "str",
        "cwe": "JSON"
    }
}

def saisir_date():
    """Fonction pour saisir une date avec validation"""
    while True:
        print("\n Saisie de date")
        print("Formats acceptés:")
        print("  - YYYY-MM-DD (ex: 2001-09-26)")
        print("  - DD/MM/YYYY (ex: 26/09/2001)")

        date_str = input("Date de publication : ").strip()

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

def saisir_enum_value(field_name, valid_values):
    """Fonction pour saisir une valeur d'énumération avec validation"""
    while True:
        print(f"\n {field_name}")
        print("Valeurs possibles :")
        for i, value in enumerate(valid_values, 1):
            print(f"  {i}. {value}")

        try:
            choice = input(f"Votre choix (1-{len(valid_values)}) ou tapez directement la valeur : ").strip()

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

def saisir_cvss():
    """Fonction pour saisir le score CVSS avec validation"""
    while True:
        try:
            cvss = float(input("\n Score CVSS (0.1 - 9.9) : "))
            if 0.0 < cvss < 10.0:
                return cvss
            else:
                print(" Le score CVSS doit être entre 0.1 et 9.9")
        except ValueError:
            print(" Veuillez entrer un nombre décimal valide")

def saisir_relations_cwe():
    """Fonction pour saisir les relations CWE de manière guidée"""
    relations = []

    print("\n=== Saisie des relations CWE ===")
    continuer = True
    while continuer:
        relation = {}
        relation["id_cwe2"] = input("ID de la CWE liée : ")
        relation["rel_entre_cwe"] = input("Type de relation : ")
        relations.append(relation)

        reponse = input("Ajouter une autre relation ? (o/n) : ").lower()
        continuer = reponse == 'o' or reponse == 'oui'

    return json.dumps(relations)

def saisir_plateformes_cwe():
    """Fonction pour saisir les plateformes de manière guidée"""
    plateformes = []

    print("\n=== Saisie des plateformes ===")
    continuer = True
    while continuer:
        plateforme = {}
        plateforme["id_plateforme"] = input("ID de la plateforme : ")
        plateforme["description"] = input("Description de la plateforme : ")
        plateforme["language_prog"] = input("Langage de programmation : ")
        plateformes.append(plateforme)

        reponse = input("Ajouter une autre plateforme ? (o/n) : ").lower()
        continuer = reponse == 'o' or reponse == 'oui'

    return json.dumps(plateformes)

def saisir_ids_cwe():
    """Fonction pour saisir les IDs CWE"""
    print("\n=== Saisie des IDs CWE associés ===")

    ids_cwe = []
    continuer = True
    while continuer:
        id_cwe = input("ID CWE associé : ")
        ids_cwe.append(id_cwe)

        reponse = input("Ajouter un autre ID CWE ? (o/n) : ").lower()
        continuer = reponse == 'o' or reponse == 'oui'

    return json.dumps(ids_cwe)

def saisir_ids_cve():
    """Fonction pour saisir les IDs CVE pour CAPEC"""
    print("\n=== Saisie des IDs CVE associés ===")

    ids_cve = []
    continuer = True
    while continuer:
        id_cve = input("ID CVE associé : ")
        ids_cve.append(id_cve)

        reponse = input("Ajouter un autre ID CVE ? (o/n) : ").lower()
        continuer = reponse == 'o' or reponse == 'oui'

    return json.dumps(ids_cve)

def insererMenace(conn, table):
    columns_names = []
    values = []

    cursor = conn.cursor()

    # Valeurs d'énumération définies selon le nouveau schéma
    niveaux_severite = ['Faible', 'Moyen', 'Élevé']
    competences = ['Débutant', 'Intermédiaire', 'Avancé']
    ressources = ['Faible', 'Moyen', 'Élevé']
    statuts = ['Non disponible', 'En cours d\'investigation', 'Atténuation disponible', 'Correctif publié']

    # Selon la table choisie, on demande une valeur pour chaque colonne
    for column, type_name in columns[table].items():
        if type_name == "JSON":
            # Gestion spéciale pour les champs JSON
            if column == "relations" and table == 1:  # CWE relations
                value = saisir_relations_cwe()
            elif column == "plateformes" and table == 1:  # CWE plateformes
                value = saisir_plateformes_cwe()
            elif column == "cwe" and table == 2:  # CAPEC cwe
                value = saisir_ids_cwe()
            elif column == "cve" and table == 2:  # CAPEC cve
                value = saisir_ids_cve()
            elif column == "cwe" and table == 3:  # CVE cwe
                value = saisir_ids_cwe()
            else:
                # Fallback pour autres champs JSON
                value = input(f"\nIndiquer la valeur JSON pour {column} : ")

        elif type_name == "date":
            value = saisir_date()

        elif type_name == "float" and column == "cvss":
            value = saisir_cvss()

        elif type_name == "enum":
            if column == "niveau_de_severite":
                value = saisir_enum_value("Niveau de sévérité", niveaux_severite)
            elif column == "competence_attaque":
                value = saisir_enum_value("Compétence d'attaque", competences)
            elif column == "ressource":
                value = saisir_enum_value("Ressource", ressources)
            elif column == "statut_mitigation":
                value = saisir_enum_value("Statut de mitigation", statuts)

        else:
            value = input(f"\nIndiquer la valeur pour la colonne {column} (type : {type_name}) : ")

        columns_names.append(column)
        values.append(value)

    try:
        sql = ""
        if table == 1:  # CWE
            sql = "INSERT INTO CWE (id, description, nom, relations, plateformes) VALUES (%s, %s, %s, %s, %s);"
        elif table == 2:  # CAPEC
            sql = "INSERT INTO CAPEC (id, description, nom, competence_attaque, ressource, cwe, cve) VALUES (%s, %s, %s, %s, %s, %s, %s);"
        elif table == 3:  # CVE
            sql = "INSERT INTO CVE (id, description, date_publi, niveau_de_severite, cvss, statut_mitigation, ref_ext, cwe) VALUES (%s, %s, %s, %s, %s, %s, %s, %s);"

        cursor.execute(sql, values)
        conn.commit()
        print("Insertion réussie !")
        cursor.close()
    except Exception as e:
        print(f'Erreur : {str(e)}')
        conn.rollback()
        cursor.close()