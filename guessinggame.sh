#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
    local count=$(ls -1 | wc -l)
    echo "$count"
}

target=$(count_files)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ $guess -ne $target ]]
do
    read -p "Entrez votre estimation : " guess

    if [[ $guess -lt $target ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $target ]]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers : $target."
    fi
done
