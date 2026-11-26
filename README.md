# Scripting bilan

## Tâches à automatiser :
* Sauvegarde de connexions et heure dans un dossier log
* Monitoring de connexions suivant l'heure
* Backup régulier des fichiers
* Langage utilisé : Bash, fichiers .sh

## Structure du Repository

## monitoring_disque.sh
* Script Bash.
* Affiche l’espace disque.
* Alerte si un seuil critique est atteint.
* Log les alertes dans le fichier disc.log.
* Testé en mettant la limite à 0% d'utilisation.

## backup.py
* Sauvegarde un dossier spécifié vers un répertoire de sauvegarde (avec timestamp).
* Gestion d’erreurs et envoi d’un email (simulé ou affichage).

## Objectifs : liste des connexions actives, alertes sur connexions root hors plage horaire

## Documentation : 
### Usage :
### Paramètres :
### Scenarios de test et exemples d'utilisation :
