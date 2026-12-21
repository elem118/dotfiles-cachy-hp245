vif() {
  if [ "$1" ]; then
    file=$(fzf --preview="bat --color=always {}" -q $1)
  else
    file=$(fzf --preview="bat --color=always {}")
  fi

  if [ "$?" = "0" ] && [ "$file" ]; then
    nvim $file
  fi
}

cdz() {
  cd "$(find -type d | fzf)" || return
}
