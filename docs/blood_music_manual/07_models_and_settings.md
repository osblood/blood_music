# Models and settings

**In Models & Setup you install the large model, start it, and save your library.** The button **AI Models** at the top opens it too.

<!-- mdbooklet:image width="100%" align="center" caption="Models and Setup: the four steps of the large model, and the choice of engine." -->
![The screen Models and Setup](img/settings_dark.png)

## The large model

You need a Mac with Apple silicon, and about 13 GB of free space.

1. Press **Download Flash MLX**. It installs the app `acemusic` and fetches the model, a bit more than 10 GB. The top bar shows how far it is.
2. Press **Start MLX Engine**. Wait until the top bar says **MLX Ready**.
3. Make a song in **Create**. It is now made by the large model.

The same from the command line:

```bash
cd ~/hero/code/blood_music
make models        # install and download
make mlx-start     # start it
make mlx-status    # is it ready?
make mlx-stop      # stop it, and get the memory back
```

`acemusic` and the model come from [ACE Music](https://github.com/ACE-Music/ACE-Music-V1-Flash), and not from us.

## What the top bar says

| It says | It means |
| --- | --- |
| CPU Synth · Download AI Models | the small engine plays. This is normal without the large model |
| Downloading Flash | the model is on its way |
| Flash Downloaded · Click Start MLX | it is there, and does not run |
| MLX Loading Models... | it starts. Wait a moment |
| MLX Ready | the large model makes your songs |

## Which engine

Under **Active Song Backend** choose **MLX (Apple Silicon)** for the large model, or **Blood Synth (Offline CPU)** for the small one. The other two in the list do nothing yet.

## Options

**Options** at the top right has the number of passes of the large model: 1, 2 or 3. **It changes nothing yet**: the large model is not told what you chose. The same is true for the precision and for **DSpark**.

<!-- mdbooklet:image width="100%" align="center" caption="Options: the number of passes." -->
![The window Options](img/generate_modal_dark.png)

## Other buttons

| Button | What it does |
| --- | --- |
| **Save Library** | keeps your songs for the next time |
| **Exports Folder**, **Models Folder** | opens that folder |
| **Refresh** | looks again what is installed and what runs |
