# KARURA Homebrew tap

Install [OpenCIA](https://github.com/KARURA-project/OpenCIA) from source on macOS.
Homebrew installs CMake and OpenCV as dependencies.

macOS で OpenCIA をソースからインストールします。CMake と OpenCV は Homebrew が導入します。

```sh
brew install karura-project/tap/opencia
opencia_cli version
brew test karura-project/tap/opencia
```

To remove OpenCIA / アンインストール

```sh
brew uninstall opencia
brew untap karura-project/tap
```
