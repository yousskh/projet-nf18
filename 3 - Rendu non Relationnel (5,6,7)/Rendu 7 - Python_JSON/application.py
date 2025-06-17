from insertion import *
from connexion import *
from modification import *
from affichage import *
from suppression import *
from requetes import *


def main():
    ## Connexion à la base de données
    conn, cur = connexion()

    ## Afficher le menu
    Continue = True
    while Continue:
        AfficheMenuPrincipal()
        try:
            reponse = int(input("\n Votre Choix : "))
        except ValueError:
            print("Veuillez entrer un nombre valide.")
            continue

        while reponse < 1 or reponse > 8:
            print("Veuillez entrer un numero correct.")
            try:
                reponse = int(input("Votre choix : "))
            except ValueError:
                continue

        ## Insertion
        if reponse == 1:
            MenuInsertion()
            try:
                repInsertion = int(input("Votre choix : "))
                while repInsertion < 1 or repInsertion > 3:
                    print("Veuillez entrer un numero correct.")
                    repInsertion = int(input("Votre choix : "))
                insererMenace(conn, repInsertion)
            except ValueError:
                print("Erreur de saisie.")

        ## Modification
        elif reponse == 2:
            MenuModification()
            try:
                repModification = int(input("Votre choix : "))
                while repModification < 1 or repModification > 3:
                    print("Veuillez entrer un numero correct.")
                    repModification = int(input("Votre choix : "))
                if repModification == 1:
                    modifierCWE(conn, cur)
                elif repModification == 2:
                    modifierCAPEC(conn, cur)
                elif repModification == 3:
                    modifierCVE(conn, cur)
            except ValueError:
                print("Erreur de saisie.")

        ## Suppression
        elif reponse == 3:
            MenuSuppression()
            try:
                repSuppresion = int(input("Votre choix : "))
                while repSuppresion < 1 or repSuppresion > 6:
                    print("Veuillez entrer un numero correct.")
                    repSuppresion = int(input("Votre choix : "))
                if repSuppresion == 1:
                    supprimer_CWE_1(cur)
                    conn.commit()
                elif repSuppresion == 2:
                    supprimer_CAPEC_1(cur)
                    conn.commit()
                elif repSuppresion == 3:
                    supprimer_CVE_1(cur)
                    conn.commit()
                elif repSuppresion == 4:
                    supprimer_CWE(conn)
                elif repSuppresion == 5:
                    supprimer_CAPEC(conn)
                elif repSuppresion == 6:
                    supprimer_CVE(conn)
            except ValueError:
                print("Erreur de saisie.")

        ## Affichage
        elif reponse == 4:
            MenuAffichage()
            try:
                repAffiche = int(input("Entrez le numero correspondant à une table : "))
                while repAffiche < 1 or repAffiche > 3:
                    print("Veuillez entrer un numero correct.")
                    repAffiche = int(input("Votre choix : "))
                if repAffiche == 1:
                    AfficherTable(cur, "CWE")
                elif repAffiche == 2:
                    AfficherTable(cur, "CAPEC")
                elif repAffiche == 3:
                    AfficherTable(cur, "CVE")
            except ValueError:
                print("Erreur de saisie.")

        elif reponse == 5:
            CWE_relations()
        elif reponse == 6:
            CWE_plateformes_vulnerables()
        elif reponse == 7:
            CVE_score_plusieurs_CWE()

        ## Quitter
        elif reponse == 8:
            print("Vous allez quitter le programme.")
            Continue = False
            close(conn)


if __name__ == "__main__":
    main()