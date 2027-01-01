# Service and engine commands

**`hmusic --server` serves 27 methods in five domains on `rpc_bin.sock`, and `hmusic exec` runs a command of the engine directly.** The commands that a person types are in the *Blood Music Manual*.

## RPC domains

The contract is in `services/blood_music/oschemas/`. The next page draws it.

<!-- mdbooklet:avoid-break-start -->
| Domain | Methods | Auth scope | Purpose |
| --- | --- | --- | --- |
| `library` | 2 | `music.library` | search the 200 examples, and ask which backend is active |
| `song` | 16 | `music.song` | plan, generate, inspect, retake, replace, remix, cover, delete and export songs, speech, sounds, MIDI, SVG, covers and video frames |
| `spin` | 3 | `music.spin` | the state of Spin, its ingredients, and the next track |
| `studio` | 4 | `music.studio` | the ABC score, transposition, the mixer channels, and separated stems |
| `system` | 2 | see the schema | `ping` and `health` |
<!-- mdbooklet:avoid-break-end -->

The service keeps its library in memory. It starts with the four demo songs, exports 12 seconds, and always uses the small engine.

## Engine commands

| Command | Purpose |
| --- | --- |
| `hmusic exec CMD [JSON]` | runs a command of `Session.execute`: `song.*`, `speech.*`, `sfx.*`, `spin.*`, `examples.list` |
| `hmusic profile` | reports the geometry of the looped transformer, and measures the local synthesis |
| `hmusic --server [NAME]` | runs the service in the foreground, for tests under another name |
| `hmusic --meta` | prints the schemas that are in the binary, as JSON |

## Gaps in the command line

- `retake`, `replace`, `remix` and `cover` are in `CLI_HELP` in `server/cli.blood`, but have no branch there. They end in "does not know this command". The RPC methods of these names do exist.
- `expand` works, and is not in `CLI_HELP`.
- The commands on a song ID open `Session.demo()`. So they see only `song_1` to `song_4`.
- `first_positional` does not skip the value of `--voice`, `--disc`, `--theme`, `--aspect` and `--model`. So the text or the ID has to come before these options.
