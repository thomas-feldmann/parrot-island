# The Secret of Parrot Island

A short point-and-click pirate adventure made with [Godot 4.7](https://godotengine.org/) and [Popochiu 2.2](https://github.com/carenalgas/popochiu).

At dawn, the pirate **Barbara Rossa** stands on the harbour gallows. Her ship has been confiscated. Her parrot **Polly** imitates the harbour master's voice, the signal cannon fires, and Barbara escapes in a dinghy to Duck Island. There she has to find out where her ship was taken.

Polly has a goal of her own. She is the only parrot for miles around and wants to find others of her kind. On Duck Island the two hear about a legendary island full of parrots that is on no map. Finding it is the goal of the whole story. This release contains the first chapter only.

![Title screen](docs/screenshots/title.png)

| | |
|---|---|
| ![Gallows prologue](docs/screenshots/gallows.png) | ![Beach of Duck Island](docs/screenshots/beach.png) |
| ![Lantern Quay](docs/screenshots/lantern-quay.png) | |

## What is in version 0.1.0

- A playable prologue at the gallows and the first chapter: beach, watch hut, Lantern Quay with four shops, ending at Dock Three.
- Nine verbs and an inventory. Left click does the obvious action, right click looks at things.
- English and German.
- The game saves automatically when you change rooms and after you solve a puzzle.

## Download and play

Get the archive for your system from the [Releases](https://github.com/thomas-feldmann/parrot-island/releases) page and unpack it.

- **Linux (x86_64):** run `parrot-island.x86_64`. You may have to allow execution first: `chmod +x parrot-island.x86_64`.
- **Windows (x86_64):** run `parrot-island.exe`. The file is not signed, so Windows SmartScreen may warn you. Choose "More info" and then "Run anyway".

The game uses Godot's OpenGL compatibility renderer.

## Controls

| Input | Action |
|---|---|
| Left click | Do the suggested action |
| Right click | Look at |
| Click Polly | Get a hint for the current puzzle |
| `J` | Open the logbook (from Lantern Quay on) |
| `Esc` | Open or close the game menu |
| `F8` | Skip the prologue |
| `F11` | Toggle fullscreen |

## Run from source

1. Install Godot 4.7.2 (standard build, not .NET).
2. Clone this repository and open the folder in Godot, or run `godot --path .` in it.
3. The Popochiu dock on the right of the editor lists rooms, characters and inventory items.

Puzzles and dialogue live in `game/rooms/<room>/hotspots/<name>/*.gd`. Game state and Polly's hints are in `game/popochiu_globals.gd`. All texts are in `texte.csv`: the first column is the key (the English text), followed by the English and German translations.

Most code comments are in German, because the game started as a German project.

## Build the release archives

Install the Godot 4.7.2 export templates (Editor → Manage Export Templates), then run:

```sh
tools/build.sh 0.1.0
```

The archives and a `SHA256SUMS.txt` file end up in `build/`.

## Automated playthrough

`tools/durchspielen.gd` plays the whole chapter from the title screen to the end, saves and loads the game, and writes a screenshot after every step. It only runs when it is switched on with an `override.cfg` file. That works in the editor project and next to an exported game.

```sh
printf '[application]\nconfig/name="Parrot Island Test"\n[autoload]\nDurchspielen="*res://tools/durchspielen.gd"\n' > override.cfg
PARROT_TEST_OUT=/tmp/parrot-test PARROT_TEST_LANG=en godot --path .
rm override.cfg
```

The different `config/name` keeps the test save apart from your real save game. Lines starting with `PRÜF` in the output show the state after each step, and the run ends with `PRÜF ENDE`. Version 0.1.0 passed this run as a Linux build and as a Windows build under Wine.

## Known issues

- When you start the game from a terminal, it prints parse errors for Popochiu's editor dialogs (`create_object`, `EditorInterface`). These dialogs only exist in the Godot editor. The game is not affected.
- The art is AI-generated placeholder art, see below.

## How it was made

The game design, story and puzzles are by Thomas Feldmann. The code was written with the help of AI coding assistants (Claude Code by Anthropic and Codex by OpenAI). **All backgrounds, character sprites and item pictures were made with AI image generators** and then cut and placed by hand. The short music loop was synthesised in code. These pictures are placeholders. They may be replaced by hand-drawn art later.

The game is inspired by the classic point-and-click adventures of the late 1980s and early 1990s. It is an original story and is not affiliated with or endorsed by any game publisher.

## License

The game code, texts and art in this repository are released under the [MIT License](LICENSE). Third-party components keep their own licenses, see [THIRD_PARTY.md](THIRD_PARTY.md).
