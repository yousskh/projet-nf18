from connexion import *

def CWE_relations():
    """
    Renvoie les CWE qui ont le plus de relations avec d'autres CWE
    """
    conn, curseur = connexion()
    try:
        sql = """
        SELECT 
            cwe.id, 
            cwe.nom,
            (SELECT COUNT(*) FROM json_array_elements(cwe.relations) AS rel) AS nombre_relations
        FROM 
            cwe
        ORDER BY 
            nombre_relations DESC
        LIMIT 5;
        """
        curseur.execute(sql)
        results = curseur.fetchall()
        
        print("\n\nTop 5 des CWE avec le plus de relations :\n")
        for row in results:
            print(f"CWE-{row[0]} - {row[1]}: {row[2]} relations")
    finally:
        close(conn)

def CWE_plateformes_vulnerables():
    """
    Classement des plateformes les plus vulnérables en fonction du nombre de CWE
    qui les affectent et des langages de programmation concernés
    """
    conn, curseur = connexion()
    try:
        sql = """
        WITH plateforme_data AS (
            SELECT 
                plateforme->>'id_plateforme' AS id_plateforme,
                plateforme->>'language_prog' AS language_prog,
                COUNT(DISTINCT cwe.id) AS nombre_cwe
            FROM 
                cwe,
                json_array_elements(plateformes) AS plateforme
            GROUP BY 
                plateforme->>'id_plateforme', plateforme->>'language_prog'
        )
        SELECT 
            id_plateforme,
            language_prog,
            nombre_cwe
        FROM 
            plateforme_data
        ORDER BY 
            nombre_cwe DESC
        LIMIT 10;
        """
        curseur.execute(sql)
        results = curseur.fetchall()
        
        print("\n\nTop 10 des plateformes les plus vulnérables :\n")
        for row in results:
            print(f"Plateforme : {row[0]}, Langage : {row[1]}, Nombre de CWE : {row[2]}")
    finally:
        close(conn)

def CVE_score_plusieurs_CWE():
    """
    Classement du score CVSS des CVE avec plusieurs CWE
    """
    conn, curseur = connexion()
    try:
        sql = """
        SELECT 
            cve.id,
            cve.description,
            cve.cvss,
            json_array_length(cve.id_cwe) AS nombre_cwe
        FROM 
            cve
        WHERE 
            json_array_length(cve.id_cwe) > 1
        ORDER BY 
            nombre_cwe DESC, cvss DESC
        LIMIT 10;
        """
        curseur.execute(sql)
        results = curseur.fetchall()
        
        print("\n\nTop 10 des CVE ayant plusieurs CWE :\n")
        for row in results:
            print(f"CVE : {row[0]}\nDescription: {row[1]}\nScore CVSS: {row[2]}\nNombre de CWE: {row[3]}")
            
            cwe_sql = """
            WITH cwe_ids AS (
                SELECT 
                    json_array_elements_text(id_cwe) AS id_cwe
                FROM 
                    cve
                WHERE 
                    id = %s
            )
            SELECT 
                cwe_ids.id_cwe,
                cwe.nom
            FROM 
                cwe_ids
            LEFT JOIN 
                cwe ON cwe.id = cwe_ids.id_cwe
            """
            curseur.execute(cwe_sql, (row[0],))
            cwes = curseur.fetchall()
            print("CWE associés :")
            for cwe in cwes:
                print(f"- {cwe[0]} : {cwe[1] if cwe[1] else 'Non trouvé'}")
            print("")
    finally:
        close(conn)