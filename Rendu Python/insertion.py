tables = {"1": "protocole_de_com", "2": "dispositif_iot"}
columns = {
    1: {
        "id": "str",
        "version": "str",
        "type_chiffre": "str",
        "debit": "float",
        "freq": "float",
        "bande_passante": "float",
        "portee": ["Courte", "Longue"]
    },
    2: {
        "id": "str",
        "nom": "str",
        "fabricant": "str",
        "ram": "int",
        "cpu": "int",
        "conso": "float"
    }
}


def insererDispositifIoTouProtocole(conn, table):
    columns_names = []
    values = []

    cursor = conn.cursor()
    # selon la table choisie, on demande une valeur pour chaque colonne
    for column, type_name in columns[table].items():
        value = input(f"\nIndiquer la valeur pour la colonne {column} (type : {type_name}) : ")
        columns_names.append(column)
        values.append(value)

    try:
        sql = ""
        if table == 1:
            sql = "INSERT INTO protocole_de_com (id, version, type_chiffre, debit, freq, bande_passante, portee) VALUES (%s, %s, %s, %s, %s, %s, %s);"
        elif table == 2:
            sql = "INSERT INTO dispositif_iot (id, nom, fabricant, ram, cpu, conso) VALUES (%s, %s, %s, %s, %s, %s);"

        cursor.execute(sql, values)
        conn.commit()
        cursor.close()
    except Exception as e:
        print('Erreur : ',str(e))
        conn.rollback()
        cursor.close()
