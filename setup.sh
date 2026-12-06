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
