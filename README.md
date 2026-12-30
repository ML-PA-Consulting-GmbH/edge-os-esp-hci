# edge-os-esp-hci

Linux Bluetooth HCI driver for an ESP32 running ESP-Hosted, connected over
SPI. It is built out of tree for Edge OS (ML!PA Consulting GmbH).

| Module | Purpose |
|---|---|
| `esp_hci.ko` | transport-agnostic HCI part, also handles firmware download mode |
| `esp_spi.ko` | SPI transport, uses the symbols `esp_hci` exports |

## Build

```sh
make KERNEL_DIR=/path/to/configured/kernel          # or
make -C /path/to/kernel M=$PWD [MO=/path/to/output]
```

The kernel needs `CONFIG_BT` and `CONFIG_SPI`. The device tree has to
describe the ESP32 on its SPI bus (see the Edge OS device trees).

## Use in Edge OS

edge_OS pins this repository by tag (`EXTERNAL_MODULES` in
`kernel_project/src/conf.sh`); the kernel build fetches the tag, builds the
modules against the Edge OS kernel and records URL, tag and commit in the
kernel SBOM. A new driver version is a new tag here and a tag bump there.

## Origin

The driver was written by Mihai Renea on the MLPA branch of
[linux-phytec-imx](https://github.com/ML-PA-Consulting-GmbH/linux-phytec-imx)
(`v6.12.49-2.2.0-mlpa-cve`, `drivers/bluetooth/esp_*`, commits a2460e1a2934
to 6d474a90eb1a). Its history was extracted with git-filter-repo: commits
keep their author, date and message but contain only the driver files.

It is derived from [esp-hosted](https://github.com/espressif/esp-hosted),
Copyright 2015-2023 Espressif Systems (Shanghai) CO LTD.

## License

GPL-2.0-only, see [LICENSE](LICENSE).
