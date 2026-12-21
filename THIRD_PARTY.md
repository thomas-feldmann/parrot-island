# Third-party components

| Component | Where | License |
|---|---|---|
| [Popochiu](https://github.com/carenalgas/popochiu) 2.2.2 by Mateo Robayo Rodríguez and contributors | `addons/popochiu/`, GUI template in `game/gui/` | MIT, see `addons/popochiu/LICENSE` |
| [Godot Engine](https://godotengine.org/) 4.7.2 (in the release builds) | executables | MIT, see <https://godotengine.org/license> |
| [Instrument Serif](https://github.com/Instrument/instrument-serif) | `schriften/instrument-serif.ttf` | SIL Open Font License 1.1, see `schriften/OFL-Instrument-Serif.txt` |
| [Open Sans](https://github.com/googlefonts/opensans) (shipped with Popochiu) | `addons/popochiu/engine/objects/gui/fonts/open_sans_regular.ttf` | SIL Open Font License 1.1 |

Changes to Popochiu: the bundled fonts "monkeyisland_1991" and "Minecraftia" were removed, because their licenses are unclear. The GUI themes and history lines that used them now use Open Sans. Some small fixes are listed in `CHANGELOG.md`.
