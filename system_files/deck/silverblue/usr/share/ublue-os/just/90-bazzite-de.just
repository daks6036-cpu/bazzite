# vim: set ft=make :

# Restore Bazzite customized DE settings
restore-gnome-de-settings:
    #!/bin/bash
    shopt -s nullglob
    for file in /usr/share/ublue-os/dconfs/desktop-silverblue/*; do
      echo "Loading dconf settings from: $file"
      dconf load / < "$file"
    done
    for file in /usr/share/ublue-os/dconfs/deck-silverblue/*; do
      echo "Loading dconf settings from: $file"
      dconf load / < "$file"
    done

# Restore Bazzite customized applications folders
restore-gnome-folders:
    dconf load / < /usr/share/ublue-os/dconfs/desktop-silverblue/zz0-02-bazzite-desktop-silverblue-folders
    dconf load / < /usr/share/ublue-os/dconfs/desktop-silverblue/01-bazzite-desktop-silverblue-folders

# Enable the Genie (Magic Lamp) minimize effect
enable-genie-effect:
    #!/usr/bin/bash
    gnome-extensions enable compiz-alike-magic-lamp-effect@hermes83.github.com
    gsettings set org.gnome.shell.extensions.com.github.hermes83.compiz-alike-magic-lamp-effect duration 250.0
    echo "Genie effect enabled. Minimize a window to see it."

# Disable the Genie (Magic Lamp) minimize effect
disable-genie-effect:
    gnome-extensions disable compiz-alike-magic-lamp-effect@hermes83.github.com
    echo "Genie effect disabled."
