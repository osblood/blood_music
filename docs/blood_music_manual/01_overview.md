# Introduction to Blood Music

**Blood Music** (`blood_music`) is a native, local-first AI music creation studio and headless RPC service written in [Blood](https://blood-lang.org). It brings the complete workflow of [ACE Music V1 Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash) to your desktop with instant offline playback, zero cloud lock-in, and one-click local Apple Silicon MLX acceleration.

> **Part of Hero OS.** [Hero OS](https://bloodos.twin.tf/hero-os/) is all our apps together: one place to work for people and agents, on a machine that is yours. `hmusic` is one of them.

Blood Music ships as two lightweight programs: **`hmusic_ui`** (a GPU-accelerated PoraUI desktop studio) and **`hmusic`** (a headless CLI and OSchema binary RPC service with zero UI dependencies). Everything you compose, edit, mix, and export stays on your machine.

## What You Can Create

<!-- mdbooklet:avoid-break-start -->
| Area | What Blood Music Does | Outputs |
| --- | --- | --- |
| **Songs** | Turn a one-line idea or full lyrics into a structured song with musical score and 48 kHz stereo audio | FLAC, WAV, ABC Score, MIDI, Staff SVG |
| **Speech & Sounds** | Synthesize local 48 kHz voiceovers (6 vocal presets / macOS neural voices) and stereo sound effects (SFX) | 48 kHz FLAC, WAV |
| **Studio & Stems** | Edit notes on a GPU Piano Roll, transpose key or octave, convert vocal timbre, and balance 4 stereo stems | Separated WAV stems (`Vocals`, `Drums`, `Bass`, `Harmony`), bounced mix |
| **Spin Radio** | Stream continuous AI radio from curated preset Discs, rhythm grooves, and live genre/instrument/mood chips | Endless library tracks + saved Discs |
| **Visuals & Editor** | Render 6 audio-reactive music video themes, generate 4-cover artwork sets, and arrange a 4-lane timeline | `16:9`, `9:16`, `1:1` video frames, 480 px covers, `-14 LUFS` normalized mixes |
| **CLI & Binary RPC** | Automate generation, separation, and batch exports from scripts or other Hero services over `rpc_bin.sock` | 5 OSchema domains, 27 RPC methods |
<!-- mdbooklet:avoid-break-end -->

## Studio Overview

```mindmap
# Blood Music
- Create
  - Songs, Speech & Sounds
  - Simple & Advanced Modes
  - 7 Non-Destructive Edits
- Studio
  - GPU Piano Roll & Transposition
  - 4-Stem Stereo Mixer
  - Voice Conversion & ABC Score
- Spin & Prompts
  - 200 Multilingual Examples
  - Continuous AI Radio Discs
  - Live Groove & Mood Chips
- Visuals & Editor
  - 6 Audio-Reactive Themes
  - 4-Cover Album Art Gallery
  - 4-Lane Timeline & -14 LUFS
- Local Engine & RPC
  - Offline CPU Synth & Apple MLX
  - Headless hmusic CLI
  - 5 OSchema Domains (27 RPCs)
```

## Native GPU Desktop Studio (Dark & Light Themes)

Blood Music launches directly into the **Create** workspace with your composer on the left, your live **Library** in the center, the active track's cover art, 48 kHz stereo waveform, lyrics, and ABC score on the right, and a persistent audio player along the bottom. Click the sun/moon icon in the top-right toolbar at any time to switch between Dark and Light themes.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 1: Blood Music Create workspace in Dark theme showing the composer, live song library, 48 kHz stereo waveform, structured lyrics, and Stage 2 ABC score." -->
![Blood Music Create Workspace (Dark Theme)](img/create_dark.png)

<!-- mdbooklet:image width="100%" align="center" caption="Figure 2: Blood Music Create workspace in Light theme — toggleable live from the top toolbar without interrupting playback." -->
![Blood Music Create Workspace (Light Theme)](img/create_light.png)

<!-- mdbooklet:page-break -->
