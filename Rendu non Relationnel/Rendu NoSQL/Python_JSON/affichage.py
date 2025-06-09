def AfficheMenuPrincipal():
    """Affichage du menu principal"""
    print("""\n\n---------------\nAffichage et modification de la base de données
    \n1. Insertion\n2. Modification\n3. Suppression\n4. Affichage
    \nREQUETES
    \n5. Classement des CWE avec le plus de relations
6. Classement des platformes les plus vulnérables selon les CWE qui les affectent
7. Classement du score CVSS des CVE avec plusieurs CWE
8. Quitter""")


def MenuInsertion():
    """Insertion de données"""
    print("Insertion de données")
    print("""\n1. CWE\n2. CAPEC\n3. CVE\n""")


def MenuModification():
    """Modification de données"""
    print("Modification de données")
    print("""\n1. CWE\n2. CAPEC\n3. CVE\n""")


def MenuSuppression():
    """Suppression de données"""
    print("Suppression d'une donnée")
    print("""\n1. CWE\n2. CAPEC\n3. CVE\n""")
    print("Suppression de toute la table")
    print("""\n4. CWE\n5. CAPEC\n6. CVE\n""")


def MenuAffichage():
    """Affichage des données"""
    print("Choisissez une table: ")
    print("""\n1. CWE\n2. CAPEC\n3. CVE\n""")


def AfficherTable(cur, table):
    sql = f"SELECT * FROM {table}"
    cur.execute(sql)
    res = cur.fetchall()
    for row in res:
        print(row)
