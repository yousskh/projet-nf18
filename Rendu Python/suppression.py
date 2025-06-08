from requetes import *


def supprimerDispositifIoT(conn):
    # Afficher la liste des genres musicaux disponibles
    cursor = conn.cursor()
    dispositifs = getDispositifIoT()
    print("Dispositifs IoT disponibles :")
    for dispositif in dispositifs:
        print(dispositif)

    # Demander à l'utilisateur de sélectionner l'utilisateur à supprimer
    choix_dispositif = input("Entrez l'id que vous souhaitez supprimer: ")

    # Vérifier si l'utilisateur sélectionné existe
    if not any(choix_dispositif == str(u[0]) for u in dispositifs):
        print("Numéro de dispositif invalide")
        return

    # Vérifier si l'utilisateur est référencé dans d'autres tables
    cursor.execute(f"SELECT COUNT(*) FROM Ami WHERE ami_id='{choix_dispositif}'")
    nb_ami = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM liste_genres_musicaux WHERE user_id='{choix_dispositif}'")
    nb_liste = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM Historique WHERE user='{choix_dispositif}'")
    nb_historique = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM Playlist WHERE createur='{choix_dispositif}'")
    nb_playlist = cursor.fetchone()[0]
    nb_ref = nb_liste + nb_ami + nb_historique + nb_playlist

    if nb_ref > 0:
        # Si l'utilisateur est référencé, demander à l'utilisateur de confirmer la suppression en cascade
        confirmation = input("Cet utilisateur est référencé dans d'autres tables. Voulez-vous supprimer en cascade ? (O/N) : ")
        if confirmation.upper() != 'O':
            print("Suppression annulée")
            return
        # Supprimer les références dans d'autres tables
        cursor.execute(f"DELETE FROM Ami WHERE ami_id='{choix_dispositif}'")
        cursor.execute(f"DELETE FROM liste_genres_musicaux WHERE user_id='{choix_dispositif}'")
        cursor.execute(f"DELETE FROM Historique WHERE user='{choix_dispositif}'")
        cursor.execute("""
            DELETE FROM est_dans_playlist_chanson 
            WHERE id_playlist IN (
                SELECT id 
                FROM Playlist 
                WHERE createur=?
            )
        """, (choix_dispositif,))
        cursor.execute(f"""
                    DELETE FROM est_dans_playlist_album 
                    WHERE id_playlist IN (
                        SELECT id 
                        FROM Playlist 
                        WHERE createur='{choix_dispositif}'
                    )
                """)
        cursor.execute(f"DELETE FROM Playlist WHERE createur='{choix_dispositif}'")

    cursor.execute(f"DELETE FROM Utilisateurs WHERE id='{choix_dispositif}'")
    conn.commit()

    print("Dispositif supprimé avec succès")


def supprimer_editeur(conn):
    # Afficher la liste des editeurs disponibles
    cursor = conn.cursor()
    cursor.execute("SELECT id FROM Editeur")
    editeurs = cursor.fetchall()
    print("Editeurs disponibles :")
    for e in editeurs:
        print(f"{e[0]}. {e[1]}")
    # Demander à l'utilisateur de sélectionner l'editeur à supprimer
    choix_editeur = input("Entrez le numéro de l'editeur à supprimer : ")

    # Vérifier si l'editeur sélectionné existe
    if not any(choix_editeur == str(al[0]) for al in editeurs):
        print("Numéro d'editeur invalide")
        return

    # Vérifier si l'editeur est référencé dans d'autres tables
    cursor.execute(f"SELECT COUNT(*) FROM Chansons WHERE album='{choix_editeur}'")
    nb_chanson = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM est_dans_playlist WHERE id_album='{choix_editeur}'")
    nb_playlist = cursor.fetchone()[0]
    nb_ref = nb_chanson + nb_playlist

    if nb_ref > 0:
        # Si l'editeur est référencé, demander à l'utilisateur de confirmer la suppression en cascade
        confirmation = input("Cet éditeur est référencé dans d'autres tables. Voulez-vous supprimer en cascade ? (O/N) : ")
        if confirmation.upper() != 'O':
            print("Suppression annulée")
            return
        cursor.execute(f"""
                    DELETE FROM est_dans_playlist_chanson 
                    WHERE id_chanson IN (
                        SELECT id 
                        FROM Chansons 
                        WHERE editeur='{choix_editeur}'
                    )
                """)
        cursor.execute(f"""
                            DELETE FROM DroitsAuteur 
                            WHERE id_chanson IN (
                                SELECT id 
                                FROM Chansons 
                                WHERE editeur='{choix_editeur}'
                            )
                        """)
        cursor.execute(f"""
                                DELETE FROM Historique 
                                WHERE chanson IN (
                                    SELECT id 
                                    FROM Chansons 
                                    WHERE editeur='{choix_editeur}'
                                )
                        """)
        cursor.execute(f"DELETE FROM Chansons WHERE editeur='{choix_editeur}'")
    cursor.execute(f"DELETE FROM Editeur WHERE id='{choix_editeur}'")
    conn.commit()

    print("Editeur supprimé avec succès")


def supprimer_album(conn):
    # Afficher la liste des albums disponibles
    cursor = conn.cursor()
    cursor.execute("SELECT id FROM Album")
    albums = cursor.fetchall()
    print("Albums disponibles :")
    for al in albums:
        print(f"{al[0]}. {al[1]}")

    # Demander à l'utilisateur de sélectionner l'album à supprimer
    choix_album = input("Entrez le numéro de l'album à supprimer : ")

    # Vérifier si l'utilisateur sélectionné existe
    if not any(choix_album == str(al[0]) for al in albums):
        print("Numéro d'album invalide")
        return

    # Vérifier si l'album est référencé dans d'autres tables
    cursor.execute(f"SELECT COUNT(*) FROM Chansons WHERE album='{choix_album}'")
    nb_chanson = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM est_dans_playlist_album WHERE id_album='{choix_album}'")
    nb_playlist = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM est_artiste WHERE id_album='{choix_album}'")
    nb_artiste = cursor.fetchone()[0]
    nb_ref = nb_chanson + nb_playlist + nb_artiste

    if nb_ref > 0:
        # Si l'utilisateur est référencé, demander à l'utilisateur de confirmer la suppression en cascade
        confirmation = input("Cet album est référencé dans d'autres tables. Voulez-vous supprimer en cascade ? (O/N) : ")
        if confirmation.upper() != 'O':
            print("Suppression annulée")
            return
        # Supprimer les références dans d'autres tables
        cursor.execute(f"DELETE FROM est_dans_playlist_album WHERE id_album='{choix_album}'")
        cursor.execute(f"""
                            DELETE FROM est_dans_playlist_chanson 
                            WHERE id_chanson IN (
                                SELECT id 
                                FROM Chansons 
                                WHERE album='{choix_album}'
                            )
                        """)
        cursor.execute(f"""
                            DELETE FROM DroitsAuteur 
                            WHERE id_chanson IN (
                                SELECT id 
                                FROM Chansons 
                                WHERE album='{choix_album}'
                            )
                        """)
        cursor.execute("""
                            DELETE FROM Historique 
                            WHERE chanson IN (
                                SELECT id 
                                FROM Chansons 
                                WHERE album='{choix_album}'
                            )
                        """)
        cursor.execute(f"DELETE FROM Chansons WHERE album='{choix_album}'")
        cursor.execute(f"DELETE FROM est_artiste WHERE id_album='{choix_album}'")
    cursor.execute(f"DELETE FROM Album WHERE id='{choix_album}'")
    conn.commit()

    print("Album supprimé avec succès")


def supprimer_chanson(conn):
    # Afficher la liste des chansons disponibles
    cursor = conn.cursor()
    cursor.execute("SELECT id FROM Chansons")
    chansons = cursor.fetchall()
    print("Chansons disponibles :")
    for c in chansons:
        print(f"{c[0]}. {c[1]}")

    # Demander à l'utilisateur de sélectionner la chanson à supprimer
    choix_chanson = input("Entrez le numéro de la chanson à supprimer : ")

    # Vérifier si la chanson sélectionnée existe
    if not any(choix_chanson == str(c[0]) for c in chansons):
        print("Numéro de chanson invalide")
        return

    # Vérifier si la chanson est référencée dans d'autres tables
    cursor.execute(f"SELECT COUNT(*) FROM est_dans_playlist_chanson WHERE id_chanson='{choix_chanson}'")
    nb_playlist = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM Historique WHERE chanson='{choix_chanson}'")
    nb_histo = cursor.fetchone()[0]
    cursor.execute(f"SELECT COUNT(*) FROM DroitsAuteur WHERE id_chanson='{choix_chanson}'")
    nb_droit = cursor.fetchone()[0]
    nb_ref = nb_histo + nb_playlist + nb_droit

    if nb_ref > 0:
        # Si la chanson est référencée, demander à l'utilisateur de confirmer la suppression en cascade
        confirmation = input("Cette chanson est référencée dans d'autres tables. Voulez-vous supprimer en cascade ? (O/N) : ")
        if confirmation.upper() != 'O':
            print("Suppression annulée")
            return
        # Supprimer les références dans d'autres tables
        cursor.execute(f"DELETE FROM est_dans_playlist_chanson WHERE id_chanson='{choix_chanson}'")
        cursor.execute(f"DELETE FROM DroitsAuteur WHERE id_chanson='{choix_chanson}'")
        cursor.execute(f"DELETE FROM Historique WHERE chanson='{choix_chanson}'")
    cursor.execute(f"DELETE FROM Chansons WHERE id='{choix_chanson}'")
    conn.commit()

    print("Album supprimé avec succès")
