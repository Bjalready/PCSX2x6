Ce script PowerShell est un lanceur graphique (GUI) et un générateur de fichiers de configuration .acgame pour PCSX2x6, l'émulateur des systèmes d'arcade Namco System 246 et 256 (basés sur l'architecture de la PlayStation 2).

1. Préparation et portabilité

• Vérification de l'émulateur : Le script cherche un exécutable nommé pcsx2-qtx64*.exe dans son propre répertoire et s'arrête avec un message d'erreur s'il est absent.
• Mode portable : Il crée un fichier portable.ini ainsi que les sous-dossiers nécessaires (roms, bios, memcards, inis) pour isoler l'émulateur de la configuration système de Windows.
• Migration automatique : Si aucun fichier PCSX2.ini n'est présent localement mais qu'un profil existe dans Mes Documents\PCSX2, le script propose d'importer automatiquement les BIOS, cartes mémoires (dongles), sauvegardes d'état, codes de triche et réglages.
• Contrôle du BIOS : Il vérifie la présence d'un fichier BIOS valide (commençant par COH-H, r27v1602f, scph ou faisant au moins 4 Mo) dans le dossier bios.

2. Base de données des GameID

• Le script charge la correspondance entre identifiants (ex. NM00004) et noms de jeux depuis GameIndex.yaml s'il est présent.
• À défaut, il s'appuie sur une liste intégrée de 49 titres arcade (comme Tekken 4, Tekken 5, SoulCalibur II & III, Time Crisis 3 & 4, Wangan Midnight, Taiko no Tatsujin, etc.).
• La fonction Resolve-GameId tente de deviner automatiquement l'identifiant d'un jeu en analysant le nom du fichier dongle ou le nom du dossier de la ROM.

3. Assistant de création et réparation (.ACGAME)

Accessible via le bouton + GÉNÉRER .ACGAME (ou automatiquement lorsqu'un jeu incomplet est lancé), cet assistant permet de configurer un jeu arcade :
• Détection automatique : En choisissant un sous-dossier dans .\roms, il repère tout seul le fichier exécutable (ELF/IRX), l'image disque (CHD/ISO/BIN/IMG de plus de 10 Mo) et le dongle de sécurité (PS2/BIN de 10 Mo ou moins).
• Déplacement du dongle : Si un fichier dongle est trouvé dans le dossier du jeu, il est automatiquement déplacé vers le dossier .\memcards.
• Formatage strict : Le fichier .acgame est généré en UTF-8 sans BOM et sans espaces autour des signes = (ex. gameid=NM00004), car le parseur C++ de PCSX2x6 rejette les espaces superflus.

4. Interface principale ("Blood Edition")

L'interface graphique utilise Windows Forms avec un thème sombre et rouge sang (#0A0A0C et #A50C18), intégrant des icônes et logos encodés directement en Base64 dans le script :
• Alerte visuelle : Une bannière rouge s'affiche en haut si aucun BIOS arcade n'a été détecté.
• Filtres et options : Une barre de recherche instantanée, une case à cocher pour n'afficher que les jeux marqués [PRÊT] et une option pour forcer le lancement en plein écran.
• Validation des fichiers : Le tableau central liste tous les jeux détectés et signale en vert (PRÊT) ou en rouge (MANQUANT : ...) si le GameID, l'ELF, le média ou le dongle fait défaut.
• Lancement : Un double-clic sur un jeu (ou un clic sur ▶ LANCER LE JEU) normalise la syntaxe du fichier .acgame, lance l'émulateur avec les arguments -batch -fullscreen "<chemin>.acgame", puis ferme le lanceur.
