# blessh.org

The website of [blessh](https://github.com/lomalkin/blessh): SSH over Bluetooth Low Energy.

One static page, written by hand: `index.html` and `style.css`, no build step. Open `index.html` in a browser to see it.

`install.sh` is served at https://blessh.org/install.sh. It only chooses how
to install: Homebrew on macOS, the install script of the latest blessh
release on Debian, Ubuntu and Raspberry Pi OS. Check it with
`shellcheck -s sh install.sh`.

`assets/obtainium-badge.png` comes from
[Obtainium](https://github.com/ImranR98/Obtainium) (GPL-3.0), unchanged.
`assets/qr-android.svg` encodes `https://blessh.org/#android`
(`qrencode -t SVG -l M -m 2 --svg-path`).
