import * as THREE from "three";
import { OrbitControls } from "three/examples/jsm/controls/OrbitControls.js";
import GUI from "lil-gui";
import { GLTFLoader } from "three/examples/jsm/loaders/GLTFLoader.js";
import { HDRLoader } from "three/examples/jsm/loaders/HDRLoader.js";

/**
 * Loaders
 */
const gltfLoader = new GLTFLoader();
const hdrLoader = new HDRLoader();
const textureLoader = new THREE.TextureLoader();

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
 * Update all materials
 */
const updateAllMaterials = () => {
  scene.traverse((child) => {
    if (child.isMesh) {
      child.castShadow = true;
      child.receiveShadow = true;
    }
  });
};

/**
 * Environment map
 */
// Intensity
scene.environmentIntensity = 1;
gui.add(scene, "environmentIntensity").min(0).max(10).step(0.001);

// HDR (RGBE) equirectangular
hdrLoader.load("/environmentMaps/0/2k.hdr", (environmentMap) => {
  environmentMap.mapping = THREE.EquirectangularReflectionMapping;

  scene.background = environmentMap;
  scene.environment = environmentMap;
});

/**
 * Texture Loaders
 **/

const floorDiffuseTexture = textureLoader.load(
  "/textures/wood_cabinet_worn_long/wood_cabinet_worn_long_diff_1k.jpg",
);
const floorNormalMapTexture = textureLoader.load(
  "/textures/wood_cabinet_worn_long/wood_cabinet_worn_long_nor_gl_1k.png",
);
const floorARMTexture = textureLoader.load(
  "/textures/wood_cabinet_worn_long/wood_cabinet_worn_long_arm_1k.jpg",
);

const wallDiffuseTexture = textureLoader.load(
  "/textures/castle_brick_broken_06/castle_brick_broken_06_diff_1k.jpg",
);
const wallNormalMapTexture = textureLoader.load(
  "/textures/castle_brick_broken_06/castle_brick_broken_06_nor_gl_1k.png",
);
const wallARMTexture = textureLoader.load(
  "/textures/castle_brick_broken_06/castle_brick_broken_06_arm_1k.jpg",
);

floorDiffuseTexture.colorSpace = THREE.SRGBColorSpace;
wallDiffuseTexture.colorSpace = THREE.SRGBColorSpace;
/**
 * Directional Light
 */
const directionalLight = new THREE.DirectionalLight("white", 6);
directionalLight.position.set(-2, 3, 2);
scene.add(directionalLight);

const directionalLightFolder = gui.addFolder("Directional Light");

directionalLightFolder
  .add(directionalLight.position, "x")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("directionalLightX");

directionalLightFolder
  .add(directionalLight.position, "y")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("directionalLightY");

directionalLightFolder
  .add(directionalLight.position, "z")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("directionalLightZ");

directionalLightFolder
  .add(directionalLight, "intensity")
  .min(0)
  .max(10)
  .step(0.001)
  .name("Light Intensity");

// Directional Light Shadows
directionalLight.castShadow = true;
directionalLight.shadow.camera.far = 15;
directionalLight.shadow.mapSize.set(1024, 1024);
gui.add(directionalLight, "castShadow");

directionalLight.shadow.radius = 3;
directionalLightFolder
  .add(directionalLight.shadow, "radius")
  .min(0)
  .max(5)
  .step(0.001);

// Directional Light Helper
// const directionalLightHelper = new THREE.CameraHelper(
//   directionalLight.shadow.camera,
// );
// scene.add(directionalLight.target);
// scene.add(directionalLightHelper);

directionalLight.target.position.set(0, 3, 0);

directionalLightFolder
  .add(directionalLight.target.position, "x")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("TargetX");

directionalLightFolder
  .add(directionalLight.target.position, "y")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("TargetY");

directionalLightFolder
  .add(directionalLight.target.position, "z")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("TargetZ");

directionalLightFolder
  .add(directionalLight.shadow, "bias")
  .min(-0.05)
  .max(0.05)
  .step(0.001);
directionalLightFolder
  .add(directionalLight.shadow, "normalBias")
  .min(-0.05)
  .max(0.05)
  .step(0.001);

directionalLight.shadow.bias = -0.004;
directionalLight.shadow.normalBias = 0.027;

/**
 * Models
 */
// Helmet
gltfLoader.load("/models/FlightHelmet/glTF/FlightHelmet.gltf", (gltf) => {
  gltf.scene.scale.set(10, 10, 10);
  scene.add(gltf.scene);

  updateAllMaterials();
});

// Hamburger

gltfLoader.load("/models/hamburger.glb", (gltf) => {
  scene.add(gltf.scene);
});

// Wall

const wall = new THREE.Mesh(
  new THREE.PlaneGeometry(8, 8, 1, 1),
  new THREE.MeshStandardMaterial({
    map: wallDiffuseTexture,
    normalMap: wallNormalMapTexture,
    aoMap: wallARMTexture,
    roughnessMap: wallARMTexture,
    metalnessMap: wallARMTexture,
  }),
);
wall.position.z = -1.9;
wall.position.y = 4;
scene.add(wall);

const wallFolder = gui.addFolder("Wall");
wallFolder
  .add(wall.position, "x")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("position x");
wallFolder
  .add(wall.position, "y")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("position y");
wallFolder
  .add(wall.position, "z")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("position z");

wallFolder
  .add(wall.rotation, "x")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("rotation x");
wallFolder
  .add(wall.rotation, "y")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("rotation y");
wallFolder
  .add(wall.rotation, "z")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("rotation z");

// Floor

const floor = new THREE.Mesh(
  new THREE.PlaneGeometry(8, 8, 1, 1),
  new THREE.MeshStandardMaterial({
    map: floorDiffuseTexture,
    normalMap: floorNormalMapTexture,
    aoMap: floorARMTexture,
    roughnessMap: floorARMTexture,
    metalnessMap: floorARMTexture,
    roughness: 0.4,
    metalness: 0.2,
  }),
);
floor.rotation.x = -0.5 * Math.PI;
floor.position.z = 2;
scene.add(floor);

const floorFolder = gui.addFolder("Floor");
floorFolder
  .add(floor.position, "x")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("position x");
floorFolder
  .add(floor.position, "y")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("position y");
floorFolder
  .add(floor.position, "z")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("position z");

floorFolder
  .add(floor.rotation, "x")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("rotation x");
floorFolder
  .add(floor.rotation, "y")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("rotation y");
floorFolder
  .add(floor.rotation, "z")
  .min(-10)
  .max(10)
  .step(0.001)
  .name("rotation z");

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
  antialias: true,
});
renderer.setSize(sizes.width, sizes.height);
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));

/**
 * Shadows
 */

renderer.shadowMap.enabled = true;

/**
 * Tone Mapping
 */

renderer.toneMappingExposure = 2;
renderer.toneMapping = THREE.ReinhardToneMapping;

gui.add(renderer, "toneMapping", {
  No: THREE.NoToneMapping,
  Linear: THREE.LinearToneMapping,
  Reinhard: THREE.ReinhardToneMapping,
  Cineon: THREE.CineonToneMapping,
  ACESFilming: THREE.ACESFilmicToneMapping,
});

gui.add(renderer, "toneMappingExposure").min(0).max(8).step(0.001);

/**
 * Animate
 */
const tick = () => {
  // Update controls
  controls.update();

  // Render
  renderer.render(scene, camera);

  // Call tick again on the next frame
  window.requestAnimationFrame(tick);
};

tick();
