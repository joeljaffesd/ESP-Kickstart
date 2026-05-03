# ESP-Kickstart

Blink demo for the [Seeed XIAO ESP32-C3](https://wiki.seeedstudio.com/XIAO_ESP32C3_Getting_Started/), targeting D0 (GPIO 2).

Built with ESP-IDF v6.0.1.

## Hardware

- Board: Seeed XIAO ESP32-C3
- LED: connected to D0 (GPIO 2) with a current-limiting resistor to GND

## Prerequisites

ESP-IDF v6.0.1 installed at `~/.espressif/v6.0.1/esp-idf`. If your install path differs, update the `IDF_PATH` and `IDF_PYTHON` variables at the top of the [Makefile](Makefile).

## Building

```sh
make set-target   # configure for your board
make build        # compile
make flash-monitor  # flash then open serial monitor (Ctrl+] to exit)
```

Set `PORT` explicitly if auto-detection fails:

```sh
make flash PORT=/dev/cu.usbmodem1234
```

## Configuration

Board-specific settings live in [sdkconfig.defaults](sdkconfig.defaults). This file is the source of truth for pin assignments, LED type, and blink period. The generated `sdkconfig` is intentionally excluded from version control — it is regenerated from `sdkconfig.defaults` on the first build.