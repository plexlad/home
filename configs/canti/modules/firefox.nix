# firefox configuration with:
# - privacy extensions
# - privacy settings
# - plugins setup
# - custom search engines
# - session restore upon startup
{
  pkgs,
  inputs,
  ...
}: let
  # use for custom homepage
  homepage = "http://home";
  extensionsToInstall = with pkgs.nur.repos.rycee.firefox-addons; [
    ublock-origin
    privacy-badger
    vimium
    pywalfox
    proton-pass
    wallabagger
    #bitwarden
  ];

  buildFirefoxXpiAddon = {
    name,
    url,
    sha256,
  }:
    pkgs.fetchurl {
      inherit url sha256;
      name = "${name}.xpi";
    };
in {
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
      "x-scheme-handler/logseq" = "Logseq.desktop";
      "x-scheme-handler/discord" = "vesktop.desktop";
      "x-scheme-handler/sgnl" = "signal.desktop";
      "x-scheme-handler/signalcaptcha" = "signal.desktop";
      "image/png" = "org.gnome.Loupe.desktop";
      "application/pdf" = "org.pwmt.zathura-pdf-mupdf.desktop";
      "audio/flac" = "org.gnome.Decibels.desktop";
    };

    associations.added = {
      "image/png" = "org.gnome.Loupe.desktop";
      "application/pdf" = "org.pwmt.zathura-pdf-mupdf.desktop";
      "audio/flac" = "org.gnome.Decibels.desktop";
    };
  };
  home.sessionVariables.DEFAULT_BROWSER = "firefox";
  home.sessionVariables.BROWSER = "firefox";
  programs.firefox = {
    enable = true;
    languagePacks = ["en-US"];
    profiles."default" = {
      id = 0;
      name = "default";
      isDefault = true;
      #extensions.packages = map (ext: buildFirefoxXpiAddon ext) extensions;
      extensions.packages = extensionsToInstall;
      search = {
        force = true;
        default = "ddg";
        #order = ["DuckDuckGo" "Google" "Nix Packages"];
        engines = {
          "Nix Packages" = {
            urls = [
              {
                template = "https://search.nixos.org/packages";
                params = [
                  {
                    name = "channel";
                    value = "unstable";
                  } # change if version changes
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "''${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg''";
            definedAliases = ["@np"];
          };
          "NixOS Options" = {
            urls = [
              {
                template = "https://search.nixos.org/options";
                params = [
                  {
                    name = "channel";
                    value = "unstable";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "''${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = ["@no"];
          };
          "Home Manager Options" = {
            urls = [
              {
                template = "https://home-manager-options.extranix.com/";
                params = [
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                  {
                    name = "release";
                    value = "master";
                  }
                ];
              }
            ];
            definedAliases = ["@hm"];
          };
        };
      };
    };
    policies = {
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableTelemetry = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
      OverrideFirstRunPage = "";
      OverridePostUpdatePage = "";
      DontCheckDefaultBrowser = true;
      DisableAppUpdate = true;
      #DisableFirefoxAccounts = true; # remembering this for later when bookmarks
      OfferToSaveLogins = false;
      PasswordManagerEnabled = false;
      SearchBar = "unified";
      ExtensionSettings = {
        "*" = {
          allowed_types = ["extension" "theme" "dictionary"];
          blocked_install_message = "Rebuild your home manager config!";
          install_sources = ["*"];
          installation_mode = "allowed";
          #installation_mode = "blocked";
          restricted_domains = [];
        };
      };
      Preferences = {
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "browser.tabs.tabmanager.enabled" = false;
        "sidebar.position_start" = true; # position to right

        # added permissions for
        "extensions.autoDisableScopes" = 0;
        "extensions.enabledScopes" = 15; # could be security risk with extensions

        "browser.newtabpage.pinned" = "lock-empty-string";
        "browser.topsites.contile.enabled" = "lock-false";

        # Disable telemetry and data collection
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.unified" = false;
        "toolkit.telemetry.archive.enabled" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "datareporting.policy.dataSubmissionEnabled" = false;
        "app.normandy.enabled" = false;
        "app.normandy.api_url" = "";
        "app.shield.optoutstudies.enabled" = false;
        "messaging-system.rsexperimentloader.enabled" = false;

        # Disable prefetching
        "network.prefetch-next" = false;
        "network.dns.disablePrefetch" = true;
        "network.dns.disablePrefetchFromHTTPS" = true;
        "network.predictor.enabled" = false;
        "network.predictor.enable-prefetch" = false;
        "network.http.speculative-parallel-limit" = 0;

        # Disable network detection and captive portal
        "network.captive-portal-service.enabled" = false;
        "network.connectivity-service.enabled" = false;

        # Disable auto-updates
        "app.update.auto" = false;
        "extensions.update.enabled" = false;
        "extensions.update.autoUpdateDefault" = false;

        # Disable Safe Browsing (phones home to Google)
        "browser.safebrowsing.malware.enabled" = false;
        "browser.safebrowsing.phishing.enabled" = false;
        "browser.safebrowsing.downloads.enabled" = false;
        "browser.safebrowsing.downloads.remote.enabled" = false;
        "browser.safebrowsing.downloads.remote.block_potentially_unwanted" = false;
        "browser.safebrowsing.downloads.remote.block_uncommon" = false;

        # Disable search suggestions and geolocation
        "browser.search.suggest.enabled" = false;
        "browser.urlbar.suggest.searches" = false;
        "browser.urlbar.suggest.quicksuggest.sponsored" = false;
        "browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
        "browser.search.geoip.url" = "";
        "geo.enabled" = false;
        "geo.provider.network.url" = "";

        # Disable Pocket
        "extensions.pocket.enabled" = false;

        # Disable recommended content
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.showSponsored" = "lock-false";
        "browser.newtabpage.activity-stream.system.showSponsored" = "lock-false";
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = "lock-false";
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.newtabpage.activity-stream.feeds.snippets" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;

        # Disable WebRTC (can leak real IP even with VPN)
        "media.peerconnection.enabled" = false;
        "media.peerconnection.ice.default_address_only" = true;
        "media.peerconnection.ice.no_host" = true;
        "media.peerconnection.ice.proxy_only_if_behind_proxy" = true;
        "media.navigator.enabled" = false;

        # Disable media codecs and DRM
        "media.gmp-gmpopenh264.enabled" = false;
        "media.gmp-widevinecdm.enabled" = false;
        "media.eme.enabled" = false;

        # Disable certificate OCSP checking (phones home)
        "security.OCSP.enabled" = 0;
        "security.ssl.enable_ocsp_stapling" = false;

        # Disable addon metadata updates
        "extensions.getAddons.cache.enabled" = false;
        "extensions.getAddons.showPane" = false;

        # Disable blocklist updates
        "extensions.blocklist.enabled" = false;

        # Disable What's New page
        "browser.startup.homepage_override.mstone" = "ignore";

        # Disable crash reports
        "browser.crashReports.unsubmittedCheck.enabled" = false;
        "browser.crashReports.unsubmittedCheck.autoSubmit2" = false;

        # Disable session restore
        "browser.sessionstore.resume_from_crash" = true;

        # Enhanced Tracking Protection (this is good to keep)
        "browser.contentblocking.category" = "strict";
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;

        # Privacy-enhancing settings
        "privacy.donottrackheader.enabled" = true;
        "privacy.firstparty.isolate" = true;
        "privacy.resistFingerprinting" = true;

        # reset session
        "browser.startup.homepage" = homepage;
        "browser.startup.page" = 3; # 0=blank, 1=home, 3=previous session
        "browser.newtabpage.enabled" = false;

        # Disable link prefetching in New Tab page
        "browser.newtabpage.activity-stream.discoverystream.enabled" = false;
      };
    };
  };
}
