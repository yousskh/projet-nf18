from affichage import *
from requetes import *

def modifierDispositifIoT(conn, curseur):
    print("*** Modification d'un dispositif IoT ***")
    AfficherTable(curseur, 'dispositif_iot')
    dispositif = int(input("id du dispositif à modifier : "))

    if dispositif in [c[0] for c in getDispositifIoT(curseur)]:
        fabriquant = input("\n fabriquant : ")
        RAM = input("\n RAM : ")
        CPU = input("\n CPU : ")
        Conso = input("\n Conso : ")
        sql = f"UPDATE dispositif_iot SET fabriquant = '{fabriquant}', RAM = '{RAM}', CPU = '{CPU}', Conso = '{Conso}' WHERE id = '{dispositif}'"
        # Mise à jour de la BDD
        try:
            curseur.execute(sql)
            conn.commit()
        except:
            conn.rollback()
        else:
            print("Mise à jour des informations du dispositif.")
    else:
        print("Ce dispositif IoT n'existe pas.")


def modifierProtocole_de_com(conn, curseur):
    print("*** Modification d'un protocole de com ***")
    AfficherTable(curseur, 'protocole_de_com')
    protocole = int(input("id du protocole de communication à modifier : "))

    if protocole in [c[0] for c in getProtocole_de_com(curseur)]:
        version = input("\n version : ")
        type_chiffre = input("\n type_chiffre : ")
        debit = input("\n debit : ")
        freq = input("\n freq : ")
        bande_passante = input("\n bande_passante : ")
        sql = f"UPDATE protocole_de_com SET version = '{version}', type_chiffre = '{type_chiffre}', debit = '{debit}', freq = '{freq}', bande_passante = '{bande_passante}' WHERE id = {protocole}"

        # Mise à jour de la BDD
        try:
            curseur.execute(sql)
            conn.commit()
        except:
            conn.rollback()
        else:
            print("Mise à jour du protocole de communication.")
    else:
        print("Ce protocole de communication n'existe pas.")
