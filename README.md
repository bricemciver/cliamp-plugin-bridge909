# cliamp-plugin-bridge909

A plugin for [cliamp](https://github.com/bjarneo/cliamp) that shows song info when listening to KTBG - Bridge 90.9.

## Install

```sh
cliamp plugins install bricemciver/cliamp-plugin-bridge909
```

Or manually:

```sh
cp bridge909.lua ~/.config/cliamp/plugins/
```

## Usage

Start cliamp

## How it works

The plugin polls `https://bridge909.org/api/playlist` every 30 seconds and sets the current song as the stream title with `cliamp.player.set_stream_title`, so it shows in the player like regular ICY metadata. It only polls while a Bridge 90.9 stream is detected in the track path.

The plugin declares the `control` permission, which `set_stream_title` requires. On cliamp versions older than v2.5.0, where that function does not exist, it falls back to showing the song as a transient `cliamp.message`.

## Uninstall

```sh
cliamp plugins remove bridge909
```

## License

MIT
