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

## Android

Download the [Android plugin](https://github.com/kyoz/godot-haptics/releases) (match your Godot version), extract them to `your_project/android/plugins`.

Enable `Haptics` plugin in your Android export preset.

Enable `Vibrate` permission.

_Note_: You must use a [Gradle build](https://docs.godotengine.org/en/stable/tutorials/export/android_gradle_build.html) for Android to use plugins.

## iOS

Download the [iOS plugin](https://github.com/kyoz/godot-haptics/releases) (match your Godot version) and extract it to `ios/plugins`.

Enable `Haptics` plugin in your iOS export preset.

# Usage

To use this plugin more easily, add an `autoload` script.

Download your Godot version's [autoload file](./autoload) and add it to your project's Autoload list.

Then you can easily use it anywhere with:

````gdscript
Haptics.light()
Haptics.medium()
Haptics.heavy()

Why have to call `init()`. Well, if you don't want to call init, you can change `init()` to `_ready()` on the `autoload` file. But from my experience when using many plugins, initializing all plugins on `_ready()` is not a good idea. So, I let you choose whenever you init the plugin. When showing a loading scene...etc...

For more detail, see [examples](./example/)

# API

## Methods

```gdscript
void light(AndroidVibrationUsage android_usage = AndroidVibrationUsage.USAGE_UNKNOWN) # A collision between small, light user interface elements
void medium(AndroidVibrationUsage android_usage = AndroidVibrationUsage.USAGE_UNKNOWN) # A collision between moderately sized user interface elements
void heavy(AndroidVibrationUsage android_usage = AndroidVibrationUsage.USAGE_UNKNOWN) # A collision between large, heavy user interface elements
````

On iOS, android_usage is ignored.

# Contribute

I want to help contribute to Godot community, so I create these plugins. I've prepared almost everything to help make the development and release progress faster and easier.

Only one command and you'll build and release this plugin. Read [DEVELOP.md](./DEVELOP.md) for more information.

If you found any bugs in the plugin, please open issues.

If you have time to fix bugs or improve the plugins. Please open a PR, it's always welcome.

# License

MIT © [Kyoz](mailto:banminkyoz@gmail.com)
