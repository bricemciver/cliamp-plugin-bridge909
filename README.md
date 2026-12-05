# cliamp-plugin-bridge909

[![Lint](https://github.com/bricemciver/cliamp-plugin-bridge909/actions/workflows/lint.yml/badge.svg)](https://github.com/bricemciver/cliamp-plugin-bridge909/actions/workflows/lint.yml)
[![Release](https://img.shields.io/github/v/release/bricemciver/cliamp-plugin-bridge909)](https://github.com/bricemciver/cliamp-plugin-bridge909/releases)
[![cliamp](https://img.shields.io/badge/cliamp-%E2%89%A5%20v2.5.0-blue)](https://github.com/bjarneo/cliamp)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

A plugin for [cliamp](https://github.com/bjarneo/cliamp) that shows the current song while you listen to [KTBG - Bridge 90.9](https://bridge909.org/).

The Bridge 90.9 stream does not carry song titles. This plugin gets them from the station's playlist API and shows them in the player.

## Requirements

- cliamp **v2.5.0 or later** to show the song as the stream title.
- Older cliamp versions still work, but they show the song as a short status message instead.

## Install

```sh
cliamp plugins install bricemciver/cliamp-plugin-bridge909
```

To install a specific release:

```sh
cliamp plugins install bricemciver/cliamp-plugin-bridge909@v1.1.0
```

Or install by hand:

```sh
cp bridge909.lua ~/.config/cliamp/plugins/
```

cliamp asks you to approve the plugin when you install it.

### Permissions

The plugin declares the `control` permission, which cliamp requires for `cliamp.player.set_stream_title`. The plugin uses it only to set the stream title. It also makes HTTPS requests to `bridge909.org`.

If you upgrade from v1.0.0, cliamp asks you to approve the plugin again because it now declares a permission.

## Usage

Play the Bridge 90.9 stream in cliamp. You can find it with the radio browser (press `R` and search for "The Bridge"), or you can play the stream URL directly:

```sh
cliamp https://live.amperwave.net/manifest/publictv19-ktbgfmaac-hlsc1.m3u8
```

The plugin turns on when the stream path contains `bridge909` or `ktbgfm`, so it also works with your saved favorites. When you switch to something else, it stops.

## How it works

While a Bridge 90.9 stream plays, the plugin polls `https://bridge909.org/api/playlist` every 30 seconds. It sets the most recent song as the stream title with `cliamp.player.set_stream_title`, so the song shows in the player as ICY metadata would.

cliamp clears a plugin's stream title when a new track starts or playback stops. The plugin sets it again in both cases.

On cliamp versions older than v2.5.0, `set_stream_title` does not exist. The plugin checks for the function and falls back to showing the song with `cliamp.message`.

## Troubleshooting

- **No song shows up:** run `cliamp plugins list` and check that `bridge909` is loaded and trusted.
- **Logs:** the plugin writes to `~/.config/cliamp/plugins.log`. Look for lines tagged `[bridge909]`.
- **"stream title" warning in `cliamp.log`:** the stream you are playing already sends its own song titles, so cliamp ignores the plugin's title. This is expected.

If the problem persists, [open an issue](https://github.com/bricemciver/cliamp-plugin-bridge909/issues/new/choose) and include your cliamp version and the logs.

## Development

The plugin is a single Lua file. CI lints it with [luacheck](https://github.com/lunarmodules/luacheck):

```sh
luacheck .
```

See [CHANGELOG.md](CHANGELOG.md) for release history.

## Uninstall

```sh
cliamp plugins remove bridge909
```

## License

[MIT](LICENSE)
