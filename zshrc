# Installation:
#   git clone https://github.com/zdharma/zinit.git ~/.zinit

source ~/.zinit/zi.zsh

# prompt expressions
setopt promptsubst
# don't write over existing files with >, use >! instead
setopt NOCLOBBER
# watch other user login/out
watch=notme
# load colors
autoload colors; colors
autoload compinit; compinit

zinit light zdharma/fast-syntax-highlighting
zinit light zsh-users/zsh-completions

zinit snippet OMZ::lib/completion.zsh
zinit snippet OMZ::lib/history.zsh
zinit snippet OMZ::lib/async_prompt.zsh
zinit snippet OMZ::lib/git.zsh
zinit snippet OMZ::plugins/git/git.plugin.zsh
zinit snippet OMZ::themes/gallifrey.zsh-theme

# Do not show any return code
unset RPS1

# Include home dot-bin to $PATH
export PATH="$HOME/.bin:$PATH"

export EDITOR='vim'
export VISUAL='vim'
export EMAIL='Stas Sușcov <stas@nerd.ro>'

## Aliases
alias _='sudo'
alias sapt='sudo apt-get'
alias sap='sudo apt-get --purge autoremove'
alias l='ls -lah'
alias 'rm=rm -i'
alias 'mv=mv -i'
alias 'cp=cp -i'
alias 'mkdir=mkdir -p'
alias 'v=vim'
alias 'j=jobs -l'
alias 'rh=rehash'
alias 'h=history'

## Tools
alias http='python3 -m http.server ${1}'
alias jsonify='python3 -m json.tool'
alias container='docker run -v "$(pwd):/app" -w /app -it'
