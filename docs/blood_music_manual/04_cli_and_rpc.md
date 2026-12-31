# CLI Reference & OSchema RPC Backend

The headless `hmusic` binary exposes every workflow from both the command line and Hero's binary RPC protocol (`rpc_bin.sock`).

## Command Line Interface

| Command | Purpose |
| --- | --- |
| `hmusic run [DESC] [--example ID] [--lyrics-file F] [--duration S] [--bpm N] [--passes 1\|2\|3] [-o out.flac]` | Generate a song and export 48 kHz FLAC or WAV |
| `hmusic plan DESC [-o plan.yaml]` | Preview Stage 1 musical plan in ACE Music YAML format |
| `hmusic speech TEXT [--voice soprano\|baritone\|alto\|choir\|vocoder] [-o out.flac]` | Synthesize a 48 kHz Speech clip |
| `hmusic sfx DESC [--duration S] [-o out.wav]` | Synthesize a 48 kHz stereo Sound Effect |
| `hmusic examples [--language LANG] [--family FAM] [--query Q] [--json]` | Search all 200 built-in multilingual prompts |
| `hmusic list [--json]` / `hmusic show ID [--json]` | Inspect library songs, plans, and ABC scores |
| `hmusic export ID -o FILE` | Export mixed audio as lossless FLAC or 48 kHz WAV |
| `hmusic separate ID -o DIR` | Export separated `vocals.wav`, `drums.wav`, `bass.wav`, `harmony.wav` |
| `hmusic midi ID -o score.mid` / `hmusic svg ID -o staff.svg` | Export Standard MIDI (`.mid`) or sheet music Staff SVG |
| `hmusic picture ID -o cover.png` / `hmusic video ID --theme T --aspect A -o frame.png` | Render album artwork or audio-reactive Music Video frame |
| `hmusic spin [--disc NAME] [-o out.flac]` | Generate a continuous Spin radio track |
| `hmusic profile` | Benchmark synthesis throughput and print looped-transformer geometry |
| `hmusic --server` / `--start` / `--stop` / `--status` / `--meta` | Run and manage the Hero binary RPC service |

## OSchema RPC Domains

All contracts live in `services/blood_music/oschemas/` and are compiled into `server/gen/` via `hoschema`:

- **`song` (16 methods):** `song_plan`, `song_generate`, `song_list`, `song_get`, `song_retake`, `song_replace`, `song_remix`, `song_cover`, `song_delete`, `song_export`, `song_picture`, `song_midi`, `song_staff_svg`, `song_video`, `song_speech`, `song_sfx`.
- **`studio` (4 methods):** `studio_score_set`, `studio_transpose`, `studio_stem_set`, `studio_separate`.
- **`spin` (3 methods):** `spin_status`, `spin_toggle`, `spin_next`.
- **`library` (2 methods):** `examples_list`, `backend_info`.
- **`system` (2 methods):** `ping`, `health`.
