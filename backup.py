import shutil
import datetime
import os

source_dir="logs"
backup_dir="backups"

def backup_files(source_dir, backup_dir):
    # Get the current date and time for naming the backup folder
    current_time = datetime.datetime.now().strftime('%Y/%m/%d_%H:%M:%S')
    backup_folder = os.path.join(backup_dir, f"backup_{current_time}")
    
    try:
        # Create the backup directory
        os.makedirs(backup_folder)
        print("mkdir ok")
        
        # Copy all files and subdirectories from source to backup folder
        shutil.copytree(source_dir, backup_folder, dirs_exist_ok=True)
        print("shutil ok")
        
        print(f"Backup successful! Files have been copied to {backup_folder}")
    
    #Handle errors:
    except shutil.Error as e:
        print(f"Error: {e}")
	print("email: backup.py has failed at {current_time} for {backup_folder}: Error: {e}")

backup_files(source_dir,backup_dir)
