#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p vendor/loaders vendor/utils vendor/postprocessing vendor/shaders vendor/math assets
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
fetch "https://vinish-models.pages.dev/doctors-and-nurses/doctor-in-white-coat.glb" assets/doctor-in-white-coat.glb 0c87c42a874c6489f4549ff6288a5138dc64fb615aa65d5596d4f09031815b5d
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

# Post-processing (Three.js r170 addons, MIT): ambient occlusion, bloom and output pass.
jsm="$base/examples/jsm"
fetch "$jsm/postprocessing/EffectComposer.js" vendor/postprocessing/EffectComposer.js d234e578618fa816955ebdc059c049c577e203e650e33cf22bde3f232c29e669
fetch "$jsm/postprocessing/GTAOPass.js" vendor/postprocessing/GTAOPass.js 980b036767c439cf2aadd0e869b2e51b2ec00736a75a5ad1bb69dddb03254fe8
fetch "$jsm/postprocessing/MaskPass.js" vendor/postprocessing/MaskPass.js 328cf7db0da5d9be83ffe39d54b01d5ac1fddf108cc98182ddbb056f5c8b537f
fetch "$jsm/postprocessing/OutputPass.js" vendor/postprocessing/OutputPass.js 32f879d2179087676631c799857a885586b3cdd13b9731bd3b13f06428bd58b7
fetch "$jsm/postprocessing/Pass.js" vendor/postprocessing/Pass.js b3c6128340eaa37e40a6a2f1b738e894c855239417d50959759b34a2b5e89f92
fetch "$jsm/postprocessing/RenderPass.js" vendor/postprocessing/RenderPass.js 6c9b8a539ea16e898f65e4760f14937ef9ea94043bd9842c141e0301f41903e8
fetch "$jsm/postprocessing/ShaderPass.js" vendor/postprocessing/ShaderPass.js 3b28a1ee27e0eb96c0eab137a1f442ccf127a926904eced2d51e125ec44af781
fetch "$jsm/postprocessing/UnrealBloomPass.js" vendor/postprocessing/UnrealBloomPass.js 3bd23a1097af75c7002d0ffc21a6c14f45c4dd701dbaf737030dfc61fb7c64d9
fetch "$jsm/shaders/CopyShader.js" vendor/shaders/CopyShader.js 4e3346db194db56a596cd074e9bdb39fb5eb52040c333e0d29dc4eb1324d3b1d
fetch "$jsm/shaders/GTAOShader.js" vendor/shaders/GTAOShader.js e1f5dd89bca4ee679a4aca50c3ef3513926be71f6860c38e31a62cc9d7120b39
fetch "$jsm/shaders/LuminosityHighPassShader.js" vendor/shaders/LuminosityHighPassShader.js 9f4866f9abb2d96fd83eec46ba4bf2165b22155a7a37ff425c0f60eba18007cb
fetch "$jsm/shaders/OutputShader.js" vendor/shaders/OutputShader.js 4944cecd49c0d4d1520a4d927bde8a590fd43f041ee913252b9451855a01d0f0
fetch "$jsm/shaders/PoissonDenoiseShader.js" vendor/shaders/PoissonDenoiseShader.js 3dab419b23529f8fd59e2713458502f9f51d2dd3af3e1285dc671fcc451d49fb
fetch "$jsm/math/SimplexNoise.js" vendor/math/SimplexNoise.js 9b8d541b77b0ddc79afaa6a1de8941452c191b8b9006f04e7b8fc422e2b263f7

# Daylight sky (Poly Haven CC0 HDRI, 2K) and its loader (Three.js r170, MIT).
fetch "$jsm/loaders/RGBELoader.js" vendor/loaders/RGBELoader.js f0e87d0008d9484d31358b32befd1bf80e4301f77573cc9a7cf7d871cc3f64b4
fetch "https://dl.polyhaven.org/file/ph-assets/HDRIs/hdr/2k/kloofendal_48d_partly_cloudy_puresky_2k.hdr" assets/sky-2k.hdr 5244534e9cf5b606f2ff513aa00ddb161b0a4826ffd88a0d3bd03ac29247d198

# Photographed building facades (ambientCG CC0, 1K): colour, normal, roughness and metalness maps.
facade() {
  fetch "https://ambientcg.com/get?file=$1_1K-JPG.zip" "/tmp/$1.zip" "$2"
  for map in Color NormalGL Roughness Metalness; do unzip -p "/tmp/$1.zip" "$1_1K-JPG_$map.jpg" > "assets/$1-$map.jpg"; test -s "assets/$1-$map.jpg"; done
  rm -f "/tmp/$1.zip"
}
facade Facade018A b0d5bdc619b181985b8bb64e55624a780b19faeefd43073bd9dafbee11ebc2ac
facade Facade020A 99d4a83fbd19dd9e12bd5bf8a3d73ac3628bf27a9c083b2644bc43cb88cabc73

# Street props (Poly Haven CC0 "Hidden Alley" and others, 1K glTF). Files keep the glTF's relative paths.
ph=https://dl.polyhaven.org/file/ph-assets/Models
prop() { mkdir -p "assets/ph/$1/textures"; fetch "$2" "assets/ph/$1/$3" "$4"; }
prop street_lamp_01 "$ph/gltf/1k/street_lamp_01/street_lamp_01_1k.gltf" street_lamp_01_1k.gltf 5d0358ede168b5e04547780b99d8e6d651cbe644e468e67cb505019047cbd5c8
prop street_lamp_01 "$ph/gltf/8k/street_lamp_01/street_lamp_01.bin" street_lamp_01.bin c283db9b6d95835d9e8fc1692829acadcb21a0623b2daaa7231cec1440488401
prop street_lamp_01 "$ph/jpg/1k/street_lamp_01/street_lamp_01_arm_1k.jpg" textures/street_lamp_01_arm_1k.jpg 4b5487a6c7ee300c3cf5449629e01c35409e5c7ac1695edb9fe69d4821853c7c
prop street_lamp_01 "$ph/jpg/1k/street_lamp_01/street_lamp_01_diff_1k.jpg" textures/street_lamp_01_diff_1k.jpg 3e9d3471b33eb1f8075ed741c2b1932103598626d057ca12ef38005ea5fcb165
prop street_lamp_01 "$ph/jpg/1k/street_lamp_01/street_lamp_01_nor_gl_1k.jpg" textures/street_lamp_01_nor_gl_1k.jpg 172af0fd7ed4999e9f520b9f56e1f357a6dba87adbd7b8aa87e0a0b95840c63d
prop utility_box_01 "$ph/gltf/1k/utility_box_01/utility_box_01_1k.gltf" utility_box_01_1k.gltf 5b9f8c45f2640c9dd831dc3450529e45b24c987208ddcf73010fe717ce8c454e
prop utility_box_01 "$ph/gltf/8k/utility_box_01/utility_box_01.bin" utility_box_01.bin e4249eb754d7802154eed36bb12070dc24c90fc331f355d60ef7570d61fc0f5c
prop utility_box_01 "$ph/jpg/1k/utility_box_01/utility_box_01_diff_1k.jpg" textures/utility_box_01_diff_1k.jpg 6a703a4cdf20c3fc3d0400fa815e5a1834836c96c207bdb57ba9e4a5db3a5532
prop utility_box_01 "$ph/jpg/1k/utility_box_01/utility_box_01_nor_gl_1k.jpg" textures/utility_box_01_nor_gl_1k.jpg 1c4e377906c13e864c9c7ffbd31a7d86075f28b948bf54872d6ad3ab38a08124
prop utility_box_01 "$ph/jpg/1k/utility_box_01/utility_box_01_arm_1k.jpg" textures/utility_box_01_arm_1k.jpg e65428774e94b6a8aeb7a23802e0af8f1568952ea79e21a7a3475b957e34956b
prop concrete_road_barrier_02 "$ph/gltf/1k/concrete_road_barrier_02/concrete_road_barrier_02_1k.gltf" concrete_road_barrier_02_1k.gltf 52d13b5105ce861db5dd1413a1a924ad5594dee5a8eb37dbe1a9df441fcd7caf
prop concrete_road_barrier_02 "$ph/gltf/8k/concrete_road_barrier_02/concrete_road_barrier_02.bin" concrete_road_barrier_02.bin 254ee05467733e224e127dc76e019e5b5211c0da4248fa3fc75117ec005d7c90
prop concrete_road_barrier_02 "$ph/jpg/1k/concrete_road_barrier_02/concrete_road_barrier_02_arm_1k.jpg" textures/concrete_road_barrier_02_arm_1k.jpg 6fb282f242ce86a3e44663678c2e0366c37de8244b08acc003d99771cb780e53
prop concrete_road_barrier_02 "$ph/jpg/1k/concrete_road_barrier_02/concrete_road_barrier_02_nor_gl_1k.jpg" textures/concrete_road_barrier_02_nor_gl_1k.jpg 42ec702843df209f0aef1d247c76dfb91385f0bf3b226b752d22a4c0e3780a31
prop concrete_road_barrier_02 "$ph/jpg/1k/concrete_road_barrier_02/concrete_road_barrier_02_diff_1k.jpg" textures/concrete_road_barrier_02_diff_1k.jpg 9329260ebfc8632a5d47d9b344ab6f916e26604e73ebd2c495fee544df4bdefa
prop covered_car "$ph/gltf/1k/covered_car/covered_car_1k.gltf" covered_car_1k.gltf 80b210b08673833a8085812b9ee71286213b2af92654886e5a1a368977265aa7
prop covered_car "$ph/gltf/8k/covered_car/covered_car.bin" covered_car.bin dcbd7bf82d415e30d02c3e7056013b44729de7b712868b5ab9bf29f2b3b8bc57
prop covered_car "$ph/jpg/1k/covered_car/covered_car_nor_gl_1k.jpg" textures/covered_car_nor_gl_1k.jpg 6769694abe28c53e5c35ad1cefdd462b56416e7d89a6bcf5a9d9f6c922b46d05
prop covered_car "$ph/jpg/1k/covered_car/covered_car_arm_1k.jpg" textures/covered_car_arm_1k.jpg e77f73234311701dd8088ec572e61d4ec7838bd28e9ea13ffe5e28f79da8e085
prop covered_car "$ph/jpg/1k/covered_car/covered_car_diff_1k.jpg" textures/covered_car_diff_1k.jpg c4616a5c7c1327e4bc127b600e59d9dcb2123f8926f1570a1ca4a068d97f4d34
prop trashbag "$ph/gltf/1k/trashbag/trashbag_1k.gltf" trashbag_1k.gltf 22202e1ec48d924577584dce6751d5ab198fd7c0aee44602e9a7317b5b60a4a7
prop trashbag "$ph/jpg/1k/trashbag/trashbag_nor_gl_1k.jpg" textures/trashbag_nor_gl_1k.jpg 33ddb9711bb3ab2ff1ed19fa361a4251909643fada7e5579a28f6346a58b4daf
prop trashbag "$ph/jpg/1k/trashbag/trashbag_diff_1k.jpg" textures/trashbag_diff_1k.jpg 676e01cbeef39b51c9ecd67315c952a605c8db9c11544fbe11e14dcbd00be27f
prop trashbag "$ph/jpg/1k/trashbag/trashbag_arm_1k.jpg" textures/trashbag_arm_1k.jpg 95e69ba47bc7b84f342cdbe4385cfab670295827740fb09407b967ea2114c0aa
prop trashbag "$ph/gltf/8k/trashbag/trashbag.bin" trashbag.bin 7bfac5b9c39a058af347944b437f712718ec129ec883c16339179862cc155fe2
