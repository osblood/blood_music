# What Blood Music is

**With Blood Music you make a song from a few words, on your own machine.** You also get the notes, the separate tracks and a cover, and you can change them. It needs no account.

> **Part of Hero OS.** [Hero OS](https://bloodos.twin.tf/hero-os/) is all our apps together: one place to work for people and agents, on a machine that is yours. `hmusic` is one of them.

> **Read this before you begin.** The sound comes from one of two engines. The one that is in the app plays simple tones, as an old game computer does. Real songs with singing come from a large AI model, and that one runs only on a Mac with Apple silicon.

## Why we made it

You need a tune for a short video, or a song for a birthday. You say what you want, and you get a sound file. But one note is wrong, or the drums are too loud. With only that file you can do nothing about it, and you have to ask again and hope.

So the engine in Blood Music makes the notes first, and the sound from the notes. You move a note, set the song higher, make the drums softer, and play it again. Or you take the notes to another music app.

It follows [ACE Music V1 Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash), an open AI model for music. We thank its makers. Our app is written in Blood, the language of our apps. The large model is theirs.

## What it does

<!-- mdbooklet:avoid-break-start -->
| You want | You get |
| --- | --- |
| A song | sound as FLAC or WAV, the notes, MIDI, and sheet music to print |
| The separate tracks | four WAV files: vocals, drums, bass and harmony |
| A spoken line | a short clip with a voice |
| A sound, such as rain | a clip of 1 to 16 seconds |
| Pictures | a cover, and one picture in the style of a music video |
<!-- mdbooklet:avoid-break-end -->

To begin you have 200 examples, in 30 languages and without words.

At the left you write what you want. In the middle is your library. At the right is the song that you chose, with its waveform, its text and its notes. The player is at the bottom.

<!-- mdbooklet:image width="100%" align="center" caption="The screen Create, dark." -->
![The screen Create, dark](img/create_dark.png)

The button with the sun or the moon, at the top right, changes between light and dark. The other windows of Blood OS follow.

<!-- mdbooklet:image width="100%" align="center" caption="The same screen, light." -->
![The screen Create, light](img/create_light.png)

## How it fits together

<!-- mdbooklet:image width="100%" align="center" caption="Your words become a plan, and one of two engines makes the sound" -->
![You, the two apps, the plan, the two engines and your files](svg/parts.svg)

1. There are two apps. `hmusic_ui` is the window, and most people need only this one. `hmusic` does the same work from the command line, for a script, and can run as a service for other apps.
2. Your words become a plan: a title, a tempo, a key, the parts of the song and the notes.
3. One of two engines makes the sound. They are very different: see the table below.
4. The small engine plays the notes of the plan. The large one gets your words, and makes its own music from them.
5. The song goes to your library. From there you save it as sound, notes, sheet music or a picture.

| Engine | What you hear | Where |
| --- | --- | --- |
| **The small one** is in the app and works at once | simple tones, as an old game computer. Where the singer should be there is a melody without words. 16 seconds at most | every computer |
| **The large one** is the AI model ACE Music V1 Flash. It is another program, which runs beside the app | real songs with singing | only a Mac with Apple silicon, after a download of a bit more than 10 GB |

More in [How it works](09_how_it_works.md).

## What makes it different

- **You keep the notes.** You can change a song, and not only make another one.
- **Nothing leaves your computer.** Your words and your songs stay there. Only the download of the large model comes from the internet.
- **It works at once, also without the large model.** The small engine needs no graphics card and no download.
- **It also works without a window.** A script can make a song, a spoken line or a sound with one command.

A large model does better what most people want: a song with a real voice. But its recording does not follow the notes that you change in Studio.

## How far it is

- **It works:** songs of up to 16 seconds with the small engine, the notes, the mixer with four tracks, MIDI, sheet music and covers.
- **The large model does not run on Linux.** We have not measured how fast or how good it is on a Mac.
- **The library is not saved by itself.** Press **Save Library** before you close the window.
- **Some buttons do less than they say.** **Cut** and **Rewrite**, for example, make a whole new song, and do not change a part.
- **A "music video" is one picture**, and not a film. What you change in **Editor** is not in the file.
- On Linux there is no real voice for a spoken line. You hear tones.

All of it is in [What is not ready](11_what_is_not_ready.md).

## Where to go

| You want to | Read |
| --- | --- |
| install it | [Install and start](02_install_and_start.md) |
| make your first song | [Your first song](03_first_song.md) |
| write what you want to hear | [Create, Library and Prompts](04_create_and_prompts.md) |
| change notes and tracks | [Studio](05_studio.md) |
| make pictures, or let a disc choose | [Spin, Visuals and Editor](06_spin_visuals_editor.md) |
| use the large model | [Models and settings](07_models_and_settings.md) |
| write a script | [Commands](08_commands.md) |
| know why something goes wrong | [When it fails](10_when_it_fails.md), [What is not ready](11_what_is_not_ready.md) |
