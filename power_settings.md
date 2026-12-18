# Power settings

# Preqs

- Install `amd-ucode` for microcode updates

# Utils

## power-profiles-daemon

Recommended by Framework/AMD*

```bash
sudo pacman -S power-profiles-daemon
sudo systemctl enable --now power-profiles-daemon
```

Switch profile:
```bash
powerprofilesctl set power-saver|balanced|performance
```

Waybar: add the `power-profiles-daemon` module (click to cycle).

## Battery charge limit

```bash
fwbatlimit 80
```
