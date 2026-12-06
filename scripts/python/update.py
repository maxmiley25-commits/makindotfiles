import subprocess
import os

os.chdir("/home/fruitsnacks/makindotfiles")
subprocess.run(["git","add","."])
subprocess.run(["sudo","nixos-rebuild","switch","--flake",".#fruitsnacks"], stdout=subprocess.DEVNULL)
os.chdir("/home/fruitsnacks")
