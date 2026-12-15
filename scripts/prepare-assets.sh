#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p vendor/loaders vendor/utils assets
fetch() {
  curl --proto '=https' --fail --silent --show-error --location --retry 3 --max-time 45 "$1" -o "$2"
  printf '%s  %s\n' "$3" "$2" | sha256sum -c -
}
base=https://cdn.jsdelivr.net/npm/three@0.170.0
fetch "$base/build/three.module.js" vendor/three.module.js ce1fa418de16a19495a9f72495580e3015d7745c296d3ce0485897f902ddedfb
fetch "$base/LICENSE" vendor/THREE-LICENSE.txt 4c40a1ef62450b857c3b2aaf294936304cd552d965fbcd9d32d4c5bcf4ba4454
fetch "$base/examples/jsm/loaders/GLTFLoader.js" vendor/loaders/GLTFLoader.js 45139faddd5aaf48ed2d62203d976e5cbd703db1a592de40527f9f6cf58abd44
fetch "$base/examples/jsm/utils/BufferGeometryUtils.js" vendor/utils/BufferGeometryUtils.js c25b7930e570e9ec56173cd3b866ec8d2e10016630db3937efb439daf1cedbf6
fetch "https://vinish-models.pages.dev/dogs/german-shepherd.glb" assets/german-shepherd.glb 87ae275179dbcb714afbcf04edc8c23c870d2443eaf13a97ec81e1e0dabd3e93
