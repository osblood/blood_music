# Blood Music (`hmusic` & `hmusic_ui`)

Native local-first AI music creation studio and looped-transformer music generation service written in [Blood](https://blood-lang.org), porting the architecture and complete feature set of [ACE Music V1 Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash) onto Blood's first-party media packages (`audio`, `flac`, `image`) and the GPU-accelerated [PoraUI](https://porabuild.com/poraui/blood) desktop toolkit.

![Blood Music native GPU PoraUI desktop studio](docs/blood_music_manual/img/create_dark.png)

## Highlights

- **ACE Music V1 Flash Core & Prompt Contract (`lib/music_core`):** Byte-stable Qwen3.5 2B looped-transformer prompt formatting (`# Caption` / `# Lyric` / `# Reference`, `<|00000|>`..`<|32767|>` 25 Hz semantic tokens), 1/2/3-pass recurrent depth (24/32/40 effective layers), DSpark draft configuration, 768-frame / 30.72 s streaming window geometry (256-frame overlap, 512-frame hop), Stage 1 YAML `SongPlan` serialization, and structured lyrics section timing.
- **Editable ABC Scores, Standard MIDI & Sheet Music SVG (`lib/music_score`):** Full ABC notation parser and canonical formatter, whole-score semitone transposition, vocal octave shifting (`-1 Oct` / `+1 Oct`), binary Standard MIDI File (`.mid`, SMF Type 0) encoder, and printable treble-clef sheet-music SVG renderer.
- **48 kHz Stereo Multi-Stem Synthesis, Speech, SFX & Visuals (`lib/music_audio`):** Pure-Blood 48 kHz stereo 4-stem synthesis (`Vocals`, `Drums`, `Bass`, `Harmony`) with mute/solo/gain/pan mixing, soft-clip limiting, peak/RMS metering, lossless **FLAC** (`flac`) and **WAV** (`audio`) encoding, formant **Speech (TTS)** synthesis with 6 voice presets, procedural **Sound Effects (SFX)** synthesis, procedural vinyl/aurora **Album Cover Art**, and 6 audio-reactive **Music Video** themes (`16:9`, `9:16`, `1:1`).
- **All 200 Multilingual Example Prompts (`lib/music_examples`):** Complete 200-entry ACE Music V1 Flash prompt catalog spanning 31 languages and 28 genre families, searchable by keyword, language, or family, plus user-saved prompts (`Mine`) and random Dice discovery.
- **Unified Music Engine (`lib/music_engine`):** Songs, Speech, and Sounds in one library; Simple/Advanced prompt expansion; batch generation (`1..4`); full waveform editing (**Retake**, **Rewrite**, **Insert**, **Cut**, **Vary**, **Remix**, **Cover**); Studio voice conversion & stem mixdown; **Spin** continuous AI radio with preset Discs & rhythm grooves; **Multi-Track Editor** (`V1`, `T1`, `A1`, `A2`) with split/transitions/effects/loudness normalization; JSON disk persistence; and unified `Session.execute` JSON command engine.
- **Two-Program Hero Architecture (`hmusic` + `hmusic_ui`):**
  - **`hmusic` (`server/`):** Headless OSchema binary RPC service (`--server`, 5 domains / 27 RPC methods: `song`, `studio`, `spin`, `library`, `system`) + full CLI (`run`, `plan`, `speech`, `sfx`, `examples`, `list`, `show`, `export`, `separate`, `midi`, `svg`, `picture`, `video`, `spin`, `exec`, `profile`, `--start`, `--stop`, `--meta`) with **zero UI/GPU dependencies**.
  - **`hmusic_ui` (`ui/`):** Native PoraUI GPU desktop studio with 7 workspaces (**Create**, **Studio**, **Spin**, **Visuals**, **Editor**, **Prompts**, **Settings**), real local audio playback, Dark & Light themes, GPU-textured `--scene`/`--snap` captures, and live `--debug` automation.

## Quick Start

```bash
make check       # generate OSchema, check, lint, and run all library & RPC tests
make build       # build headless target/hmusic
make ui          # build native GPU desktop window target/hmusic_ui
make test-app    # run hostless PoraUI harness workflow tests across all workspaces
make snap        # capture 10 verified GPU-textured PNG snapshots in target/snaps/
make install     # install both hmusic and hmusic_ui into ~/hero/bin
make docs-build  # strictly validate and build docs/blood_music_manual/
```

### Headless CLI Examples

```bash
hmusic --server                                       # run OSchema binary RPC server on rpc_bin.sock
hmusic --meta                                         # print embedded OSchema metadata JSON
hmusic examples --family jazz                         # filter all 200 multilingual prompts
hmusic run --example 009 -o duet.flac                 # generate 48 kHz lossless FLAC from Example 009
hmusic speech "Hello from Blood OS" --voice soprano -o hi.flac
hmusic sfx "Rainstorm and distant thunder" --duration 6 -o storm.wav
hmusic separate song_1 -o stems/                      # export vocals/drums/bass/harmony WAV stems
hmusic midi song_1 -o score.mid                       # export Standard MIDI (.mid)
hmusic svg song_1 -o staff.svg                        # export sheet music staff SVG
hmusic video song_1 --theme vinyl_orbit --aspect 16:9 -o frame.png
hmusic spin --disc tokyo -o spin.flac                 # Spin radio track from preset disc
hmusic profile                                        # benchmark local synthesis & report LM config
```

## Documentation

See the full engineering and user manual in [docs/blood_music_manual/](docs/blood_music_manual/).

## License & Attribution

Licensed under Apache-2.0 (see [LICENSE](LICENSE)). Upstream attribution to `ACE-Music/ACE-Music-V1-Flash` is in [NOTICE](NOTICE).
