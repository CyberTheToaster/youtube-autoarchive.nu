# youtube-autoarchive.nu

Nushell tool to automatically download a channel's videos at a given interval.
<!-- git.gay doesn't have >[!WARNING] syntax so I had to do this instead -->
***This is for now a passion project and I do not promise any of this is suitable for a production environment.***
## Installation
### Any Platform:
#### Git
```nushell
# Ensure $NU_LIB_DIRS.0 exists, then cd into it and clone the repo.
%mkdir $NU_LIB_DIRS.0 | cd $NU_LIB_DIRS.0 | git clone https://git.gay/CyberTheToaster/youtube-autoarchive.nu.git
# After you've completed that, Add the following to your config.nu
use youtube-autoarchive.nu/youtube-autoarchiver
```
## Usage
```nu
youtube-autoarchiver <channel-url: string> <attempt_interval: duration> 
```
## Updating
``cd`` into ``$NU_LIB_DIRS.0`` and run ``git pull``

Dependencies: ``yt-dlp``
