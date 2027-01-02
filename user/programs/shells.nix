{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
      fastfetch
    '';
    functions = {
      run = "nix run nixpkgs#$argv[1] -- $argv[2..-1]";
      shell = ''
        set NIX_SHELL_CMD "nix shell"
        for i in $argv
          set NIX_SHELL_CMD "$NIX_SHELL_CMD nixpkgs#$i"
        end
        eval $NIX_SHELL_CMD
        set -e NIX_SHELL_CMD
      '';
      fetch_sri = ''
        set -l unpack

         if test "$argv[1]" = "--unpack"
             set unpack --unpack
             set -e argv[1]
         end

         if test (count $argv) -lt 1; or test (count $argv) -gt 2
             echo "Usage: prefetch_sha256 [--unpack] URL [VERSION]" >&2
             return 2
         end

         set -l url $argv[1]
         if test (count $argv) -eq 2
             set url (string replace -a -- ${"'"}''${version}' $argv[2] $url)
             or return $status
         end

         set -l hash (nix-prefetch-url --type sha256 $unpack $url)
         or return $status

         nix hash convert --hash-algo sha256 --to sri $hash
    '';
    };
    shellAliases = {
      ls = "eza";
      la = "eza -la";
      ll = "eza -l";
    };
  };
  programs.zsh = {
    enable = true;
    siteFunctions = {
      run = ''
        local cmd=(nix run "nixpkgs#$1" --)
        shift
        cmd+=("$@")
        "''${cmd[@]}"
      '';
      shell = ''
        local cmd=(nix shell)
        for i in "$@"; do
          cmd+=("nixpkgs#$i")
        done
        "''${cmd[@]}"
      '';
      fetch_sri = ''
        local -a unpack=()
        if [[ $1 == --unpack ]]; then
          unpack=(--unpack)
          shift
        fi

        if (( $# < 1 || $# > 2 )); then
          print -u2 "Usage: prefetch_sha256 [--unpack] URL [VERSION]"
          return 2
        fi

        local url=$1
        if (( $# == 2 )); then
          local placeholder=${"'"}''${version}'
          url=''${url//''${(b)placeholder}/$2}
        fi

        local hash
        hash=$(nix-prefetch-url --type sha256 "''${unpack[@]}" "$url") || return $?

        nix hash convert --hash-algo sha256 --to sri "$hash"
  '';
    };
    shellAliases = {
      ls = "eza";
      la = "eza -la";
      ll = "eza -l";
    };
  };
}
