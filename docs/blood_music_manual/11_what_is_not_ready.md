# What is not ready

**Some buttons are there and do less than their name says.** Here is the list, so that you do not have to find out.

## Songs

- The small engine does not sing. It plays 16 seconds at most.
- The large model runs only on a Mac with Apple silicon. We have not measured how fast or how good it is.
- **Retake**, **Rewrite**, **Insert**, **Cut**, **Vary**, **Remix** and **Cover** each make a whole new song. They do not change a part and keep the rest.
- **+ Reference**, **+ Singer** and **+ Style** are only marks. They change nothing in the song.
- The voices in Studio do not change a song. Only speech uses them.
- With **×2** to **×4**, only the last song goes to the large model.
- The backends **audio.cpp** and **ACE Music API** do nothing of their own. The small engine plays.
- The number of passes, the precision and **DSpark** are not passed on to the large model.

## The library and the player

- The library is not saved by itself. Press **Save Library** in Models & Setup.
- You can move the slider of the player, but **Play** begins again at the start.
- **Spin** makes one song for each press. It does not go on by itself.

## Pictures and the editor

- A "music video" is one picture, and not a film.
- What you change in **Editor** is not in the file. **Export Mix** saves the song as it was. **Normalize** does not change the sound.

## Speech

- On Linux there is no real voice. You hear tones.

## Commands

- `retake`, `replace`, `remix` and `cover` stand in `hmusic --help`, and do not work.
- The commands on a song know only the four demo songs, and not your library.
- The service and the window each keep their own songs: a song of one is not in the other.
