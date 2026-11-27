# Hackintosh All-in-One Toolkit (`.bat`)

A lightweight, menu-driven Windows command-line utility built entirely on native Windows tools (`diskpart`, `xcopy`, and `net session`). It automates the partition and file-management tasks required to prepare, boot, and maintain an **OpenCore / Hackintosh** installation directly from an internal drive—completely eliminating the need for a physical USB flash drive.

## Features

- **Interactive Disk & Volume Inspection (`[1]`):** Displays all connected physical drives (`Disk 0`, `Disk 1`, etc.) along with every detected volume, file system type, storage capacity, and drive letter via `diskpart`.
- **No-USB FAT32 Boot Partition Prep (`[2]`):** Formats a selected internal partition to `FAT32`, assigns a custom volume label (defaults to `OPENCORE`), and maps a drive letter so UEFI firmware can boot OpenCore without a USB stick. Temporary `diskpart` scripts are stored in `%TEMP%` and cleaned up automatically.
- **Recursive EFI Deployment (`[3]`):** Copies your complete `EFI` directory—including `BOOT` and `OC` subfolders, kexts, ACPI tables, drivers, hidden files, and system attributes—onto your target boot partition using `xcopy /E /I /H /Y`.
- **One-Step ESP Mounting (`[4]`):** Assigns a temporary drive letter (defaults to `S:`) to an existing **EFI System Partition (ESP)** so you can immediately open it in File Explorer or a plist editor to tweak `config.plist`, swap kexts, or update OpenCore from Windows.
- **Built-In Safety Guardrails:** Checks for Administrator privileges on startup, validates source/destination paths, and requires an exact uppercase `YES` confirmation before formatting any volume.

## Requirements

- **OS:** Windows 10 or Windows 11
- **Permissions:** Administrator privileges (required for `diskpart` operations)

## Usage

1. Download `Hackintosh-AIO.bat` from this repository.
2. Right-click `Hackintosh-AIO.bat` and select **Run as administrator**.
3. Choose an option (`1`–`5`) from the menu and follow the on-screen prompts:
   - `[1]` List available disks and volumes
   - `[2]` Format a target volume to `FAT32`
   - `[3]` Copy an `EFI` folder to a FAT32 partition
   - `[4]` Mount an EFI System Partition (ESP)
   - `[5]` Exit

## Disclaimer

> **Warning:** Disk formatting operations (`diskpart`) permanently erase all data on the target volume. Always verify your **Disk**, **Volume**, and **Partition** numbers before confirming with `YES`, and keep a verified backup of your working `EFI` folder before making changes.

## License

This project is licensed under the [MIT License](LICENSE).
