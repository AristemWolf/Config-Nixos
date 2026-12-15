# Config NixOS (Aristem)

## Où modifier quoi ?

| Je veux…                               | Fichier                              |
| -------------------------------------- | ------------------------------------ |
| Installer une appli / un outil         | `modules/packages.nix`               |
| Installer un langage / outil de dev    | `modules/dev.nix`                    |
| Changer le réseau, le VPN              | `modules/networking.nix`             |
| Changer le pilote graphique            | `modules/graphics.nix`               |
| Ajouter un service système             | `modules/services.nix`               |
| Changer mes raccourcis Hyprland        | `home/aristem/hypr/modules/binds.lua`|
| Changer l'apparence de Hyprland        | `home/aristem/hypr/modules/appearance.lua` |
| Configurer mes écrans                  | `home/aristem/hypr/modules/monitors.lua`   |
| Régler Noctalia, KeePassXC (utilisateur) | `home/aristem/défault.nix`         |
| Ajouter un nouveau sujet               | nouveau fichier dans `modules/` + ligne dans `modules/défault.nix` |

## Arborescence
```
flake.nix                 point d'entrée (inputs + machine)
hosts/aristem/            machine : hardware + imports + Home Manager
modules/                  un fichier par sujet (liste dans default.nix)
home/aristem/             config utilisateur (Home Manager)
  hypr/hyprland.lua       fichier principal Hyprland
  hypr/modules/*.lua      un fichier Lua par sujet
secrets/*.example         modèles de fichiers secrets (les vrais restent hors dépôt)
```

## Commandes
```bash
git add -A                                  # un flake ne voit que les fichiers suivis par git !
sudo nixos-rebuild build  --flake .         # compile sans rien activer
sudo nixos-rebuild switch --flake .         # applique
nix flake update && sudo nixos-rebuild switch --flake .   # mise à jour
```

## Règles d'or
- Une appli qui a un module NixOS (`programs.xxx.enable`) ne se met PAS aussi dans `packages.nix`.
- Jamais de mot de passe ni de clé dans le dépôt (voir `secrets/`).
- `system.stateVersion` et `home.stateVersion` ne changent jamais.
