# ARISR firmware for the RAK4631: nRF52840 with an SX1262
VERSION     = $(shell cat .version)
PROJECT     = arisr-rak4631-$(VERSION)
DEFS        = -DARISR_MAX_PEERS=128 -DARISR_TX_SLOTS=4 -DARISR_RX_SLOTS=6 -DARISR_AIRQ=12
CORE       ?= $(firstword $(wildcard ../firmware-core lib/firmware-core) lib/firmware-core)
PROTO      ?= $(firstword $(wildcard ../lib-protoarisr-c lib/lib-protoarisr-c) lib/lib-protoarisr-c)

all:
-include $(CORE)/port/nrf52/nrf52.mk
ifeq ($(wildcard $(CORE)/port/nrf52/nrf52.mk),)
all:
	@echo "Missing libraries: run ./lib/configure.sh"; exit 1
endif
