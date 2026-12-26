<img src="https://github.com/rithik-b/PlaylistManager/blob/master/PlaylistManager/Icons/Logo.png?raw=true" alt="Logo created by Interz" width="256" height="256">

# PlaylistManager
Load, Create, Edit, Organize Playlists and Download their Songs in Beat Saber.

## Features
- View Playlists
	- View songs
	- View metadata such as title, author, description and cover image
	- View suggested difficulties
- Edit Playlists
	- Add custom songs and OST songs to playlists (along with specific difficulties)
	- Remove songs from playlists
	- Edit the title, author and cover image
- Manage Playlists
	- Create playlists
	- Delete playlists
	- Create folders to store playlists in
	- Delete folders
- Download missing songs in playlists
- Sync some playlists with the internet (example map pools)

## Beat Saber 1.44.1 (PC)

Install BSIPA and the dependencies listed in [manifest.json](PlaylistManager/manifest.json) for this game version. Include both the DLLs in Libs and the manifests in Plugins for BeatSaberPlaylistsLib and SixLabors.ImageSharp.

Build with the .NET SDK from the repository root in PowerShell.

```powershell
dotnet build PlaylistManager/PlaylistManager.csproj -c Release "-p:BeatSaberDir=C:\Games\Beat Saber" -p:DisableCopyToGame=true
```

Replace the example path with your modded game directory. Copy only `PlaylistManager/bin/Release/net48/PlaylistManager.dll` into the game's `Plugins` folder.

## Usage instructions
To view instructions on how to access all the features of the mod, [click here.](https://github.com/rithik-b/PlaylistManager/blob/master/Guides/GettingStarted.md)

## Issues and Support
If you encounter any issues with this mod, DM me on Discord PixelBoom#0001 or file an Issue on GitHub and I'll fix it as soon as I can For support with the mod, DM me or ask a question on the #pc-help channel on the BSMG discord

## Contribution
If you're a developer and would like to contribute to this mod, your contributions are welcome! Just submit a PR and I will take a look at it.

## Special Thanks
Huge thanks for both Auros and Zingabopp for their co-operation as well as their contribution to this mod.
Auros helped me do a full plugin rewrite with Zenject, allowing for a more optimized mod and Zingabopp created the BeatSaberPlaylistsLib library, which is what I depend on with this mod.

![Screenshot](https://github.com/rithik-b/PlaylistManager/blob/master/img/screenshot.png?raw=true)
