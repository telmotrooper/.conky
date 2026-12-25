# My Conky config

## Setup
* Install Conky:
  * Arch Linux: `sudo pacman -S conky`
  * Debian, Ubuntu, and Linux Mint: `sudo apt install conky-std`
  * Fedora: `sudo dnf install conky`
* From your home directory, run `git clone https://github.com/telmotrooper/.conky.git`. This creates `~/.conky`.
* Run `cp -n ~/.conky/.env.example ~/.conky/.env` and edit `~/.conky/.env` to match your system:
  * `CONKY_NETWORK_INTERFACE`: interface for download, upload, and local IP stats (`ip -br a` lists interfaces)
  * `CONKY_HDD_MOUNT_POINT`: mount point shown in the HDD section (`findmnt -l --real` lists mounted filesystems)
* Run `~/.conky/run_conky.sh`

Keep values in double quotes to preserve spaces. The launcher sources `.env` as shell code if it exists, so use only files you trust. `.env.example` is only a template. If you run `conky -c` directly, run it from `~/.conky` and export the variables first.

The widgets select the transparency and text opacity settings supported by the installed Conky version.

## Starting with the computer
For the widgets to start with your computer you have to add `~/.conky/run_conky.sh` to your startup applications. This process is different between desktop environments, it might be as simple as searching for "startup applications" in your menu and adding it to the list.

## Credits

`network_panel.conf` and `process_panel.conf` are adapted from the **Network Panel** and **Process Panel** widgets by [Tony George (teejee2008)](https://github.com/teejee2008), respectively. Both originals are bundled with the now-deprecated [Conky Manager](https://github.com/teejee2008/conky-manager).

## Screenshot
![](https://raw.githubusercontent.com/telmotrooper/.conky/master/screenshot.png)
