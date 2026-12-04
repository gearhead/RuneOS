#!/bin/bash
#
# git pull first, then:
#
# install wsdd for windows 10 and 11 samba discovery and remove depreciated wireless-tools
{
 apt install wsdd2 -y
 apt purge wireless-tools -y
}
#
# purge large packages clean up the package installations and database
{
 apt purge chromium-l10n firmware-atheros firmware-nvidia-graphics firmware-intel-graphics -y
 apt install --fix-broken -y ; apt autoremove -y --purge ; apt autoclean
}
#
# remove documentation to save space
find /usr/share/doc -type f -name *.gz -delete
#
# remove two coniguration files, these are replaced later in the script by files with different names and changed content
rm /etc/NetworkManager/conf.d/100-disable-wifi-mac-randomization.conf
rm /etc/sysctl.d/redis.conf
#
# copy the new and changed configuration and system files
cp /srv/http/app/config/defaults/app/config/defaults/boot/wifi/readme /boot/firmware/wifi/readme
mkdir -p /etc/NetworkManager/conf.d
cp /srv/http/app/config/defaults/etc/NetworkManager/conf.d/99-disable-ifupdown.conf /etc/NetworkManager/conf.d/99-disable-ifupdown.conf
cp /srv/http/app/config/defaults/etc/NetworkManager/conf.d/99-disable-wifi-mac-randomization.conf /etc/NetworkManager/conf.d/99-disable-wifi-mac-randomization.conf
cp /srv/http/app/config/defaults/etc/NetworkManager/conf.d/99-preserve-spoofed-nics.conf /etc/NetworkManager/conf.d/99-preserve-spoofed-nics.conf
cp /srv/http/app/config/defaults/etc/NetworkManager/dispatcher.d/99-dnssec /etc/NetworkManager/dispatcher.d/99-dnssec
cp /srv/http/app/config/defaults/etc/nginx/nginx.conf /etc/nginx/nginx.conf
cp /srv/http/app/config/defaults/etc/samba/* /etc/samba/
cp /srv/http/app/config/defaults/etc/shairport-sync.conf /etc/shairport-sync.conf
cp /srv/http/app/config/defaults/etc/shairport-sync.conf.bookworm /etc/shairport-sync.conf.bookworm
cp /srv/http/app/config/defaults/etc/shairport-sync.conf.trixie /etc/shairport-sync.conf.trixie
cp /srv/http/app/config/defaults/etc/shairport-sync.conf.trixie.V5 /etc/shairport-sync.conf.trixie.V5
mkdir -p /etc/sysctl.d
cp /srv/http/app/config/defaults/etc/sysctl.d/99-runeaudio-mptcp.conf /etc/sysctl.d/99-runeaudio-mptcp.conf
cp /srv/http/app/config/defaults/etc/sysctl.d/99-runeaudio-redis.conf /etc/sysctl.d/99-runeaudio-redis.conf
cp /srv/http/app/config/defaults/etc/systemd/resolved.conf /etc/systemd/resolved.conf
cp /srv/http/app/config/defaults/etc/systemd/system/cmd_async_queue.service /etc/systemd/system/cmd_async_queue.service
mkdir -p /etc/systemd/system/devmon.service.d
cp /srv/http/app/config/defaults/etc/systemd/system/devmon.service.d/override.conf /etc/systemd/system/devmon.service.d/override.conf
cp /srv/http/app/config/defaults/etc/systemd/system/mpdversion.service /etc/systemd/system/mpdversion.service
cp /srv/http/app/config/defaults/etc/systemd/system/rune_MPDEM_wrk.service /etc/systemd/system/rune_MPDEM_wrk.service
cp /srv/http/app/config/defaults/etc/systemd/system/rune_PL_wrk.service /etc/systemd/system/rune_PL_wrk.service
cp /srv/http/app/config/defaults/etc/systemd/system/rune_SDM_wrk.service /etc/systemd/system/rune_SDM_wrk.service
cp /srv/http/app/config/defaults/etc/systemd/system/rune_shutdown.service /etc/systemd/system/rune_shutdown.service
cp /srv/http/app/config/defaults/etc/systemd/system/rune_SSM_wrk.service /etc/systemd/system/rune_SSM_wrk.service
cp /srv/http/app/config/defaults/etc/systemd/system/rune_SY_wrk.service /etc/systemd/system/rune_SY_wrk.service
cp /srv/http/app/config/defaults/etc/systemd/system/samba_pre_symlinks.service /etc/systemd/system/samba_pre_symlinks.service
mkdir -p /etc/systemd/system/smbd.service.d
cp /srv/http/app/config/defaults/etc/systemd/system/smbd.service.d/override.conf /etc/systemd/system/smbd.service.d/override.conf
mkdir -p /etc/systemd/system/wsdd2.service.d
cp /srv/http/app/config/defaults/etc/systemd/system/wsdd2.service.d/override.conf /etc/systemd/system/wsdd2.service.d/override.conf
cp /srv/http/app/config/defaults/etc/tmpfiles.d/NetworkManager.conf /etc/tmpfiles.d/NetworkManager.conf
cp /srv/http/app/config/defaults/etc/udevil/udevil.conf /etc/udevil/udevil.conf
#
# fix privilages and reload systemd
chmod +x /srv/http/command/convert_dos_files_to_unix_script.sh
/srv/http/command/convert_dos_files_to_unix_script.sh
systemctl daemon-reload
#
# create a symlink for use of systemd resolve in combination with networkmanager
ln -sf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
#
# run the networkmanager update script, this will reboot!!!
/srv/http/command/NetworkManager_update.sh
#
# end of script
