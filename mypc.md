
## My linux setup ( 17:59 April 22, 2026 )
### **Omarchy System Profile: oakar**

**Hardware Architecture & Core Details**
* **Machine:** ASUS Zenbook UX5401ZAS (v1.0)
* **CPU:** 12th Gen Intel Core i7-12700H (14 Cores: 6 P-Cores, 8 E-Cores / 20 Threads)
* **GPU:** Intel Iris Xe Graphics (Alder Lake-P GT2) | Driver: `i915`
* **Memory:** 16 GiB Total | Swap: 7.65 GiB (`zram0`)
* **Firmware:** UEFI (American Megatrends v: UX5401ZAS.311)

**OS & Windowing Environment**
* **OS:** Arch Linux (Custom: Omarchy)
* **Running Kernel:**  `6.19.12` 
* **Compositor:** Hyprland v0.54.3 (Wayland) | Xwayland v24.1.10
* **Shell:** Bash v5.3.9
* **Bootloader:** Limine

**Display & Rendering**
* **Monitor:** Internal eDP-1 (Samsung Display Corp, Model 0x415B)
* **Resolution:** 3840x2400 @ 60.00Hz (16:10 aspect ratio)
* **Scaling:** 2.00x
* **Format:** XRGB8888 (sRGB Color Management Preset)

**Storage & Filesystem (1TB Samsung NVMe - MZVL21T0HCLR)**
* **Partition 1 (`/boot`):** 2.14 GiB (FAT32/vfat) - *EFI & Limine*
* **Partition 3 (`WindowSys`):** 139 GiB (NTFS) - *Tiny11 / Windows 11 Gaming Partition (95% full)*
* **Partition 6 (`/`):** 463 GiB (BTRFS) - *Omarchy Root (48% used)*
* **External/Removable:** 8 GiB SD Card (`mmcblk0`)

**Audio Routing (PipeWire 1.6.3)**
* **Default Sink (Output):** ASUS Realtek ALC294 (Alder Lake PCH-P High Definition Audio)
    * *Active Profile:* HiFi Headphones (`alsa_output.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__Headphones__sink`)
* **Default Source (Input):** HP HyperX SoloCast Microphone (USB)
    * *Active Profile:* HiFi Mic (`alsa_input.usb-HP__Inc_HyperX_SoloCast-00.HiFi__Mic__source`)

**Networking & Connectivity**
* **Wi-Fi:** MediaTek MT7922 (802.11ax) | Driver: `mt7921e`
* **Bluetooth:** MediaTek USB Device (hci0) | Version: 5.4

**Power & Hardware Quirks**
* **Battery:** 63 Wh ASUS Battery | *Note: Current maximum capacity has degraded to 38.3 Wh (60.8% Battery Health).*
* **ACPI/Dmesg Notes:** System throws standard, harmless ASUS-specific ACPI BIOS bugs on boot (e.g., missing `\CTDP` and `_CRT` thermal zone symbols) which the Linux kernel safely ignores.
* **Input Devices:** ELAN9008 I2C Touchpad/Touchscreen detected.
