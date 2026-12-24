{
  description = "Donacord terminal application";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    pyproject-nix = {
      url = "github:pyproject-nix/pyproject.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    uv2nix = {
      url = "github:pyproject-nix/uv2nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.pyproject-nix.follows = "pyproject-nix";
    };

    pyproject-build-systems = {
      url = "github:pyproject-nix/build-system-pkgs";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.uv2nix.follows = "uv2nix";
      inputs.pyproject-nix.follows = "pyproject-nix";
    };
  };

  outputs = {
    nixpkgs,
    pyproject-nix,
    uv2nix,
    pyproject-build-systems,
    ...
  }:
    let
      inherit (nixpkgs) lib;

      pname = "donacord";
      version = "1.6.1";

      systems = lib.systems.flakeExposed;
      forAllSystems = lib.genAttrs systems;

      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};

          src = pkgs.fetchFromGitHub {
            owner = "donacord";
            repo = "donacord";
            tag = version;
            hash = "sha256-58tIWl/k8ldSzj9mA80Jq7kkZrmyo7aq/MyPpOc9/kc=";
          };

          workspace = uv2nix.lib.workspace.loadWorkspace {
            workspaceRoot = src;
          };

          overlay = workspace.mkPyprojectOverlay {
            sourcePreference = "wheel";
          };

          python = pkgs.python312;

          pythonBase = pkgs.callPackage pyproject-nix.build.packages {
            inherit python;
          };

          pythonSet = pythonBase.overrideScope (
            lib.composeManyExtensions [
              pyproject-build-systems.overlays.default
              overlay
            ]
          );

          pythonEnv = pythonSet.mkVirtualEnv
            "${pname}-python-${version}"
            workspace.deps.default;
        in
        {
          default = pkgs.stdenvNoCC.mkDerivation {
            inherit pname version src;

            nativeBuildInputs = [ pkgs.makeWrapper ];
            dontUnpack = true;

            installPhase = ''
              runHook preInstall

              mkdir -p "$out/bin"

              makeWrapper \
                "${pythonEnv}/bin/python" \
                "$out/bin/${pname}" \
                --add-flags "$src/main.py" \
                --prefix PATH : "${lib.makeBinPath [ pkgs.mpv pkgs.yt-dlp ]}" \
                --run "cd $src"

              runHook postInstall
            '';

            meta = {
              description = "Donacord terminal client";
              mainProgram = pname;
              platforms = lib.platforms.linux;
            };
          };
        });
    in
    {
      inherit packages;

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${packages.${system}.default}/bin/${pname}";
        };
      });
    };
}
