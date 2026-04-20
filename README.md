# mise-plugin-frankenphp

Plugin mise/vfox qui installe [FrankenPHP](https://frankenphp.dev) et l'expose
sous le nom `php`.

Après installation, deux binaires sont disponibles dans le PATH :

- `frankenphp` : le binaire complet (serveur, `php-server`, `php-cli`, …)
- `php` : wrapper qui exécute `frankenphp php-cli "$@"`

Tout ce qui appelle `php` (Composer, `bin/console`, Symfony CLI en CLI pur, etc.)
passe donc par FrankenPHP en mode PHP CLI classique.

## Utilisation

```bash
mise plugin install frankenphp https://github.com/florentdestremau/mise-plugin-frankenphp
mise use frankenphp@1.9.0
php -v   # → PHP fourni par FrankenPHP
```

Ou déclaratif dans `mise.toml` :

```toml
[tools]
frankenphp = "1.9.0"

[plugins]
frankenphp = "https://github.com/florentdestremau/mise-plugin-frankenphp"
```

## Plateformes supportées

- Linux x86_64 / aarch64 (glibc et musl)
- macOS arm64 / x86_64

Windows n'est pas supporté : FrankenPHP recommande WSL.
