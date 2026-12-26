#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

function count_files {
    ls -p | grep -v / | wc -l
}

answer=$(count_files)
guess=-1

echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while [[ $guess -ne $answer ]]
do
    echo "Entrez votre réponse puis appuyez sur Entrée :"
    read -r guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
        guess=-1
        continue
    fi

    # Lire en base 10 (évite une erreur avec 08 ou 09)
    guess=$((10#$guess))

    if [[ $guess -lt $answer ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $answer ]]
    then
        echo "Trop haut ! Essayez encore."
    fi
done

echo "Félicitations ! Il y a bien $answer fichier(s)."
