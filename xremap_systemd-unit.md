```bash
lsmod | grep uinput
```

if loaded, proceed

```bash
# Give users from group "input" acces to uinput
echo 'KERNEL=="uinput", GROUP="input", TAG+="uaccess"' | sudo tee /etc/udev/rules.d/99-input.rules
# Adding user
sudo gpasswd -a $USER input
# Apply changes (might avoid a reboot)
sudo udevadm control --reload-rules && sudo udevadm trigger
```

Try without reboot:


```bash
systemctl --user enable xremap.service
systemctl --user start xremap.service
```

verify with `systemctl --user start xremap.service` 

otherwise do reboot
