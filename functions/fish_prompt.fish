# aussiegeek for fish: port of the Oh My Zsh "aussiegeek" theme by Alan Harper
# https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/aussiegeek.zsh-theme
# MIT License, see LICENSE
function fish_prompt
    set -l blue (set_color -o blue)
    set -l red (set_color red)
    set -l green (set_color -o green)
    set -l normal (set_color normal)

    # Equivalent of git_prompt_info: (branch✗) or (branch✔)
    set -l git
    set -l branch (fish_git_prompt '%s')
    if test -n "$branch"
        set -l state ✔
        test -n "$(command git status --porcelain --ignore-submodules=dirty 2>/dev/null)"; and set state ✗
        set git "$green($branch$state)$normal"
    end

    echo -s $blue '[ ' $red (LC_TIME=C date '+%-I:%M%p') ' ' $blue '] ' $blue ' [ ' \
        $red $USER @ (prompt_hostname) : (prompt_pwd --dir-length=0) $git $blue ' ]' $normal
    echo -n ' $ '
end
