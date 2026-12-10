# My Setup

- **Terminal:** Ghostty (`IBM Plex Mono Medium`, size `16`)
- **Shell:** ZSH + `zsh-completions`, `zsh-autosuggestions`, `zsh-syntax-highlighting`
- **Editor:** Neovim + NvChad (`bearded-arc` theme, `:TSInstall cpp`)
- **File Manager:** Yazi

## Files

- `zshrc` → `~/.zshrc`
- `init.lua` → `~/.config/nvim/init.lua`
- `ghostty.conf` → `~/.config/ghostty/config`

## Quick Setup

```sh
cp zshrc ~/.zshrc
mkdir -p ~/.config/ghostty ~/.config/nvim
cp ghostty.conf ~/.config/ghostty/config
cp init.lua ~/.config/nvim/init.lua

brew install zsh-completions zsh-autosuggestions zsh-syntax-highlighting
```
