# Install and start

**You build both apps from the source with `make install`, and then you start `hmusic_ui`.** It works at once, with the small engine.

## Install

You need Linux or macOS, and the folder `blood_music` with `blood_lib` and `blood_oschema` beside it.

```bash
cd ~/hero/code/blood_music
make setup         # looks what is missing, such as Blood itself, and installs it
make install       # builds both apps and puts them in ~/hero/bin
```

## Start

```bash
hmusic_ui          # the window
hmusic --help      # all commands
```

If your computer does not find `hmusic_ui`, use the whole path: `~/hero/bin/hmusic_ui`.

The window needs nothing else to run. `--light` or `--dark` sets the look of this one window.

## What else it can use

Nothing here is needed to begin.

| Extra | What you get with it |
| --- | --- |
| `ffmpeg` | export as MP3, M4A, Opus and Ogg. Without it you have FLAC and WAV |
| `aplay`, on Linux | you hear the sound. A Mac has its own player |
| The large model, on a Mac with Apple silicon | real songs with singing. See [Models and settings](07_models_and_settings.md) |
| oMLX with a Qwen4 model, on port 8000 of this computer | a better text from a short idea |

## Where your things are

| What | Where |
| --- | --- |
| What you export | `~/hero/var/blood_music/exports` |
| Your library, after **Save Library** | `~/hero/var/blood_music/library.json` |
| The large model | `~/hero/var/blood_music/models` |

**The library is not saved by itself.** Before you close the window, open **Models & Setup** and press **Save Library**.
