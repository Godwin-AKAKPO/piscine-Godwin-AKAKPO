#!/bin/bash

#Exercice 2 

#Vérification du dossier ama_piscine

echo "Vérification du dossier ama_piscine....."

if [ -d "ama_piscine" ]; then
	echo "Le dossier ama_piscine existe déjà"
else 
	mkdir ama_piscine
	echo "Dossier ama_piscine crée avec succès"
fi

#Accession au dossier 

echo "Accédons au dossier....."

cd ama_piscine

#Création des sous-dossiers en  evitant les erreurs au cas ou elles existent déjà

echo "Création des sous-dossiers...."
mkdir -p jour1 jour2 jour3

#Création des fichiers

echo "Création des fichiers ....."
touch jour1/script.sh
touch jour1/notes.txt
touch jour1/donnees.csv
touch jour1/rapport.md

#Ecritures dans  notes.txt

echo "Ecritures dans le fichier notes.txt...."
echo "AMA - Piscine Cohorte 2 - Jour 1" > jour1/notes.txt
echo "Etudiant : Godwin" >> jour1/notes.txt
echo "Date :  $(date)" >> jour1/notes.txt
echo "Statut : En cours" >> jour1/notes.txt

#Affichage du contenu de notes.txt

echo "Affichage du  contenu de notes.txt...."
cat jour1/notes.txt

#Affichage de la première dligne de notes.txt"

echo "Affichage de la première ligne de notes.txt..."
head -n 1 jour1/notes.txt

#Affichage de la dernière  ligne de notes.txt"

echo "Affichage de la dernière ligne de notes.txt..."
tail -n 1 jour1/notes.txt

#Comptons le nombre de ligne dans le fichier notes.txt"
echo "Affichage du nombre de ligne dans notes.txt..."
wc -l jour1/notes.txt

#Cherchons le mot Statut dans notes.txt
echo "Vérification de l'existantce  de  Statut dans notes.txt..."
grep "Statut" jour1/notes.txt

#Copies et déplacement des fichiers
echo "Copie de notes.txt dans jour2 et dans jour3...."
cp jour1/notes.txt jour2
cp jour1/notes.txt jour3

echo "Renomage  du  fichier donnees.csv en resultats_jour1.csv..."
mv jour1/donnees.csv jour1/resultats_jour1.csv

echo "Déplacement de rapport.md  depuis jour1 vers jour2..."
mv jour1/rapport.md jour2

#Suppression de fichier script.sh avec gestion d'erreur dans le cas ou le fichier n\'existte pas 
echo "Suppression du fichir script.sh..."
rm -f jour1/script.sh

#Trouvons les fichiers .txt et les  fichiers avec le nom notes"
echo "Fichier .txt :"
find . -name "*.txt"

echo "Fichier avec le nom notes :"
find . -name "*notes*"

#Vérification de Pytho
echo "Vérification de Python...."

if command -v python3  &> /dev/null
then
	python3 --version
else 
	echo "Python n'est pas installé"
	exit 1
fi

#Vérification des librairies  Python 
echo "Vérification des librairies Python...."
for lib in numpy scipy sympy; do
	if pip3 show $lib > /dev/null 2>&1; then 	
		echo "$lib [OK]"
	else 
		echo "$lib [MANQUANTE]"
	fi
done

#Sauvegarde des librairies 
echo "Sauvegardedes librairies...."
pip3 list > jour1/librairies.txt

#Récapitulatif complet 
#Aborescence crée 
echo "Affichage de l'aborescence crée :"
tree
#Contenu de notes
echo "Contenu du fichier notes : 3"
cat jour1/notes.txt

#Liste des librairies vérifiés
echo "Liste des librairies  : "
cat jour1/librairies.txt

echo "Fin du script et de l'exercice 2 à la fois ........"
