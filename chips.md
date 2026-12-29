# Chip specifications

Per-chip detail for the SoCs in the [survey](README.md). Figures here come from **public
vendor material** (datasheets, product pages, launch announcements) and public
reverse-engineering projects — not from JLab's firmware internals.

Sourcing is explicit per vendor. Where a vendor does not publish a figure, this says so
rather than guessing. In particular, **JieLi does not publish RAM/flash sizes**, and the
third-party numbers in circulation contradict each other, so those cells are left as
"not publicly documented."

## JieLi (Zhuhai JieLi Technology)

Used by most JLab earbuds/headphones. JieLi parts carry a die number (`AC###N`) and a
platform codename (`BRxx`).

| | AC700N | AC701N | AC710N |
|---|---|---|---|
| Platform codename | BR36 | BR28 | (not confirmed) |
| CPU architecture | pi32v2 (JieLi's own 32-bit ISA) | pi32v2 | pi32v2 |
| On-chip RAM | not publicly documented | not publicly documented | not publicly documented |
| On-chip flash | varies by variant / external SPI NOR | varies / external SPI NOR | varies / external SPI NOR |
| Bluetooth | Dual-mode (Classic + LE), BT 5.x | Dual-mode, BT 5.x | Dual-mode, BT 5.x |
| Seen in JLab products | GO Work 2, GO Pop ANC, JBuds Mini, Rewind Wireless 2, Studio (Pro) Wireless+, Work Buds | JBuds Lux ANC, Epic Open Sport, Flex, GO Pods ANC, Studio 2 Wireless | GO 3 |

Notes, all from public sources:
- The die ↔ codename mapping (**AC700N = BR36**, **AC701N = BR28**) and the pi32v2
  architecture are documented by the community `jielie` / `jl-uboot-tool` projects.
- JieLi's 2021 launch described the **AC700N series** as a Bluetooth-audio SoC line with
  hybrid ANC (feed-forward, feedback and hybrid modes), ~4.8 mA idle current, and a
  QFN32 4×4 mm package for headset variants.
- Newer JieLi families use on-chip code encryption, which is why most JLab `.ufw` payloads
  read as high-entropy data rather than cleartext.
- For a concrete flash example, the GO Work 2 uses an **external 2 MiB SPI-NOR** (Puya,
  JEDEC id `85 60 15`) — measured on a unit, see the survey.

## Realtek

Used by several JBuds Air / Lab models. Realtek publishes official specs.

### RTL8763B (dual-mode BT5 audio SoC)
| Item | Value |
|---|---|
| CPU | ARM Cortex-M4F with FPU, 40 MHz |
| ROM | 768 KB |
| MCU RAM | 128 KB data (16 KB × 8) + 16 KB cache (8 KB × 2) |
| DSP RAM | 176 KB (8 KB × 22) |
| Built-in flash | 1 MB (8 Mbit) on the BF/BFR variants; external serial flash also supported |
| Bluetooth | BT 5, dual-mode; TX +10 dBm; RX −94 dBm (2M EDR) |
| Audio | SBC, AAC; up to 24-bit/192 kHz; DAC ~102 dBA SNR |
| Power | integrated battery charger, up to 400 mA |

### RTL8773B / RTL8773C (flagship audio SoC)
BT 5.x, integrated Hi-Fi-class DSP, HD-codec support, and a built-in ANC/ENC engine.
Realtek does not publish RAM/flash figures for this part in the sources found, so those are
left blank. Seen in the Lab Daybreak headset.

## Airoha

### AB1565 / AB1568
Airoha describes the AB1565/AB1568 as a low-power, highly integrated SoC supporting
**LE Audio and Bluetooth 5.3**, with integrated **hybrid ANC** and microphone noise
suppression. CPU, memory and detailed ANC figures are not published in the sources found.
Seen (single-source, treat as a lead) in the Epic Lab Edition.

## Sources

- JieLi families & architecture — community RE: <https://github.com/kagaimiq/jielie/blob/main/chips/index.md>, <https://deepwiki.com/kagaimiq/jl-uboot-tool/7.3-chip-architectures>
- JieLi AC700N launch (ANC modes, idle current, package) — <https://www.sohu.com/a/468747378_100193168>
- JieLi RAM figures conflict (why none is published here) — <https://www.xuanjiai.cn/blog-hardware-guide>
- Realtek RTL8763B — official product page: <https://www.realtek.com/en/products/communications-network-ics/item/rtl8763b>; datasheet copy: <https://www.dianyuan.com/upload/community/2018/08/20/1534751733-34134.pdf>
- Realtek RTL8773B/C — distributor summary (unofficial): see the vendor's product index
- Airoha AB1565/AB1568 LE Audio / BT 5.3 — <https://embeddedcomputing.com/application/networking-5g/airoha-sets-10-year-milestone-with-bluetooth-le-audio-certification-end-devices-with-airoha-bluetooth-le-audio-chips-will-be-widely-available-in-1h-2023>

Trademarks belong to their owners. Not affiliated with or endorsed by JLab, JieLi, Realtek
or Airoha.
