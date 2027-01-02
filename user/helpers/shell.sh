args=()
for i in "$@"; do
  args+=("nixpkgs#$i")
done
exec nix shell "${args[@]}"
