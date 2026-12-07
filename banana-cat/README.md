# banana-cat

A standalone Roblox Luau script selector with a dark obsidian and warm gold Banana-Cat-style menu. The draggable window offers two choices:

- **Tiếng Việt** — fetches `main.lua` from `duczsitink/Vinh-Yeager`.
- **English** — fetches `Free3nn.lua` from `xinchaotoilahuy/Real_VNTK` after the game and `PlayerGui` are ready.

## Use

Run `main.lua` in an environment that supports the requested Roblox APIs (`game:HttpGet` and `loadstring`). The language buttons fetch the current remote source and execute it when clicked.

## Safety note

Remote code can change at any time. Review each source repository and its script before running it, and only use scripts you trust. These APIs are not available to ordinary Roblox LocalScripts; follow Roblox's rules and the rules of any game you play.
