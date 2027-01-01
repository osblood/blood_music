# When it fails

**Look for what you see in the left column.**

| What you see | What to do |
| --- | --- |
| There is no sound when you press Play | on Linux, install `aplay`. It is in the package `alsa-utils`. Look at the volume at the bottom right |
| The song is only simple tones | this is the small engine. For real singing you need the large model: see [Models and settings](07_models_and_settings.md) |
| The song ends after 16 seconds | the small engine plays no more than that |
| My songs are gone | the library is saved only by **Save Library** in Models & Setup. What you exported is still in `~/hero/var/blood_music/exports` |
| Only the demo songs are there, and I did save | the file `library.json` cannot be read. The app then begins with the demo songs, without a word. Do not press **Save Library**: first copy the file to another place |
| "Transcode Failed" | install `ffmpeg`. MP3, M4A, Opus and Ogg need it. FLAC and WAV do not |
| "CPU Synth · Download AI Models" at the top | this is no fault. The large model is not there, and the small engine plays |
| "MLX Submit Failed", or "MLX service unreachable" | the large model does not run. Press **Start MLX Engine**, or type `make mlx-start`. `make mlx-status` says whether it is ready |
| The download of the model does not go on | press **Refresh** in Models & Setup. Look whether there is room on the disk. Or do it with `make models`, which shows what happens |
| "oMLX Offline" | no songwriter runs on port 8000. **Expand** then works with simple rules |
| "blood_music does not know this command" | `retake`, `replace`, `remix` and `cover` stand in the help, but do not work yet. Use the buttons in the window |
| `hmusic separate` gives another song than yours | the command knows only the four demo songs. Use **Stems** in the window |

When the service does not do what you expect, look at what it wrote:

```bash
hmusic --status
hmusic --logs -n 50
```
