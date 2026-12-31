# vim: set ft=make :

# Restore Bazzite Breeze GTK4 theme
restore-bazzite-breeze-gtk-theme:
    rm -f $HOME/.config/gtk-4.0/gtk.css
    rm -f $HOME/.config/gtk-4.0/kde_window_geometry.css
    cp /etc/skel/.config/gtk-4.0/gtk.css $HOME/.config/gtk-4.0/gtk.css
    cp /etc/skel/.config/gtk-4.0/kde_window_geometry.css $HOME/.config/gtk-4.0/kde_window_geometry.css

# Enable the Genie (Magic Lamp) minimize effect
enable-genie-effect:
    #!/usr/bin/bash
    kwriteconfig6 --file kwinrc --group Plugins --key magiclampEnabled true
    kwriteconfig6 --file kwinrc --group Plugins --key squashEnabled false
    kwriteconfig6 --file kwinrc --group Effect-magiclamp --key AnimationDuration 400
    qdbus6 org.kde.KWin /KWin reconfigure || true
    echo "Genie effect enabled. Minimize a window to see it (log out and back in if it does not apply immediately)."

# Disable the Genie (Magic Lamp) minimize effect
disable-genie-effect:
    #!/usr/bin/bash
    kwriteconfig6 --file kwinrc --group Plugins --key magiclampEnabled false
    kwriteconfig6 --file kwinrc --group Plugins --key squashEnabled true
    qdbus6 org.kde.KWin /KWin reconfigure || true
    echo "Genie effect disabled (log out and back in if it does not apply immediately)."
