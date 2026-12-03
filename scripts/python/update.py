import subprocess
import os

os.chdir("/home/fruitsnacks/makindotfiles")
subprocess.run(["git","add","."])
subprocess.run(["sudo","nixos-rebuild","switch","--flake",".#fruitsnacks"])
subprocess.run("clear && cd ~",shell=True)
print("done")
