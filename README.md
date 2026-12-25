# Conky Movie Themes

250 [Conky](https://github.com/brndnmtthws/conky) system monitor themes, one for every film in the IMDb Top 250. Each theme has its own animated scene, colors, fonts, section names and progress bars. Everything is drawn with Lua and Cairo; there are no image files to load.

![A selection of the themes](screenshots/all.jpg)

**[See all 250 themes in the gallery](GALLERY.md)**

## A few of them

| **The Godfather** | **The Matrix** | **The Wizard of Oz** | **Blade Runner** |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/godfather.jpg" alt="The Godfather" width="200"><br>`godfather` | <img src="screenshots/matrix.jpg" alt="The Matrix" width="200"><br>`matrix` | <img src="screenshots/wizardoz.jpg" alt="The Wizard of Oz" width="200"><br>`wizardoz` | <img src="screenshots/bladerunner.jpg" alt="Blade Runner" width="200"><br>`bladerunner` |
| **My Neighbor Totoro** | **Jaws** | **The Grand Budapest Hotel** | **Star Wars** |
| <img src="screenshots/totoro.jpg" alt="My Neighbor Totoro" width="200"><br>`totoro` | <img src="screenshots/jaws.jpg" alt="Jaws" width="200"><br>`jaws` | <img src="screenshots/budapest.jpg" alt="The Grand Budapest Hotel" width="200"><br>`budapest` | <img src="screenshots/starwars.jpg" alt="Star Wars" width="200"><br>`starwars` |
| **Mad Max: Fury Road** | **Rashomon** | **Ratatouille** | **La Haine** |
| <img src="screenshots/furyroad.jpg" alt="Mad Max: Fury Road" width="200"><br>`furyroad` | <img src="screenshots/rashomon.jpg" alt="Rashomon" width="200"><br>`rashomon` | <img src="screenshots/ratatouille.jpg" alt="Ratatouille" width="200"><br>`ratatouille` | <img src="screenshots/lahaine.jpg" alt="La Haine" width="200"><br>`lahaine` |

The network, process and weather values in the screenshots are sample data.

## What they show

- Clock, date and uptime
- CPU (total and per core), RAM including file cache, disk, swap and CPU temperature
- External drives, while they are mounted
- Local and public IP address, Wi-Fi name and signal, transfer rates with a history graph
- Disk read and write rates
- Top processes; click the list to open a task manager
- Weather for the cities you choose
- Kernel build progress, while you compile a kernel

Bars change color as values get high.

## Requirements

- Linux with X11
- Conky with Lua and Cairo support, built with Lua 5.3 or newer. Developed on Conky 1.19.6; on Debian, Ubuntu and Mint install `conky-all`.
- `curl` and `jq` for the weather and public IP
- A compositor such as picom, for a transparent background around the theme
- Fonts, see below
- Optional: `xdotool` and `python3` for the hand cursor over the process list, `pkexec` and a task manager for clicking on it

```sh
sudo apt install conky-all curl jq xdotool
```

### Fonts

The themes use about 25 font families. If one is missing, a default font is used instead and some text may not fit as well.

On Debian, Ubuntu and Mint:

```sh
sudo apt install fonts-lato fonts-league-spartan fonts-quicksand fonts-ubuntu fonts-urw-base35 \
    fonts-liberation fonts-dejavu-extra fonts-noto-core fonts-noto-cjk fonts-freefont-ttf xfonts-scalable
```

The weather icons need [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads); unpack it into `~/.local/share/fonts` and run `fc-cache`. The `matrix` theme also uses SauceCodePro Nerd Font from the same page.

## Install

```sh
git clone https://github.com/tanaydin/conky-movie-themes.git
cd conky-movie-themes
./switch.sh godfather
```

The folder can live anywhere, as long as its path has no spaces.

## Switching themes

```sh
./switch.sh            # list themes, * marks the running one
./switch.sh jaws       # switch to a theme
./switch.sh random     # switch to a random other theme
./switch.sh stop       # stop
```

Bind `/path/to/conky-movie-themes/switch.sh random` to a key in your desktop's keyboard settings to change themes with a shortcut. To start a theme at login, add `/path/to/conky-movie-themes/switch.sh jaws` to your autostart programs.

You can also start a theme directly: `conky -c /path/to/conky-movie-themes/conf/jaws.conf`

## Settings

Edit `settings.lua`, then switch to a theme again to restart it.

| Setting | Meaning |
|---|---|
| `cities` | Cities in the weather section |
| `processes` | Rows in the process list (max 10) |
| `head` | Monitor to draw on, `0` is the first |
| `alignment`, `gap_x` | Position on the screen |
| `taskmanager` | Program opened by clicking the process list |
| `kernel_dir`, `kernel_log`, `kernel_objects` | Kernel build log to follow; `kernel_dir = nil` turns this off |
| `wired`, `wifi`, `disk` | Device names; `nil` detects them automatically |

The themes are designed for 1080p and scale with the screen height.

## Good to know

- **Network requests:** the weather comes from [wttr.in](https://wttr.in), which receives your city names. The public IP is looked up once a minute at api.ipify.org, or checkip.amazonaws.com if that fails.
- **Root access:** clicking the process list opens the task manager as root through `pkexec`, which asks for your password.
- **Temperature:** read from the `coretemp` sensor (Intel). `k10temp` (AMD) is supported but untested.

## Files

| Path | Purpose |
|---|---|
| `conf/<theme>.conf` | Starts a theme |
| `settings.lua` | Your settings |
| `themes/<theme>.lua` | The scene, colors, titles and bars of a theme |
| `lib/engine.lua` | Drawing helpers and the sections shared by all themes |
| `lib/window.lua`, `lib/detect.lua`, `lib/helpers.lua` | Window setup, device detection, data |
| `scripts/` | Weather, public IP, kernel build and mouse cursor |

To make your own theme, copy a file in `themes/` and the matching file in `conf/`, and change the name inside the `.conf`. Code comments are partly in Turkish.

## License and disclaimer

The code is licensed under [GPL-3.0](LICENSE). This is an unofficial fan project, not affiliated with or endorsed by IMDb or any film studio. The scenes are original drawings inspired by the films; film titles and trademarks belong to their owners. The film list follows the IMDb Top 250 as of October 2026.
