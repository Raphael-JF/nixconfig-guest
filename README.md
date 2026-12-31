# nixconfig-guest

Pour mettre en place la configuration : 
- Copier user.example.nix dans user.nix. Par défaut il est ignoré par git, ce qui permet d'y configurer la machine locale
- Copier passwords.example.yaml dans passwords.yaml. Par défaut il est ignoré par git, ce qui permet d'y configurer les secrets locaux. Il est toutefois recommandé d'appliquer 'sops encrypt -i passwords.yaml' pour chiffrer le fichier.
- Définir les secrets sops à partir de passwords.example.yaml
