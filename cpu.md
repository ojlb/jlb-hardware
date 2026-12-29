# CPU cores and instruction sets

What processor core and instruction-set architecture (ISA) each SoC uses. All of this is
from **public** sources: vendor material for the ARM-based parts, and independent
reverse-engineering projects for JieLi's proprietary cores. Nothing here is taken from
JLab firmware internals or from any private toolchain.

For a buyer this rarely matters; it matters for anyone writing or analysing firmware.

## JieLi — proprietary "pi32" cores

JieLi SoCs do **not** use ARM or RISC-V. They run JieLi's own CPU family, known in the
reverse-engineering community as **pi32** and its successor **pi32v2**. The AC700N /
AC701N / AC710N-class parts in JLab products are **pi32v2**.

What's publicly established about pi32v2:
- **32-bit** architecture with **variable-length instructions** — 16-bit and 32-bit forms
  (16-bit forms inherited from the original pi32), plus wider encodings (up to 48-bit /
  "3-iword").
- ELF machine identifier **`e_machine = 0xF1` (241)**.
- Versus pi32, pi32v2 can fold a comparison directly into an instruction, among other
  changes.
- **No official ISA manual is published by JieLi.** The practical references are the
  vendor toolchain's `objdump` and community decoders; the ISA has been recovered
  incrementally and is not 100% complete.

Public tooling / documentation (good starting points, independent of this repo):
- kagaimiq, *jielie* knowledge base — pi32 and pi32v2 pages:
  <https://kagaimiq.github.io/jielie/cpu/pi32.html>, <https://kagaimiq.github.io/jielie/cpu/pi32v2.html>
- kagaimiq, *ghidra-jieli* — Ghidra processor module for the JieLi cores:
  <https://github.com/kagaimiq/ghidra-jieli> (aleph-void fork has a fuller, CC0-licensed
  pi32v2 table: <https://github.com/aleph-void/ghidra-jieli>)
- kagaimiq, *jl-uboot-tool* — chip/architecture matrix:
  <https://deepwiki.com/kagaimiq/jl-uboot-tool/7.3-chip-architectures>
- Quarkslab firmware teardown (ISA background):
  <https://blog.quarkslab.com/nerd-life-weeks-firmware-teardown-we-were-right.html>

| JieLi part (in JLab gear) | Core | ISA |
|---|---|---|
| AC700N (BR36) | pi32v2 | pi32v2, variable-length 16/32-bit |
| AC701N (BR28) | pi32v2 | pi32v2 |
| AC710N | pi32v2 | pi32v2 |

## Realtek — ARM Cortex-M

| Part (in JLab gear) | Core | ISA | Notes |
|---|---|---|---|
| RTL8763B | ARM Cortex-M4F, ~40 MHz, with FPU | ARMv7E-M (Thumb-2) | from a published datasheet copy |
| RTL8773B / RTL8773C | ARM-based; exact core not officially confirmed | ARM (Thumb-2) | **not** the 2026 RTL8773**J** |

Caution: the newer **RTL8773J** (2026, "Bluetooth 7") is a multi-core
Cortex-M55 + Cortex-M33 part with HiFi DSPs — a *different* chip from the RTL8773B/C used
here. Don't carry its specs over.

Sources: Realtek RTL8763B product page / datasheet copy
<https://www.realtek.com/en/products/communications-network-ics/item/rtl8763b>,
<https://www.dianyuan.com/upload/community/2018/08/20/1534751733-34134.pdf>; RTL8773J (for
contrast only) <https://www.cnx-software.com/2026/09/21/realtek-rtl8773j-a-bluetooth-7-ready-cortex-m55-m33-microcontroller-with-hdt-support/>.

## Airoha

| Part | Core | ISA |
|---|---|---|
| AB1565 / AB1568 | not published in sources found | not published |

Airoha TWS SoCs are generally ARM-class with a dedicated audio DSP, but no authoritative
core/ISA figure for the AB1565 turned up, so it is left unstated.

## Summary

| Vendor | Core family | ISA | Public ISA docs? |
|---|---|---|---|
| JieLi | pi32v2 (proprietary) | pi32v2, variable-length | community RE only; no vendor manual |
| Realtek | ARM Cortex-M4F (RTL8763B) | ARMv7E-M / Thumb-2 | yes (ARM) |
| Airoha | unconfirmed (likely ARM) | unconfirmed | — |
