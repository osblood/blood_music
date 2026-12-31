# Create, Arrange, Mix & Export Your First Song in 5 Minutes

You can produce a complete 48 kHz stereo song — with custom lyrics, transposed score, balanced stems, cover art, and lossless FLAC export — in five minutes using only the built-in desktop studio (`hmusic_ui`). No external accounts or cloud API keys are required; Blood Music works out of the box with its offline 48 kHz synthesizer and upgrades seamlessly to the local **ACE Music V1 Flash** Apple Silicon MLX model when you want full neural audio.

## Minute 1: Pick Inspiration or Write a Prompt

Start by opening **Prompts** in the top navigation bar to browse all **200 multilingual example prompts** spanning 31 languages and 28 genre families, or switch to **Mine** to reuse prompts you saved earlier.

1. Filter by genre family (`Jazz`, `Pop`, `Rock`, `Electronic`, `Folk`, `R&B`, `Country`, `Classical`) or language (`en`, `ja`, `fr`, `es`, `ko`, `zh`, `instrumental`), or click **Random** for a surprise starting point.
2. Click **Load** to send any prompt into the **Create** composer for customization, or click **Generate** to produce a song immediately.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 3: The Prompts library with 200 built-in multilingual examples, genre and language filters, search across 31 languages, and one-click Load or Generate." -->
![Blood Music Prompts Workspace](img/prompts_dark.png)

In the **Create** workspace, the left composer pane supports three creation modes — **Songs**, **Speech**, and **Sounds** — plus **Simple** (one-sentence prompt + **Expand**) and **Advanced** (full caption, structured `[Intro]`/`[Verse]`/`[Chorus]` lyrics, output mode `Audio` / `Score+Audio` / `Score`, length, BPM, and `×1`–`×4` batch count).

Click **Options** in the top-right bar to adjust looped-transformer generation defaults:

- **1 Pass (24L):** Fastest draft preview.
- **2 Passes (32L):** Recommended default balance of musical structure and speed.
- **3 Passes (40L):** Maximum harmonic richness and lyrical alignment.
- **Play While Generating:** Streams audio as soon as the first 768-frame window completes.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 4: Generation Settings modal (Options) controlling looped-transformer passes (24L / 32L / 40L) and live Play While Generating streaming." -->
![Blood Music Generation Settings Modal](img/generate_modal_dark.png)

## Minute 2: Audition & Iterate Without Losing a Take

When you click **Generate Song**, the new track appears at the top of your **Library** and loads into the right-hand inspection pane. Press **Play** in the bottom transport bar to audition it immediately while inspecting its **48 kHz Stereo Waveform**, **Lyrics & Sections**, and **ABC Score (Stage 2)**.

Every track supports seven non-destructive, versioned edits directly below its title:

<!-- mdbooklet:avoid-break-start -->
| Action | When to Use It |
| --- | --- |
| **Retake** | Regenerate a fresh performance of the same caption and lyrics |
| **Rewrite** | Rework a lyric section while keeping the musical arrangement intact |
| **Insert** | Add a new bridge, solo, or verse section into the timeline |
| **Cut** | Trim an unwanted passage cleanly without re-generating the whole song |
| **Vary** | Create a stylistic variation with adjusted groove or instrumentation |
| **Remix** | Re-interpret the track in a new tempo, texture, or genre |
| **Cover** | Re-voice the arrangement with a new vocal style or instrumentation |
<!-- mdbooklet:avoid-break-end -->

Need a voiceover or ambient bed instead? Switch the composer tab from **Songs** to **Speech** (6 voice presets plus macOS 48 kHz neural voices) or **Sounds** (procedural stereo sound effects) — every clip lives in the same unified library.

## Minute 3: Arrange Notes & Mix 4 Stems in Studio

Open the **Studio** tab to refine the musical arrangement and stereo balance of the selected song:

1. **Transpose in one click:** Use `-1 Oct`, `-1`, `+1`, and `+1 Oct` in the top-right Studio bar to shift the entire song's key or vocal octave. The GPU **ABC Score Piano Roll** updates live.
2. **Edit the ABC Score directly:** Tweak chords, melody notes, tempo (`Q:`), or key (`K:`) in the **Editable ABC Notation Score** box and click **Apply Changes**.
3. **Balance the 4 stereo stems:** Adjust **Vocals**, **Drums**, **Bass**, and **Harmony** with independent **M** (Mute), **S** (Solo), and dB faders.
4. **Switch vocal timbre:** Pick `Original`, `Soprano`, `Baritone`, `Alto`, or `Choir` under **Voice Conversion / Singing Timbre**.
5. **Save or export:** Click **Save Mix** to bounce a new version to your library, **MIDI** for a Standard MIDI File (`.mid`), or **4 Stems** to export separated 48 kHz WAV stems.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 5: Studio workspace with GPU Piano Roll, transposition controls, 4-channel stereo stem mixer (Vocals, Drums, Bass, Harmony), vocal timbre conversion, and live ABC score editor." -->
![Blood Music Studio Workspace](img/studio_dark.png)

<!-- mdbooklet:page-break -->

## Minute 4: Spin Radio, Create Visuals & Assemble Your Cut

Once your song sounds right, explore Blood Music's three companion creative workspaces:

### Spin — Continuous AI Radio

Open **Spin** to launch an endless, customized listening session. Choose a curated **Preset Disc** (`Tokyo Midnight`, `Harbor Jazz`, `Sunset House`, `Acoustic Cabin`, `Nordic Cinema`), pick a **Rhythm Groove** (`Steady`, `Four-on-the-Floor`, `Swing`, `Syncopated`, `Half-Time`, `Waltz 3/4`), toggle any combination of `genre`, `instrument`, `mood`, and `voice` chips, select a tempo (`84`, `116`, or `124 BPM`), and click **Spin Next Song**. Use **Save Disc** to keep a favorite recipe.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 6: Spin continuous AI radio showing preset Discs, rhythm groove selectors, interactive genre/instrument/mood/voice ingredient chips, and live turntable playback." -->
![Blood Music Spin Workspace](img/spin_dark.png)

### Visuals — Audio-Reactive Video & Album Artwork

Open **Visuals** to pair your track with artwork and video frames. Choose from 6 **Audio-Reactive Video Themes** (`Spectrum Horizon`, `Vinyl Orbit`, `Lyric Cinema`, `Waveform Pulse`, `Aurora Ribbon`, `Retro VHS`), switch aspect ratio (`16:9 Landscape`, `9:16 Vertical`, `1:1 Square`), and click **Draw 4 Covers** to audition four album cover variants (`Use #1`–`Use #4`) in styles such as `Vinyl Aurora`, `City Pop Neon`, `Golden Jazz`, `Crimson Rock`, and `Nordic Ambient`.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 7: Visuals workspace previewing the Spectrum Horizon music video stage, aspect ratios, artwork styles, and a 4-cover gallery with one-click PNG export." -->
![Blood Music Visuals Workspace](img/visuals_dark.png)

### Editor — Multi-Track Timeline & Loudness Normalization

Open **Editor** to assemble a polished release cut across four synchronized lanes: **`V1 · Visuals`**, **`T1 · Lyrics`**, **`A1 · Vocals Stem`**, and **`A2 · Band Stems`**. Scrub the playhead (`-2s` / `+2s`), click **Split** to divide clips at the playhead, add or remove clips (`+ Clip` / `- Clip`), apply transitions (`Cross Dissolve`, `Fade Black`, `Zoom Pulse`, `Glitch`) and visual effects (`Glow`, `Old Film`, `Beat Shake`, `VHS`), click **Normalize** for streaming-ready `-14 LUFS` loudness, and click **Export Mix**.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 8: Multi-Track Editor aligning Visuals (V1), timed Lyrics captions (T1), Vocals Stem (A1), and Band Stems (A2) with transitions, effects, split editing, and -14 LUFS normalization." -->
![Blood Music Multi-Track Editor Workspace](img/editor_dark.png)

## Minute 5: Enable Local Neural AI & Export Everywhere

Open **Models & Setup** (or click the **AI Models** button in the top bar) to unlock full local neural generation on Apple Silicon with **ACE Music V1 Flash** (`Looped Qwen3.5 2B + DSpark + 2B DiT + Oobleck 48 kHz`):

1. Click **Download Flash MLX (~13 GB)** once (or run `make models` from the terminal) to install `acemusic`, the Apple MLX runtime, and model weights into `~/hero/var/blood_music/models`.
2. Click **Start MLX Engine** (or `make mlx-start`) to start the local resident engine at `http://127.0.0.1:23765`. All four status indicators turn green and the top bar switches to MLX automatically.
3. Choose your **Active Song Backend** (`MLX (Apple Silicon)`, `Blood Synth (Offline CPU)`, `audio.cpp (GGUF)`, or `ACE Music API`) and quantization precision (`4-bit`, `8-bit`, `BF16`, with `DSpark: ON` for faster speculative decoding).
4. Click **Export** (top right) or **FLAC** / **MIDI** / **4 Stems** / **Export Video PNG** anywhere in the studio, and open **Exports Folder** to grab your finished files.

<!-- mdbooklet:image width="100%" align="center" caption="Figure 9: Models & Setup workspace tracking the 4-step Apple Silicon MLX setup, active song backend selection, precision controls (4-bit / 8-bit / BF16 + DSpark), and quick folder links." -->
![Blood Music Models and Setup Workspace](img/settings_dark.png)
