<div align="center">

# ✨ fastfetch_custom_logo

### Your image. Your terminal. Your vibe.

Add a personal touch to your Fastfetch display with a PNG of your choice.

[![Fastfetch](https://img.shields.io/badge/MADE%20FOR-Fastfetch-2ea44f?style=for-the-badge&logo=fastfetch&logoColor=white)](https://github.com/fastfetch-cli/fastfetch)
[![PNG](https://img.shields.io/badge/IMAGE-PNG-3978c5?style=for-the-badge)](#quick-start)

**[🚀 Quick start](#quick-start)　·　[✨ Features](#features)　·　[❓ FAQ](#faq)**

</div>

---

## 🚀 Quick start

|  | Do this |
|---|---|
| **① Add your image** | Put exactly **one `.png` image** in this project folder. |
| **② Run setup** | Open a terminal in this folder and run the command below. |

```bash
./setup.sh
```

That's it! Run `fastfetch` to see your custom logo.

> [!IMPORTANT]
> This setup is **only for Fastfetch**. It does not configure Neofetch or other system-information tools.

## ✨ Features

- 🖼️ Uses your own PNG image
- ⚙️ Sets up Fastfetch's logo configuration for you
- 🐱 Uses Fastfetch's Kitty graphics renderer

## ❓ FAQ

<details>
<summary><strong>What do I need?</strong></summary>

Fastfetch must be installed. To display the image, your terminal must support Kitty graphics.

</details>

<details>
<summary><strong>Where does the setup put my image?</strong></summary>

It moves the PNG to <code>~/fastfetch_logo/logo.png</code> and writes Fastfetch's configuration to <code>~/.config/fastfetch/config.jsonc</code>.

</details>

<details>
<summary><strong>Can I use a JPG or multiple images?</strong></summary>

No—add exactly one PNG image before running the setup.

</details>

---

<div align="center">

Made for people who like their terminal a little more personal ✨

</div>
