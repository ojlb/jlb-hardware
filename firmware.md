# Firmware images

Facts taken directly from JLab's publicly distributed update files (`.ufw`) — no
reverse-engineering. The update-file size is a useful proxy: it bundles the images written
to the device, so the on-board flash must be at least roughly this large. It is an
**approximate lower bound**, not an exact flash size (the file may include several
partitions and padding, and flash also holds settings and a second copy).

Versions and region tags are read from the file names / cleartext. Region prefixes seen:
`EN`, `EU`, `TF` (JLab's own labels; not interpreted further here).

| Product | Regions/versions seen | Largest image | Flash is at least |
|---|---|---|---|
| Epic Party 104 | EN 0.0.x | 3.47 MB | **4 MiB** |
| GO Party 102 / 102-33 | EN/EU | 2.17 MB | **4 MiB** |
| Pop Party 101 | EN/EU | 2.16 MB | **4 MiB** |
| JBuds Party 103 | EN | 2.07 MB | **4 MiB** |
| JBuds Pods ANC | EN/EU | 1.97 MB | 2–4 MiB |
| Flex | EN | 1.69 MB | 2 MiB |
| GO 3 | EN 0.1.7.1 | 1.52 MB | 2 MiB |
| GO Work 2 | EN 2.3.4.0 / EU 2.4.3.9 | 1.39 MB | 2 MiB (measured) |
| JBuds Lux ANC | EN/EU/TF 0.2.x | 1.26 MB | 2 MiB |
| GO Pods ANC | EN | 1.07 MB | 2 MiB |
| Epic Open Sport | EN/EU 0.0.3.x | 1.06 MB | 2 MiB |
| Studio 2 Wireless (+new look) | EN 0.0.1.7 / EU 2.0.0.8 | 1.01 MB | 2 MiB |
| Rewind Wireless 2 | EN/EU | 0.82 MB | 1–2 MiB |
| Studio Wireless+ | EN/EU | 0.82 MB | 1–2 MiB |
| Studio Pro Wireless+ | EN/EU | 0.81 MB | 1–2 MiB |
| JBuds Mini | EN | 0.80 MB | 1–2 MiB |
| Work Buds | EN | 0.76 MB | 1–2 MiB |
| GO Pop ANC | EN/EU | 0.74 MB | 1–2 MiB |
| JBuds Mini ANC | EN | 0.73 MB | 1–2 MiB (image is encrypted; chip unconfirmed) |

Sizes are the update-file byte counts rounded to 0.01 MB (1 MB = 1,000,000 bytes).

Only the GO Work 2's flash is independently confirmed (2 MiB SPI-NOR, measured). The rest
are inferred from image size alone.
