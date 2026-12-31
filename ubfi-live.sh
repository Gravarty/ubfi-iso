#!/bin/bash

# ubfi-live - Ubuntu Fast Install fuer das laufende System
# Gegenstueck zu ubfi.sh: konfiguriert und erweitert das System, auf dem es laeuft
# (ubfi.sh arbeitet per chroot auf /mnt und gehoert ins Live-System).

# ##########################################################
# ## WICHTIG FUER JEDE ZUKUENFTIGE BEARBEITUNG (auch KI):  ##
# ## Bei JEDER inhaltlichen Aenderung an dieser Datei      ##
# ## MUSS ubfiversion erhoeht werden (0.1 -> 0.2 -> ...).  ##
# ## Sonst erkennt der eingebaute Updater keine neue       ##
# ## Version. Format: Punktzahl, in doppelten "".          ##
# ##########################################################
ubfiversion="0.1"

apptitle="Ubuntu Fast Install live (ubfi-live)"
LANG_SEL="en"

# Root wird gebraucht (apt, adduser, /etc)
[ "$(id -u)" = "0" ] || exec sudo bash "$0" "$@"

select_language() {
    local sel
    sel=$(dialog --title "Language / Sprache" --menu "" 0 0 0 "de" "Deutsch" "en" "English" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && sel="en"
    LANG_SEL="${sel:-en}"
}

set_language() {
    if [ "$LANG_SEL" = "de" ]; then
        T_MAINMENU="Hauptmenü"
        T_LANGUAGE="Sprache"
        T_LANGUAGE_DESC="Sprache wählen"
        T_CONFIG="Konfigurieren"
        T_CONFIG_DESC="System konfigurieren"
        T_BACK="Zurück"
        T_QUIT="Beenden"
        T_PRESSKEY="Drücke eine Taste um fortzufahren..."
        T_CONFIG_TITLE="Konfiguration"
        T_HOSTNAME="Hostname"
        T_HOSTNAME_DESC="/etc/hostname"
        T_LOCALE="Locale"
        T_LOCALE_DESC="/etc/locale.conf, /etc/locale.gen"
        T_TIMEZONE="Zeitzone"
        T_TIMEZONE_DESC="/etc/localtime"
        T_ROOTPW="Root-Passwort"
        T_USER="Benutzer"
        T_USER_DESC="adduser ..."
        T_HOSTNAME_INPUT="Rechnername:"
        T_HOSTNAME_SET="Hostname '%s' gesetzt!"
        T_LOCALE_TITLE="Locale"
        T_TIMEZONE_REGION="Zeitzone - Region"
        T_TIMEZONE_CITY="Zeitzone - Stadt"
        T_TIMEZONE_SET="Zeitzone '%s' gesetzt!"
        T_PKG_DESKTOP="Desktop"
        T_PKG_DESKTOP_DESC="Desktop-Umgebung wählen"
        T_PKG_PROGRAMMES="Programme"
        T_SOFTWARE_DESC="Desktop, Programme, Extras"
        T_PKG_PROGRAMMES_DESC="Firefox, Thunderbird, Chromium, Chrome"
        T_FF_NOVA="Das neue Firefox-Nova-Design deaktivieren?"
        T_PKG_EXTRAS="Extras"
        T_PKG_EXTRAS_DESC="Weitere Pakete"
        T_PKG_BOOTSCREEN="Bootscreen"
        T_PKG_BOOTSCREEN_DESC="Plymouth Bootscreen installieren"
        T_PKG_I386="32-Bit Support"
        T_PKG_I386_DESC="i386 Architektur aktivieren"
        T_DESKTOP_TITLE="Desktop"
        T_KDE_BLOAT_TITLE="KDE Bloat"
        T_KDE_BLOAT_MSG="Unnötige KDE Pakete entfernen?"
        T_KDE_SESSION_TITLE="KDE Session"
        T_KDE_SESSION_MSG="X11 Plasma Session installieren?"
        T_GNOME_BLOAT_TITLE="GNOME Bloat"
        T_GNOME_BLOAT_MSG="Unnötige GNOME Pakete entfernen?"
        T_EXTREPO_CONFIRM="Folgende Pakete werden aus externen Repos installiert:

%s

Externe Repos + Signing Keys werden hinzugefügt.
Fortfahren?"
        T_USER_INPUT="Benutzername:"
        T_FINISHING="Abschluss"
        T_FINISHING_DESC="Benutzer, Root-PW"
        T_FINISHING_TITLE="Abschluss"
        T_UBFI_RESTART="Ubfi Neustart"
        T_UBFI_RESTART_DESC="Ubfi neu starten"
        T_TDE_BLOAT_MSG="Unnötige TDE Pakete entfernen?"
        T_EXTREPO_TITLE="Externe Repos"
        T_USER_TITLE="Benutzer anlegen"
        T_UPDATE_AVAIL="Neue Version %s verfügbar (lokal %s).\nJetzt aktualisieren?"
        T_UPDATE_OK="Aktualisiert. ubfi startet neu."
        T_UPDATE_FAIL="Update fehlgeschlagen."
        T_FW="Firmware"
        T_FW_DESC="Nicht benötigte Firmware entfernen"
        T_FW_TITLE="Firmware (Hardware-Erkennung)"
        T_FW_TEXT="Markiert = entfernen. Vorauswahl per Hardware-Erkennung.\nNur für Geräte, deren Hardware sich nicht ändert!"
        T_FW_DETECTED="erkannt"
        T_FW_ALWAYS="immer behalten"
        T_FW_CONFIRM="Folgende Firmware-Pakete werden entfernt:\n\n%s\nFortfahren?"
        T_FW_NOTHING="Keine Firmware zu entfernen."
        T_FW_DONE="Firmware angepasst."
        T_FW_MENU_DESC="Firmware, Kernel Cleanup"
        T_FW_HW="Hardware-Firmware"
        T_KC="Kernel Cleanup"
        T_KC_DESC="Nur neuesten Kernel behalten"
        T_KC_STATE_ON="Kernel Cleanup ist aktiv.\n\nDeaktivieren?"
        T_KC_CONFIRM="Kernel Cleanup aktivieren?\n\nNach jedem Booten in den neuesten Kernel werden alle älteren Kernel (Image, Module, Header) automatisch entfernt.\nBootet ein älterer Kernel, wird nichts entfernt."
        T_KC_ENABLED="Kernel Cleanup aktiviert."
        T_KC_DISABLED="Kernel Cleanup deaktiviert."
    else
        T_MAINMENU="Main Menu"
        T_LANGUAGE="Language"
        T_LANGUAGE_DESC="Select language"
        T_CONFIG="Configure"
        T_CONFIG_DESC="Configure system"
        T_BACK="Back"
        T_QUIT="Quit"
        T_PRESSKEY="Press any key to continue..."
        T_CONFIG_TITLE="Configuration"
        T_HOSTNAME="Hostname"
        T_HOSTNAME_DESC="/etc/hostname"
        T_LOCALE="Locale"
        T_LOCALE_DESC="/etc/locale.conf, /etc/locale.gen"
        T_TIMEZONE="Timezone"
        T_TIMEZONE_DESC="/etc/localtime"
        T_ROOTPW="Root Password"
        T_USER="User"
        T_USER_DESC="adduser ..."
        T_HOSTNAME_INPUT="Hostname:"
        T_HOSTNAME_SET="Hostname '%s' set!"
        T_LOCALE_TITLE="Locale"
        T_TIMEZONE_REGION="Timezone - Region"
        T_TIMEZONE_CITY="Timezone - City"
        T_TIMEZONE_SET="Timezone '%s' set!"
        T_PKG_DESKTOP="Desktop"
        T_PKG_DESKTOP_DESC="Choose desktop environment"
        T_PKG_PROGRAMMES="Programs"
        T_SOFTWARE_DESC="Desktop, Programs, Extras"
        T_PKG_PROGRAMMES_DESC="Firefox, Thunderbird, Chromium, Chrome"
        T_FF_NOVA="Disable the new Firefox Nova design?"
        T_PKG_EXTRAS="Extras"
        T_PKG_EXTRAS_DESC="Additional packages"
        T_PKG_BOOTSCREEN="Bootscreen"
        T_PKG_BOOTSCREEN_DESC="Install Plymouth bootscreen"
        T_PKG_I386="32-Bit Support"
        T_PKG_I386_DESC="Enable i386 architecture"
        T_DESKTOP_TITLE="Desktop"
        T_KDE_BLOAT_TITLE="KDE Bloat"
        T_KDE_BLOAT_MSG="Remove unnecessary KDE packages?"
        T_KDE_SESSION_TITLE="KDE Session"
        T_KDE_SESSION_MSG="Install X11 Plasma session?"
        T_GNOME_BLOAT_TITLE="GNOME Bloat"
        T_GNOME_BLOAT_MSG="Remove unnecessary GNOME packages?"
        T_EXTREPO_CONFIRM="The following packages will be installed from external repos:

%s

External repos + signing keys will be added.
Continue?"
        T_USER_INPUT="Username:"
        T_FINISHING="Finishing"
        T_FINISHING_DESC="User, root password"
        T_FINISHING_TITLE="Finishing Touches"
        T_UBFI_RESTART="Restart ubfi"
        T_UBFI_RESTART_DESC="Restart ubfi"
        T_TDE_BLOAT_MSG="Remove unnecessary TDE packages?"
        T_EXTREPO_TITLE="External repos"
        T_USER_TITLE="Create user"
        T_UPDATE_AVAIL="New version %s available (local %s).\nUpdate now?"
        T_UPDATE_OK="Updated. ubfi is restarting."
        T_UPDATE_FAIL="Update failed."
        T_FW="Firmware"
        T_FW_DESC="Remove unneeded firmware"
        T_FW_TITLE="Firmware (hardware detection)"
        T_FW_TEXT="Checked = remove. Preselected by hardware detection.\nOnly for machines whose hardware never changes!"
        T_FW_DETECTED="detected"
        T_FW_ALWAYS="always keep"
        T_FW_CONFIRM="The following firmware packages will be removed:\n\n%s\nContinue?"
        T_FW_NOTHING="No firmware to remove."
        T_FW_DONE="Firmware adjusted."
        T_FW_MENU_DESC="Firmware, kernel cleanup"
        T_FW_HW="Hardware firmware"
        T_KC="Kernel Cleanup"
        T_KC_DESC="Keep only the newest kernel"
        T_KC_STATE_ON="Kernel cleanup is active.\n\nDisable it?"
        T_KC_CONFIRM="Enable kernel cleanup?\n\nAfter every boot into the newest kernel, all older kernels (image, modules, headers) are removed automatically.\nIf an older kernel is booted, nothing is removed."
        T_KC_ENABLED="Kernel cleanup enabled."
        T_KC_DISABLED="Kernel cleanup disabled."
    fi
}

pressanykey() {
    read -n1 -p "${T_PRESSKEY}"
    echo ""
}

config_hostname() {
    local result
    result=$(dialog --backtitle "$apptitle" --title "$T_HOSTNAME" \
        --inputbox "$T_HOSTNAME_INPUT" 0 0 "${hostname_val}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    hostname_val="$result"
    hostnamectl set-hostname "$hostname_val"
    if grep -q '^127\.0\.1\.1' /etc/hosts; then
        sed -i "s/^127\.0\.1\.1.*/127.0.1.1 ${hostname_val}/" /etc/hosts
    else
        echo "127.0.1.1 ${hostname_val}" >> /etc/hosts
    fi
    dialog --backtitle "$apptitle" --title "$T_HOSTNAME" \
        --msgbox "$(printf "$T_HOSTNAME_SET" "$hostname_val")" 0 0
}

config_locale() {
    local items result options=()
    # locales liefert locale-gen und die Locale-Definitionen
    apt install -y locales
    items=$(ls /usr/share/i18n/locales)
    for item in $items; do
        options+=("$item" "")
    done
    result=$(dialog --backtitle "$apptitle" --title "$T_LOCALE_TITLE" \
        --default-item "${locale_val}" \
        --cancel-button "$T_BACK" \
        --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    locale_val="$result"
    clear
    local lang_code="${locale_val%%_*}"
    # Erst language-pack installieren (bringt locale-Definitionen mit)
    apt install -y "language-pack-${lang_code}" "language-pack-${lang_code}-base" 2>/dev/null || true
    # Übersetzungen für GTK- und KDE-Programme, unabhängig vom gewählten Desktop
    local pack
    for pack in "language-pack-gnome-${lang_code}" "language-pack-gnome-${lang_code}-base" \
                "language-pack-kde-${lang_code}" "language-pack-kde-${lang_code}-base"; do
        pkg_available "$pack" && apt install -y "$pack"
    done
    apt install -y "manpages-${lang_code}" 2>/dev/null || true
    # Dann locale generieren
    grep -qxF "${locale_val}.UTF-8 UTF-8" /etc/locale.gen || \
        echo "${locale_val}.UTF-8 UTF-8" >> /etc/locale.gen
    locale-gen
    # Dann Konfigurationsdateien schreiben
    echo "LANG=${locale_val}.UTF-8" > /etc/locale.conf
    mkdir -p /etc/default
    cat > /etc/default/locale <<EOF
LANG=${locale_val}.UTF-8
LANGUAGE=${lang_code}
LC_CTYPE=${locale_val}.UTF-8
LC_NUMERIC=${locale_val}.UTF-8
LC_TIME=${locale_val}.UTF-8
LC_COLLATE=${locale_val}.UTF-8
LC_MONETARY=${locale_val}.UTF-8
LC_MESSAGES=${locale_val}.UTF-8
LC_PAPER=${locale_val}.UTF-8
LC_NAME=${locale_val}.UTF-8
LC_ADDRESS=${locale_val}.UTF-8
LC_TELEPHONE=${locale_val}.UTF-8
LC_MEASUREMENT=${locale_val}.UTF-8
LC_IDENTIFICATION=${locale_val}.UTF-8
EOF
    update-locale LANG="${locale_val}.UTF-8"

    # Hunspell Dictionary installieren
    local hunspell_pkg
    case "$lang_code" in
        de) hunspell_pkg="hunspell-de-de" ;;
        pt) hunspell_pkg="hunspell-pt-pt" ;;
        en) hunspell_pkg="hunspell-en-us" ;;
        *) hunspell_pkg="hunspell-${lang_code}" ;;
    esac
    apt install -y "$hunspell_pkg" 2>/dev/null || true

    pressanykey
}

config_timezone() {
    local zones result options=()
    zones=$(ls /usr/share/zoneinfo/ | grep -v "posix\|right\|leap")
    for z in $zones; do
        options+=("$z" "")
    done
    local region
    region=$(dialog --backtitle "$apptitle" --title "$T_TIMEZONE_REGION" \
        --cancel-button "$T_BACK" \
        --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return

    local cities options2=()
    cities=$(ls /usr/share/zoneinfo/"$region"/ 2>/dev/null)
    if [ -n "$cities" ]; then
        for c in $cities; do
            options2+=("$c" "")
        done
        local city
        city=$(dialog --backtitle "$apptitle" --title "$T_TIMEZONE_CITY" \
            --cancel-button "$T_BACK" \
            --menu "" 0 0 0 "${options2[@]}" 3>&1 1>&2 2>&3)
        [ "$?" != "0" ] && return
        timezone_val="${region}/${city}"
    else
        timezone_val="$region"
    fi

    ln -sf "/usr/share/zoneinfo/${timezone_val}" /etc/localtime
    echo "$timezone_val" > /etc/timezone
    dialog --backtitle "$apptitle" --title "$T_TIMEZONE" \
        --msgbox "$(printf "$T_TIMEZONE_SET" "$timezone_val")" 0 0
}

# Prüft, ob ein Paket im Ziel-System installierbar ist (Installationskandidat vorhanden;
# apt-cache show liefert auch für nur noch referenzierte Pakete Erfolg)
pkg_available() {
    local cand
    cand=$(LC_ALL=C apt-cache policy "$1" 2>/dev/null | awk '/Candidate:/ {print $2}')
    [ -n "$cand" ] && [ "$cand" != "(none)" ]
}

pkg_desktop() {
    local vaapi=""
    pkg_available gstreamer1.0-vaapi && vaapi="gstreamer1.0-vaapi"
    local options=()
    options+=("kde-plasma-desktop" "KDE Plasma (minimal, kein Bloat)")
    options+=("gnome-shell"        "GNOME (minimal, kein Bloat)")
    options+=("mate-desktop"       "MATE Desktop (minimal, kein Bloat)")
    options+=("tde-trinity"        "TDE Trinity Desktop (KDE 3.5 Fork)")

    local sel
    sel=$(dialog --backtitle "$apptitle" --title "$T_DESKTOP_TITLE" \
        --cancel-button "$T_BACK" \
        --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    clear

    if [ "$sel" = "gnome-shell" ]; then
        local lang_code="${locale_val%%_*}"
        local gnome_pkgs="gnome-shell gnome-session gdm3 gnome-terminal nautilus gnome-text-editor file-roller gnome-calculator gnome-disk-utility gnome-screenshot eog gnome-tweaks gnome-shell-extension-manager fonts-noto gstreamer1.0-plugins-good gstreamer1.0-plugins-base gstreamer1.0-alsa gstreamer1.0-pulseaudio gstreamer1.0-libav gnome-system-monitor language-pack-gnome-${lang_code} language-pack-gnome-${lang_code}-base cifs-utils ${vaapi}"
        local gnome_bloat="yelp* yaru-theme-gnome-shell"
        if ! apt install -y $gnome_pkgs; then
            pressanykey
            return
        fi
        dialog --backtitle "$apptitle" --title "$T_GNOME_BLOAT_TITLE" \
            --yesno "$T_GNOME_BLOAT_MSG\n\n${gnome_bloat}" 0 0
        if [ "$?" = "0" ]; then
            clear
            apt purge -y --ignore-missing $gnome_bloat
            apt autoremove -y
            echo "==> Fertig!"
        fi
    elif [ "$sel" = "kde-plasma-desktop" ]; then
        local kde_pkgs="kde-plasma-desktop plasma-widgets-addons kde-spectacle sddm-theme-breeze ark gwenview kcalc cifs-utils"
        local kde_bloat="plasma-discover plasma-discover-backend-snap plasma-discover-notifier plasma-discover-backend-fwupd plasma-discover-common kwalletmanager partitionmanager khelpcenter plasma-thunderbolt plasma-vault plasma-browser-integration plasma-activities-bin plasma-disks kup-backup kde-inotify-survey budgie-sddm-theme qrca"
        apt install -y $kde_pkgs
        grep -q "GTK_USE_PORTAL" /etc/environment 2>/dev/null || \
            echo "GTK_USE_PORTAL=1" >> /etc/environment
        # X11-Session optional dazu installieren
        dialog --backtitle "$apptitle" --title "$T_KDE_SESSION_TITLE" \
            --yesno "$T_KDE_SESSION_MSG" 0 0
        if [ "$?" = "0" ]; then
            clear
            echo "==> Installiere X11-Session (plasma-session-x11)..."
            apt install -y plasma-session-x11
        fi
        dialog --backtitle "$apptitle" --title "$T_KDE_BLOAT_TITLE" \
            --yesno "$T_KDE_BLOAT_MSG\n\n${kde_bloat}" 0 0
        if [ "$?" = "0" ]; then
            clear
            apt purge -y --ignore-missing $kde_bloat
            apt autoremove -y
            echo "==> Fertig!"
        fi
    elif [ "$sel" = "mate-desktop" ]; then
        local mate_pkgs="mate-session-manager mate-utils engrampa pluma mate-terminal mate-calc mate-system-monitor eom mate-control-center mate-themes mate-media mate-power-manager pipewire-pulse mate-tweak debian-mate-default-settings fonts-noto xdg-desktop-portal-gtk gstreamer1.0-plugins-good gstreamer1.0-plugins-base gstreamer1.0-alsa gstreamer1.0-pulseaudio gstreamer1.0-libav ${vaapi} slick-greeter cifs-utils"
        apt install -y --no-install-recommends mate-panel
        apt install -y $mate_pkgs
        # slick-greeter als Standard-Greeter setzen
        sed -i 's/^#greeter-session=.*/greeter-session=slick-greeter/' /etc/lightdm/lightdm.conf
        grep -q "^greeter-session=" /etc/lightdm/lightdm.conf || \
            sed -i '/^\[Seat:\*\]/a greeter-session=slick-greeter' /etc/lightdm/lightdm.conf
    elif [ "$sel" = "tde-trinity" ]; then
        local lang_code="${locale_val%%_*}"
        local tde_lang="$lang_code"
        [ "$locale_val" = "en_GB" ] && tde_lang="engb"

        echo "==> Füge Trinity Desktop Keyring hinzu..."
        /bin/bash -c "wget -q -O /tmp/trinity-keyring.deb http://mirror.ppa.trinitydesktop.org/trinity/deb/trinity-keyring.deb && dpkg -i /tmp/trinity-keyring.deb"

        echo "==> Füge Trinity Desktop Repository hinzu..."
        cat > /etc/apt/sources.list.d/trinity.list <<EOF
deb http://mirror.ppa.trinitydesktop.org/trinity/deb/trinity-r14.1.x ${UBUNTU_RELEASE} main deps
deb-src http://mirror.ppa.trinitydesktop.org/trinity/deb/trinity-r14.1.x ${UBUNTU_RELEASE} main deps
EOF

        apt update
        echo "==> Installiere TDE Trinity Desktop..."
        apt install -y tdebase-trinity gtk-qt-engine-trinity gtk3-tqt-engine-trinity gstreamer1.0-plugins-good gstreamer1.0-plugins-base gstreamer1.0-alsa gstreamer1.0-pulseaudio gstreamer1.0-libav ${vaapi} pipewire-pulse kmix-trinity kcalc-trinity ark-trinity kolourpaint-trinity kgtk-qt3-trinity cifs-utils
        apt install -y --no-install-recommends gwenview-trinity gwenview-i18n-trinity

        if [ -n "$tde_lang" ] && [ "$tde_lang" != "en" ]; then
            echo "==> Installiere TDE Sprachpaket: tde-i18n-${tde_lang}-trinity..."
            apt install -y "tde-i18n-${tde_lang}-trinity" 2>/dev/null || \
                echo "Hinweis: tde-i18n-${tde_lang}-trinity nicht verfügbar."
        fi

        local tde_bloat="alacritty kregexpeditor-trinity"
        dialog --backtitle "$apptitle" --title "TDE Bloat" \
            --yesno "$T_TDE_BLOAT_MSG\n\n${tde_bloat}" 0 0
        if [ "$?" = "0" ]; then
            clear
            apt purge -y --ignore-missing $tde_bloat
            apt autoremove -y
            echo "==> Fertig!"
        fi
    fi

    pressanykey
}

pkg_i386() {
    clear
    echo "==> Aktiviere i386 Architektur..."
    dpkg --add-architecture i386
    apt update
    echo "==> 32-Bit Support aktiviert!"
    pressanykey
}

# Liefert Zeilen "pci <vendor> <class>" bzw. "usb <vendor> -" aus sysfs
fw_hw_ids() {
    local d
    for d in /sys/bus/pci/devices/*; do
        [ -r "$d/vendor" ] || continue
        echo "pci $(cut -c3- "$d/vendor") $(cut -c3-6 "$d/class")"
    done
    for d in /sys/bus/usb/devices/*; do
        [ -r "$d/idVendor" ] && echo "usb $(cat "$d/idVendor") -"
    done
}

# 0 = Paket wird für die erkannte Hardware benötigt
# Zuordnung nach Paketinhalt (resolute 20260319), PCI-Klasse 03xx = Grafik, 02xx = Netzwerk
fw_pkg_needed() {
    local pkg="$1" hw="$2" cpu="$3"
    case "$pkg" in
        linux-firmware-amd-graphics)      grep -qE '^pci 1002 03' <<<"$hw";;
        linux-firmware-amd-misc)          [ "$cpu" = "AuthenticAMD" ];;
        linux-firmware-intel-graphics)    grep -qE '^pci 8086 03' <<<"$hw";;
        linux-firmware-intel-wireless)    grep -qE '^pci 8086 0280|^usb 8087 ' <<<"$hw";;
        linux-firmware-intel-misc)        [ "$cpu" = "GenuineIntel" ] || grep -qE '^pci 8086 ' <<<"$hw";;
        linux-firmware-nvidia-graphics)   grep -qE '^pci 10de 03' <<<"$hw";;
        linux-firmware-broadcom-wireless) grep -qE '^pci 14e4 |^usb (0a5c|04b4) ' <<<"$hw";;
        linux-firmware-realtek)           grep -qE '^pci 10ec |^usb 0bda ' <<<"$hw";;
        linux-firmware-mediatek)          grep -qE '^pci (14c3|1814) |^usb (0e8d|148f) ' <<<"$hw";;
        linux-firmware-marvell-wireless)  grep -qE '^pci (11ab|1b4b) 02|^usb 1286 ' <<<"$hw";;
        linux-firmware-marvell-prestera)  grep -qE '^pci 11ab 02' <<<"$hw";;
        linux-firmware-qualcomm-wireless) grep -qE '^pci (168c|17cb) |^usb (0cf3|05c6) ' <<<"$hw";;
        linux-firmware-qualcomm-graphics) grep -qE '^pci 17cb 03' <<<"$hw";;
        linux-firmware-qualcomm-misc)     grep -qE '^pci 17cb ' <<<"$hw";;
        linux-firmware-mellanox-spectrum) grep -qE '^pci 15b3 ' <<<"$hw";;
        linux-firmware-netronome)         grep -qE '^pci 19ee ' <<<"$hw";;
        linux-firmware-qlogic)            grep -qE '^pci (1077|4040) ' <<<"$hw";;
        *)                                return 0;;
    esac
}

pkg_firmware() {
    local hw cpu pkg
    hw=$(fw_hw_ids)
    cpu=$(awk -F': ' '/^vendor_id/{print $2; exit}' /proc/cpuinfo)

    local all
    all=$(apt-cache pkgnames linux-firmware- 2>/dev/null \
        | grep -vE '^linux-firmware-minimal$' | sort)
    [ -z "$all" ] && return

    local options=()
    for pkg in $all; do
        if [ "$pkg" = "linux-firmware-misc" ]; then
            options+=("$pkg" "$T_FW_ALWAYS" off)
        elif fw_pkg_needed "$pkg" "$hw" "$cpu"; then
            options+=("$pkg" "$T_FW_DETECTED" off)
        else
            options+=("$pkg" "" on)
        fi
    done

    local sel
    sel=$(dialog --backtitle "$apptitle" --title "$T_FW_TITLE" \
        --cancel-button "$T_BACK" \
        --checklist "$T_FW_TEXT" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    sel=$(echo "$sel" | tr -d '"')

    local keep="" remove="" list=""
    for pkg in $all; do
        if ! echo " $sel " | grep -q " $pkg "; then
            keep="$keep $pkg"
        elif dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null | grep -q "ok installed"; then
            remove="$remove ${pkg}-"
            list="${list}${pkg}"$'\n'
        fi
    done

    if [ -z "$remove" ]; then
        dialog --backtitle "$apptitle" --title "$T_FW_TITLE" --msgbox "$T_FW_NOTHING" 0 0
        return
    fi

    dialog --backtitle "$apptitle" --title "$T_FW_TITLE" \
        --defaultno --yesno "$(printf "$T_FW_CONFIRM" "$list")" 0 0
    [ "$?" != "0" ] && return

    clear
    # linux-firmware-minimal ersetzt das Metapaket (Provides: linux-firmware), Kernel bleibt
    echo "==> apt install linux-firmware-minimal${keep} (${remove# })"
    apt-get install -y --no-install-recommends linux-firmware-minimal $keep $remove
    echo "==> Regeneriere initramfs..."
    update-initramfs -u -k all
    echo ""
    echo "$T_FW_DONE"
    pressanykey
}

firmwaremenu() {
    local nextitem=""
    while true; do
        local options=()
        pkg_available linux-firmware-minimal && options+=("$T_FW_HW" "$T_FW_DESC")
        options+=("$T_KC" "$T_KC_DESC")

        local sel
        sel=$(dialog --backtitle "$apptitle" --title "$T_FW" \
            --cancel-button "$T_BACK" \
            --default-item "$nextitem" \
            --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
        [ "$?" != "0" ] && return

        case $sel in
            "$T_FW_HW") pkg_firmware;   nextitem="$T_KC";;
            "$T_KC")    kernel_cleanup; nextitem="$T_KC";;
        esac
    done
}

# Kernel Cleanup: systemd-Dienst im Zielsystem, der beim Booten alle Kernel
# außer dem neuesten entfernt - aber nur, wenn gerade der neueste läuft.
kernel_cleanup() {
    local unit="/etc/systemd/system/ubfi-kernel-cleanup.service"
    local script="/usr/local/sbin/ubfi-kernel-cleanup"

    if [ -f "$unit" ]; then
        dialog --backtitle "$apptitle" --title "$T_KC" \
            --defaultno --yesno "$T_KC_STATE_ON" 0 0
        [ "$?" != "0" ] && return
        systemctl disable ubfi-kernel-cleanup.service 2>/dev/null
        rm -f "$unit" "$script"
        dialog --backtitle "$apptitle" --title "$T_KC" --msgbox "$T_KC_DISABLED" 0 0
        return
    fi

    dialog --backtitle "$apptitle" --title "$T_KC" --yesno "$T_KC_CONFIRM" 0 0
    [ "$?" != "0" ] && return

    mkdir -p /usr/local/sbin
    cat > "$script" <<'KCEOF'
#!/bin/bash
# ubfi Kernel Cleanup - behält nur den neuesten installierten Kernel
running=$(uname -r)
newest=$(ls /boot/vmlinuz-* 2>/dev/null | sed 's|^/boot/vmlinuz-||' | sort -V | tail -n1)
[ -z "$newest" ] && exit 0
# Nur aufräumen, wenn der neueste Kernel läuft (Fallback-Boot bleibt unangetastet)
[ "$running" != "$newest" ] && exit 0
keep=$(echo "$newest" | grep -oE '^[0-9]+\.[0-9]+\.[0-9]+-[0-9]+')
[ -z "$keep" ] && exit 0
old=$(dpkg-query -W -f='${db:Status-Abbrev} ${Package}\n' 'linux-*' 2>/dev/null \
    | awk '$1 == "ii" || $1 == "rc" {print $2}' \
    | grep -E -- '-[0-9]+\.[0-9]+\.[0-9]+-[0-9]+(-|$)' \
    | grep -vE -- "-${keep//./\\.}(-|$)")
[ -z "$old" ] && exit 0
echo "ubfi-kernel-cleanup: behalte ${keep}, entferne:" $old
DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=600 purge -y $old
KCEOF
    chmod 755 "$script"

    cat > "$unit" <<'KCEOF'
[Unit]
Description=ubfi Kernel Cleanup (nur neuesten Kernel behalten)
After=local-fs.target

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/ubfi-kernel-cleanup

[Install]
WantedBy=multi-user.target
KCEOF

    systemctl enable ubfi-kernel-cleanup.service
    dialog --backtitle "$apptitle" --title "$T_KC" --msgbox "$T_KC_ENABLED" 0 0
}

pkg_bootscreen() {
    clear
    echo "==> Installiere Plymouth..."
    apt install -y plymouth plymouth-themes

    echo "==> Konfiguriere Plymouth Theme (bgrt)..."
    mkdir -p /etc/plymouth
    cat > /etc/plymouth/plymouthd.conf << 'PLEOF'
[Daemon]
Theme=bgrt
ShowDelay=0
DeviceTimeout=8
PLEOF

    echo "==> Setze kernel cmdline für Bootscreen..."
    local plymouth_opts="quiet splash loglevel=0 rd.udev.log_priority=0 vt.global_cursor_default=0"

    if [ -f /etc/default/grub ]; then
        # GRUB (BIOS oder EFI)
        echo "==> GRUB erkannt -> GRUB_CMDLINE_LINUX_DEFAULT setzen..."
        if grep -q '^GRUB_CMDLINE_LINUX_DEFAULT=' /etc/default/grub; then
            sed -i "s|^GRUB_CMDLINE_LINUX_DEFAULT=.*|GRUB_CMDLINE_LINUX_DEFAULT=\"${plymouth_opts}\"|" /etc/default/grub
        else
            echo "GRUB_CMDLINE_LINUX_DEFAULT=\"${plymouth_opts}\"" >> /etc/default/grub
        fi
        update-grub
    else
        # systemd-boot
        echo "==> systemd-boot erkannt -> /etc/kernel/cmdline setzen..."
        mkdir -p /etc/kernel
        local current=""
        [ -f /etc/kernel/cmdline ] && current=$(cat /etc/kernel/cmdline)
        current=$(echo "$current" | sed 's/quiet//g; s/splash//g' | xargs)
        echo "${current} ${plymouth_opts}" | xargs > /etc/kernel/cmdline
    fi

    echo "==> Regeneriere initramfs..."
    update-initramfs -u -k all

    echo "==> Fertig!"
    pressanykey
}

pkg_extras() {
    local options=()
    options+=("vim"              "" off)
    options+=("nano"             "" off)
    options+=("git"              "" off)
    options+=("curl"             "" off)
    options+=("wget"             "" off)
    options+=("htop"             "" off)
    options+=("bash-completion"  "" off)
    options+=("fastfetch"        "" off)
    options+=("openssh-server"   "" off)

    local sel
    sel=$(dialog --backtitle "$apptitle" --title "Extras" \
        --checklist "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    [ -z "$sel" ] && return
    clear
    local pkgs
    pkgs=$(echo "$sel" | tr -d '"')
    apt install -y $pkgs
    pressanykey
}

pkg_programmes() {
    local options=()
    options+=("firefox"          "Firefox (ohne Snap, Mozilla PPA)" on)
    options+=("thunderbird"      "Thunderbird (ohne Snap, Mozilla PPA)" on)
    options+=("chromium"         "Chromium (ohne Snap, xtradeb PPA)" off)
    options+=("google-chrome"    "Google Chrome (Google Repo)" off)
    options+=("google-earth"     "Google Earth Pro (Google Repo)" off)

    local sel
    sel=$(dialog --backtitle "$apptitle" --title "$T_PKG_PROGRAMMES" \
        --checklist "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    [ -z "$sel" ] && return

    clear

    # Mozilla PPA (Firefox / Thunderbird)
    if echo "$sel" | grep -qE "firefox|thunderbird"; then
        echo "==> Installiere software-properties-common..."
        apt install -y software-properties-common
        echo "==> Füge Mozilla PPA hinzu..."
        add-apt-repository -y ppa:mozillateam/ppa

        if echo "$sel" | grep -q "firefox"; then
            echo "==> Setze Firefox Pin..."
            cat > /etc/apt/preferences.d/mozilla-firefox << 'EOF'
Package: *
Pin: release o=LP-PPA-mozillateam
Pin-Priority: 1001

Package: firefox
Pin: version 1:1snap*
Pin-Priority: -1
EOF
            apt install -y firefox
            if [ -d /usr/lib/firefox ] && dialog --backtitle "$apptitle" --yesno "$T_FF_NOVA" 0 0; then
                clear
                echo "==> Deaktiviere Firefox Nova (AutoConfig)..."
                mkdir -p /usr/lib/firefox/defaults/pref
                cat > /usr/lib/firefox/defaults/pref/autoconfig.js << 'EOF'
//
pref("general.config.filename", "mozilla.cfg");
pref("general.config.obscure_value", 0);
EOF
                cat > /usr/lib/firefox/mozilla.cfg << 'EOF'
//
lockPref("browser.nova.enabled", false);
lockPref("browser.newtabpage.activity-stream.nova.enabled", false);
lockPref("browser.aboutaddons.novaThemesPickerEnabled", false);
lockPref("pdfjs.enableNova", false);
EOF
            fi
        fi

        if echo "$sel" | grep -q "thunderbird"; then
            echo "==> Setze Thunderbird Pin..."
            cat > /etc/apt/preferences.d/thunderbird << 'EOF'
Package: *
Pin: release o=LP-PPA-mozillateam
Pin-Priority: 1001

Package: thunderbird
Pin: version 2:1snap*
Pin-Priority: -1
EOF
            apt install -y thunderbird
            local tb_lang="${locale_val%%_*}"
            if [ -n "$tb_lang" ] && [ "$tb_lang" != "en" ]; then
                echo "==> Installiere Thunderbird Language Pack: thunderbird-locale-${tb_lang}..."
                apt install -y "thunderbird-locale-${tb_lang}" 2>/dev/null || \
                    echo "Hinweis: thunderbird-locale-${tb_lang} nicht verfügbar."
            fi
        fi
    fi

    # xtradeb PPA (Chromium); chromium-browser ist bei Ubuntu nur der Snap-Installer
    if echo "$sel" | grep -q "chromium"; then
        echo "==> Installiere software-properties-common..."
        apt install -y software-properties-common
        echo "==> Füge xtradeb PPA hinzu..."
        add-apt-repository -y ppa:xtradeb/apps
        echo "==> Setze Chromium Pin..."
        cat > /etc/apt/preferences.d/chromium << 'EOF'
Package: *
Pin: release o=LP-PPA-xtradeb-apps
Pin-Priority: 100

Package: chromium*
Pin: release o=LP-PPA-xtradeb-apps
Pin-Priority: 1001

Package: chromium-browser
Pin: release *
Pin-Priority: -1
EOF
        apt install -y chromium chromium-l10n
    fi

    # Externe Repos (Chrome, Earth) — einmaliger Bestätigungs-Dialog
    local want_chrome=0 want_earth=0
    echo "$sel" | grep -q "google-chrome" && want_chrome=1
    echo "$sel" | grep -q "google-earth"  && want_earth=1

    if [ "$want_chrome" = "1" ] || [ "$want_earth" = "1" ]; then
        local extrepo_list=""
        [ "$want_chrome"  = "1" ] && extrepo_list="${extrepo_list}- Google Chrome (dl.google.com)\n"
        [ "$want_earth"   = "1" ] && extrepo_list="${extrepo_list}- Google Earth Pro (dl.google.com)\n"

        dialog --backtitle "$apptitle" --title "$T_EXTREPO_TITLE" \
            --yesno "$(printf "$T_EXTREPO_CONFIRM" "$extrepo_list")" 0 0
        if [ "$?" = "0" ]; then
            echo "==> Stelle sicher dass wget verfügbar ist..."
            apt-get install -y wget
            echo "==> Füge Google Signing Key hinzu..."
            /bin/bash -c "wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | tee /etc/apt/trusted.gpg.d/google.asc >/dev/null"
            if [ "$want_chrome" = "1" ]; then
                echo "==> Füge Google Chrome Repo hinzu..."
                echo "deb [arch=amd64] https://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list
                echo "==> Installiere Google Chrome..."
                apt update
                apt install -y google-chrome-stable
            fi
            if [ "$want_earth" = "1" ]; then
                echo "==> Füge Google Earth Pro Repo hinzu..."
                printf "### THIS FILE IS AUTOMATICALLY CONFIGURED ###\n# You may comment out this entry, but any other modifications may be lost.\ndeb [arch=amd64] http://dl.google.com/linux/earth/deb/ stable main\n" > /etc/apt/sources.list.d/google-earth-pro.list
                echo "==> Installiere Google Earth Pro..."
                apt update
                apt install -y xdg-utils google-earth-pro-stable
            fi
        fi
    fi

    pressanykey
}

config_rootpw() {
    clear
    echo "==> Root-Passwort setzen:"
    passwd root
    pressanykey
}

config_user() {
    local result
    result=$(dialog --backtitle "$apptitle" --title "$T_USER_TITLE" \
        --inputbox "$T_USER_INPUT" 0 0 "" 3>&1 1>&2 2>&3)
    [ "$?" != "0" ] && return
    [ -z "$result" ] && return
    username_val="$result"
    clear
    adduser "$username_val"
    usermod -aG sudo "$username_val"
    pressanykey
}

do_update() {
    if curl -sf --max-time 20 -o "$0.new" "$UBFI_RAW_URL" \
        && bash -n "$0.new"; then
        chmod +x "$0.new"
        mv "$0.new" "$0"
        dialog --backtitle "$apptitle" --msgbox "$T_UPDATE_OK" 6 40
        exec "$0"
    else
        rm -f "$0.new"
        dialog --backtitle "$apptitle" --msgbox "$T_UPDATE_FAIL" 6 40
    fi
}

check_update() {
    command -v curl >/dev/null 2>&1 || return
    local remote
    remote=$(curl -sf --max-time 5 "$UBFI_RAW_URL" \
        | grep -m1 '^ubfiversion=' | cut -d'"' -f2)
    [ -z "$remote" ] && return
    if [ "$remote" != "$ubfiversion" ]; then
        dialog --backtitle "$apptitle" --yesno \
            "$(printf "$T_UPDATE_AVAIL" "$remote" "$ubfiversion")" 8 50 \
            && do_update
    fi
}

mainmenu() {
    local nextitem="$T_LANGUAGE"
    while true; do
        local options=()
        options+=("$T_LANGUAGE"  "$T_LANGUAGE_DESC")
        options+=("$T_CONFIG"    "$T_CONFIG_DESC")
        options+=("Software"     "$T_SOFTWARE_DESC")
        options+=("$T_FINISHING" "$T_FINISHING_DESC")
        options+=("$T_UBFI_RESTART" "$T_UBFI_RESTART_DESC")

        local sel
        sel=$(dialog --backtitle "$apptitle" --title "$T_MAINMENU" \
            --cancel-button "$T_QUIT" \
            --default-item "$nextitem" \
            --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
        [ "$?" != "0" ] && { clear; exit 0; }

        case $sel in
            "$T_LANGUAGE") select_language; set_language; nextitem="$T_CONFIG";;
            "$T_CONFIG")   configmenu;      nextitem="Software";;
            "Software")    softwaremenu;    nextitem="$T_FINISHING";;
            "$T_FINISHING") finishingmenu;  nextitem="$T_FINISHING";;
            "$T_UBFI_RESTART") clear; exec "$0";;
        esac
    done
}

configmenu() {
    local nextitem="$T_HOSTNAME"
    while true; do
        local options=()
        options+=("$T_HOSTNAME"       "$T_HOSTNAME_DESC")
        options+=("$T_LOCALE"         "$T_LOCALE_DESC")
        options+=("$T_TIMEZONE"       "$T_TIMEZONE_DESC")
        options+=("$T_PKG_BOOTSCREEN" "$T_PKG_BOOTSCREEN_DESC")
        options+=("$T_PKG_I386"       "$T_PKG_I386_DESC")
        options+=("$T_FW"             "$T_FW_MENU_DESC")

        local sel
        sel=$(dialog --backtitle "$apptitle" --title "$T_CONFIG_TITLE" \
            --cancel-button "$T_BACK" \
            --default-item "$nextitem" \
            --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
        [ "$?" != "0" ] && break

        case $sel in
            "$T_HOSTNAME")       config_hostname;  nextitem="$T_LOCALE";;
            "$T_LOCALE")         config_locale;    nextitem="$T_TIMEZONE";;
            "$T_TIMEZONE")       config_timezone;  nextitem="$T_PKG_BOOTSCREEN";;
            "$T_PKG_BOOTSCREEN") pkg_bootscreen;   nextitem="$T_PKG_I386";;
            "$T_PKG_I386")       pkg_i386;         nextitem="$T_PKG_I386";;
            "$T_FW")             firmwaremenu;     nextitem="$T_FW";;
        esac
    done
}

finishingmenu() {
    local nextitem="$T_ROOTPW"
    while true; do
        local options=()
        options+=("$T_ROOTPW" "")
        options+=("$T_USER"   "$T_USER_DESC")

        local sel
        sel=$(dialog --backtitle "$apptitle" --title "$T_FINISHING_TITLE" \
            --cancel-button "$T_BACK" \
            --default-item "$nextitem" \
            --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
        [ "$?" != "0" ] && break

        case $sel in
            "$T_ROOTPW") config_rootpw; nextitem="$T_USER";;
            "$T_USER")   config_user;   nextitem="$T_USER";;
        esac
    done
}

softwaremenu() {
    local nextitem="$T_PKG_DESKTOP"
    while true; do
        local options=()
        options+=("$T_PKG_DESKTOP"     "$T_PKG_DESKTOP_DESC")
        options+=("$T_PKG_PROGRAMMES"  "$T_PKG_PROGRAMMES_DESC")
        options+=("$T_PKG_EXTRAS"      "$T_PKG_EXTRAS_DESC")

        local sel
        sel=$(dialog --backtitle "$apptitle" --title "Software" \
            --cancel-button "$T_BACK" \
            --default-item "$nextitem" \
            --menu "" 0 0 0 "${options[@]}" 3>&1 1>&2 2>&3)
        [ "$?" != "0" ] && return

        case $sel in
            "$T_PKG_DESKTOP")    pkg_desktop;    nextitem="$T_PKG_PROGRAMMES";;
            "$T_PKG_PROGRAMMES") pkg_programmes; nextitem="$T_PKG_EXTRAS";;
            "$T_PKG_EXTRAS")     pkg_extras;     nextitem="$T_PKG_DESKTOP";;
        esac
    done
}

hostname_val="$(hostname)"
username_val=""
timezone_val="Europe/Berlin"
locale_val="de_DE"

UBFI_RAW_URL="https://raw.githubusercontent.com/Gravarty/ubfi-iso/main/ubfi-live.sh"

echo "Initialisiere ubfi-live, bitte warten..."
if ! command -v dialog >/dev/null 2>&1; then
    apt-get update -qq
    apt-get install -y dialog
fi

# Standardsprache setzen (wird im Hauptmenü änderbar)
set_language

clear
check_update
clear
mainmenu
