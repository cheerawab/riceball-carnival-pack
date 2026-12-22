# 飯糰聖誕嘉年華 活動整合包下載點

這個 repo 是「飯糰聖誕嘉年華」（Minecraft 1.20.1、Forge）活動整合包的下載來源，由活動專用啟動器裡的更新器（rbupdate）自動讀取。

**玩家不需要手動下載這裡的任何東西。** 請使用主辦提供的活動啟動器，按「啟動」就會自動更新到最新版。

- 目前整合包版本：`20261222b`
- `manifest.json`：整合包檔案清單（每個檔案的路徑、大小、sha512 與下載網址），更新器只下載有變動的檔案並逐一驗證雜湊。
- `pack/`：主辦自製的檔案（活動模組、資源包、設定檔、腳本、更新器本身等）。清單裡的網址指向「特定 commit」的固定網址，所以每個版本的內容都不會被改動，舊版本會一直保留在 git 歷史中。
- `vlc/`：macOS 用的影片／音樂播放元件（VLC 3.0.21），見下方授權說明。
- 這個 repo 只是下載點。更新器在這裡連不上時，會自動改用主辦的備援伺服器。

## 授權與版權

- **主辦自製內容**（`pack/` 底下的活動模組、資源包、自製音樂、設定檔、腳本、更新器）：版權屬於活動主辦，僅供「飯糰聖誕嘉年華」活動參加者使用，未經同意請勿轉貼、改作或重新散布。
- **第三方模組與光影不在這個 repo 裡**：整合包使用的第三方模組與光影，更新器直接從它們原本的發布平台（Modrinth、CurseForge）下載，檔案與原作者發布的完全相同（已用 sha1 與 sha512 逐一比對）。各自的授權與版權屬於原作者。來源平台如下。
- **VLC（`vlc/`）**：VLC media player 3.0.21 由 VideoLAN 團隊開發，授權為 GNU GPL v2 或更新版本（核心函式庫 libvlc 為 GNU LGPL v2.1 或更新版本）。授權全文見 `vlc/COPYING` 與 `vlc/COPYING.LIB`。
  對應的完整原始碼可在 VideoLAN 官方網站取得：
  - https://download.videolan.org/pub/videolan/vlc/3.0.21/vlc-3.0.21.tar.xz
  - https://code.videolan.org/videolan/vlc/-/tree/3.0.21
  詳細說明見 `vlc/README.md`。

## 第三方檔案的來源平台

**Modrinth**（44 個）：

- AmbientSounds_FORGE_v6.3.11_mc1.20.1.jar
- Auroras-1.20.1-1.6.2.jar
- CreativeCore_FORGE_v2.12.40_mc1.20.1.jar
- DistantHorizons-3.3.3-1.20.1-fabric-forge.jar
- ImmediatelyFast-Forge-1.5.5+1.20.4.jar
- Kiwi-1.20.1-Forge-11.10.3.jar
- SnowRealMagic-1.20.1-Forge-10.7.0.jar
- Steam_Rails-1.7.3+forge-mc1.20.1.jar
- Stellar.View-1.20.1-0.5.3-Forge.jar
- amendments-1.20-2.2.6.jar
- architectury-9.2.14-forge.jar
- balm-forge-1.20.1-7.3.44.jar
- cc-tweaked-1.20.1-forge-1.122.0.jar
- create-1.20.1-6.0.8.jar
- easy_npc-forge-1.20.1-7.20.0.jar
- easy_npc_bundle-forge-1.20.1-7.20.0.jar
- easy_npc_config_ui-forge-1.20.1-7.20.0.jar
- embeddium-0.3.31+mc1.20.1.jar
- emotecraft-for-MC1.20.1-2.2.7-b.build.50-forge.jar
- entityculling-forge-1.12.1-mc1.20.1.jar
- ferritecore-6.0.1-forge.jar
- geckolib-forge-1.20.1-4.8.6.jar
- handcrafted-forge-1.20.1-3.0.6.jar
- kubejs-forge-2001.6.5-build.26.jar
- mcw-lights-1.1.5-mc1.20.1forge.jar
- modernfix-forge-5.28.0+mc1.20.1.jar
- moonlight-1.20-2.16.39-forge.jar
- oculus-mc1.20.1-1.8.0.jar
- particlerain-4.0.4+1.20.1-forge.jar
- player-animation-lib-forge-1.0.2-rc1+1.20.jar
- resourcefullib-forge-1.20.1-2.1.29.jar
- rhino-forge-2001.2.3-build.10.jar
- snowyspirit-1.20-3.0.12.jar
- sound-physics-remastered-forge-1.20.1-1.5.1.jar
- spark-1.10.53-forge.jar
- supplementaries-1.20-3.1.45-forge.jar
- voicechat-forge-1.20.1-2.6.22.jar
- waterframes-FORGE-mc1.20.1-v2.1.22.jar
- watermedia-2.1.36.jar
- waystones-forge-1.20.1-14.1.21.jar
- xaerominimap-forge-1.20.1-26.6.0.jar
- xaeroworldmap-forge-1.20.1-1.47.0.jar
- ComplementaryReimagined_r5.10.zip
- Sildur's Vibrant Shaders v2.02 Extreme.zip

**CurseForge**（1 個）：

- fairylights-7.0.0-1.20.1.jar

