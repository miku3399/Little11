# iPad9Round

A minimal rootless jailbreak tweak that adds continuous rounded display corners to the 9th-generation iPad without changing its native iPad geometry.

## Supported device

- iPad (9th generation), Wi-Fi: `iPad12,1`
- iPad (9th generation), Cellular: `iPad12,2`
- Target OS: iPadOS 17.7
- Jailbreak/package manager: Dopamine 3 / Sileo
- Package format: rootless `.deb`

The hardware check runs before hooks are installed. Other devices are left unchanged.

## Layout-safety requirements

- Preserve the native iPad 9 display dimensions and 4:3 aspect ratio.
- Work in both portrait and landscape orientations.
- Do not change window/view `frame`, `bounds`, `transform`, content scale, or safe-area insets.
- Apply corner clipping only; do not import iPhone-specific screen dimensions or layout assumptions.

## What it changes

- Applies a 19-point continuous corner radius to SpringBoard root windows.
- Reports a 19-point display corner radius through UIKit so apps can account for the rounded physical display boundary.

No preference bundle, device spoofing, status-bar changes, gestures, dock, keyboard, camera, or multitasking modifications are included.

## Build

GitHub Actions builds the rootless package on a macOS runner:

```sh
make clean package FINALPACKAGE=1
```

The resulting `.deb` is uploaded as a workflow artifact after a successful build.

## License

This project retains the upstream Little11 license. See [LICENSE](LICENSE).
