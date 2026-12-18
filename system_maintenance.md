# System maintenance

Clean pacman cache weekly (`pacman-contrib`):
```bash
sudo systemctl enable --now paccache.timer
sudo paccache -rk2
```

Kill runaway processes on low memory:
```bash
sudo systemctl enable --now systemd-oomd
```
