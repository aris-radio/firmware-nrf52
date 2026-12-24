<p align="center"><a href="https://github.com/aris-radio"><img src="https://raw.githubusercontent.com/aris-radio/.github/main/brand/banner.svg" alt="ARIS Radio. One open language for every device." width="100%"></a></p>

# firmware-nrf52

ARIS on a board that you can already buy: the RAK4631 of RAKwireless, an nRF52840 with an SX1262.

The application, the radio driver and the [port of the chip](https://github.com/aris-radio/firmware-core/tree/main/port/nrf52) are in
[`firmware-core`](https://github.com/aris-radio/firmware-core), the protocol in [`lib-protoarisr-c`](https://github.com/aris-radio/lib-protoarisr-c). This repository holds
the limits of the board and its build. No SDK is needed.

## Load it

1. **Antenna on**, always, before power. Without it the radio may be damaged.
2. Connect the USB of the base board and press reset twice. A disk appears.
3. Copy the `.uf2` to it. The board restarts with ARIS.

The bootloader and the SoftDevice stay where they are: to go back, load the other firmware in the same way.

## Connect the host

The host talks over the serial port of the board, at 115200 baud and **3.3 V**. The USB of the board only loads the firmware, so you need a USB to serial adapter:

| Adapter | RAK4631 | In the base board |
|---|---|---|
| TX | P0.15 | RX1 |
| RX | P0.16 | TX1 |
| GND | GND | GND |

From there on, it is like any other module: [your first message](https://aris-radio.github.io/documentation/start/first-message.html).

## Build

```bash
./BUILD.sh            # arm-none-eabi-gcc of this machine; "./BUILD.sh docker" needs only Docker
```

`lib/configure.sh` downloads the two libraries unless they are cloned next to this repository.

## Limits

| | |
|---|---|
| Longest message | 2048 bytes |
| Nodes remembered | 128 |
| Radios | 1 |
| Flash / RAM used | 36 KB / 50 KB of 1024 / 256 KB |
| Configuration store | `0xF2000` to `0xF3FFF` |

[State of each part](https://aris-radio.github.io/documentation/status.html). Check the radio rules of your country before you transmit.

GPL-2.0-or-later.
