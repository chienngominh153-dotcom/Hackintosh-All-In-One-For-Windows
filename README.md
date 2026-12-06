# Hackintosh All-in-One Toolkit

![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011-0078D6?logo=windows&logoColor=white)
![Language](https://img.shields.io/badge/Script-Batch%20%2F%20PowerShell-4EAA25?logo=gnubash&logoColor=white)
![Localization](https://img.shields.io/badge/Languages-11%20Supported-blueviolet)
![Bootloader](https://img.shields.io/badge/Bootloader-OpenCore-black?logo=apple&logoColor=white)

An all-in-one Windows batch (`.bat`) toolkit designed to automate hardware scanning, OpenCore EFI generation, official macOS Recovery downloading, and bootable volume creation—featuring **Direct Volume Mode** (allowing you to prepare a bootable partition directly on an internal drive or USB volume without requiring an external flash drive).

---

## Features

- **Automated Hardware Scan & EFI Generation**
  - Automatically checks for Python 3 and offers one-click installation of **Python 3.12** via `winget` if missing.
  - Fetches and launches [**OpCore Simplify**](https://github.com/lzhoang2801/OpCore-Simplify) from GitHub, then automatically detects the generated `EFI` folder for the next step.
- **Direct macOS Recovery Downloader (`macrecovery.py`)**
  - Downloads official recovery images (`BaseSystem.dmg` & `.chunklist`) directly from Apple's servers using OpenCorePkg's `macrecovery.py`.
  - Pre-configured Board-IDs for:
    - OS X High Sierra (10.13)
    - macOS Big Sur (11)
    - macOS Monterey (12)
    - macOS Ventura (13)
    - macOS Sonoma (14)
    - macOS Sequoia (15)
    - macOS Tahoe (26)
- **Local Image Support (`.iso` / `.dmg` / `.img` / `.raw`)**
  - Native Windows file dialog for selecting local macOS images.
  - Supports Online Recovery `.dmg` files (`BaseSystem.dmg` / `RecoveryImage.dmg`) or `.dmg` conversion via `dmg2img` when installed.
- **Direct Volume Mode & System EFI Injection**
  - Displays a clean partition table (`Drive`, `Label`, `FS`, `Size`, `Free`, `Disk`) before any write operation.
  - Supports **exFAT**, **FAT32**, or **Skip Format** (preserving existing files).
  - Option to copy OpenCore `EFI` directly to the **target boot volume** or inject it straight into the **System EFI Partition (ESP)** on the same physical disk (auto-mounted temporarily as `S:` via `diskpart` and unmounted upon completion).
- **Built-in Safety Guards**
  - Requires Administrator privileges on launch.
  - Hard-blocks drive letter `C:` to prevent accidental formatting of the Windows system partition.
  - Requires explicit `YES` confirmation before formatting or writing data.
- **11-Language Interface**
  - English (Default), Vietnamese, Chinese, Japanese, Korean, Spanish, French, German, Russian, Portuguese, and Indonesian.

---

## Requirements

- **OS:** Windows 10 or Windows 11 (x64) with PowerShell enabled
- **Privileges:** Administrator rights
- **Internet Connection:** Required for downloading OpCore Simplify, Python (if not installed), and Apple Recovery images
- **Dependencies:** Python 3.x (auto-installable via `winget` inside the script)

---

## Usage

1. Download the `.bat` script to any folder on your PC.
2. Right-click the file and select **Run as administrator**.
3. Choose one of the available workflows from the main menu:
   - `[1]` **Scan Hardware & Auto-Build EFI** via OpCore Simplify
   - `[2]` **Create Bootable Volume from Local Image** (`.iso` / `.dmg` / `.img` / `.raw`)
   - `[3]` **Download macOS Recovery from Apple & Write to Volume** (OS X → Tahoe)
   - `[4]` **All-in-One A–Z**: Run OpCore Simplify → Download/Select macOS → Format & Write Volume
   - `[5]` **Change Language** (switch between 11 supported languages)
4. Verify your target drive letter carefully (**do not select `C:`**), pick your file system (`exFAT`, `FAT32`, or `Skip Format`) and EFI destination, type `YES` to confirm, and wait for the process to finish.

---

## Credits & Acknowledgments

- **[Acidanthera](https://github.com/acidanthera/OpenCorePkg)** — OpenCore Bootloader & `macrecovery.py`
- **[lzhoang2801](https://github.com/lzhoang2801/OpCore-Simplify)** — OpCore Simplify

---

## Disclaimer

This tool modifies disk partitions and formats selected volumes. Always double-check the target drive letter and back up important data before proceeding. Use at your own risk.
