IDF_PATH    := $(HOME)/.espressif/v6.0.1/esp-idf
IDF_PYTHON  := $(HOME)/.espressif/tools/python/v6.0.1/venv/bin/python
IDF_PY      := $(IDF_PYTHON) $(IDF_PATH)/tools/idf.py
TARGET      := esp32c3
PORT        ?= $(shell ls /dev/cu.usbmodem* 2>/dev/null | head -1)

export IDF_PATH
export IDF_TOOLS_PATH      := $(HOME)/.espressif/tools
export IDF_PYTHON_ENV_PATH := $(HOME)/.espressif/tools/python/v6.0.1/venv
export ESP_IDF_VERSION     := 6.0.1
export ESP_ROM_ELF_DIR     := $(HOME)/.espressif/tools/esp-rom-elfs/20241011
export PATH := $(HOME)/.espressif/tools/riscv32-esp-elf/esp-15.2.0_20251204/riscv32-esp-elf/bin:$(HOME)/.espressif/tools/ninja/1.12.1:$(HOME)/.espressif/tools/python/v6.0.1/venv/bin:$(PATH)

.PHONY: set-target menuconfig build rebuild flash monitor flash-monitor clean erase help

help:
	@echo "Usage:"
	@echo "  make set-target   — configure for ESP32-C3 (run once)"
	@echo "  make build        — compile the project"
	@echo "  make rebuild      — full clean then build (use after sdkconfig.defaults changes)"
	@echo "  make flash        — flash to board (PORT auto-detected or set PORT=...)"
	@echo "  make monitor      — open serial monitor (Ctrl+] to exit)"
	@echo "  make flash-monitor — flash then open monitor"
	@echo "  make menuconfig   — interactive config menu"
	@echo "  make clean        — full clean build artifacts"
	@echo "  make erase        — erase entire flash"
	@echo ""
	@echo "PORT=$(PORT)"

set-target:
	$(IDF_PY) set-target $(TARGET)

menuconfig:
	$(IDF_PY) menuconfig

build:
	$(IDF_PY) build

flash:
	$(IDF_PY) -p $(PORT) flash

monitor:
	$(IDF_PY) -p $(PORT) monitor

flash-monitor:
	$(IDF_PY) -p $(PORT) flash monitor

rebuild:
	@rm -rf build sdkconfig managed_components
	$(IDF_PY) build

clean:
	@rm -rf build sdkconfig managed_components

erase:
	$(IDF_PY) -p $(PORT) erase-flash
