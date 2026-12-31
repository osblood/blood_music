# Architecture & Workspace Layout

Blood Music follows the Hero two-program Blood workspace standard: a headless OSchema binary RPC service and CLI (`hmusic` in `server/`) with zero UI or GPU dependencies, paired with a native GPU PoraUI desktop studio (`hmusic_ui` in `ui/`). Both share five pure-Blood libraries tracked in `lib.own`.

## Library Architecture

| Package | Responsibility |
| --- | --- |
| `lib/music_core` | Byte-stable ACE Music V1 Flash prompt contract, `SongPlan` YAML serializer/parser, looped-transformer config (24/32/40 layers), 768-frame streaming windows, structured lyrics parser |
| `lib/music_score` | ABC notation parser & canonical formatter, semitone transposer, vocal octave shift, Standard MIDI (`.mid`) SMF Type 0 encoder, treble-clef sheet-music SVG renderer |
| `lib/music_audio` | 48 kHz stereo 4-stem synthesizer (`Vocals`, `Drums`, `Bass`, `Harmony`), mixer with mute/solo/gain/pan & soft-clip limiter, lossless FLAC & WAV encoders, Speech/SFX synthesizers, procedural album covers & 6 audio-reactive Music Video themes |
| `lib/music_examples` | Complete 200-entry ACE Music V1 Flash multilingual prompt catalog (31 languages, 28 genre families) with search & filtering |
| `lib/music_engine` | Unified `Session` engine: library lifecycle, Simple/Advanced expansion, batch generation, Retake/Rewrite/Insert/Cut/Vary/Remix/Cover, Studio voice presets, Spin radio & Discs, Multi-Track Editor, disk JSON persistence, and JSON command dispatcher |

## Binary Split

- **`hmusic` (`server/`):** Implements 5 OSchema domains (`song`, `studio`, `spin`, `library`, `system` — 27 RPC methods total) over `rpcbin.sock`, plus full headless CLI commands.
- **`hmusic_ui` (`ui/`):** Native GPU desktop application using PoraUI components, full-resolution GPU textures (cover art, stereo waveform, piano roll, turntable disc, music video stage), real local audio playback, deterministic `--scene`/`--snap` capture, and `--debug` automation.
