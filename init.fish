# Carga en fish los alias de .mybash (las funciones de bash no; fish no las entiende).
# Se usa con:  source ~/.mybash/init.fish   (p. ej. desde ~/.config/fish/conf.d/mybash.fish)
#
# Lee los mismos archivos que init (bash) y ejecuta solo las líneas que empiezan por "alias",
# así los alias siguen en un único sitio para las dos shells.
# Se saltan los de apt (update, upgrade, actualizar, instalar): en Arch/CachyOS se definen abajo.

set -l dir (status dirname)
set -l projects $HOME/projects

for f in $dir/git/.gitAliases $dir/myAliases/linux $dir/myAliases/.myaliases
    test -f $f; or continue
    string match -r '^alias\s.*' <$f | string match -v -r 'apt(-get)?\s' | source
end

# Alias que en bash están dentro de un if/case
alias gtls='git tag -l | sort -V'
alias gd='git diff'

# Paquetes en Arch/CachyOS ("update" ya lo define la configuración de fish de CachyOS)
if command -q paru
    alias actualizar='paru'
    alias instalar='paru -S'
else if command -q pacman
    alias actualizar='sudo pacman -Syu'
    alias instalar='sudo pacman -S'
end
