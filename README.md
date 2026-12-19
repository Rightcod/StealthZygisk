# StealthZygisk

[![CI](https://github.com/Rightcod/StealthZygisk/actions/workflows/ci.yml/badge.svg)](https://github.com/Rightcod/StealthZygisk/actions/workflows/ci.yml)
[![License: AGPL v3](https://img.shields.io/badge/License-AGPL_v3-blue.svg)](./LICENSE)
[![Latest release](https://img.shields.io/github/v/release/Rightcod/StealthZygisk)](https://github.com/Rightcod/StealthZygisk/releases/latest)

**StealthZygisk** is a standalone Zygisk implementation for **KernelSU**. It provides Zygisk-compatible process injection and companion support, with automatic PID 1 tracing cleanup and SELinux-aware runtime setup.

This project is derived from [ReZygisk](https://github.com/PerformanC/ReZygisk) and includes platform-specific stealth and cleanup changes.

## Features

- Standalone Zygisk API runtime for KernelSU
- 64-bit and 32-bit Android support
- Automatic PID 1 ptrace tracer cleanup after Zygote injection
- Runtime status reporting through `/dev/socket/perf_rt/status.json`
- Signed release builds when module signing keys are supplied
- Debug and optimized release build variants
- Architecture support for `arm64-v8a`, `armeabi-v7a`, `x86`, and `x86_64`

## Compatibility

> [!IMPORTANT]
> Only **KernelSU** is currently supported.

The installer checks both the KernelSU kernel and `ksud` versions and aborts installation when the required versions are unavailable. Magisk and APatch are not supported by the current installer.

| Requirement | Minimum |
|---|---:|
| Android API level | 25 (Android 7.1) |
| KernelSU kernel | 20,000 |
| `ksud` | 20,000 |

Using StealthZygisk together with another Zygisk implementation is not supported. The installer disables known competing modules when possible.

## Installation

Download a module ZIP from the [latest GitHub release](https://github.com/Rightcod/StealthZygisk/releases/latest).

- **`*-release.zip`**: Recommended for normal use
- **`*-debug.zip`**: Verbose logging and use for debugging and issue reports

Release filenames include the project version, build code, and commit hash.

1. Open your KernelSU Manager.
2. Go to **Modules**.
3. Install the downloaded StealthZygisk ZIP.
4. Review the installation logs for errors.
5. Reboot the device.

## Verify the installation

Open the StealthZygisk module action in KernelSU Manager. The action reports:

- The PID 1 `TracerPid`
- Running 64-bit and 32-bit monitor daemons
- Running companion daemons
- Runtime status from `/dev/socket/perf_rt/status.json`, when available

You can also inspect the status file from a root shell:

```sh
cat /dev/socket/perf_rt/status.json
```

## Building from source

### Prerequisites

- Linux or Termux environment
- Git
- Make
- Python 3 with `cryptography`
- Android SDK
- Android NDK `30.0.16248370`
- `zip`
- Android platform tools (`adb`, optional)

### Submodules

```sh
git clone --recurse-submodules https://github.com/Rightcod/StealthZygisk.git
cd StealthZygisk
```

If you already cloned the repository:

```sh
git submodule update --init --recursive
```

Set `ANDROID_HOME` or `NDK_PATH` when the Android SDK is outside the default location:

```sh
export ANDROID_HOME="$HOME/Android/Sdk"
export NDK_PATH="$ANDROID_HOME/ndk/30.0.16248370"
```

Install the Python package used by the module signing script:

```sh
python3 -m pip install cryptography
```

### Build modules

Build both variants:

```sh
make all -j"$(nproc)"
```

Build only one variant:

```sh
make release
# or
make debug
```

Generated module ZIPs are written to `build/out/`. Clean build output with:

```sh
make clean
```

### Signing

Place an existing key pair at:

```text
module/private_key
module/public_key
```

The build script signs the module automatically when these files exist. Otherwise, it creates an unsigned ZIP.

### Install from source

The Makefile includes convenience targets for an ADB-connected device:

```sh
make installKsu
make installKsuAndReboot
```

## Project layout

```text
loader/       Native Zygote injection and ptrace loader
zygiskd/      Runtime daemon and companion-process implementation
module/       KernelSU module scripts, metadata, and package layout
scripts/      Module verification and signing utilities
build/        Generated binaries and module archives
```

## Security and responsible use

StealthZygisk runs native code with elevated privileges and modifies process and mount behavior. Only install builds you trust and review source changes before deploying to a device.

- Report vulnerabilities privately instead of opening a public issue.
- Do not submit secrets or signing keys to this repository.
- Review the [license](./LICENSE) and upstream notices before redistributing builds.

## Contributing

Pull requests are welcome. Before submitting one:

1. Rebuild the affected targets.
2. Test the module on a real KernelSU environment when possible.
3. Include reproduction steps and relevant logs for runtime changes.
4. Do not include private keys or credentials.

Bug reports and feature requests can be submitted through the repository issue templates.

## Translations

Existing translated README files are available in [`READMEs`](./READMEs):

- [Bahasa Indonesia](./READMEs/README_id-ID.md)
- [Español (Argentina)](./READMEs/README_es-AR.md)
- [فارسی](./READMEs/README_fa-IR.md)
- [Português Brasileiro](./READMEs/README_pt-BR.md)
- [Українська](./READMEs/README_uk-UA.md)
- [Tiếng Việt](./READMEs/README_vi-VN.md)
- [简体中文](./READMEs/README_zh-CN.md)

## License

StealthZygisk is licensed under the [GNU Affero General Public License v3.0](./LICENSE).
