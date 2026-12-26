# RTX 30 Proton Frame Generation Compatibility Package

A Linux/Proton compatibility package for running `dlssg_for_sm86` on NVIDIA RTX 30 GPUs. It creates a separate copy of DW-Proton patched with the [dlssg-open](https://github.com/dniminenn/dlssg-open) CUDA bridge (`nvcuda.dll`) and a patched [DXVK-NVAPI](https://github.com/jp7677/dxvk-nvapi) (`nvapi64.dll`).

Proton, game files, NVIDIA DLSS binaries, and `dlssg_for_sm86` are **not** included.

## Tested configuration

| Component | Version |
| --- | --- |
| GPU | NVIDIA GeForce RTX 3070 (SM 8.6) |
| OS | Arch Linux, kernel `7.3.9-arch1-1` |
| NVIDIA driver | `620.85.02` |
| Proton | DW-Proton `11.0-20` |
| Game | Wuthering Waves (Steam build `27588263`) |
| `dlssg_for_sm86` DLSS-G runtime | `310.9.16.0` |
| Game DLSS-G runtime | `310.6.0.0` |
| dlssg-open | `1ab86b9fe6b13ac70cf1812fbf0e5c5e6ffb64ac` |
| DXVK-NVAPI | `v0.9.2` (`34cd397bde5203412736ccfd1ea21ffe9ac5ce6f`) with dlssg-open patch |

Verified on the configuration above: DLSS Frame Generation feature creation succeeded and evaluation ran. Note that using third-party DLLs may trigger game anti-cheat; use at your own risk.

## Install

### Requirements

- Steam with DW-Proton `11.0-20` installed
- `dlssg_for_sm86` installed separately
- Game closed and its Steam compatibility prefix backed up

### Steps

1. Extract the release archive and run the installer:

   ```bash
   bash install.sh
   ```

   By default this copies `~/.steam/root/compatibilitytools.d/DW-Proton Latest` to `DW-Proton-FG-Package` and refuses to overwrite an existing destination. To specify custom paths:

   ```bash
   bash install.sh '/path/to/DW-Proton Latest' "$HOME/.steam/root/compatibilitytools.d/DW-Proton-FG-Package"
   ```

2. Fully restart Steam and select **DW-Proton-FG-Package** in the game's compatibility settings.

3. Add the following to the game's launch options (keeping any existing options and `WINEDLLOVERRIDES` entries):

   ```text
   PROTON_ENABLE_NVAPI=1 NVCUDA_LITE_CC=8.6 DXVK_NVAPI_CUBIN_RETARGET_SM=86 WINEDLLOVERRIDES="version=n,b;nvcuda=b" %command%
   ```

   Do **not** set `PROTON_NVIDIA_NVCUDA=1` with this `nvcuda-lite` setup.

## Revert

Close the game, switch back to the original Proton in Steam, and launch once. Restore your prefix backup if needed, then remove the `DW-Proton-FG-Package` directory when you no longer need it.

## Verification and credits

Verify package files after extracting:

```bash
sha256sum -c SHA256SUMS
```

Downloads are available on [Releases](https://github.com/baihufox3210/wuwa-proton-fg-fix/releases).

Built from [dlssg-open](https://github.com/dniminenn/dlssg-open) and [dxvk-nvapi](https://github.com/jp7677/dxvk-nvapi). Their MIT licenses are included in `licenses/`.
