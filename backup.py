import shutil
from datetime import date
import os
import sys

today = date.today()
date_format = today.strftime("%d_%b_%Y_")
print(os.chdir(sys.path[0]))
src_file="disc.log"
