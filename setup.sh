#!/usr/bin/env bash
# Copyright (C) 2026 Rajdip Ghosh
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.


echo "Start..."
file=$(find ./ -type f -iname "*.png")
if [[ -z "$file" ]]; then
echo "pls add the png file"
else
config_path=~/.config/fastfetch
img_path=~/fastfetch_logo
  if [[ -d "$config_path" && -d "$img_path" ]]; then
  echo "skipping part"  
  else
    mkdir ~/.config/fastfetch
    touch ~/.config/fastfetch/config.jsonc
    mkdir ~/fastfetch_logo

  fi

  mv "$file" ~/fastfetch_logo/logo.png

 echo '
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json",
  "logo": {
    "type": "kitty",
    "source": "~/fastfetch_logo/logo.png",
    "width": 30,
    "padding": {
      "top": 1,
      "right": 4
    }
  },
  "modules": [
    "title",
    "separator",
    "os",
    "bios",
    "chassis",
    "host",
    "kernel",
    "uptime",
    "packages",
    "shell",
    "display",
    "de",
    "wm",
    "terminal",
    "cpu",
    "gpu",
    "memory",
    "disk",
    "battery",
    {
      "type": "localip",
      "showIpv6": false,
      "showLoop": false
    },
    "break",
    "colors"
  ]
}
 '|sudo tee ~/.config/fastfetch/config.jsonc

fi
