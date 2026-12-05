{ pkgs, ... }: {
  services.navidrome = {
    enable = true;
    plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
      audiomuseai
      apple-music
      listenbrainz-daily-playlist
      discord-rich-presence
      lyrics-plugin
    ];
    settings = {
      LyricsPriority = ".ttml,.yaml,.yml,.elrc,.lrc,.srt,.txt,embedded,nd-lyrics";
      MusicFolder = "/mnt/data/apps/navidrome/music";
      PlaylistsFolder = "/mnt/data/apps/navidrome/playlists";
      Address = "127.0.0.1";
    };
  };
}