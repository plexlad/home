{ pkgs, lib, rustPlatform, fetchFromGitHub }:

let
  libkrun-muvm = pkgs.libkrun.overrideAttrs (old: {
    makeFlags = (old.makeFlags or [ ]) ++ [ "BLK=1" ];
  });
  
  fex-rootfs = pkgs.stdenv.mkDerivation {
    pname = "fex-rootfs";
    version = "unstable";
    
    src = pkgs.fetchurl {
      url = "https://github.com/FEX-Emu/RootFS/releases/download/FEX-2501/Ubuntu_24_04.sqsh";
      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # You'll need to get the real hash
    };
    
    dontUnpack = true;
    installPhase = ''
      mkdir -p $out
      cp $src $out/Ubuntu_24_04.sqsh
    '';
  };

in
rustPlatform.buildRustPackage rec {
  pname = "muvm";
  version = "0.4.1";
  
  src = fetchFromGitHub {
    owner = "AsahiLinux";
    repo = "muvm";
    rev = "muvm-${version}";
    hash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"; # Need real hash
  };

  cargoHash = "sha256-YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY="; # Need real hash

  buildInputs = [ libkrun-muvm ];
  nativeBuildInputs = [ rustPlatform.bindgenHook ];

  postInstall = ''
    mkdir -p $out/share/fex-emu/RootFS
    ln -s ${fex-rootfs}/Ubuntu_24_04.sqsh $out/share/fex-emu/RootFS/default.erofs
  '';

  meta = {
    description = "Minimal microVM for running FEX";
    platforms = lib.platforms.aarch64;
  };
}
