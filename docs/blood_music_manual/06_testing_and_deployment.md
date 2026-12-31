# Verification, Snapshots & Installation

Blood Music verifies every layer deterministically using Blood's guarded test runner (`--guard`), hostless PoraUI UI harnesses, GPU-textured headless PNG captures, and strict `hdocs` manual builds.

## Building & Installing

Run these standard targets from the repository root (`~/hero/code/blood_music`):

```bash
make install     # Build and install hmusic & hmusic_ui into ~/hero/bin
make run         # Build, install, restart hmusic, and launch hmusic_ui
make models      # Install acemusic MLX runtime + download ~13 GB weights
make mlx-start   # Start ACE Music V1 Flash MLX engine on 127.0.0.1:23765
make mlx-status  # Check readiness of the local MLX engine
make mlx-stop    # Stop the resident MLX engine
```

<!-- mdbooklet:page-break -->

## Quality Gates

<!-- mdbooklet:avoid-break-start -->
| Target | What It Verifies |
| --- | --- |
| `make test-libs` | Unit tests for all 5 `lib/music_*` libraries (prompt contract, ABC/MIDI/SVG, 48 kHz FLAC/WAV/Speech/SFX, 200 examples, engine) |
| `make test-server` | End-to-end OSchema RPC tests across all 5 domains (`library`, `song`, `spin`, `studio`, `system` — 27 methods) |
| `make test-app` | Hostless PoraUI harness click and workflow tests across Create, Studio, Spin, Visuals, Editor, Prompts, and Settings |
| `make check` | Full workspace OSchema generation check, type-check, lint, and guarded unit/RPC tests |
| `make snap` | Captures and validates 10 GPU-textured PNG screenshots (dark & light, ≥ 1280 px wide) in `target/snaps/` |
| `make docs-check` | Verifies chapter discovery order in `docs/blood_music_manual/` via `hdocs check` |
| `make docs-build` | Strictly builds PDF + ebook outputs via `hdocs build docs/blood_music_manual --strict` |
<!-- mdbooklet:avoid-break-end -->

## Headless Scene Captures

`hmusic_ui` supports deterministic GPU-textured PNG captures without opening an interactive desktop window, making visual regression checks reproducible on any developer workstation:

```bash
# List all built-in deterministic studio scenes
hmusic_ui --list-scenes

# Capture a specific workspace at 1280x820 in dark or light theme
hmusic_ui --scene studio --theme dark --size 1280x820 --snap studio_dark.png
hmusic_ui --scene create --theme light --size 1280x820 --snap create_light.png
```

## Troubleshooting

- **Top bar shows `CPU Synth · Download AI Mod...`:** Offline synthesis is active and works immediately. To enable full neural vocals and instruments on Apple Silicon, open **Models & Setup** and click **Download Flash MLX (~13 GB)** followed by **Start MLX Engine** (or run `make models && make mlx-start`).
- **MLX engine reports offline:** Verify port `23765` with `make mlx-status` and confirm weights exist under `~/hero/var/blood_music/models`.
- **Rebuilding this manual:** Run `hdocs check docs/blood_music_manual` followed by `hdocs build docs/blood_music_manual --strict`; outputs are written to `~/Downloads/blood-music-manual/`.
