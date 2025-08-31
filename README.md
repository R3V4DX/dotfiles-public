# My dotfiles
To install run:
```sh
dot_dir=$HOME/.dotfiles # Or your custom location
git clone https://github.com/R3V4DX/dotfiles "$dotdir"
cd "$dotdir"
stow -d "$dotdir" --no-folding /*
```
