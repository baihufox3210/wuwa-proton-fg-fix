# RTX 30 Proton frame generation compatibility package

An experimental Linux/Proton compatibility package for `dlssg_for_sm86` on RTX 30 GPUs. It may also help other D3D12 games, but only the configuration below has been tested. It creates a separate DW-Proton copy with the [dlssg-open](https://github.com/dniminenn/dlssg-open) CUDA bridge and modified DXVK-NVAPI. Proton, the game, NVIDIA DLSS binaries and `dlssg_for_sm86` are not included.

## Tested configuration

| Component | Version |
| --- | --- |
| GPU | NVIDIA GeForce RTX 3070 (SM 8.6) |
| OS | Arch Linux, kernel 7.3.9-arch1-1 |
| NVIDIA driver | 620.85.02 |
| Proton | DW-Proton 11.0-20 |
| Game | Wuthering Waves, Steam build 27588263; in-game version unverified |
| `dlssg_for_sm86` | Exact release unverified; bundled DLSS-G runtime 310.9.16.0 |
| Game DLSS-G runtime | 310.6.0.0 |
| dlssg-open | commit `1ab86b9fe6b13ac70cf1812fbf0e5c5e6ffb64ac` |
| DXVK-NVAPI | v0.9.2, commit `34cd397bde5203412736ccfd1ea21ffe9ac5ce6f`, with dlssg-open patch |

FG feature creation succeeded and the first evaluate was observed. Performance, image quality and long-term stability were not measured. Other configurations are unverified. Third-party DLLs may trigger game anti-cheat; account safety is not guaranteed.

## Install

Requirements: Steam, the tested DW-Proton build, and a separately installed `dlssg_for_sm86`. Back up the game's Steam compatibility prefix and close the game. Extract the release archive, then run:

```bash
bash install.sh
```

The script copies `~/.steam/root/compatibilitytools.d/DW-Proton Latest` to `DW-Proton-FG-Package`; it refuses to overwrite an existing destination. For custom paths:

```bash
bash install.sh '/path/to/DW-Proton Latest' "$HOME/.steam/root/compatibilitytools.d/DW-Proton-FG-Package"
```

Fully restart Steam and select **DW-Proton-FG-Package** in the game's compatibility settings. Preserve existing launch options and include `PROTON_ENABLE_NVAPI=1 NVCUDA_LITE_CC=8.6 DXVK_NVAPI_CUBIN_RETARGET_SM=86`, with `version=n,b;nvcuda=b` in `WINEDLLOVERRIDES`. Do not set `PROTON_NVIDIA_NVCUDA=1` for this nvcuda-lite setup.

Switching Proton can update DLLs in the existing game prefix. To revert, close the game, select the original Proton in Steam and launch it; restore the prefix backup if necessary. Delete the separate `DW-Proton-FG-Package` directory only when it is no longer needed.

## Credits and verification

Built from [dlssg-open](https://github.com/dniminenn/dlssg-open) and [dxvk-nvapi](https://github.com/jp7677/dxvk-nvapi); their MIT licenses are in `licenses/`. This package integrates their existing work. Run `sha256sum -c SHA256SUMS` inside the extracted package to check its files. See [Releases](https://github.com/baihufox3210/wuwa-proton-fg-fix/releases) for downloads.
