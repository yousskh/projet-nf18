tables = {"1": "protocole_de_com", "2": "dispositif_iot"}
columns = {
    "1": {
        "id": "str",
        "version": "str",
        "type_chiffre": "str",
        "debit": "float",
        "freq": "float",
        "bande_passante": "float",
        "portee": ["Courte", "Longue"]
    },
    "2": {
        "id": "str",
        "nom": "str",
        "fabricant": "str",
        "ram": "int",
        "cpu": "int",
        "conso": "float"
    }
}


def display(cursor):
    table = ""
    print("\nVeuillez choisir une table :\n1. Table protocole_de_com\n2. Table dispositif_iot\n")

    # on récupère le choix de la table à modifier
    table = input("Votre choix : ")
    while (table != "1" and table != "2"):
        print("Choix incorrect. Entrer un choix valide.")
        table = input("Votre choix : ")

    # on récupère l'action à effectuer
    print("\nVeuillez choisir une action à effectuer :\n1. Insérer une ligne\n2. Modifier une ligne\n3. Supprimer une ligne\n")
    action = input("Votre choix : ")
    while (action != "1" and action != "2"):
        print("Choix incorrect. Entrer un choix valide.")
        action = input("Votre choix : ")
    
    # en fonction de l'action, on exécute la fonction correspondante
    if action == "1": 
        insertion(cursor, table)
    elif action == "2":
        modification(cursor, table)
    elif action == "3":
        suppression(cursor, table)


def insertion(cursor, table):
    columns_names = []
    values = []
    # selon la table choisie, on demande une valeur pour chaque colonne
    for column, type_name in columns[table].items():
        value = input(f"\nIndiquer la valeur pour la colonne {column} (type : {type_name}) : ")
        columns_names.append(column)
        values.append(value)

    try:
        sql = ""
        if table == "1":
            sql = "INSERT INTO protocole_de_com (id, version, type_chiffre, debit, freq, bande_passante, portee) VALUES (%s, %s, %s, %s, %s, %s, %s);"
        elif table == "2":
            sql = "INSERT INTO dispositif_iot (id, nom, fabricant, ram, cpu, conso) VALUES (%s, %s, %s, %s, %s, %s);"

        print(sql)
        cursor.execute(sql, values)
    except Exception as e:
        print('Erreur : ',str(e))