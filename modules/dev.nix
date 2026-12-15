# Langages, compilateurs et outils de développement / sécurité.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # C / outils de build
    gcc
    gnumake
    gdb

    # Go
    go

    # Python
    (python3.withPackages (ps: with ps; [
      numpy
      matplotlib
      gmpy2
      cryptography
      levenshtein
      scapy
      pwntools
      ropper
    ]))

    # OCaml
    ocaml
    ocamlformat
    ocamlPackages.utop
    ocamlPackages.findlib
    ocamlPackages.ocamlc-loc
    ocamlPackages.ocaml-lsp
    ocamlPackages.graphics
    libX11

    # Java 17 avec JavaFX
    (openjdk17.override {
      enableJavaFX = true;
    })

    # Documentation / diagrammes
    plantuml

    # Série et IoT
    picocom
    mqtt-explorer

    # Reverse / sécurité
    hexedit
    exiftool
    ropgadget
    checksec
  ];
}
