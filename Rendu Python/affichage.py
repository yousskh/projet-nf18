def AfficheMenuPrincipal():
    """Affichage du menu principal"""
    print("Plateforme de streaming\n")
    print("""Affichage et modification de la base de données
    \n1. Insertion\n2. Modification\n3. Suppression\n4. Affichage\n\n REQUETES
    \n5. Composants IoT avec le plus grand nombre de CVE\n6. Protocoles IoT associés au plus grand nombre de scénario d'attaque\n
7. Les 3 CAPEC les plus fréquents dans les scénarios réels (avec CVSS > 8)\n8. Quitter\n""")


def MenuInsertion():
    """Insertion de données"""
    print("Insertion de données")
    print("""\n1. dispositif_iot\n2. protocole_de_com\n""")


def MenuModification():
    """Modification de données"""
    print("Modification de données")
    print("""\n1. dispositif_iot\n2. protocole_de_com\n""")


def MenuSuppression():
    """Suppression de données"""
    print("Suppression d'une donnée")
    print("""\n1. dispositif_iot\n2. protocole_de_com\n""")
    print("Suppression de toute la table")
    print("""\n3. dispositif_iot\n4. protocole_de_com\n""")


def MenuAffichage():
    """Affichage des données"""
    print("Choisissez une table: ")
    print("""\n1.dispositif_iot\n2.protocole_de_com\n3.CVE\n4.CWE\n5.CAPEC""")


def AfficherTable(cur, table):
    sql = f"SELECT * FROM {table}"
    cur.execute(sql)
    res = cur.fetchall()
    for row in res:
        print(row)
