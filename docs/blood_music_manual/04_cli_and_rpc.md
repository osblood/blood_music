# CLI Reference & Headless Service

The headless **`hmusic`** binary runs every Blood Music workflow from the terminal or as a background Hero binary RPC service (`rpc_bin.sock`), with zero GUI or GPU dependencies.

## Command-Line Interface

<!-- mdbooklet:avoid-break-start -->
| Command | Purpose |
| --- | --- |
| `hmusic expand IDEA [--instrumental] [--model M] [--json]` | Expand a one-sentence idea into title, caption, structured lyrics, BPM, and key using local Qwen4 on oMLX (`:8000`) |
| `hmusic run [DESC] [--example ID] [--lyrics-file F] [--duration S] [--bpm N] [--passes 1\|2\|3] [-o out.flac]` | Generate a song via Apple MLX (`:23765`, auto-detected) or offline CPU synth and export 48 kHz lossless FLAC or WAV |
| `hmusic plan DESC [-o plan.yaml]` | Preview Stage 1 musical plan in ACE Music YAML format |
| `hmusic speech TEXT [--voice soprano\|baritone\|alto\|choir\|vocoder] [-o out.flac]` | Synthesize a 48 kHz Speech (TTS) clip |
| `hmusic sfx DESC [--duration S] [-o out.wav]` | Synthesize a 48 kHz stereo Sound Effect |
| `hmusic examples [--language LANG] [--family FAM] [--query Q] [--json]` | Search all 200 built-in multilingual prompts |
| `hmusic list [--json]` | List all songs, speech clips, and sound effects in the local library |
| `hmusic show ID [--json]` | Inspect a track's metadata, Stage 1 plan, lyrics, and Stage 2 ABC score |
| `hmusic export ID -o FILE` | Export mixed 48 kHz stereo audio as lossless `.flac` or `.wav` |
| `hmusic separate ID -o DIR` | Export separated `vocals.wav`, `drums.wav`, `bass.wav`, and `harmony.wav` |
| `hmusic midi ID -o score.mid` | Export the track's Stage 2 ABC score as Standard MIDI (SMF Type 0) |
| `hmusic svg ID -o staff.svg` | Render printable treble-clef sheet music as SVG |
| `hmusic picture ID -o cover.png` | Render 480 px procedural album cover art |
| `hmusic video ID --theme T --aspect A -o frame.png` | Render an audio-reactive Music Video frame (`16:9`, `9:16`, `1:1`) |
| `hmusic spin [--disc NAME] [-o out.flac]` | Generate a continuous Spin radio track from a preset Disc |
| `hmusic profile` | Benchmark local synthesis throughput and report looped-transformer geometry |
| `hmusic --server` / `--start` / `--stop` / `--status` / `--meta` | Run, manage, and inspect the Hero binary RPC daemon and embedded OSchema metadata |
<!-- mdbooklet:avoid-break-end -->

<!-- mdbooklet:page-break -->

## Common Terminal Recipes

```bash
# Search all 200 built-in multilingual prompts by genre family
hmusic examples --family jazz

# Generate a 48 kHz lossless FLAC song from Example 009
hmusic run --example 009 --passes 2 -o duet.flac

# Generate a custom song, then export separated stems, MIDI, sheet music, and video frame
hmusic run "Warm Tokyo city pop with Fender Rhodes and alto saxophone" --bpm 116 -o tokyo.flac
hmusic separate song_1 -o stems/
hmusic midi song_1 -o score.mid
hmusic svg song_1 -o staff.svg
hmusic video song_1 --theme vinyl_orbit --aspect 16:9 -o stage.png

# Synthesize 48 kHz Speech and stereo SFX
hmusic speech "Welcome to Blood Music" --voice soprano -o intro.flac
hmusic sfx "Rainstorm and distant thunder" --duration 6 -o storm.wav

# Generate a Spin radio track and inspect local synthesis performance
hmusic spin --disc tokyo -o spin.flac
hmusic profile
```

## OSchema Binary RPC Domains

When launched with `hmusic --server` (or `hmusic --start`), the backend listens on its Hero binary RPC socket (`rpc_bin.sock`) and exposes 27 typed methods across five OSchema domains defined in `services/blood_music/oschemas/`:

<!-- mdbooklet:avoid-break-start -->
| Domain | Methods | Auth Scope | Purpose |
| --- | --- | --- | --- |
| `library` | 2 | `music.library` | Search the 200 multilingual prompt catalog and query active backend status |
| `song` | 16 | `music.song` | Plan, generate, inspect, retake/replace/remix/cover, delete, and export songs, speech, SFX, MIDI, SVG, covers, and video frames |
| `spin` | 3 | `music.spin` | Inspect Spin radio state, toggle ingredient chips, and spin the next track |
| `studio` | 4 | `music.studio` | Edit ABC scores, transpose key/octave, update stem mixer channels, and export separated stems |
| `system` | 2 | `public` / `@readonly` | Liveness `ping` and runtime `health` summary |
<!-- mdbooklet:avoid-break-end -->

The next chapter renders the live SVG data-model and RPC flow diagrams directly from `services/blood_music/oschemas/`.
