# aussiegeek.fish

Portage pour le shell [fish](https://fishshell.com) du thème [aussiegeek](https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/aussiegeek.zsh-theme) d'[Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh).

```
[ 4:42PM ]  [ nox@pop-os:~/projets/demo(main✗) ]
 $
```

- crochets en **bleu gras** ;
- heure et `utilisateur@machine:chemin` en rouge ;
- branche git en **vert gras**, suivie de `✔` si le dépôt est propre ou `✗` s'il contient des modifications (fichiers non suivis compris).

## Prérequis

- fish 3.4 ou plus récent (pour `prompt_pwd --dir-length`)
- git (facultatif, uniquement pour l'affichage de la branche)

## Installation

Pensez d'abord à sauvegarder votre prompt actuel s'il existe :

```fish
test -f ~/.config/fish/functions/fish_prompt.fish
and mv ~/.config/fish/functions/fish_prompt.fish ~/.config/fish/functions/fish_prompt.fish.bak
```

### Avec Fisher

```fish
fisher install LiloNoel/aussiegeek.fish
```

### Avec curl

```fish
curl -fsSL https://raw.githubusercontent.com/LiloNoel/aussiegeek.fish/main/functions/fish_prompt.fish \
    -o ~/.config/fish/functions/fish_prompt.fish
```

### Manuellement

```fish
git clone https://github.com/LiloNoel/aussiegeek.fish
cp aussiegeek.fish/functions/fish_prompt.fish ~/.config/fish/functions/
```

Le prompt est pris en compte dès le prochain affichage : fish charge automatiquement les fonctions de `~/.config/fish/functions/`.

## Désinstallation

```fish
fisher remove LiloNoel/aussiegeek.fish   # si installé avec Fisher
rm ~/.config/fish/functions/fish_prompt.fish   # sinon
```

Puis restaurez votre sauvegarde (`fish_prompt.fish.bak`) si vous en aviez une ; sans fichier, fish revient à son prompt par défaut.

## Correspondance zsh → fish

| Thème zsh | Équivalent fish |
| --- | --- |
| `%t` (heure 12 h) | `LC_TIME=C date '+%-I:%M%p'` (locale forcée pour afficher AM/PM même en français) |
| `%n@%m` | `$USER@(prompt_hostname)` |
| `%~` | `prompt_pwd --dir-length=0` (chemin complet, `~` pour le dossier personnel) |
| `git_prompt_info` | `fish_git_prompt '%s'` pour la branche, `git status --porcelain` pour l'état ✔/✗ |
| `fg_bold[blue]`, `fg[red]`… | `set_color -o blue`, `set_color red`… |

## Différences avec l'original

- `ruby_prompt_info` (version de Ruby, en jaune) n'est pas repris : cette fonction est propre à Oh My Zsh.
- Le thème original n'a pas de `RPROMPT`, il n'y a donc pas de `fish_right_prompt`.

## Crédits

- Thème original **aussiegeek** par Alan Harper ([@aussiegeek](https://github.com/aussiegeek)), ajouté à Oh My Zsh en 2010 ([commit `0dbfeb9`](https://github.com/ohmyzsh/ohmyzsh/commit/0dbfeb9)).
- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh), © Robby Russell et contributeurs, sous licence MIT.

## Licence

[MIT](LICENSE). Ce projet étant dérivé d'Oh My Zsh, la notice de copyright d'Oh My Zsh est conservée dans le fichier `LICENSE`, comme l'exige sa licence.
