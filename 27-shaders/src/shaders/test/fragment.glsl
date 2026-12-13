uniform vec3 uColor;
uniform sampler2D uMap;

varying vec2 vUv;
varying float vElevation;

// varying float vRandom;

void main(){
// gl_FragColor = vec4(0.5, vRandom, 1.0, 1.0);
vec4 textureColor = texture2D(uMap, vUv);
textureColor.rgb *= vElevation * 2.0 + 0.8;
// gl_FragColor = vec4(uColor, 1.0);
gl_FragColor = textureColor;
}