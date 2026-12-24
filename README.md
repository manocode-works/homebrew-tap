# Manocode for Homebrew

## Gitang

Install [Gitang](https://github.com/manocode-works/Gitang) on an Intel or Apple Silicon Mac with macOS 14 or later and the Xcode Command Line Tools.

```sh
brew install manocode-works/tap/gitang
gitang
```

Homebrew verifies the source archive and compiles the app locally. Quit Gitang before upgrading with `brew update` followed by `brew upgrade manocode-works/tap/gitang`.

Gitang is distributed under the [MIT License with Commons Clause v1.0 and branding terms](https://github.com/manocode-works/Gitang/blob/main/LICENSE).

## ScreenBridge

[ScreenBridge](https://github.com/manocode-works/ScreenBridge) mirrors a Mac display to another Mac on the same local network, with optional keyboard and mouse control. Homebrew builds a universal Apple Silicon and Intel app from source. Install **full Xcode 26 or later** on each build Mac. The Command Line Tools alone are not enough.

```sh
brew install manocode-works/tap/screenbridge
brew test manocode-works/tap/screenbridge
screenbridge
```

Choose **Share This Mac** on one Mac and **View Another Mac** on the other. Quit both copies before upgrading with `brew update` and `brew upgrade manocode-works/tap/screenbridge`. Keep both Macs on the same version.

See [setup and permissions](https://github.com/manocode-works/ScreenBridge#connect-and-control) and the [MIT License with Commons Clause v1.0 and branding terms](https://github.com/manocode-works/ScreenBridge/blob/main/LICENSE).
