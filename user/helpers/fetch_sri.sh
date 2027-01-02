unpack=()
if [[ ${1-} == --unpack ]]; then
  unpack=(--unpack)
  shift
fi

if (( $# < 1 || $# > 2 )); then
  echo "Usage: fetch_sri [--unpack] URL [VERSION]" >&2
  exit 2
fi

url=$1
if (( $# == 2 )); then
  # shellcheck disable=SC2016
  url=${url//'${version}'/$2}
fi

hash=$(nix-prefetch-url --type sha256 "${unpack[@]}" "$url")
nix hash convert --hash-algo sha256 --to sri "$hash"
