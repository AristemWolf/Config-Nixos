{ pkgs, inputs, ... }:

let
  wcc = pkgs.stdenv.mkDerivation {
    pname = "whitecat-console";
    version = "unstable";

    src = inputs.whitecat-console;

    nativeBuildInputs = [
      pkgs.go
    ];

    # Utilise les dépendances vendor de cet ancien projet.
    GO111MODULE = "off";
    CGO_ENABLED = "1";

    buildPhase = ''
      runHook preBuild

      export HOME="$TMPDIR"
      export GOPATH="$TMPDIR/gopath"
      export GOCACHE="$TMPDIR/go-cache"
      export GOPROXY=off

      project="$GOPATH/src/github.com/whitecatboard/whitecat-console"
      mkdir -p "$project"
      cp -r . "$project/"
      chmod -R u+w "$project"

      cd "$project"
      go build -o wcc .

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      install -Dm755 wcc "$out/bin/wcc"

      runHook postInstall
    '';

    meta = {
      description = "Console de transfert de fichiers pour Lua RTOS";
      homepage = "https://github.com/whitecatboard/whitecat-console";
      mainProgram = "wcc";
      platforms = pkgs.lib.platforms.linux;
    };
  };
in
{
  environment.systemPackages = [
    wcc
  ];

  users.users.aristem.extraGroups = [
    "dialout"
  ];
}
