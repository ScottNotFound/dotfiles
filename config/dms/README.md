# DMS profiles

`hypr/machine.lua` selects `hippocamp` on the laptop and `workstation`
elsewhere. On Hyprland startup, `hypr/start-dms` waits for the UWSM
graphical session, links `~/.config/dms` to that profile, then starts the
packaged `dms.service`. DMS writes changes directly into the selected
directory. The workstation snapshot has no `monitors.json` because
`master` had none. Check DMS migrations after first launch.

## Rollout (per machine)

1. Back up the existing DMS config **including symlink contents** outside
   the repo before updating. Confirm this DMS version uses `~/.config/dms`
   and that `~/.config/hypr` links to this checkout's `config/hypr`.
2. With the new files deployed, run `systemctl --user disable dms.service`
   (without `--now`) to remove automatic startup for future sessions.
   Keep the service installed and unmasked. No Zsh changes are needed.
3. Log out and back in via UWSM. The helper recognizes the previous
   `config/DankMaterialShell` symlink in the same checkout. For a real
   directory or unrelated link, move it aside manually while DMS is stopped.
4. Verify `readlink -f ~/.config/dms`, `systemctl --user status dms.service`,
   `hyprctl configerrors`, monitor layout, bars and workspace shortcuts.

For rollback, stop DMS, restore the prior checkout and config link from
backup, then run `systemctl --user enable --now dms.service`.
