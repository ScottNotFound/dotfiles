# Rem Terminal

Plymouth disk unlock theme for the Arch laptop. Keep the 14-frame GIF
separately. The build uses `~/Downloads/sumi.rembestgirl/contents/splash/images/rem.gif`
by default, or takes a GIF path as its first argument. Requires `imagemagick`,
`noto-fonts` and `plymouth`.

## Restore

Run from this directory. The build prints a temporary directory and makes
no system changes. Inspect the PNGs there before installing.

```bash
out=$(bash build.sh /path/to/rem.gif)
```

On this laptop, with Plymouth already working:

```bash
sudo install -Dm644 -t /usr/share/plymouth/themes/rem-terminal "${out:?}"/*
sudo plymouth-set-default-theme rem-terminal
sudo mkinitcpio -k /boot/vmlinuz-linux -c /etc/mkinitcpio.conf \
    -g /boot/initramfs-linux.img -U /efi/EFI/Linux/arch-linux.efi
sudo sbctl verify
```

The default image uses `splash` on the kernel command line, the `sbctl`
signing hook, and these `/etc/mkinitcpio.conf` settings:

```bash
MODULES=(i915)
HOOKS=(base systemd autodetect microcode modconf kms keyboard sd-vconsole plymouth block sd-encrypt lvm2 filesystems fsck)
```

The fallback image omits Plymouth. Hold Space at boot and choose the
fallback entry for a text prompt. To restore Spinner, run
`sudo plymouth-set-default-theme spinner` and repeat the build and
signature verification commands above.
