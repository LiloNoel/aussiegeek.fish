# aussiegeek pour fish : portage du thème Oh My Zsh "aussiegeek" d'Alan Harper
# https://github.com/ohmyzsh/ohmyzsh/blob/master/themes/aussiegeek.zsh-theme
# Licence MIT, voir LICENSE
function fish_prompt
    set -l blue (set_color -o blue)
    set -l red (set_color red)
    set -l green (set_color -o green)
    set -l normal (set_color normal)

    # Équivalent de git_prompt_info : (branche✗) ou (branche✔)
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
