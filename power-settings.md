# Power settings

For AMD Ryzen AI 300 series

# Preq 

- Install `amd-ucode` for microcode updates

# Utils

## TLP
- Install: `tlp`
- `sudo systemctl tlp enable`
- `sudo systemctl tlp start`
- Install: `tlp-rdw`
- `sudo systemctl enable NetworkManager-dispatcher.service`
- mask:
```bash
[smavl@gok:~]$ systemctl mask systemd-rfkill.service systemd-rfkill.socket
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-unit-files ====
Authentication is required to manage system service or unit files.
Authenticating as: smavl
Password:
==== AUTHENTICATION COMPLETE ====
Created symlink '/etc/systemd/system/systemd-rfkill.service' → '/dev/null'.
Created symlink '/etc/systemd/system/systemd-rfkill.socket' → '/dev/null'.
```
