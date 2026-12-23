# Hydra for Ubuntu 24.04 on AMD64

This community build uses the native GPUI desktop app and Hydra's public sign-in service. It includes FFmpeg, UMU, 7-Zip, the torrent bridge and the Vulkan overlay. It uses the development profile with debug symbols disabled. Automatic updates, Epic installation helpers and the optional Wine achievement hooks and UniverseLAN are omitted.

## Install and launch

From the project directory, with one installer in target/package, run

```bash
sudo apt install ./target/package/Hydra-Neo-*-amd64.deb
hydra-neo
```

You can also open **Hydra** in Applications. Select the profile area to sign in. Use your Hydra account in the sign-in window. GitHub authorization only manages the source repository.

To remove the application, run `sudo apt remove hydra-neo`. Your games and per-user settings remain in your home directory.

## Windows games

Open a game's options and select the installed GE-Proton version under Compatibility. The first launch can take several minutes while UMU prepares the Steam Linux Runtime and a Windows prefix. The installer does not bundle these large per-user downloads.

On this laptop GE-Proton is already installed in `~/.local/share/Steam/compatibilitytools.d/`. On another computer, extract the [GE-Proton x86_64 release](https://github.com/GloriousEggroll/proton-ge-custom/releases) there, verify the release checksum and restart Hydra.

Ubuntu may block the Steam runtime with a UID map permission error. This laptop has a separate AppArmor rule in `/etc/apparmor.d/hydra-srt-bwrap` for the root-owned helper `/usr/local/lib/hydra/srt-bwrap`. The launcher uses that helper when present. The installer makes no system security changes. Keep this separate helper updated when the Steam runtime changes.

## Rebuild

Install Rust stable and the Ubuntu build dependencies in [the development guide](docs/development.md). Install dpkg-dev, libxkbcommon-x11-dev and patchelf. From the project root, set the following values in the ignored local `.env` file before compiling.

```dotenv
MAIN_VITE_API_URL=https://api.hydralauncher.gg
MAIN_VITE_AUTH_URL=https://auth.hydralauncher.gg
MAIN_VITE_CHECKOUT_URL=https://checkout.hydralauncher.gg
```

Run `bash tools/package/noble-deb.sh`. The script builds the pinned FFmpeg version, the native Vulkan layer and Hydra. It writes the installer under `target/package/`. Install the resulting file with apt as above.
