# No More Notification Diamonds

A tiny World of Warcraft Forever addon that hides the notification markers
(the little blue diamonds) on the menu buttons, for people who find
them permanently lit.

| Before | After |
| --- | --- |
| ![Menu with notification markers](images/before.png) | ![Menu without notification markers](images/after.png) |

## What it does

Hides the notification diamond on any of the menu buttons:

- Legacy
- Guild & Communities
- Shop

The buttons themselves are untouched and still open their windows as usual.

## Options

Open **Options → AddOns → No More Notification Diamonds**. Each button has its
own checkbox, all ticked by default. Untick one to get that button's diamond
back. Choices are saved across sessions and shared by all characters.

## Installation

Install from CurseForge, or manually:

1. Download the latest zip from the
   [releases page](https://github.com/MarkNBroadhead/NoMoreNotificationDiamonds/releases).
2. Extract it into `World of Warcraft\_forever_\Interface\AddOns`, so that
   you end up with an `AddOns\NoMoreNotificationDiamonds` folder.
3. Restart the game.

## Development

- Pushing a version tag (for example `v1.1.0`) runs the
  [release workflow](.github/workflows/release.yml), which packages the addon
  with the BigWigs packager and uploads it.
- A [daily workflow](.github/workflows/forever-watch.yml) opens a pull
  request when the live WoW Forever client reports a new Interface version.

## License

[MIT](LICENSE)
