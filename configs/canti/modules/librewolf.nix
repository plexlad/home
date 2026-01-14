{
  programs.librewolf = {
    enable = true;
    settings = {
      "browser.startup.homepage" = "https://home";
      "privacy.donottrackheader.enabled" = true;
      "network.cookie.cookieBehavior" = 1;
      "network.trr.mode" = 2;
      "network.trr.uri" = "https://mozilla.cloudflare-dns.com/dns-query";
      "network.cookie.lifetimePolicy" = 0;
      "privacy.resistFingerprinting" = true;
      # letterboxing makes the window look weird, but less trackable
      #"privacy.resistFingerprinting.letterboxing" = true;
      "privacy.clearOnShutdown.history" = true;
      "privacy.clearOnShutdown.cookies" = true;
      "media.autoplay.default" = 1;
      "extensions.pocket.enabled" = false;
      "browser.urlbar.suggest.searches" = false;
      "datareporting.healthreport.uploadEnabled" = false;
      "toolkit.telemetry.enabled" = false;
    };
  };
}
