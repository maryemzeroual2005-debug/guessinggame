#!/usr/bin/env bash
# guessinggame.sh - Devinez combien de fichiers contient le repertoire courant.

# Compte les fichiers visibles (sans les dossiers) du repertoire courant.
function count_files {
  ls -p | grep -v / | wc -l
}

# Pose la question et lit la reponse de l'utilisateur.
function ask_guess {
  echo "Combien de fichiers y a-t-il dans le repertoire courant ?"
  read -r guess
}

answer=$(count_files)
guess=""

while [[ "$guess" != "$answer" ]]
do
  ask_guess
  if [[ ! "$guess" =~ ^[0-9]+$ ]]
  then
    echo "Merci d'entrer un nombre entier positif."
  elif [[ "$guess" -lt "$answer" ]]
  then
    echo "Trop bas ! Essayez encore."
  elif [[ "$guess" -gt "$answer" ]]
  then
    echo "Trop haut ! Essayez encore."
  fi
done

echo "Felicitations ! Il y a bien $answer fichiers dans ce repertoire."
