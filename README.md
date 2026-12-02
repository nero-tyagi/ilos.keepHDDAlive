# KeepHDDAlive

Many external HDD bays automatically shut off the drives after a certain amount of time to conserve power, but for a server that may need to accept a request at any given time after an indefinite period of inactivity, this reduces the life of the drive from the constant spinning up and down, and results in excruciatingly long wait periods (over a couple of seconds) while the drive is spinning up.

This script, when used with LaunchAgents, allows the user to run a background activity that writes and deletes a dummy file on select drives at a given interval to keep the drives alive.

There's a lot of redundancy in this README just to make sure various variable names and identifiers aren't confused with each other.

## Configuration

The following variables can be adjusted to fit your needs:

### plist
| Key | Description | Current value |
| --- | ----------- | ------------- |
| `Label` | Name of the LaunchAgent | com.ilos.keepHDDAlive |
| `ProgramArguments` | Takes an array of script paths | Pointed to keepHDDAlive.sh |
| `StartInterval` | Interval of agent startup in seconds | 480. 8 minutes (a lot of bays shut off in 10-15 minutes). Agents are run depending on system usage and StartInterval is thus not a strict deadline. Leave some leeway |
| `RunAtLoad` | Boolean to control behavior on system startup | True |
| `StandardOutPath` | Keep a log of echo statements | Logs directory within `~/Library` |
| `StandardErrorPath` | Keep a log of errors | Logs directory within `~/Library` |

### script
| Variable | Description | Current value |
| -------- | ----------- | ------------- |
| `volumes` | Array of volume names. I recommend renaming the subject drives to random hashes because generic volume names may have duplicates between all the devices that you own. | Hash |

## Installation
I've called my project "ilos.keepHDDAlive" but you can change it to whatever you'd like so long as you change all the relevant literals.

### Catalina OS+ instructions
1. First, for newer MacOS versions, bash needs to be given access to removable drives. For that, open _System Settings_.
2. Navigate to _Privacy & Security_.
3. Open _Full Disk Access_ and add ```/bin/bash``` to the list.

### Creating directories
If these directories don't exist already, it would be useful to create them to store the script and plist file:
1. ~/Library/Scripts/`{YOUR_PROJECT_NAME}`
2. ~/Library/Logs/`{YOUR_PROJECT_NAME}`

### Setting up project files
1. .plist file >> ```~/Library/LaunchAgents/```
2. .sh file >> ```~/Library/Scripts/{YOUR_PROJECT_NAME}/```

### Launching the agent
1. Make the .sh executable. Navigate to its directory in Terminal and enter \
  ```chmod +x `{YOUR_SCRIPT_NAME}.sh` ```
2. If it's already running, close it with \
  ```launchctl bootout gui/$(id -u)/{YOUR_LABEL} ```
3. Run it with \
  ```launchctl load ~/Library/LaunchAgents/{YOUR_PLIST_NAME}.plist```
4. Verify that the agent has loaded with \
  ```launchctl list | grep {YOUR_LABEL} ```

#### LEGEND
| Variable name | Literal I use | Note |
| ------------- | ------------- | ---- |
| `YOUR_LABEL` | com.ilos.keepHDDAlive | Same as `Label` key in plist |
| `YOUR_PROJECT_NAME` | com.ilos.keepHDDAlive |
| `YOUR_SCRIPT_NAME` | keepHDDAlive |
| `YOUR_PLIST_NAME` | com.ilos.keepHDDAlive |
