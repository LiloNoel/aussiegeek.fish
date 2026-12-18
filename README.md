# aussiegeek.fish

A [fish shell](https://fishshell.com) port of the [aussiegeek](https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/aussiegeek.zsh-theme) theme from [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh).

```
[ 4:42PM ]  [ nox@pop-os:~/projects/demo(main✗) ]
 $
```

- brackets in **bold blue**;
- time and `user@host:path` in red;
- git branch in **bold green**, followed by `✔` when the repository is clean or `✗` when it has changes (untracked files included).

## Requirements

- fish 3.4 or later (for `prompt_pwd --dir-length`)
- git (optional, only needed for the branch display)

## Installation

Back up your current prompt first, if you have one:

```fish
test -f ~/.config/fish/functions/fish_prompt.fish
and mv ~/.config/fish/functions/fish_prompt.fish ~/.config/fish/functions/fish_prompt.fish.bak
```

### With Fisher

[Fisher](https://github.com/jorgebucaran/fisher) is a plugin manager for fish. It downloads the repository from GitHub and copies its `functions/` into `~/.config/fish/`.

```fish
fisher install LiloNoel/aussiegeek.fish
```

### With curl

```fish
curl -fsSL https://raw.githubusercontent.com/LiloNoel/aussiegeek.fish/main/functions/fish_prompt.fish \
    -o ~/.config/fish/functions/fish_prompt.fish
```

### Manually

```fish
git clone https://github.com/LiloNoel/aussiegeek.fish
cp aussiegeek.fish/functions/fish_prompt.fish ~/.config/fish/functions/
```

The prompt takes effect on the next redraw: fish autoloads functions from `~/.config/fish/functions/`.

## Uninstall

```fish
fisher remove LiloNoel/aussiegeek.fish        # if installed with Fisher
rm ~/.config/fish/functions/fish_prompt.fish  # otherwise
```

Then restore your backup (`fish_prompt.fish.bak`) if you made one; without any file, fish falls back to its default prompt.

## zsh → fish mapping

| zsh theme | fish equivalent |
| --- | --- |
| `%t` (12-hour time) | `LC_TIME=C date '+%-I:%M%p'` (locale forced so AM/PM shows in every language) |
| `%n@%m` | `$USER@(prompt_hostname)` |
| `%~` | `prompt_pwd --dir-length=0` (full path, `~` for the home directory) |
| `git_prompt_info` | `fish_git_prompt '%s'` for the branch, `git status --porcelain` for the ✔/✗ state |
| `fg_bold[blue]`, `fg[red]`… | `set_color -o blue`, `set_color red`… |

## Differences from the original

- `ruby_prompt_info` (Ruby version, in yellow) is not ported: it is an Oh My Zsh helper.
- The original theme has no `RPROMPT`, so there is no `fish_right_prompt`.

## Credits

- Original **aussiegeek** theme by Alan Harper ([@aussiegeek](https://github.com/aussiegeek)), added to Oh My Zsh in 2010 ([commit `0dbfeb9`](https://github.com/ohmyzsh/ohmyzsh/commit/0dbfeb9)).
- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh), © Robby Russell and contributors, MIT License.

## License

[MIT](LICENSE). As this project is derived from Oh My Zsh, the Oh My Zsh copyright notice is kept in the `LICENSE` file, as its license requires.
