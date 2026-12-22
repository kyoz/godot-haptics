<h1 align="center">
  <br>
  <img src="./icon.png" alt="Godot Native Haptics" width=512>
  <br>
  Godot Native Haptics
  <br>
</h1>

<h4 align="center">Godot plugin to use Haptics on Android/iOS. Support Godot 3 & 4</a>.</h4>

<p align="center">
  <a href="https://github.com/kyoz/godot-haptics/releases">
    <img src="https://img.shields.io/github/v/tag/kyoz/godot-haptics?label=Version&style=flat-square">
  </a>
  <span>&nbsp</span>
  <a href="https://github.com/kyoz/godot-haptics/actions">
    <img src="https://img.shields.io/github/actions/workflow/status/kyoz/godot-haptics/release.yml?label=Build&style=flat-square&color=00ad06">
  </a>
  <span>&nbsp</span>
  <a href="https://github.com/kyoz/godot-haptics/releases">
    <img src="https://img.shields.io/github/downloads/kyoz/godot-haptics/total?style=flat-square&label=Downloads&color=de3f00">
  </a>
  <span>&nbsp</span>
  <img src="https://img.shields.io/github/stars/kyoz/godot-haptics?style=flat-square&color=c99e00">
  <span>&nbsp</span>
  <img src="https://img.shields.io/github/license/kyoz/godot-haptics?style=flat-square&color=fc7b03">
</p>

<p align="center">
  <a href="#about">About</a> •
  <a href="#installation">Installation</a> •
  <a href="#usage">Usage</a> •
  <a href="#api">API</a> •
  <a href="#contribute">Contribute</a> •
  <a href="https://github.com/kyoz/godot-haptics/releases">Downloads</a> 
</p>

# About

This plugin simplifies the use of haptics on mobile (Android/iOS). Godot's default vibration options are a bit too strong on some old mobile devices that don't support duration control.

_Notes:_ On iPhone, haptics only available on newer models.

Built using automation scripts combined with CI/CD to speed up and standardize the release process, including hotfixes.

Supports Godot 3 & 4.

# Installation

Download the plugin from [Releases](https://github.com/kyoz/godot-haptics/releases). Choose the files that match your Godot version:

- `android-template-<godot version>.zip` for Android
- `ios-template-<godot version>.zip` for iOS

Then follow the guide for your version: [Godot 4.2+](#godot-42) or [Godot 3.x, 4.0, 4.1](#godot-3x-40-41).

## Godot 4.2+

### Android

1. Extract the Android zip to the root folder of your project (where `project.godot` is).
2. Open `Project > Project Settings > Plugins` and enable `Haptics`.
3. Open `Project > Install Android Build Template...` and install it, if you haven't yet.
4. Open `Project > Export...`, select your Android preset and enable `Use Gradle Build`.

The `Vibrate` permission is already included in the plugin, you don't have to enable it.

> **Upgrading from an old version?** Remove `Haptics.gdap` and `haptics-release.aar` from `android/plugins` first, or the build can fail because of duplicate classes. Your code stays the same.

### iOS

1. Extract the iOS zip to `ios/plugins` in your project.
2. Open `Project > Export...`, select your iOS preset and enable `Haptics` in the `Plugins` section.

### Autoload

1. Download [Haptics.gd](./autoload/godot_4/Haptics.gd) and put it in your project, for example `autoload/Haptics.gd`.
2. Open `Project > Project Settings > Globals > Autoload` (or the `Autoload` tab on older versions) and add it with the name `Haptics`.

Your project should look like this:

```
your_project/
├── addons/
│   └── haptics/
│       ├── haptics-release.aar
│       ├── haptics_export_plugin.gd
│       └── plugin.cfg
├── autoload/
│   └── Haptics.gd
├── ios/
│   └── plugins/
│       └── haptics/
│           ├── haptics.debug.a
│           ├── haptics.gdip
│           └── haptics.release.a
└── project.godot
```

Now go to [Usage](#usage).

## Godot 3.x, 4.0, 4.1

### Android

1. Install the Android build template, and enable the [custom/Gradle build](https://docs.godotengine.org/en/stable/tutorials/export/android_gradle_build.html) in your Android export preset.
2. Extract the Android zip to `android/plugins` in your project.
3. In your Android export preset, enable the `Haptics` plugin and the `Vibrate` permission.

### iOS

1. Extract the iOS zip to `ios/plugins` in your project.
2. Enable the `Haptics` plugin in your iOS export preset.

### Autoload

Download the autoload file for [Godot 3](./autoload/godot_3/Haptics.gd) or [Godot 4](./autoload/godot_4/Haptics.gd), then add it to your project's Autoload list with the name `Haptics`.

# Usage

Call `init()` once, for example in your first scene:

```gdscript
func _ready() -> void:
	Haptics.init()
```

Then you can use it anywhere:

```gdscript
Haptics.light()
Haptics.medium()
Haptics.heavy()
```

Why do you have to call `init()`? From my experience when using many plugins, initializing all of them on `_ready()` is not a good idea, so you can choose when to do it (while showing a loading scene, for example). If you don't want to call it yourself, rename `init()` to `_ready()` in the autoload file.

_Note_: Haptics only work on a real device, not in the editor or simulator.

For more detail, see [examples](./example/).

# API

## Methods

```gdscript
void light() # A collision between small, light user interface elements
void medium() # A collision between moderately sized user interface elements
void heavy() # A collision between large, heavy user interface elements
```

# Contribute

I want to help contribute to Godot community, so I create these plugins. I've prepared almost everything to help make the development and release progress faster and easier.

Only one command and you'll build and release this plugin. Read [DEVELOP.md](./DEVELOP.md) for more information.

If you found any bugs in the plugin, please open issues.

If you have time to fix bugs or improve the plugins. Please open a PR, it's always welcome.

# License

MIT © [Kyoz](mailto:banminkyoz@gmail.com)
