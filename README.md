# No More Notification Bubbles

A small World of Warcraft Forever addon that hides the notification markers
(the little blue diamonds) on the micro menu buttons, for people who find
them permanently lit.

| Before | After |
| --- | --- |
| ![Micro menu with notification markers](images/before.png) | ![Micro menu without notification markers](images/after.png) |

## What it does

Hides the notification marker on these micro menu buttons, and keeps it
hidden when the game tries to show it again:

- Legacy
- Guild & Communities
- Shop

The buttons themselves are untouched and still open their windows as usual.

## Options

Open **Options → AddOns → No More Notification Bubbles**. Each button has its
own checkbox, all ticked by default. Untick one to get that button's marker
back. Choices are saved across sessions and shared by all characters.

## Installation

Install from CurseForge, or manually:

1. Download the latest zip from the
   [releases page](https://github.com/MarkNBroadhead/NoMoreNotificationBubbles/releases).
2. Extract it into `World of Warcraft\_forever_\Interface\AddOns`, so that
   you end up with an `AddOns\NoMoreNotificationBubbles` folder.
3. Restart the game.

## Development

- Pushing a version tag (for example `v1.1.0`) runs the
  [release workflow](.github/workflows/release.yml), which packages the addon
  with the BigWigs packager and uploads it.
- A [daily workflow](.github/workflows/forever-watch.yml) opens a pull
  request when the live WoW Forever client reports a new Interface version.
