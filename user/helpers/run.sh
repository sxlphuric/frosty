pkg=$1
shift
exec nix run "nixpkgs#$pkg" -- "$@"
