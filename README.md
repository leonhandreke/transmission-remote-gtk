# transmission-remote-gtk

A GTK 4 client for controlling a [Transmission](https://transmissionbt.com) daemon
remotely over its RPC protocol, for Linux and macOS. It needs Transmission 4.1 or later
(JSON-RPC 2.0) and is written in Rust with [gtk4-rs](https://gtk-rs.org) and libsoup.

![Main window with torrents, filters and details](docs/screenshots/main.png)

## Install on macOS with Homebrew

This repository is a Homebrew tap. Its formula
([`Formula/transmission-remote-gtk.rb`](Formula/transmission-remote-gtk.rb)) builds the
latest release on your Mac. The build is ad-hoc signed and never quarantined, so it
opens without a Developer ID.

```sh
brew tap leonhandreke/transmission-remote-gtk https://github.com/leonhandreke/transmission-remote-gtk
brew trust leonhandreke/transmission-remote-gtk   # Homebrew loads formulae only from trusted taps
brew install leonhandreke/transmission-remote-gtk/transmission-remote-gtk
ln -sf "$(brew --prefix)/opt/transmission-remote-gtk/Transmission Remote.app" /Applications/   # optional
```

The link lets you start it from the Finder and open `.torrent` files with it. Update with
`brew upgrade leonhandreke/transmission-remote-gtk/transmission-remote-gtk`, or install
`main` with `--HEAD`.

## Build on Linux

Needs GTK 4.12 or later, libsoup 3, gettext, Rust 1.92 or later, meson 0.60 or later and
blueprint-compiler 0.16 or later (meson fetches it if it's missing). On Debian or Ubuntu:

```sh
sudo apt install libgtk-4-dev libsoup-3.0-dev gettext cargo meson blueprint-compiler
meson setup build
meson compile -C build
sudo meson install -C build
```

If your distribution's meson or Rust is too old, use `pip install meson` and
[rustup](https://rustup.rs). `appstreamcli`, `desktop-file-validate` and `rst2man` are
used when present.

## Build on macOS

```sh
brew install meson rust blueprint-compiler gtk4 libsoup gettext librsvg adwaita-icon-theme glib-networking
meson setup build
meson compile -C build
```

This also makes `build/Transmission Remote.app`, which runs the build's executable with
Homebrew's libraries (turn it off with `-Dmacos_bundle=disabled`). For a self-contained
bundle and a disk image that don't need Homebrew:

```sh
meson compile -C build macos-bundle   # build/macos-dist/Transmission Remote.app
meson compile -C build macos-dmg      # build/macos-dist/transmission-remote-gtk-<version>-macos-<arch>.dmg
```

It runs on the macOS version it was built on and newer. It's only ad-hoc signed, so after a
download macOS blocks it the first time; allow it in System Settings, Privacy & Security.

## Develop

`cargo build`, `cargo run` and `cargo test` work on their own: the translations go into
cargo's build directory and GTK's data comes from its prefix. `meson devenv -C build`
gives a shell with meson's configuration for cargo.

## License

GPL-2.0-or-later, see [`COPYING`](COPYING). This is a fork of
[transmission-remote-gtk/transmission-remote-gtk](https://github.com/transmission-remote-gtk/transmission-remote-gtk),
ported to GTK 4 and Rust.
