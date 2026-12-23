#!/bin/bash
source "$(dirname "$0")/.cod4env"

# Cleanup
cd "$MOD"
rm -fv _images.iwd
rm -fv _sounds.iwd
rm -fv _weapons.iwd

# SR
cd "$SR/assets"
7z a -r -tzip "$MOD/_images.iwd" "images/*"
7z a -r -tzip "$MOD/_sounds.iwd" "sound/*"
7z a -r -tzip "$MOD/_weapons.iwd" "weapons/*"

# IWDs
cd "$MOD/assets"
7z a -r -tzip "$MOD/_images.iwd" "images/*"
7z a -r -tzip "$MOD/_sounds.iwd" "sound/*"
7z a -r -tzip "$MOD/_weapons.iwd" "weapons/*"

# The inventory of the other mods and copies of stock sounds: nothing here uses them
7z d "$MOD/_images.iwd" "images/iz_*" "images/~iz_*" "images/inv_*" "images/fxt_*" "images/mm_*" "images/~mm_*" "images/spray*"
7z d "$MOD/_sounds.iwd" "sound/iz_*" "sound/inventory"
cd "$MOD/scripts"
