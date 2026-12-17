# Jais design

Jais is a minimalist Garmin watch face where the time is only decoration. I'm building it first for my Forerunner 265.

## Why

I use my Garmin as a tracker and wear a regular watch on my other wrist, so I don't need the Garmin to tell me the time. A face that ignores the time completely feels dead though. On Jais, the time moves something on the screen (a dot along an arc, a few lit bits, a highlighted cell), but it isn't meant to be read at a glance. What I do want to read are my stats: battery, Body Battery, steps.

## Principles

- **Time is ornament.** It changes a position or a highlight, never shows up as a big readable number.
- **Black, with one accent.** A clean black background, greys for the structure, and one accent colour you pick. The name comes from "noir de jais", jet black.
- **Stats stay put.** Each complication sits in a fixed place, with an icon and a plain number. Only the ornament moves.
- **Light on the battery.** One redraw a minute, no seconds, no animation. Black pixels are off on an AMOLED screen, so a mostly black face costs little to show.
