# Hazey Car Loader

Turn my cars on and off with one click. For PC, game version 1.0.2.1.

![Hazey Car Loader](screenshot.png)

The loader and all my cars are on this page. Download only the cars you want.

## What it does

- ON/OFF button for every car
- UPDATE button when you add a newer version of a car
- "Uninstall old car..." removes a car you installed before: pick its old folder with the backup
- Backs up your original files first and checks everything it writes
- Lets you use the S65 and the M5 E39 together

## How to use

1. Download [Hazey Car Loader](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/Hazey%20Car%20Loader%20%28by%20hazey%29.zip) and unzip it
2. Download the cars you want from the list below and put the zips in the `cars` folder, no need to unzip them
3. Close the game and the launcher
4. Open `Hazey Car Loader.cmd` and pick your game folder (the one with `levels.rpf`)
5. Click OFF next to a car to turn it on

More help is in [README.txt](README.txt).

## Supported cars

| Car | Version | Replaces | Spawn name | Download |
|---|---|---|---|---|
| ABT Audi RS7-R | 1.2 | Obey Animus | `animus` | [Download (22 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/ABT%20Audi%20RS7-R%20%28by%20hazey%29.zip) |
| Audi RS5 Coupe | 1.2 | Obey 8F Drafter | `drafter` | [Download (20 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/Audi%20RS5%20Coupe%20%28by%20hazey%29.zip) |
| Audi RS6 Avant GT | 0.4 (early version) | Albany V-STR | `vstr` | [Download (22 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/Audi%20RS6%20Avant%20GT%20%28by%20hazey%29.zip) |
| BMW M3 CS Touring | 1.3 | Jugular | `jugular` | [Download (22 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/BMW%20M3%20CS%20Touring%20%28by%20hazey%29.zip) |
| BMW M5 E39 | 1.2 | Karin Feroci | `feroci` | [Download (19 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/BMW%20M5%20E39%20%28by%20hazey%29.zip) |
| Mercedes-AMG GT Black Series | 0.1 (early version) | Bravado Banshee | `banshee` | [Download (18 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/Mercedes-AMG%20GT%20Black%20Series%20%28by%20hazey%29.zip) |
| Mercedes-AMG S65 W222 | 1.3 | Benefactor Schafter V12 | `schafter3` | [Download (21 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/Mercedes-AMG%20S65%20W222%20%28by%20hazey%29.zip) |
| Porsche 911 GT3 RS | 1.3 | Pfister Comet S2 | `comet7` | [Download (18 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/Porsche%20911%20GT3%20RS%20%28by%20hazey%29.zip) |
| Volkswagen Golf R | 1.4 | Declasse Akane | `akane` | [Download (18 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/cars/Volkswagen%20Golf%20R%20%28by%20hazey%29.zip) |

The Hazey Car Loader only works with cars made by hazey. The credits of the 3D models are in the README inside each zip.

Using Real Florida Overhaul? Untick "Car badges" in its installer (Customize parts), otherwise it overwrites the S65, M5, RS5, RS7-R and M3 Touring.

## Add-on cars (nothing gets replaced)

These are extra cars. They do not replace a car, and no game file on your disk is changed. They do not go in the `cars` folder of the Hazey Car Loader.

| Car | Version | Drives and sounds like | Spawn code | Download |
|---|---|---|---|---|
| BMW M3 CS Touring | 0.2 (test version) | Jugular | `0x09B2D002D0E18DE2` | [Download (7 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/add-on%20cars/BMW%20M3%20CS%20Touring%20ADD-ON%200.2%20%28by%20hazey%29.zip) |
| BMW M5 Touring (G99) | 0.1 (test version) | Jugular | `0x237FB1DF01D48B3F` | [Download (7 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/add-on%20cars/BMW%20M5%20Touring%20ADD-ON%200.1%20%28by%20hazey%29.zip) |

1. Close the game and make a copy of your save
2. Unzip the car and put its `mods` folder in the folder of your launcher (LARP or VODKA; VODKA is not tested yet)
3. Start the game and spawn the car with a trainer, for example VISE Menu or Menyoo

You can use both cars together. The add-on loader is already inside each car. Only want the loader, for example for cars made for s21carloader? [Download (1 MB)](https://github.com/RandomNoob402/Hazey-Car-Loader/raw/main/add-on%20loader/Hazey%20Add-on%20Loader%20%28by%20hazey%29.zip). Its source code is in [add-on loader/source](add-on%20loader/source).

The add-on loader is based on [s21carloader](https://github.com/Parricidium/s21carloader) by S21 (MIT licence). Do not use both loaders at once. The BMW M5 Touring model is by [Ddiaz Design](https://sketchfab.com/3d-models/2025-bmw-m5-g99-touring-2a9a46b0d2a34dd4947be27ce6c98d3d), [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/), changed by hazey.

## Is it safe?

This part is about the Hazey Car Loader. There is no .exe and it does not use the internet. You can read everything it does:

| File | What it is |
|---|---|
| `Hazey Car Loader.cmd` | Starts the app |
| `files/loader.ps1` | All work on files: backup, writing, checking |
| `files/window.ps1` | Only the window and buttons |
| `files/shared.dat` | Combined light data, so the S65 and the M5 E39 work together |

- It changes three files in your game folder (`levels.rpf`, `packs.rpf` and `ttdb_vehicles.ttpf`) and keeps its backup there too, in `Hazey Car Loader data`.
- Outside the game folder it only reads the cars you give it, the old car folder you pick, and backups in folders named after my cars next to the app. It remembers your game folder in `files/game-folder.txt`.
- "Turn all off" puts your original files back.

The add-on loader is different: it has a .dll and an .exe (`hazeybuild.exe`) and changes the game only in memory. A virus scanner can warn about that. Its source code is on this page.

## Problems?

Open an issue and tell me:
- what happens exactly, with a screenshot
- which car and which version (see the README of the car)
- which other mods you use

Made by hazey.
