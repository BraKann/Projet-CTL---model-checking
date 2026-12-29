# Projet-CTL---model-checking
[M2ALMA] - Tests de non-régression CTL pour IMITATOR 3.4.1

# Lancer imitator 
IMITATOR=./imitator ./run_tests.sh tests

sudo apt update && sudo apt install -y graphviz dos2unix
sudo cp archive/imitator /usr/local/bin/imitator
sudo chmod +x /usr/local/bin/imitator
imitator -version

dos2unix archive/run_tests.sh archive/tests/proprietes/*.imiprop
./archive/run_tests.sh archive/tests

imitator imitator CHIABERGE_NOM2/modeles/modele-exemple.imi -imi2PDF
