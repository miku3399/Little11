# iPad9Round

A minimal jailbreak tweak that gives the 9th-generation iPad rounded display-corner behavior similar to iPad Pro.

## Supported device

- iPad (9th generation), Wi-Fi: `iPad12,1`
- iPad (9th generation), Cellular: `iPad12,2`
- Target OS: iPadOS 17.7
- Jailbreak/package manager: Dopamine 3 / Sileo
- Package format: rootless `.deb`

The tweak checks the hardware identifier before applying any hooks. Other devices are left unchanged.

## What it changes

- Applies a fixed 19-point continuous corner radius to SpringBoard root windows.
- Reports a 19-point display corner radius through UIKit so apps can follow the same rounded-corner geometry.
- Keeps the corresponding reachability background corner radius in sync.

No preference bundle, device spoofing, status-bar changes, gestures, dock, keyboard, camera, or multitasking modifications are included.

## Build

Build with Theos on a macOS or Linux environment with an iOS SDK installed:

```sh
make clean
make package
```

The Makefile uses Theos rootless packaging for modern jailbreak environments.

## License

This project retains the upstream Little11 license. See [LICENSE](LICENSE).
