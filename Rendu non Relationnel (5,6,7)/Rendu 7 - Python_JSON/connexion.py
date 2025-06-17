import psycopg2


def connexion():
    """Fonction permettant de se connecter à la BDD"""
    #Identifiant de connexion
    HOST = "tuxa.sme.utc"
    USER = "nf18p026"
    PASSWORD = "OMY2eP7vvga3"
    DATABASE = "dbnf18p026"

    #Ouverture de la connexion
    conn = psycopg2.connect(f"host={HOST} dbname={DATABASE} user={USER} password={PASSWORD}")

    #Creation d'un curseur
    cur = conn.cursor()
    return conn, cur

def close(connexion):
    """Fonction qui ferme la connexion avec la BDD"""
    connexion.close()

