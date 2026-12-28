# Hazey Car Loader

Turn my cars on and off with one click. For PC, game version 1.0.2.1.

![Hazey Car Loader](screenshot.png)

This is only the loader. The cars are separate downloads on my mod page.

## What it does

- ON/OFF button for every car
- UPDATE button when you add a newer version of a car
- "Uninstall old car..." removes a car you installed before: pick its old folder with the backup
- Backs up your original files first and checks everything it writes
- Lets you use the S65 and the M5 E39 together

## How to use

1. Download the zip from **Releases** and unzip it
2. Put the car zips in the `cars` folder, no need to unzip them
3. Close the game and the launcher
4. Open `Hazey Car Loader.cmd` and pick your game folder (the one with `levels.rpf`)
5. Click OFF next to a car to turn it on

More help is in [README.txt](README.txt).

## Supported cars

| Car | Replaces | Spawn name |
|---|---|---|
| ABT Audi RS7-R | Obey Animus | `animus` |
| Audi RS5 Coupe | Obey 8F Drafter | `drafter` |
| BMW M3 CS Touring | Jugular | `jugular` |
| BMW M5 E39 | Karin Feroci | `feroci` |
| Mercedes-AMG S65 W222 | Benefactor Schafter V12 | `schafter3` |
| Porsche 911 GT3 RS | Pfister Comet S2 | `comet7` |
| Volkswagen Golf R | Declasse Akane | `akane` |

It only works with cars made by hazey.

## Is it safe?

There is no .exe and it does not use the internet. You can read everything it does:

| File | What it is |
|---|---|
| `Hazey Car Loader.cmd` | Starts the app |
| `files/loader.ps1` | All work on files: backup, writing, checking |
| `files/window.ps1` | Only the window and buttons |
| `files/shared.dat` | Combined light data, so the S65 and the M5 E39 work together |

- It changes three files in your game folder (`levels.rpf`, `packs.rpf` and `ttdb_vehicles.ttpf`) and keeps its backup there too, in `Hazey Car Loader data`.
- Outside the game folder it only reads the cars you give it, the old car folder you pick, and backups in folders named after my cars next to the app. It remembers your game folder in `files/game-folder.txt`.
- "Turn all off" puts your original files back.

## Problems?

Open an issue and tell me:
- what happens exactly, with a screenshot
- which car and which version (see the README of the car)
- which other mods you use

Made by hazey.
