# Equipment recommendations

Buy 915 MHz radios only. All four buildings have emergency power. Keep every repeater indoors on that circuit and put only the antenna outside.

## Rooftop repeaters

One Heltec WiFi LoRa 32 V4, 915 MHz, indoors at each site: Emory Warner Robins, the 911 center, the Lake Joy EOC, and Emory Perry. It is in the MeshCore repeater flasher, it has a screen, and it lives on USB power from the emergency circuit. Put a small LiPo on the board so a generator transfer does not reboot it.

## Antennas

One 5 to 6 dBi fiberglass omni per roof, cut for 902–928 MHz, mounted above the roof edge and clear of the existing public-safety antennas. Houston County is flat enough that this pattern reaches the other sites and still hears a handheld nearby. An 8 dBi or taller stick flattens the beam and misses what is close in. Use a short run of LMR-400. Match the pigtail to the Heltec antenna port before ordering. Connect the antenna before applying power.

## Desk radios and the room server

People do not type on the rooftop box. Put a second 915 MHz board, flashed as a companion, on USB at the EOC desk, the 911 supervisor position, and each hospital emergency manager. A Heltec V4 is enough. A handheld such as a Seeed Wio Tracker L1 or LilyGO T-Echo is the better choice if that person has to leave the desk.

Flash one more indoor Heltec at the EOC as the room server. The mesh already works without the internet; the room server is for a different problem. A repeater only forwards a packet as it passes, so a companion that was off or out of range misses it. The room server keeps a short queue of recent posts and can push them when that radio comes back. It does not extend coverage. It only has to hear the repeater in the same building. A reboot clears the queue; it is not a permanent archive.

## Mounting

Leave a drip loop in the coax, and keep every new antenna several feet clear of the public-safety antennas. Bond a metal mast to the building ground if it is the highest metal on that roof. Do not drill a new hole in a hospital roof membrane. Any hospital mount needs facilities approval and has to stay clear of a helipad approach.

**Emory Warner Robins.** Radio in the equipment room. Antenna on a ballasted non-penetrating roof sled with a 5-foot mast, high enough to clear the parapet. Bring the LMR-400 over the roof edge or through a penetration that is already there.

**911 center, 200 Carl Vinson Parkway.** Radio in the equipment room, on the emergency circuit. If the annex already has a radio mast, put the omni on a stand-off arm, a few feet from the public-safety antennas. Otherwise use a 5-foot mast on a masonry wall bracket on the south wall, with the antenna above the eave.

**EOC, Fire Station 5 on Lake Joy Road.** Radio in the radio room, on the emergency circuit. First choice is a stand-off on the station’s existing radio mast. If that mast is not available, set a 10-foot galvanized pole beside the EMA building, south of the apparatus bay doors, and keep it out of the bay approach.

**Emory Perry.** Radio indoors on emergency power. Antenna on a ballasted non-penetrating roof sled with a 10-foot mast, so the omni clears the lower roof and the trees along Morningside Drive. Coax over the roof edge, with a drip loop.

## Leave these out of the first order

Do not buy 868 MHz or 433 MHz versions. Do not start with a Station G2 or G3. Those high-power boards are the wrong fit for this narrow USA channel, and the range on these hops comes from roof height, not from a power amplifier. Do not use the little rubber antenna that comes in the box as the permanent roof antenna.

## Shopping list

| Role | Count | Buy |
|---|---|---|
| Repeater | 4 | Heltec V4, 915 MHz, plus LiPo, indoors on emergency power |
| Roof antenna | 4 | 5–6 dBi 915 MHz fiberglass omni, short LMR-400 |
| Hospital mount | 2 | Ballasted non-penetrating sled; 5 ft mast at Warner Robins, 10 ft mast at Perry |
| 911 mount | 1 | Stand-off on the existing mast, or a masonry bracket and 5 ft mast |
| EOC mount | 1 | Stand-off for the station mast, or a 10 ft galvanized ground pole south of the bays |
| Desk companion | 4 | Heltec V4, or a 915 MHz handheld if it must leave the desk |
| EOC room server | 1 | Heltec V3 or V4, indoor |
| Spare | 1 | One extra V4, one antenna, one pigtail |

After flashing, set every radio to the same preset the local repeaters already use:

```
set radio 910.525,62.5,7,5
```

Then reboot. Set transmit power to what that radio is authorized to use on this waveform, not to the highest number in the menu.
