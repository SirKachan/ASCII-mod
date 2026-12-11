# ASCII Mod for Garry's Mod

\<p align="center">   \<strong>Turn the world of Garry's Mod into ASCII art.\</strong>   \<br>   A customizable post-processing effect that transforms the entire game screen into a world made of text characters. \</p>

\<p align="center">   \<a href="[https://steamcommunity.com/sharedfiles/filedetails/?id=3767683366](https://steamcommunity.com/sharedfiles/filedetails/?id=3767683366)">     \<strong>Steam Workshop\</strong>   \</a>   \&nbsp;•\&nbsp;   \<a href="[https://github.com/SirKachan/ASCII-mod](https://github.com/SirKachan/ASCII-mod)">     \<strong>Source Code\</strong>   \</a> \</p>

---

## Overview

**ASCII Mod** is a post-processing addon for **Garry's Mod (GMod)** that transforms the game's visual world into ASCII art.

Instead of displaying the usual rendered image, the mod recreates the entire scene using text characters. Every visible part of the game — including the environment, props, models, lighting, and other visual elements — becomes part of an ASCII-style image.

The result is a distinctive retro-computing aesthetic inspired by classic terminal graphics, text-based visuals, and old-school computer art.

The addon offers multiple visual options, allowing players to customize the appearance of the ASCII effect and experiment with different styles.

Whether you want to give Garry's Mod a retro terminal look, create unusual screenshots, record videos, or simply experiment with a completely different visual style, ASCII Mod provides a new way to experience the game.

## Features

### ASCII Post-Processing

- **Full-screen ASCII conversion** — transforms the entire rendered game world into ASCII-style graphics.
- **Character-based rendering** — reconstructs visual details using text characters instead of conventional image pixels.
- **Real-time visual effect** — applies the effect to the game image rather than replacing individual game models or textures.

### Visual Customization

The addon includes several options for changing the appearance of the effect:

- **Colored mode** — preserves color information in the ASCII representation.
- **Monochrome mode** — creates a classic black-and-white or single-color ASCII aesthetic.
- **Multiple character sets** — allows different character collections to be used when rendering the image.
- **Different visual styles** — provides alternative appearances for the ASCII effect.
- **Outline options** — adds outline-related visual styling to the effect.
- **Additional customization options** — further controls for experimenting with the final appearance.

These features make it possible to achieve different results, from recognizable colored scenes to stylized monochrome terminal graphics.

## Visual Style

ASCII Mod is designed around the idea of representing a fully rendered 3D game environment through text characters.

Depending on the selected visual configuration, the game can take on different appearances:

- Retro computer terminal aesthetics.
- Monochrome ASCII graphics.
- Colorful character-based imagery.
- Stylized text-based environments.
- Experimental and artistic post-processing effects.

The effect is intended to change the overall presentation of the game, rather than simply applying a conventional color filter.

## Installation

### Steam Workshop (Recommended)

The easiest way to install ASCII Mod is through the Steam Workshop.

[**SUBSCRIBE TO ASCII MOD ON STEAM WORKSHOP**](https://steamcommunity.com/sharedfiles/filedetails/?id=3767683366)

Installation steps:

1. Open the ASCII Mod page on Steam Workshop.
2. Click the **Subscribe** button.
3. Launch Garry's Mod through Steam.
4. Allow Steam to download the addon.
5. Enable the addon in the game's addon management interface if necessary.

Once installed and enabled, the addon will be available in Garry's Mod.

### Manual Installation

The source files are also available directly from GitHub.

1. Open this repository: [https://github.com/SirKachan/ASCII-mod](https://github.com/SirKachan/ASCII-mod)
2. Download the repository using **Code → Download ZIP**.
3. Extract the downloaded archive.
4. Place the addon folder in your Garry's Mod addons directory.

The usual location is:

```text
GarrysMod/
└── garrysmod/
    └── addons/
        └── ASCII-mod/
```

Make sure that `addon.json`, `lua/`, and `materials/` are located directly inside the addon directory.

## Repository Structure

The repository contains the Lua client-side implementation and the materials required by the post-processing effect.

```text
ASCII-mod/
│
├── lua/
│   └── autorun/
│       └── client/
│           └── ...
│
├── materials/
│   └── gui/
│       └── postprocess/
│           └── ...
│
├── addon.json
├── LICENSE
└── README.md
```

### Directory Description

| Path                         | Description                                                                 |
| ---------------------------- | --------------------------------------------------------------------------- |
| `lua/autorun/client/`        | Client-side Lua scripts responsible for loading and implementing the addon. |
| `materials/gui/postprocess/` | Material resources used by the post-processing effect.                      |
| `addon.json`                 | Addon metadata, including its title, description, type, and tags.           |
| `LICENSE`                    | MIT License governing the use and distribution of the source code.          |
| `README.md`                  | Project documentation.                                                      |

## Technical Information

| Property       | Information            |
| -------------- | ---------------------- |
| Project        | ASCII Mod              |
| Game           | Garry's Mod            |
| Addon Type     | Post-processing effect |
| Implementation | Lua                    |
| Execution      | Client-side            |
| Resources      | Garry's Mod materials  |
| Repository     | GitHub                 |
| Distribution   | Steam Workshop         |
| License        | MIT                    |

### How It Works

ASCII Mod uses Garry's Mod's client-side Lua environment and post-processing resources to produce its visual effect.

At a high level, the effect works by:

1. Obtaining the rendered game image.
2. Processing the image to create an ASCII-style representation.
3. Using character-based visual elements to reproduce the original scene.
4. Applying the selected visual style and color treatment.
5. Displaying the resulting image as a post-processing effect.

This approach changes the appearance of the rendered scene without requiring every individual model or map texture to be replaced with a custom ASCII version.

## Compatibility

ASCII Mod is developed for **Garry's Mod**.

The addon uses client-side Lua scripts and post-processing materials. Its functionality therefore depends on the game's rendering and addon systems.

For the best experience, use the Steam Workshop version and keep Garry's Mod updated.

## License

This project is distributed under the **MIT License**.

You are free to use, modify, and redistribute the source code under the conditions specified in the license.

See the [LICENSE](LICENSE) file for the complete license text.

## Links

- **Steam Workshop:** [https://steamcommunity.com/sharedfiles/filedetails/?id=3767683366](https://steamcommunity.com/sharedfiles/filedetails/?id=3767683366)
- **GitHub Repository:** [https://github.com/SirKachan/ASCII-mod](https://github.com/SirKachan/ASCII-mod)
- **License:** [MIT License](LICENSE)

---

\<p align="center">
&#x20; \<strong>ASCII Mod — See Garry's Mod through a different perspective.\</strong>
&#x20; \<br>
&#x20; \<sub>Made for Garry's Mod by Sir_Kachan.\</sub>
\</p>
