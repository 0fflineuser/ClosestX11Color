{ pkgs ? import <nixpkgs> { } }:

let
  python = pkgs.python3.withPackages (ps: [ ps.pyqt5 ps.pyrsistent ]);
  # PyQt5 needs the Qt platform plugins, which live in qtbase's bin output.
  qtPlugins = "${pkgs.qt5.qtbase.bin}/lib/qt-${pkgs.qt5.qtbase.version}/plugins";
in
pkgs.mkShell {
  packages = [ python ];
  QT_PLUGIN_PATH = qtPlugins;
  QT_QPA_PLATFORM_PLUGIN_PATH = "${qtPlugins}/platforms";
}
