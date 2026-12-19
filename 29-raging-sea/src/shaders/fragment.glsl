varying float vElevation;
varying vec3 vSurfaceColor;
varying vec3 vDepthColor;
varying float vColorOffset;
varying float vColorMultiplier;

void main(){
    float mixStrength = vElevation * vColorMultiplier  + vColorOffset;
    vec3 waterColor = mix(vDepthColor, vSurfaceColor, mixStrength);
    gl_FragColor = vec4(vec3(waterColor), 1.0);
    #include <colorspace_fragment>;
}