set(MAIN_TARGET JellyfinMediaPlayer)

# Product identity. The defaults build the normal Jellyfin Media Player.
# Override these to build a side-by-side variant, for example:
#   -DAPP_DISPLAY_NAME="Jellyfin Legacy Player" -DAPP_EXE_NAME=JellyfinLegacyPlayer
#   -DAPP_UPGRADE_CODE=<new guid> -DAPP_SHORTCUT_GUID=<new guid>
set(APP_DISPLAY_NAME "Jellyfin Media Player" CACHE STRING "Product display name")
set(APP_EXE_NAME "JellyfinMediaPlayer" CACHE STRING "Windows exe name, no spaces")
set(APP_UPGRADE_CODE "abea6faf-13ea-465f-b2bd-a24b5524e98b" CACHE STRING "MSI UpgradeCode")
set(APP_SHORTCUT_GUID "b2a1316d-917f-433f-bd87-02ec717c2648" CACHE STRING "Desktop shortcut component GUID")

# Name of the output binary, defaults are only used on Linux
set(MAIN_NAME jellyfinmediaplayer)

if(APPLE)
  set(MAIN_NAME "${APP_DISPLAY_NAME}")
elseif(WIN32)
  set(MAIN_NAME "${APP_EXE_NAME}")
endif(APPLE)

configure_file(src/shared/Names.cpp.in src/shared/Names.cpp @ONLY)
