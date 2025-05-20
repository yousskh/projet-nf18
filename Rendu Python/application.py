from insertion import *
from connexion import *
from modification import *
from affichage import *
from suppression import *

def contrainte(cursor):
    AfficherTable(cursor, "dispositif_iot")

    return

def main():
    ## Tout d'abord, connection à la base de données
    conn, cur = connexion()

    ## Afficher ensuite le menu
    Continue = True
    while Continue:
        AfficheMenuPrincipal()
        reponse = int(input("\n Votre Choix : "))
        while reponse < 1 or reponse > 8:
            print("Veuillez entrer un numero correct.")
            reponse = int(input("Votre choix : "))

        ## Si l'utilisateur choisit l'option Insertion
        if reponse == 1:
            MenuInsertion()
            repInsertion = int(input("Votre choix : "))
            while repInsertion < 1 or repInsertion > 2:
                print("Veuillez entrer un numero correct.")
                repInsertion = int(input("Votre choix : "))
            insererDispositifIoTouProtocole(conn, repInsertion)


        ## Si l'utilisateur choisit l'option Modification
        elif reponse == 2:
            MenuModification()
            repModification = int(input("Votre choix : "))
            while repModification < 1 or repModification > 2:
                print("Veuillez entrer un numero correct.")
                repModification = int(input("Votre choix : "))
            if repModification == 1:
                modifierDispositifIoT(conn, cur)
            if repModification == 2:
                modifierProtocole_de_com(conn, cur)


        ## Si l'utilisateur choisit l'option Suppression
        elif reponse == 3:
            MenuSuppression()
            repSuppresion = int(input("Votre choix : "))
            while repSuppresion < 1 or repSuppresion > 2:
                print("Veuillez entrer un numero correct.")
                repSuppresion = int(input("Votre choix : "))
            if repSuppresion == 1:
                supprimer_dispositif_iot_1(conn)
            elif repSuppresion == 2:
                supprimer_protocole_de_com_1(conn)
            elif repSuppresion == 3:
                supprimer_dispositif_iot(conn)
            elif repSuppresion == 4:
                supprimer_protocole_de_com(conn)


        ## Si l'utilisateur choisit l'option Affichage
        elif reponse == 4:
            MenuAffichage()
            repAffiche = int(input("Entrez le numero correspondant à une table : "))
            while repAffiche < 1 or repAffiche > 5:
                print("Veuillez entrer un numero correct.")
                repAffiche = int(input("Votre choix : "))
            if repAffiche == 1:
                table = "dispositif_iot"
                AfficherTable(cur, table)
            if repAffiche == 2:
                table = "protocole_de_com"
                AfficherTable(cur, table)
            if repAffiche == 3:
                table = "cve"
                AfficherTable(cur, table)
            if repAffiche == 4:
                table = "cwe"
                AfficherTable(cur, table)
            if repAffiche == 5:
                table = "capec"
                AfficherTable(cur, table)


        ##REQUETES
        elif reponse == 5:
            print(composantIoT_CVE())
        elif reponse == 6:
            print(protocoleIoT_Attaque())
        elif reponse == 7:
            print(CAPEC_ScenarioReel())


        # Si l'utilisateur souhaite quitter le programme
        elif reponse == 8:
            print("Vous allez quitter le programme.")
            Continue = False
            close(conn)



main()