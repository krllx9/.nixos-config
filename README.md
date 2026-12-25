These aren’t dotfiles. This is just my machine backup!
```bash
cd ~
git clone https://github.com/krllx9/.nixos-config
cp /etc/nixos/hardware-configuration.nix ~/.nixos-config/nixos/hardware-configuration.nix
sudo nixos-rebuild boot --flake .nixos-config
reboot
```
