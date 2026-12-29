# iPad9RoundCorner

A minimal rootless jailbreak tweak that adds continuous rounded display-corner behavior to the 9th-generation iPad while preserving its native iPad layout geometry.

## Supported device

- iPad (9th generation), Wi-Fi: `iPad12,1`
- iPad (9th generation), Cellular: `iPad12,2`
- Target OS: iPadOS 17.7
- Jailbreak/package manager: Dopamine 3 / Sileo
- Package format: rootless `.deb`

**Development Notes:**
- Developed with assistance from GPT and built automatically via GitHub Actions.
- The author has limited programming knowledge and cannot provide ongoing maintenance or technical support.
- Originally developed for personal use on the author's own device.
- Tested and confirmed working on the author's device only. Compatibility with other devices is not guaranteed.

The hardware check runs before hooks are installed. Other devices are left unchanged.

## Native display geometry

The iPad 9 uses a 4:3 display. At the normal 2x UIKit scale, its logical screen size is 810 × 1080 points in portrait and 1080 × 810 points in landscape (orientation may be reported in the opposite order depending on the current interface orientation).

This tweak must not force either orientation's dimensions. It does not override `UIScreen.bounds`, `UIScreen.nativeBounds`, `UIScreen.scale`, `UIView.frame`, `UIView.bounds`, transforms, content size, or safe-area insets.

## Corner behavior

- SpringBoard: applies a 19-point continuous corner radius to its root window and clips only the visual corners.
- UIKit: reports a 19-point display-corner trait so applications can respect the rounded display boundary.
- Both hooks are gated to iPad 9 hardware identifiers only.

The UIKit trait is not a device spoof. It does not change the device model, screen resolution, aspect ratio, orientation, or app compatibility mode. No iPhone 11 / iPhone X screen-size emulation is included.

## Build

GitHub Actions builds the rootless package on a macOS runner:

```sh
make clean package FINALPACKAGE=1
```

The resulting `.deb` is uploaded as a workflow artifact after a successful build.

## License

This project retains the upstream Little11 license. See [LICENSE](LICENSE).
