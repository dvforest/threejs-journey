varying vec2 vUv;
uniform float uTime;
uniform sampler2D uPerlinTexture;
uniform float uSpeed;

#include ../includes/rotate2D.glsl


void main() {

    vec3 newPosition = position;
    
    // Twist
    float twistPerlin = texture(uPerlinTexture, vec2(0.5, uv.y * 0.2 - uTime * uSpeed)).r;
    float angle = twistPerlin * 10.0;
    newPosition.xz = rotate2D(newPosition.xz, angle);

    // Wind
    vec2 windOffset = vec2(
        texture(uPerlinTexture, vec2(0.25, uTime * uSpeed + position.y * 0.1)).r,
        texture(uPerlinTexture, vec2(0.75, uTime * uSpeed + position.y * 0.1)).r
    );
    windOffset *= pow(uv.y, 2.0) * 5.0;
    newPosition.xz += windOffset;

    // Final Position
    gl_Position = projectionMatrix * modelViewMatrix * vec4(newPosition, 1.0);

    // Varyings
    vUv = uv;
}