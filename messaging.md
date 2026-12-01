# EOC messaging: hospitals and ARES

Use one EOC companion for both audiences. Put each audience on its own channel.

## Setup on the EOC desk radio

1. Keep the **public** channel for ARES and anyone else on the mesh.
2. Add the private channel `hc-eoc` for Emory Warner Robins and Emory Perry only.
3. Add the two hospital companions as **contacts** if you also need one-to-one direct messages.

Share the private channel key in person or by QR code at the desk. Do not send that key on the public channel. Do not load it onto rooftop repeaters.

## Day to day

| Audience | Where the EOC sends it |
|---|---|
| Both hospitals, as a group | Private channel `hc-eoc` |
| One hospital only | Direct message to that hospital’s companion |
| ARES | Public channel (or a hashtag like `#ares-hc` if you want ARES traffic in its own open room) |

## Example

- “Open the private channel and tell both hospitals the diversion status” → send on `hc-eoc`.
- “Ask Warner Robins only for bed count” → DM that hospital contact.
- “Tell ARES to stand by at Fire Station 5” → send on the public channel.

## Rules

- Do not put hospital incident text on the public channel.
- Do not put ARES traffic on `hc-eoc` unless those ARES radios have been given that private key on purpose.
- Any MeshCore repeater on the USA preset can forward the packets. Repeaters cannot read private-channel or direct-message text.
- Patient records and criminal-justice data stay on the systems already approved for that information. This mesh is for operational coordination text.
- The EOC room server holds recent posts for a companion that was off or out of range. The mesh itself does not need the internet; the room server is not a substitute for Slack or email, and it is not a permanent archive.
