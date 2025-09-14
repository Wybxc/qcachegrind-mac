{
  description = "A simple Qt6 application for Apple Silicon macOS (ARM)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      # 仅为 Apple Silicon (ARM) macOS 定义系统
      system = "aarch64-darwin";
      pkgs = import nixpkgs { inherit system; };

    in
    {
      # 为 ARM macOS 定义开发环境
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          cmake
          qt6.qtbase
          qt6.qtdeclarative
        ];

        # Qt 应用程序通常需要此 hook
        setupHook = pkgs.qt6.wrapQtAppsHook;
      };
    };
}