# Studio, Spin, Visuals, and Multi-Track Editor

Blood Music provides seven dedicated workspaces in `hmusic_ui`, sharing one live library and bottom player bar.

## Create & Waveform Editing

Switch between **Songs**, **Speech**, and **Sounds** in the left composer pane. In **Simple** mode, enter a single sentence and click **Expand** to generate a full production caption and structured lyrics; in **Advanced** mode, customize output mode (`Audio`, `Score + Audio`, `Score`), looped-transformer passes (`1P 24L`, `2P 32L`, `3P 40L`), batch count (`×1` to `×4`), length, and BPM.

Every generated song supports non-destructive versioned edits: **Retake**, **Rewrite**, **Insert**, **Cut**, **Vary**, **Remix**, and **Cover**, plus one-click **FLAC**, **MIDI**, and **Staff SVG** exports.

## Studio (Stems, Piano Roll & Voice Conversion)

The **Studio** workspace visualizes the active song's ABC score on a GPU Piano Roll with `-1 Oct`, `-1`, `+1`, and `+1 Oct` transposition controls. Below the roll, a 4-channel stereo stem mixer (`Vocals`, `Drums`, `Bass`, `Harmony`) offers Mute, Solo, and dB faders alongside zero-shot vocal timbre presets (`Original`, `Soprano`, `Baritone`, `Alto`, `Choir`) and **Save Mix** bounce-to-library.

![Blood Music Studio Workspace](img/studio_dark.png)

## Spin, Visuals, and Multi-Track Editor

- **Spin:** Continuous AI radio starting from curated preset Discs (`Tokyo Midnight`, `Harbor Jazz`, `Sunset House`, `Acoustic Cabin`, `Nordic Cinema`), live Rhythm Groove selectors, and toggleable Genre, Instrument, Mood, and Voice chips.
- **Visuals:** Live GPU preview of 6 audio-reactive Music Video themes (`Spectrum Horizon`, `Vinyl Orbit`, `Lyric Cinema`, `Waveform Pulse`, `Aurora Ribbon`, `Retro VHS`) across `16:9`, `9:16`, and `1:1` aspect ratios plus a 4-cover Album Artwork gallery.
- **Editor:** Multi-track timeline (`V1 · Visuals`, `T1 · Lyrics`, `A1 · Vocals Stem`, `A2 · Band Stems`) supporting **Split @Playhead**, **+ Add Clip**, **Normalize (-14 LUFS)**, transitions, and visual effects.

## Models & Setup (Local Apple MLX Neural Engine)

Open **Models & Setup** (or click the **AI Models** pill in the top bar) to monitor and manage the local **ACE Music V1 Flash** neural model (`Looped Qwen3.5 2B + DSpark + 2B DiT + Oobleck 48 kHz`) running natively on Apple Silicon via MLX:

1. **4-Step Live Status:** Tracks the `acemusic` binary, Apple MLX Python runtime, real downloaded weights size (`X.X / 13.0 GB` in `~/hero/var/blood_music/models`), and the resident MLX daemon (`http://127.0.0.1:23765`).
2. **One-Click Download & Engine Control:** Click **Download Flash MLX (~13 GB)** once to install the runtime and weights, then **Start MLX Engine** to load the model onto Apple Silicon.
3. **Instant Speech & Transcode:** Shows detected host capabilities (`macOS say` 48 kHz neural voices and `ffmpeg` multi-format export to MP3/M4A/Opus/Ogg).

![Blood Music Models & Setup Workspace](img/settings_dark.png)
