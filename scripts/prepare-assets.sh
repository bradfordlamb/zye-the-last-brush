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
fetch "$base/examples/jsm/utils/SkeletonUtils.js" vendor/utils/SkeletonUtils.js ee412be1aa05f3051c2bda8ea89612c1ba70c5c87de62b56040282120d5eb991
fetch "https://vinish-models.pages.dev/doctors-and-nurses/surgeon-in-scrubs.glb" assets/surgeon-in-scrubs.glb eb94c6e830ef26efa03280df5e31547592ba567ad20e4f4226d8e0f486201248
fetch "https://vinish-models.pages.dev/zombies/zombie-walker.glb" assets/zombie-walker.glb caa8c17bb4a3188e46854304d935e64bb353b90a16732c01541b227f8601382e
surface=https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/asphalt_01
fetch "$surface/asphalt_01_diff_1k.jpg" assets/asphalt-diff.jpg 99b6f6bdfbd09279f3f550ac9593336df541aa2319537566eeb3e737d8512010
fetch "$surface/asphalt_01_nor_gl_1k.jpg" assets/asphalt-nor_gl.jpg b745fd20cfb775ae907786ff0ffe200cedf73f3a6ef4e60c637b85b08e0a4f9a
fetch "$surface/asphalt_01_rough_1k.jpg" assets/asphalt-rough.jpg 147891957807bb03cc565c9daa8a16a4af7713449a0f475c638f78f833ad0646

fetch "https://vinish-models.pages.dev/doctors-and-nurses/female-surgeon.glb" assets/female-surgeon.glb 3858ee6b85997db518d1ae8005515a64e99c6d081b891e28f3ed10ffc53b6158

fetch "https://models.vinish.dev/realistic-cars/executive-sedan.glb" assets/executive-sedan.glb ebee0b15f33ea53442b8f0b803cceacba636f935bdc89b78220f4d18671b408c
pbr=https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k
fetch "$pbr/concrete_wall_008/concrete_wall_008_diff_1k.jpg" assets/concrete_wall_008-diff.jpg a203166d280d3cfc6a91bbc9ffdae406eb9555b4a4f658cd92619063eb17c147
fetch "$pbr/concrete_wall_008/concrete_wall_008_nor_gl_1k.jpg" assets/concrete_wall_008-nor_gl.jpg 83cd3fa2c7cbf4c81402386065daf8fa6f72e1f1f77e02ccb1eedb28496909ae
fetch "$pbr/brick_wall_001/brick_wall_001_nor_gl_1k.jpg" assets/brick_wall_001-nor_gl.jpg 8afbe3919308b168a6b7235fe7b930f670cfffa1a34de39ee790d55c9d7bda09
