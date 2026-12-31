# Introduction to Blood Music

**Blood Music** (`blood_music`) is a native, local-first AI music creation studio and headless RPC service written in [Blood](https://blood-lang.org), porting the workflows and architecture of [ACE Music V1 Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash) onto Hero's one-binary service architecture and the GPU-accelerated [PoraUI](https://porabuild.com/poraui/blood) desktop toolkit.

## Core Capabilities

- **Songs, Speech, and Sounds:** Generate full songs with lyrics and musical scores, synthesize formant Speech (TTS) clips across 6 voice presets, and create stereo Sound Effects (SFX) in one unified library.
- **Looped Transformer Contract:** Implements ACE Music V1 Flash's three-stage pipeline — Stage 1 YAML `SongPlan`, Stage 2 editable ABC musical score, and Stage 3 25 Hz semantic music tokens (32,768 vocabulary) with 1, 2, or 3 recurrent block passes (24, 32, or 40 effective layers) and overlapping 768-frame streaming windows.
- **200 Multilingual Example Prompts:** Includes all 200 curated ACE Music V1 Flash prompts spanning 31 languages and 28 genre families, alongside personal saved prompts (`Mine`) and instant random Dice discovery.
- **Studio, Spin, Visuals, and Editor:** Separate and mix 48 kHz stereo stems (`Vocals`, `Drums`, `Bass`, `Harmony`), inspect and transpose ABC scores on a GPU Piano Roll, export Standard MIDI (`.mid`) and printable Staff SVG, spin continuous AI radio from preset Discs, preview 6 audio-reactive Music Video themes, and arrange clips on a multi-track timeline.

![Blood Music Create Workspace](img/create_dark.png)
