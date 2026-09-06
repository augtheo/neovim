# Neovim Configuration

This is my personal Neovim configuration—my fifth (and hopefully final) iteration.
It is built using [nix-wrapper-modules](https://birdeehub.github.io/nix-wrapper-modules/wrapperModules/neovim.html) by BirdeeHub.

## Usage

To try out this configuration, run:

```bash
nix run github:augtheo/neovim
```

## Development

All tooling is provided by the flake's dev shell, which [direnv](https://direnv.net) loads
automatically via `.envrc`:

```bash
nix develop        # or: direnv allow
pre-commit install
```

After that, `pre-commit` runs on every commit:

- Lua: [stylua](https://github.com/JohnnyMorganz/StyLua) (format), [selene](https://github.com/Kampfkarren/selene) (lint)
- Nix: [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt) (format), [deadnix](https://github.com/astro/deadnix) + [statix](https://github.com/nerdypepper/statix) (lint)
- TOML: [taplo](https://github.com/tamasfe/taplo) (format)
- Markdown: [markdownlint](https://github.com/DavidAnson/markdownlint)
- plus hygiene checks (trailing whitespace, EOF fixes, large files, merge conflicts, yaml/toml/json validity)
