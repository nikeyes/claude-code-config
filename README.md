# Claude Code Config

My Claude Code setup. This repo is the source of truth: `uninstall.sh` wipes everything, `install.sh` puts back only what lives here.

- `CLAUDE.md`: global rules
- `settings-personal.json`: settings, permissions, hooks, plugins
- `statusline.sh`: status line (tests: `./statusline-test.sh`)
- `switch-claude-config.sh`: switch between `personal` and `company` profiles
- `herdr-config.toml`: [Herdr](https://herdr.dev) config (Herdr, its Claude hook and skill are installed too)

Plugins: [stepwise-dev](https://github.com/nikeyes/stepwise-dev) and a few from `claude-plugins-official`.

## Usage

Requires GNU cp (`gcp` on macOS) and `jq`. Run from a regular terminal, not inside Claude Code:

```bash
./uninstall.sh && ./install.sh
~/.claude/switch-claude-config.sh personal
```
