# NOVA OS
Distribution Debian 13 (trixie) pour PC x86-64.

## Télécharger les deux versions de référence

| Version | Description | Téléchargement |
| --- | --- | --- |
| NOVA OS — Original (XFCE) | Première édition, bureau léger. | [Version originale XFCE](https://github.com/stanp5008-png/novaos/releases/tag/nova-XFCE-51039223941-1) |
| NOVA OS — Dernière version (KDE Compact) | Bureau KDE Plasma, Firefox ESR et utilitaires, ISO unique. | [Dernière version KDE Compact](https://github.com/stanp5008-png/novaos/releases/tag/nova-compact-51105617489-1) |

Ces deux versions sont actuellement des préversions. Toutes les publications sont accessibles dans [Releases](https://github.com/stanp5008-png/novaos/releases).
Si l'ISO est fractionnée, télécharger toutes les parties et assembler-ISO.cmd dans le même dossier puis exécuter ce fichier pour reconstruire l'ISO sur Windows. Comparer son empreinte SHA256 à SHA256SUMS.txt. Sous Linux, utiliser cat sur les parties dans l'ordre numérique.

## Compiler
Actions > Build NOVA OS (XFCE) ou NOVA Linux ISO (KDE) > Run workflow.
Les ISO sont publiées en préversion sur ce dépôt privé, sans utiliser le stockage des artefacts Actions.
Les fichiers sont fractionnés si nécessaire pour respecter la taille maximale des pièces jointes Releases.

## Tester
VirtualBox : machine Debian 64 bits, 4 Go de RAM minimum (8 Go conseillés pour KDE), 2 processeurs, ISO montée dans le lecteur optique virtuel.
Démarrer en mode Live avant toute installation. Le démarrage et le bureau restent à valider sur matériel ou VM.
