# Command & Local AI API Reference Overview

Blood Music exposes its full songwriting, neural synthesis, mixing, Spin radio, and export workflow across four coordinated interfaces:

| Interface | Endpoint / Binary | Purpose |
|---|---|---|
| Native Desktop Studio | `hmusic_ui` | PoraUI GPU studio with 7 workspaces, Qwen4 Expand, Write Lyrics, Sync MLX, and direct `afplay` playback |
| Headless CLI | `hmusic <subcommand>` | Scriptable terminal generation, Qwen4 expansion, Speech/SFX, stems, MIDI, Staff SVG, and covers |
| OSchema Binary RPC | `hmusic --server` (`rpc_bin.sock`) | 27 typed RPC methods across `library`, `song`, `spin`, `studio`, and `system` |
| Local AI Daemons | oMLX `:8000` + Flash MLX `:23765` | Local `Qwen4-35B-A3B-oQ6e-mtp` songwriter paired with 10.12 GiB Apple MLX 48 kHz synthesizer |
