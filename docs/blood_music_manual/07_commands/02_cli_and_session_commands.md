# CLI Subcommands & Engine Commands

## Headless CLI (`hmusic`)

| Subcommand | Flags | Description |
|---|---|---|
| `hmusic expand <IDEA>` | `[--instrumental] [--model M] [--json]` | Expand a brief idea into full caption, structured lyrics, BPM, and key via local oMLX Qwen4 |
| `hmusic run [CAPTION]` | `[--example ID] [--lyrics L] [--lyrics-file F] [--duration S] [--bpm N] [--passes 1\|2\|3] [--synth] [-o FILE]` | Generate 48 kHz stereo FLAC/WAV via Apple MLX (default when ready) or offline CPU synth |
| `hmusic plan <CAPTION>` | `[--lyrics L] [--duration S] [--bpm N] [--key K] [-o FILE]` | Render Stage 1 YAML `SongPlan` |
| `hmusic speech <TEXT>` | `[--voice soprano\|baritone\|alto\|choir\|vocoder] [--language L] [-o FILE]` | Synthesize 48 kHz speech via macOS neural `say` (or pure-Blood fallback) |
| `hmusic sfx <DESC>` | `[--duration S] [--seed N] [-o FILE]` | Synthesize 48 kHz stereo sound effect |
| `hmusic examples` | `[--query Q] [--language L] [--family F] [--json]` | Search all 200 ACE Music V1 Flash multilingual prompts |
| `hmusic separate <ID>` | `[-o DIR]` | Export `vocals.wav`, `drums.wav`, `bass.wav`, and `harmony.wav` |
| `hmusic midi <ID>` / `svg <ID>` | `[-o FILE]` | Export Standard MIDI (`.mid`) or printable treble-clef sheet music (`.svg`) |
| `hmusic picture <ID>` / `video <ID>` | `[--theme T] [--aspect 16:9\|9:16\|1:1] [-o FILE]` | Render procedural 480 px cover PNG or audio-reactive video frame |
| `hmusic spin` | `[--disc NAME] [-o FILE]` | Spin next continuous AI radio track |
| `hmusic exec <CMD> [JSON]` | — | Run any unified `Session.execute` command (`song.*`, `speech.*`, `sfx.*`, `spin.*`, `examples.list`) |
| `hmusic profile` | — | Report Looped Qwen3.5 2B geometry and local synthesis benchmark |
