# NOVA OS — prototype
Distribution Debian 13 (trixie) pour PC x86-64.
Deux éditions : XFCE (légère) et KDE Plasma (bureau moderne).

## Télécharger
Ouvrir [Releases](https://github.com/stanp5008-png/novaos/releases) et choisir une édition.
Si l'ISO est fractionnée, télécharger toutes les parties et assembler-ISO.cmd dans le même dossier puis exécuter ce fichier pour reconstruire l'ISO sur Windows. Comparer son empreinte SHA256 à SHA256SUMS.txt. Sous Linux, utiliser cat sur les parties dans l'ordre numérique.

## Compiler
Actions > Build NOVA OS (XFCE) ou NOVA Linux ISO (KDE) > Run workflow.
Les ISO sont publiées en préversion sur ce dépôt privé, sans utiliser le stockage des artefacts Actions.
Les fichiers sont fractionnés si nécessaire pour respecter la taille maximale des pièces jointes Releases.

## Tester
VirtualBox : machine Debian 64 bits, 4 Go de RAM minimum (8 Go conseillés pour KDE), 2 processeurs, ISO montée dans le lecteur optique virtuel.
Démarrer en mode Live avant toute installation. Le démarrage et le bureau restent à valider sur matériel ou VM.
