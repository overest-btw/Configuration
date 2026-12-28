# NixOS(with flakes) + Umbriel + Noctalia

just my configuration

## Demo

![](./demo/browser.png)
![](./demo/code.png)
![](./demo/overview.png)
![](./demo/fastfetch.png)
![](./demo/obsidian.png)
![](./demo/telegram.png)

## Tree

```
.
├── configuration.nix
├── demo
│   ├── browser.png
│   ├── code.png
│   ├── fastfetch.png
│   ├── obsidian.png
│   ├── overview.png
│   └── telegram.png
├── desktop.nix
├── dotfiles
│   └── install.sh
├── extras
│   ├── helium
│   │   ├── extensions
│   │   │   └── tampermonkey
│   │   │       └── font-changer.js
│   │   └── themes
│   │       └── ayu-mirage
│   │           ├── Cached Theme.pak
│   │           └── manifest.json
│   └── telegram
│       └── themes
│           └── Ayu-Mirage.tdesktop-theme
├── flake.lock
├── flake.nix
├── hardware-configuration.nix
├── packages.nix
└── README.MD
```

## Get start

```git clone this_repo_url```

```nix flake update --flake path```

```sudo nixos-rebuild switch --flake path#username```

```chmod +x path/dotfile/install.sh```
```./path/dotfile/install.sh```