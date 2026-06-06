# Omarchy Dotfiles

Personal backup of my Omarchy configuration.

## Included

* Hyprland
* Waybar
* Kitty
* Fastfetch

## Backup Workflow

After making important changes:

```bash
git add .
git commit -m "Describe changes"
git push
```

For major milestones:

```bash
git tag v1.x
git push origin v1.x
```

## Restore After Fresh Install

Clone the repository:

```bash
git clone git@github.com:TheMayukhG/omarchy-dotfiles.git
cd omarchy-dotfiles
```

Copy configurations back:

```bash
cp -r hypr ~/.config/
cp -r waybar ~/.config/
cp -r kitty ~/.config/
cp -r fastfetch ~/.config/
```

Reload Hyprland:

```bash
hyprctl reload
```

## Versions

Use tags to mark stable milestones.

Example:

* v1.0 Initial Omarchy setup
* v1.1 Focus mode
* v1.2 Custom Waybar
* v1.3 Arrow layer
