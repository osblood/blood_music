# Commands

**`hmusic` makes songs, clips and files from the command line.** You do not need the window for it.

```bash
hmusic examples --family jazz                      # look for an example
hmusic run --example 009 -o duet.flac              # make a song from it
hmusic run "Warm city pop with saxophone" --bpm 116 -o tokyo.flac
hmusic speech "Welcome to my show" --voice soprano -o intro.flac
hmusic sfx "Rain and thunder" --duration 6 -o storm.wav
```

Put the words or the song first, directly after the command, and the options after them. The end of the file name says what you get: `.wav` is WAV, and everything else is FLAC.

## Make something

<!-- mdbooklet:avoid-break-start -->
| Command | What it does |
| --- | --- |
| `hmusic run WORDS -o FILE` | makes a song. When the large model runs, that one makes it |
| `hmusic speech TEXT -o FILE` | says a line. `--voice` is `soprano`, `baritone`, `alto`, `choir` or `vocoder` |
| `hmusic sfx WORDS -o FILE` | makes a sound of 1 to 16 seconds, with `--duration` |
| `hmusic spin -o FILE` | makes a song from a disc. `--disc` is `tokyo`, `harbor`, `sunset`, `cabin` or `cinema` |
| `hmusic plan WORDS` | shows the plan of a song. `-o plan.yaml` saves it |
| `hmusic expand IDEA` | makes a title, a description and a text from one sentence |
| `hmusic examples` | shows the 200 examples. `--query`, `--language` and `--family` make the list shorter |
<!-- mdbooklet:avoid-break-end -->

**Always give `-o` to `run`, `speech`, `sfx` and `spin`.** Without it you only see what was planned. Only the large model then saves `song.flac` by itself.

### Options of run

| Option | What it sets |
| --- | --- |
| `--example ID` | begins with one of the examples, such as `009` |
| `--lyrics TEXT`, `--lyrics-file FILE` | the text to sing |
| `--duration N` | the length in seconds. The small engine writes 16 at most |
| `--bpm N`, `--key KEY` | the tempo and the key |
| `--seed N` | another number gives another song from the same words |
| `--synth` | uses the small engine, also when the large one runs |
| `--json` | the answer as JSON |

## The four demo songs

These commands work on a song that is there already. **They know only the four songs that come with the app, `song_1` to `song_4`.** They do not see what you made in the window, or with `hmusic run`. So they are there to try out. For your own songs, use the buttons in the window.

| Command | What you get |
| --- | --- |
| `hmusic list` | the four songs |
| `hmusic show song_1` | all about one of them |
| `hmusic export song_1 -o song.flac` | the song, 12 seconds |
| `hmusic separate song_1 -o stems` | the four tracks in a folder, 8 seconds |
| `hmusic midi song_1 -o song.mid` | the notes, for another music app |
| `hmusic svg song_1 -o song.svg` | sheet music |
| `hmusic picture song_1 -o cover.png` | a cover |
| `hmusic video song_1 --theme vinyl --aspect 16:9 -o picture.png` | one picture. Other themes: `spectrum`, `cinema`, `pulse`, `aurora`, `vhs` |

## The service

`hmusic` can also run as a service, for other apps. The window does not need it.

| Command | What it does |
| --- | --- |
| `hmusic --start`, `--stop`, `--restart` | starts it, stops it, or both |
| `hmusic --status` | does it run? |
| `hmusic --logs -n 50` | the last 50 lines that it wrote |
| `hmusic --version` | which version it is |
| `hmusic --help` | all commands |
