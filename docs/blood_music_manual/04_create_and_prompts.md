# Create, Library and Prompts

**In Create you say what you want to hear, and every result goes to the library in the middle.**

## Write what you want

Choose at the top what you make: **Songs**, **Speech** or **Sounds**.

For a song there are two ways:

- **Simple**: one sentence. **Expand** makes a title, a description and a text from it. When oMLX runs, the button is **Qwen4 Expand** and the model writes them.
- **Advanced**: you fill in all of it yourself.

| Field or button | What it does |
| --- | --- |
| **Dice** | takes one of the examples |
| **Save** | keeps what you wrote, in **Prompts** under **Mine** |
| **Instrumental** | no singing |
| **Write Lyrics** | makes a text for the description |
| **1P**, **2P**, **3P** | the number of passes of the large model. It changes nothing yet |
| Length | 8 to 240 seconds. The small engine plays 16 at most |
| BPM | the tempo, 60 to 180 |
| **×1** to **×4** | how many songs at once |
| **Plan** | shows title, tempo, key and parts, without making the song |
| **Generate Song** | makes it. **Stop** ends it |

Put the parts of a text between square brackets, each on its own line:

```text
[Verse]
The harbour is quiet tonight
[Chorus]
Sail with me
```

## Speech and sounds

**Speech** says a line. Choose a voice and a language, and press **Speak & Play**. On a Mac the voices of the Mac speak. On Linux you hear only tones that are like a voice.

**Sounds** makes a sound from words such as *rain* or *thunder*. Press **Make SFX**.

## The library

Search or filter, and click a song to open it at the right. The **×** takes it out. **Sync MLX** brings in the songs that the large model made before.

Under the title of a song are its buttons:

| Button | What you get |
| --- | --- |
| **Like** | a mark on the song |
| **Reuse** | its words, back in the fields at the left |
| **Retake** | a new song from the same words |
| **Rewrite** | when oMLX runs, a new song with a new text. Without it, another song from the same words |
| **Insert** | a new song that is 8 seconds longer |
| **Cut** | a new song that is 6 seconds shorter |
| **Vary** | another song, with the same notes in Studio |
| **Remix** | a new song in the style deep house, 124 BPM |
| **Cover** | a new song in an acoustic style, with the same notes in Studio |
| **Stems** | the four tracks as WAV files |
| **Video**, **Editor** | opens that screen with this song |
| **Save** | the song as a file |

**Each of these makes a whole new song.** The old one stays in the library. They do not change one part and keep the rest.

## Prompts

**Prompts** has the 200 examples, and under **Mine** what you saved yourself. **Load** puts one in the fields, **Generate** makes the song at once.
