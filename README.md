# JLab headphone chips

Which Bluetooth/audio SoC each JLab product uses, how it was determined, and how sure we are.

This is a **facts-only** survey. Every entry is sourced from one of two places, both of
which anyone can reach without special access:

- **Public firmware** — JLab distributes firmware updates (`.ufw` files) through its app
  and support site. Running `strings` on those files exposes the chip part number, the
  SDK name and the OTA partition names in cleartext (for the unencrypted ones).
- **Black-box measurement** — what a connected device reports over Bluetooth, chip
  markings, FCC filings and photos, and electrical measurements (flash ID, crystal, pin
  behaviour) taken from the outside.

Nothing here is taken from disassembled or decompiled firmware code: no register maps,
no memory layouts, no vendor datasheet content, no internal symbol names. It is a
catalogue of *which part is in which product*, not how the firmware works.

**More detail:** [`chips.md`](chips.md) — per-chip specs (core, memory, Bluetooth) from
public vendor briefs. [`cpu.md`](cpu.md) — CPU cores and instruction sets (JieLi's
proprietary pi32v2; ARM on the Realtek parts). [`firmware.md`](firmware.md) — update-image
sizes as a flash-size lower bound, plus versions/regions seen.

## How to read the confidence column

| Mark | Meaning |
|---|---|
| **confirmed** | Two independent methods agree (e.g. firmware string **and** a Bluetooth query). |
| **firmware** | The chip part number appears verbatim in the public firmware. |
| **vendor** | The chip vendor + family is named in the firmware, exact die not pinned. |
| **platform** | The JieLi platform codename is present, but the `AC###N` die is not in cleartext. |
| **inferred** | Best guess from weaker evidence; treat as a lead, not a fact. |
| **unknown** | The archived file is encrypted, partial, or carries no vendor marker. |

Vendor codename note: JieLi parts carry both a platform codename (`BRxx`) and a die part
number (`AC###N`), e.g. **BR36 → AC700N**, **BR28 → AC701N**. The string `JL-BR22` appears
in *every* JieLi image regardless of chip — it is a leftover library tag, not the chip,
and is ignored here.

## The survey

### JieLi AC700N  (platform BR36)

| Product | Confidence | Notes |
|---|---|---|
| GO Work 2 | **confirmed** | Firmware string `AC700N` + chip revision `0x6D01` read over the USB loader. |
| GO Pop ANC | firmware | |
| JBuds Mini | firmware | |
| Rewind Wireless 2 | firmware | |
| Studio Wireless+ | firmware | |
| Studio Pro Wireless+ | firmware | |
| Work Buds | firmware | |

### JieLi AC701N  (platform BR28)

| Product | Confidence | Notes |
|---|---|---|
| JBuds Lux ANC | **confirmed** | Firmware string `AC701N` + Bluetooth company ID `0x05D6` (JieLi) and JieLi UUID base over the live connection. |
| Epic Open Sport | firmware | |
| Flex | firmware | |
| GO Pods ANC | firmware | |
| Studio 2 Wireless | firmware | |
| Studio 2 Wireless (new look) | firmware | |

### JieLi AC710N

| Product | Confidence | Notes |
|---|---|---|
| GO 3 | firmware | Firmware string `AC710N`. |

### JieLi BR28-series  (exact die not in cleartext)

The BR28 platform and JieLi SDK are present, but the `AC###N` die string is not exposed
(the chip-name field sits in the encrypted part of the header). Almost certainly the
AC701N family.

| Product | Confidence |
|---|---|
| GO Party 102 | platform |
| GO Party 102 (33) | platform |
| JBuds Party 103 | platform |
| Pop Party 101 | platform |
| Epic Party 104 | platform |
| JBuds Pods ANC | platform |

### Realtek

| Product | Confidence | Notes |
|---|---|---|
| JBuds Air Pro | vendor | `Realtek` + `RTL8763`/`RTL8753`/`RTL8773` strings (ANC TWS family). |
| JBuds Air Pro (variant) | vendor | Same family. |
| JBuds Air Sport | vendor | Same family. |
| Lab Daybreak Headset | vendor | `RTL8773`. |
| Lab Daybreak Headset dongle | vendor | `RTL8763`. |

### Airoha

| Product | Confidence | Notes |
|---|---|---|
| Epic Lab Edition | inferred | `AB1565` string present (Airoha ANC SoC); single source, treat as a lead. |

### Not determined from the files on hand

| Product | Why |
|---|---|
| Epic Air ANC, Epic Air Sport ANC, JBuds Air ANC | Only a small resource partition (`ROFS`) was available, no code image. |
| Epic Pods ANC, Epic Sport ANC 3, Sport ANC 4, Epic Work, JBuds ANC 3, JBuds Mini ANC, Epic Lux Lab Edition | Firmware image is encrypted/opaque — no vendor marker in cleartext. |
| Lab Midnight (headset / dongle / keyboard / mouse), Lab Nightfall (headset / dongle / keyboard), Lab Daybreak keyboard | 2.4 GHz / HID peripherals; no readable vendor strings in the available dumps. |

A device marked "unknown" here can usually still be identified by connecting to it and
querying over Bluetooth, or from FCC internal photos — see below.

## Reproduce it

```sh
./scan.sh /path/to/a/directory/of/firmware
```

`scan.sh` runs `strings` and looks for chip/vendor markers. Point it at firmware you
downloaded yourself. For a device you own, the most reliable check needs no files at all:

```sh
bluetoothctl info <MAC>     # Modalias vXXXX = Bluetooth-SIG company ID; vendor UUIDs
```

`v05D6` in the Modalias is Zhuhai JieLi. FCC internal photos (search the product's FCC ID
at a filing mirror) show the chip markings directly and touch nothing.

## FCC

JLab's FCC grantee is **PEAG, LLC dba JLab Audio** (grantee code `2AHYV`). Each product's
own FCC ID is printed on the device or packaging and is searchable at the FCC database or a
mirror such as fccid.io; the internal-photo exhibit usually shows the main chip's markings.

| Product | FCC ID |
|---|---|
| JBuds Lux ANC | 2AHYV-JBLUX |

(One confirmed entry; add rows as they're verified from a device label or an FCC filing.)

## Contributing

Add a row only with a stated method and an honest confidence mark. If you can connect to a
device, a Bluetooth company ID or a photographed chip marking is worth more than any guess.

## Scope and provenance

This repository is deliberately limited to the identity of parts. It does not describe how
any firmware works and is not derived from reverse-engineering one. Chip, vendor and SDK
names are referenced descriptively to identify hardware; all trademarks belong to their
owners. This is not affiliated with or endorsed by JLab, JieLi, Realtek or Airoha.

## License

Facts are not copyrightable, but the text and tables here are offered under
**CC BY 4.0** (see `LICENSE`). Swap it if you prefer another.
