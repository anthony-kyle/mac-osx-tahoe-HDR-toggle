# MacOSX Tahoe HDR Toggle
This is a basic applescript that toggles the HDR (High Dynamic Range) setting on MacOSX displays that support it.

## Why?
I have a Mac Mini connected to a TV that supports HDR, however every time the TV turns off, or the Mac Mini sleeps, there is some issue where the HDR setting causes flickering or loss of video until the setting is toggled off and on again. This script allows me to quickly toggle the HDR setting without having to navigate through system preferences.

## Usage

1. Terminal
   - Open Terminal.
   - Run the following command to execute the script:
     ```bash
     osascript ./toggle_hdr.applescript
     ```
2. Shortcuts App
   - Open the Shortcuts app on your Mac.
   - Create a new shortcut and add the "Run AppleScript" action.
   - Paste the contents of `toggle_hdr.applescript` into the action.
   - Save the shortcut
   - Assign the shortcut to a widget if desired
   - Assign the shortcut to an automation for `Display Connected`
