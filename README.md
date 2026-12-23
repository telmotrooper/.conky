# My Conky config

## Setup
* Install Conky with either `sudo pacman -S conky` (Arch Linux) or `sudo apt install conky` (Debian/Ubuntu)
* Copy the `.conf` files, `run_conky.sh`, and the hidden `.env.example` file to `~/.conky`
* Run `cp -n ~/.conky/.env.example ~/.conky/.env` and edit `~/.conky/.env` to match your system:
  * `CONKY_NETWORK_INTERFACE`: interface for download, upload, and local IP stats (`ip -br a` lists interfaces)
  * `CONKY_HDD_MOUNT_POINT`: mount point shown in the HDD section (`findmnt` lists mounts)
* Run `~/.conky/run_conky.sh`

Keep values in double quotes to preserve spaces. The launcher sources `.env` as shell code if it exists, so use only files you trust. `.env.example` is only a template. If you launch without `.env` or run `conky -c` directly, export the variables first.

## Starting with the computer
For the widgets to start with your computer you have to add `~/.conky/run_conky.sh` to your startup applications. This process is different between desktop environments, it might be as simple as searching for "startup applications" in your menu and adding it to the list.

## Screenshot
![](https://raw.githubusercontent.com/telmotrooper/.conky/master/screenshot.png)
