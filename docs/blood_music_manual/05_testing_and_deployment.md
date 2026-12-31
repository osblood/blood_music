# Verification, Snapshots & Installation

Blood Music verifies every layer deterministically using Blood's guarded test engine (`--guard`), hostless PoraUI harnesses, GPU-textured headless PNG snapshots, and strict documentation validation.

## Quality Gates

```bash
make test-libs     # Unit tests for all 5 lib/music_* packages (prompt contract, ABC/MIDI/SVG, 48 kHz FLAC/WAV/Speech/SFX, 200 examples, engine)
make test-server   # End-to-end OSchema RPC tests across all 5 domains (27 methods)
make test-app      # Hostless PoraUI Harness click/workflow tests across Create, Studio, Spin, Visuals, Editor
make check         # Full workspace type-check, lint, OSchema sync check, and guarded tests
make snap          # Capture and validate 10 GPU-textured PNG snapshots (dark & light) in target/snaps/
make docs-build    # Strictly validate and build PDF + ebook manual via hdocs
make install       # Atomically install hmusic and hmusic_ui into ~/hero/bin
```

## Headless Scene Captures

`hmusic_ui` supports deterministic GPU-textured captures without opening an interactive window:

```bash
hmusic_ui --list-scenes
hmusic_ui --scene studio --theme dark --size 1280x820 --snap studio.png
```
