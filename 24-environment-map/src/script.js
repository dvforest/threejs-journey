import * as THREE from "three";
import { OrbitControls } from "three/examples/jsm/controls/OrbitControls.js";
import GUI from "lil-gui";
import { GLTFLoader } from "three/examples/jsm/Addons.js";
import { backgroundRotation } from "three/tsl";
import { HDRLoader } from "three/examples/jsm/Addons.js";
import { GroundedSkybox } from "three/examples/jsm/Addons.js";

/**
 * Loaders
 */

const gltfLoader = new GLTFLoader();
const textureLoader = new THREE.TextureLoader();
const cubeTextureloader = new THREE.CubeTextureLoader();
const hdrLoader = new HDRLoader();

/**
 * Base
 */
// Debug
const gui = new GUI();

// Canvas
const canvas = document.querySelector("canvas.webgl");

// Scene
const scene = new THREE.Scene();

/**
 * Environment Maps
 */

let skyBox = null;

scene.environmentIntensity = 1;
scene.backgroundIntensity = 1;
scene.backgroundBlurriness = 0;

gui.add(scene, "environmentIntensity").min(0).max(10).step(0.001);
gui.add(scene, "backgroundIntensity").min(0).max(10).step(0.001);
gui.add(scene, "backgroundBlurriness").min(0).max(1).step(0.001);
gui
  .add(scene.backgroundRotation, "y")
  .min(0)
  .max(Math.PI * 2)
  .step(0.001)
  .name("backgroundRotationY")
  .onChange(() => {
    scene.environmentRotation.copy(scene.backgroundRotation);
    if (skyBox) {
      skyBox.rotation.copy(scene.backgroundRotation);
      scene.environmentRotation.copy(skyBox.rotation);
    }
  });

// LDR Environment Map
//
//const environmentMap = cubeTextureloader.load([
//   "/environmentMaps/0/px.png",
//   "/environmentMaps/0/nx.png",
//   "/environmentMaps/0/py.png",
//   "/environmentMaps/0/ny.png",
//   "/environmentMaps/0/pz.png",
//   "/environmentMaps/0/nz.png",
// ]);

// scene.environment = environmentMap;
// scene.background = environmentMap;

//Blender Environment Map
// const hdrMap = hdrLoader.load(
//   "/environmentMaps/blender-2k.hdr",
//   (environmentMap) => {
//     environmentMap.mapping = THREE.EquirectangularReflectionMapping;
//     scene.background = environmentMap;
//     // scene.environment = environmentMap;
//   },
// );

// Skybox
// const hdrMap = hdrLoader.load(
//   "/environmentMaps/quarry_03_2k.hdr",
//   (environmentMap) => {
//     environmentMap.mapping = THREE.EquirectangularReflectionMapping;
//     scene.environment = environmentMap;
//     skyBox = new GroundedSkybox(environmentMap, 15, 70);
//     // skyBox.material.wireframe = true;
//     skyBox.position.y = 15;
//     scene.add(skyBox);
//   },
// );

// Wood Cabin
const environmentMap = textureLoader.load(
  "/environmentMaps/blockadesLabsSkybox/interior_views_cozy_wood_cabin_with_cauldron_and_p.jpg",
);
environmentMap.mapping = THREE.EquirectangularReflectionMapping;
environmentMap.colorSpace = THREE.SRGBColorSpace;
scene.background = environmentMap;

// Real Time Environement

const holyDonut = new THREE.Mesh(
  new THREE.TorusGeometry(8, 0.4, 32, 32),
  new THREE.MeshBasicMaterial({ color: new THREE.Color(5, 5, 5) }),
);
holyDonut.position.y = 3;
scene.add(holyDonut);

const cubeRenderTarget = new THREE.WebGLCubeRenderTarget(256, {
  type: THREE.HalfFloatType,
});
const cubeCamera = new THREE.CubeCamera(0.1, 100, cubeRenderTarget);

cubeCamera.layers.set(1);
holyDonut.layers.enable(1);

scene.environment = cubeRenderTarget.texture;

/**
 * Torus Knot
 */
const torusKnot = new THREE.Mesh(
  new THREE.TorusKnotGeometry(1, 0.4, 100, 16),
  new THREE.MeshStandardMaterial({
    roughness: 0,
    metalness: 1,
    color: 0xaaaaaa,
  }),
);
torusKnot.position.x = -4;
torusKnot.position.y = 4;
scene.add(torusKnot);

/**
 * Models
 */

gltfLoader.load("/models/FlightHelmet/glTF/FlightHelmet.gltf", (gltf) => {
  gltf.scene.scale.setScalar(10);
  scene.add(gltf.scene);
});

/**
 * Sizes
 */
const sizes = {
  width: window.innerWidth,
  height: window.innerHeight,
};

window.addEventListener("resize", () => {
  // Update sizes
  sizes.width = window.innerWidth;
  sizes.height = window.innerHeight;

  // Update camera
  camera.aspect = sizes.width / sizes.height;
  camera.updateProjectionMatrix();

  // Update renderer
  renderer.setSize(sizes.width, sizes.height);
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
});

/**
 * Camera
 */
// Base camera
const camera = new THREE.PerspectiveCamera(
  75,
  sizes.width / sizes.height,
  0.1,
  100,
);
camera.position.set(4, 5, 4);
scene.add(camera);

// Controls
const controls = new OrbitControls(camera, canvas);
controls.target.y = 3.5;
controls.enableDamping = true;

/**
 * Renderer
 */
const renderer = new THREE.WebGLRenderer({
  canvas: canvas,
});
renderer.setSize(sizes.width, sizes.height);
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));

/**
 * Animate
 */
const timer = new THREE.Timer();
const tick = () => {
  // Time
  timer.update();
  const elapsedTime = timer.getElapsed();

  // Update controls
  controls.update();

  // Holy Donut
  if (holyDonut) {
    holyDonut.rotation.x = Math.sin(elapsedTime * 2);
    cubeCamera.update(renderer, scene);
  }

  // Render
  renderer.render(scene, camera);

  // Call tick again on the next frame
  window.requestAnimationFrame(tick);
};

tick();
