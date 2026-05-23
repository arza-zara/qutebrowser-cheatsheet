# [qutebrowser](https://github.com/qutebrowser/qutebrowser) shortkey cheatsheet generator

[![cheatsheet](qutebrowser_colemak.png)](qutebrowser_colemak.png)

## Usage

```sh
./genlayout.pl /usr/include/X11/keysymdef.h > keys.tsv
ln -sr ../qutebrowser/config/configdata.yml
typst compile cheatsheet.typ
```

## Copyright

🅮 Public domain
