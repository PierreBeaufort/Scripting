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
* Sauvegarde un dossier spécifié vers un répertoire de sauvegarde backups (avec timestamp).
* Gestion d’erreurs et envoi d’un email (simulé ou affichage).

## log_rotation.sh
* Vérification de la taille des fichiers logs.
* Suppression des fichiers au-delà de la limite configurée.
* Vérification de l'ancienneté des fichiers.
* Suppression au-delà de la limite.
* Backup automatique par backup.py avant suppression.
* Testé en mettant la taille limite à 0 bits.
* Testé en mettant le temps limite à 1 minute.

## Objectifs : liste des connexions actives, alertes sur connexions root hors plage horaire
* Tracking des dernières connexion de 8 à 11 heures par grep.

## Documentation : 
### Usage : 
* **monitoring_disque.sh** : script à utiliser pour vérifier le stockage périodiquement sur votre appareil
* **backup.py** : script à utiliser pour sauvegarder les logs, est utilisé par log_rotation.sh.
* **log_rotation.sh** : script supprimant les fichiers logs trop volumineux ou vieux après les avoir sauvegardés via backup.py
### Paramètres :
* **monitoring_disque.sh** : THRESHOLD > Limite d'espace disque à prtir de laquelle un avertissement est donné. (0% par défaut)
* **backup.py** : source des logs et destination de la backup.
* **log_rotation** : LOG_DIR > source des logs ; MAX_SIZE > Tailles limite des fichiers, DAYS_LIMIT > temps limite de conservation en jours.
* **logins.sh** : (x|y|...) heures spécifiques de connexion recherchées.
 
### Scenarios de test et exemples d'utilisation :
**monitoring_disque.sh** :
* Testé en mettant la limite à 0% d'utilisation.
* le dossier logs doit être créé
* le fichier logs/disc.log doit être créé et complet

**backup.py** :
* Testé avec le log d'erreur donné par la vérification du disque par **monitoring_disque.sh**.
* le dossier backups doit être créé
* Le dossier backups/backup_* doit être créé et contenir les logs

**log_rotation.sh** :
* Testé en mettant la taille limite à 0 bits.
* Testé en mettant le temps limite à 1 minute.
* le dossier logs doit être sauvegardé par **backup.py**
* les logs concernés doivent être supprimés.

**logins.sh**
* Testé en mettant des horaires convenables.
* Les connexions doivent être listées sur ces horaires.
