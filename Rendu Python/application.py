from Insertion import *
from connexion import *
from modification import *
from suppression import *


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
            if repInsertion == 1:
                insererDispositifIoT(conn, cur)
            elif repInsertion == 2:
                insererProtocole_de_com(conn, cur)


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
                supprimerDispositifIoT(conn)
            elif repSuppresion == 2:
                supprimerProtocole_de_com(conn)


        ## Si l'utilisateur choisit l'option Affichage
        elif reponse == 4:
            MenuAffichage()
            repAffiche = int(input("Entrez le numero correspondant à une table : "))
            while repAffiche < 1 or repAffiche > 2:
                print("Veuillez entrer un numero correct.")
                repAffiche = int(input("Votre choix : "))
            if repAffiche == 1:
                table = "DispositifIoT"
                AfficherTable(cur, table)
            if repAffiche == 2:
                table = "Protocole_de_com"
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


def info_table():
    conn, cur = connexion()
    nom_table = input("Entrez nom table: ")
    curseur.execute(
        f"SELECT column_name, data_type FROM INFORMATION_SCHEMA.COLUMNS WHERE table_name = '{nom_table}'")
    print(curseur.fetchall())
    close(conn)
