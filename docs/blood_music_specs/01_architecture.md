# Architecture

**Two binaries share five libraries: `hmusic` is the service and the command line, `hmusic_ui` is the window.** This book is for who works on Blood Music. Who uses it reads the *Blood Music Manual*.

Blood Music follows the Hero two-program Blood workspace standard: a headless OSchema binary RPC service and CLI (**`hmusic`** in `server/`) with zero UI or GPU dependencies, paired with a native GPU PoraUI desktop studio (**`hmusic_ui`** in `ui/`). Both programs compile against five pure-Blood libraries tracked in `lib.own` and connect directly to your local **Qwen4 on oMLX (`:8000`)** songwriter and **ACE Music V1 Flash on Apple MLX (`:23765`)** neural audio synthesizer.

<!-- mdbooklet:image width="100%" align="center" caption="Blood Music two-stage local Apple Silicon pipeline: Qwen4 on oMLX (:8000) writes production captions and lyrics; ACE Music V1 Flash (:23765) synthesizes 48 kHz studio audio." -->
![Blood Music Two-Stage Local AI Pipeline](images/pipeline.svg)

## Map

```mindmap
# Blood Music
- Create
  - Songs, Speech & Sounds
  - Simple & Advanced Modes
  - 7 edits, each a new song
- Studio
  - Piano Roll & Transposition
  - 4-Stem Stereo Mixer
  - ABC Score
- Spin & Prompts
  - 200 Examples
  - Discs
  - Groove & Mood Chips
- Visuals & Editor
  - 6 Themes
  - 4 Covers
  - 4-Lane Timeline
- Local Engine & RPC
  - CPU Synth & Apple MLX
  - hmusic CLI
  - 5 OSchema Domains (27 RPCs)
```

## Library stack

<!-- mdbooklet:avoid-break-start -->
| Package | Responsibility |
| --- | --- |
| `lib/music_core` | Byte-stable ACE Music V1 Flash prompt contract (`# Caption` / `# Lyric` / `# Reference`), Stage 1 YAML `SongPlan` serializer/parser, looped-transformer depth config (`24L`/`32L`/`40L`), 768-frame streaming windows, structured lyrics section timing |
| `lib/music_score` | ABC notation parser & canonical formatter, whole-score semitone transposer, vocal octave shift, binary Standard MIDI File (`.mid`, SMF Type 0) encoder, printable treble-clef sheet-music SVG renderer |
| `lib/music_audio` | 48 kHz stereo 4-stem synthesizer (`Vocals`, `Drums`, `Bass`, `Harmony`), channel mixer with mute/solo/gain/pan & soft-clip limiter, peak/RMS metering, lossless FLAC (`flac`) & WAV (`audio`) encoders, Speech/SFX synthesizers, procedural album covers & 6 audio-reactive Music Video themes |
| `lib/music_examples` | Complete 200-entry ACE Music V1 Flash multilingual prompt catalog (31 languages, 28 genre families) with keyword, language, and genre filtering |
| `lib/music_engine` | Unified `Session` engine: library lifecycle, Simple/Advanced prompt expansion, batch generation (`1..4`), Retake/Rewrite/Insert/Cut/Vary/Remix/Cover, Studio voice presets, Spin radio & Discs, Multi-Track Editor, JSON disk persistence, and `Session.execute` command dispatcher |
<!-- mdbooklet:avoid-break-end -->

## Three-Stage Looped-Transformer Pipeline

Every song moves through the ACE Music V1 Flash three-stage pipeline so you can inspect, edit, or regenerate any stage independently:

1. **Stage 1 — Musical Plan (YAML `SongPlan`):** Resolves title, BPM, musical key, time signature, language, duration, section breakdown, and caption metadata.
2. **Stage 2 — Editable Musical Score (ABC Notation):** Expresses chords, melody, and timing in canonical ABC notation, enabling exact transposition, Piano Roll editing, Standard MIDI (`.mid`), and sheet-music Staff SVG output.
3. **Stage 3 — 48 kHz Stereo Audio & Stems:** Decodes 25 Hz semantic music tokens (32,768 vocabulary, `<|00000|>`..`<|32767|>`) across overlapping **768-frame (30.72 s)** streaming windows (**256-frame overlap**, **512-frame hop**) through 16-step DiT flow matching and Oobleck 48 kHz decoding (on Apple MLX) or the built-in 48 kHz multi-stem CPU synthesizer.

The looped Qwen3.5 2B backbone trades compute depth for harmonic and structural fidelity by running its recurrent middle block 1, 2, or 3 times:

```chart
type  = "bar"
title = "Looped Qwen3.5 2B Effective Depth by Recurrent Pass Mode"
x     = ["1 Pass (Fast Draft)", "2 Passes (Balanced Default)", "3 Passes (Max Fidelity)"]

[[series]]
name = "Effective Transformer Layers"
data = [24, 32, 40]
```

## Two binaries

- **`hmusic` (`server/`):** Headless OSchema binary RPC daemon (`--server`) exposing 5 domains (`library`, `song`, `spin`, `studio`, `system` — 27 RPC methods total) over `rpc_bin.sock`, plus the full command-line interface. Compiles cleanly on headless Linux servers and build-farm workers without graphics libraries.
- **`hmusic_ui` (`ui/`):** Native GPU desktop studio built with PoraUI, rendering full-resolution GPU textures (cover art, 48 kHz stereo waveform, MIDI Piano Roll, turntable disc, music video stage), real local audio playback, deterministic `--scene`/`--snap` PNG capture, and `--debug` JSON-RPC inspection.
