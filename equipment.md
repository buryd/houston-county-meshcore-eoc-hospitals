# Equipment recommendations

Buy 915 MHz radios only. Keep each radio indoors and put the antenna on the roof. These buildings already have power and a radio room, so a solar node is not the first purchase.

## Rooftop repeaters

One Heltec WiFi LoRa 32 V4, 915 MHz, at each site: Emory Warner Robins, the 911 center, the Lake Joy EOC, and Emory Perry. It is in the MeshCore repeater flasher, it has a screen so someone on the roof can see the name and the radio settings, and it is meant to live on USB power. Put a small LiPo on the board so a generator transfer does not reboot it, and plug the USB supply into the same UPS circuit as the radio room.

## Antennas

One 5 to 6 dBi fiberglass omni per roof, cut for 902–928 MHz, mounted above the roof edge and clear of the existing public-safety antennas. Houston County is flat enough that this pattern reaches the other sites and still hears a handheld nearby. An 8 dBi or taller stick flattens the beam and misses what is close in. Use a short run of LMR-400. Match the pigtail to the Heltec connector before ordering. Connect the antenna before applying power.

## Desk radios and the room server

People do not type on the rooftop box. Put a second 915 MHz board, flashed as a companion, on USB at the EOC desk, the 911 supervisor position, and each hospital emergency manager. A Heltec V4 is enough. A handheld such as a Seeed Wio Tracker L1 or LilyGO T-Echo is the better choice if that person has to leave the desk.

Flash one more indoor Heltec at the EOC as the room server. A room server stores recent posts so a radio can fetch them later. A repeater only forwards a packet as it passes. The room server does not extend coverage. It only has to hear the repeater in the same building. It holds a short history, not a permanent archive.

## Leave these out of the first order

Do not buy 868 MHz or 433 MHz versions. Do not start with a Station G2 or G3. Those high-power boards are the wrong fit for this narrow USA channel, and the range on these hops comes from roof height, not from a power amplifier. Do not use the little rubber antenna that comes in the box as the permanent roof antenna.

## Shopping list

| Role | Count | Buy |
|---|---|---|
| Rooftop repeater | 4 | Heltec V4, 915 MHz, plus LiPo |
| Roof antenna | 4 | 5–6 dBi 915 MHz fiberglass omni, short LMR-400 |
| Desk companion | 4 | Heltec V4, or a 915 MHz handheld if it must leave the desk |
| EOC room server | 1 | Heltec V3 or V4, indoor |
| Spare | 1 | One extra V4, one antenna, one pigtail |

After flashing, set every radio to the same preset the local repeaters already use:

```
set radio 910.525,62.5,7,5
```

Then reboot. Set transmit power to what that radio is authorized to use on this waveform, not to the highest number in the menu.
