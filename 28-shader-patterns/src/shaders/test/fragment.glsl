#define PI 3.14159265359

varying vec2 vUv;

    float rand(vec2 n) { 
	return fract(sin(dot(n, vec2(12.9898, 4.1414))) * 43758.5453);
    }

//	Classic Perlin 2D Noise 
//	by Stefan Gustavson (https://github.com/stegu/webgl-noise)
//

vec4 permute(vec4 x)
{
    return mod(((x*34.0)+1.0)*x, 289.0);
}

vec2 fade(vec2 t) {return t*t*t*(t*(t*6.0-15.0)+10.0);}

float cnoise(vec2 P){
  vec4 Pi = floor(P.xyxy) + vec4(0.0, 0.0, 1.0, 1.0);
  vec4 Pf = fract(P.xyxy) - vec4(0.0, 0.0, 1.0, 1.0);
  Pi = mod(Pi, 289.0); // To avoid truncation effects in permutation
  vec4 ix = Pi.xzxz;
  vec4 iy = Pi.yyww;
  vec4 fx = Pf.xzxz;
  vec4 fy = Pf.yyww;
  vec4 i = permute(permute(ix) + iy);
  vec4 gx = 2.0 * fract(i * 0.0243902439) - 1.0; // 1/41 = 0.024...
  vec4 gy = abs(gx) - 0.5;
  vec4 tx = floor(gx + 0.5);
  gx = gx - tx;
  vec2 g00 = vec2(gx.x,gy.x);
  vec2 g10 = vec2(gx.y,gy.y);
  vec2 g01 = vec2(gx.z,gy.z);
  vec2 g11 = vec2(gx.w,gy.w);
  vec4 norm = 1.79284291400159 - 0.85373472095314 * 
    vec4(dot(g00, g00), dot(g01, g01), dot(g10, g10), dot(g11, g11));
  g00 *= norm.x;
  g01 *= norm.y;
  g10 *= norm.z;
  g11 *= norm.w;
  float n00 = dot(g00, vec2(fx.x, fy.x));
  float n10 = dot(g10, vec2(fx.y, fy.y));
  float n01 = dot(g01, vec2(fx.z, fy.z));
  float n11 = dot(g11, vec2(fx.w, fy.w));
  vec2 fade_xy = fade(Pf.xy);
  vec2 n_x = mix(vec2(n00, n01), vec2(n10, n11), fade_xy.x);
  float n_xy = mix(n_x.x, n_x.y, fade_xy.y);
  return 2.3 * n_xy;
}

void main()
{
    // Pattern 3 - left to right gradient
    // float strength = vUv.x;

    // Pattern 4 -  bottom to top gradient
    // float strength = vUv.y;

    // Pattern 5 - top to bottom gradient
    // float strength = 1.0 - vUv.y;

    // Pattern 6 - very quick bottom to top gradient
    // float strength = vUv.y * 10.0;

    // Pattern 7 - repeated bottom to top gradient
    // float strength = mod(vUv.y * 10.0, 1.0);

    // Pattern 8 - alternating black and white stripes
    // float strength = mod(vUv.y * 10.0, 1.0);
    // strength = step(0.5, strength);

    // Pattern 9 - alternating thin black and white stripes
    // float strength = mod(vUv.y * 10.0, 1.0);
    // strength = step(0.8, strength);

    // Pattern 10 - alternating thin black and white stripes horizontal
    // float strength = mod(vUv.x * 10.0, 1.0);
    // strength = step(0.8, strength);

    // Pattern 11 - grid
    // float strength = step(0.8, mod(vUv.x * 10.0, 1.0));
    // strength += step(0.8, mod(vUv.y * 10.0, 1.0));

    // Pattern 12 - intersecting squares
    // float strength = step(0.8, mod(vUv.x * 10.0, 1.0));
    // strength *= step(0.8, mod(vUv.y * 10.0, 1.0));

    // Pattern 13 - intersecting rectangles
    // float strength = step(0.4, mod(vUv.x * 10.0, 1.0));
    // strength *= step(0.8, mod(vUv.y * 10.0, 1.0));

    // Pattern 14 - corner shape repeated
    // float barX = step(0.4, mod(vUv.x * 10.0, 1.0));
    // barX *= step(0.8, mod(vUv.y * 10.0, 1.0));
    // float barY = step(0.8, mod(vUv.x * 10.0, 1.0));
    // barY *= step(0.4, mod(vUv.y * 10.0, 1.0));
    // float strength = barX + barY;

    // Pattern 15 - repeated + pattern
    // float barX = step(0.4, mod(vUv.x * 10.0, 1.0));
    // barX *= step(0.8, mod(vUv.y * 10.0 + 0.2, 1.0));
    // float barY = step(0.8, mod(vUv.x * 10.0 + 0.2, 1.0));
    // barY *= step(0.4, mod(vUv.y * 10.0, 1.0));
    // float strength = barX + barY;

    // Pattern 16 - white to black to white
    // float strength = abs(vUv.x - 0.5);

    // Pattern 17 - gradient in each corner, diagonal visible
    // float strength = min(abs(vUv.y - 0.5), abs(vUv.x - 0.5)); 

    // Pattern 18 - Gradient square hole in the center
    // float strength = max(abs(vUv.y - 0.5), abs(vUv.x - 0.5)); 

    // Pattern 19 - Pure square in the center
    // float strength = step(0.2, max(abs(vUv.y - 0.5), abs(vUv.x - 0.5))); 

    // Pattern 20 - Pure square outline in the center
    // float square1 = step(0.2, max(abs(vUv.y - 0.5), abs(vUv.x - 0.5))); 
    // float square2 = 1.0 - step(0.25, max(abs(vUv.y - 0.5), abs(vUv.x - 0.5))); 
    // float strength = square1 * square2;

    // Pattern 20 simpler
    // vec2 p = abs(vUv - 0.5);
    // float d = max(p.x, p.y);
    // float strength = 1.0 - step(0.025, abs(d - 0.3));

    // Pattern 21 - Stepped gradient
    // float strength = floor(vUv.x * 10.0) / 10.0;

    // Pattern 22 - Stepped grid
    // float v = floor(vUv.x * 10.0) / 10.0;
    // float h = floor(vUv.y * 10.0) / 10.0;
    // float strength = v * h;

    // Pattern 23 - Noise
    // float strength = rand(vUv);

    // Pattern 24 - 8-bit noise
    // vec2 gridUv = vec2(
    //     floor(vUv.x * 10.0) / 10.0,
    //     floor(vUv.y * 10.0) / 10.0
    // );
    // float strength = rand(gridUv);

    // Pattern 25 - skewed 8-bit noise
    // vec2 gridUv = vec2(
    //     floor(vUv.x * 10.0) / 10.0,
    //     floor(vUv.y * 10.0 - vUv.x * 5.0) / 10.0
    // );
    // float strength = rand(gridUv);

    // Pattern 26 - Soft rounded gradient from bottom left
    // float strength = length(vUv);

    // Pattern 27 - Centered soft circle
    // float strength = distance(vUv, vec2(0.5));

    // Pattern 28 - Centered soft circle inverted
    // float strength = 1.0 - distance(vUv, vec2(0.5));

    // Pattern 29 - Bright Centered soft circle inverted
    // float strength = 0.05 / distance(vUv, vec2(0.5));

    // Pattern 30 - Bright stretched soft circle inverted
    // vec2 lightUv = vec2(
    //     vUv.x * 0.1 + 0.45,
    //     vUv.y * 0.5 + 0.25
    // );
    // float strength = 0.015 / distance(lightUv, vec2(0.5));

    // Pattern 31 - Star shape
    // float intensity = 0.015;
    // float scaleX = 0.1;
    // float scaleY = 0.5;
    // float starH = intensity / distance(vec2(
    //     vUv.x * scaleX + (0.5 - 0.5 * scaleX),
    //     vUv.y * scaleY + (0.5 - 0.5 * scaleY)
    // ), vec2(0.5));
    // float starV = intensity / distance(vec2(
    //     vUv.x * scaleY + (0.5 - 0.5 * scaleY),
    //     vUv.y * scaleX + (0.5 - 0.5 * scaleX)
    // ), vec2(0.5));
    // float strength = starH * starV;

    // Pattern 32 - Star shape rotated
    // float intensity = 0.015;
    // float scaleX = 0.1;
    // float scaleY = 0.5;
    // float rotation = PI * 0.5;
    // vec2 offsetvUv = vUv - vec2(0.5, 0.5);
    // vec2 rotatedvUv = vec2(
    //     offsetvUv.x * cos(rotation) - offsetvUv.y * sin(rotation),
    //     offsetvUv.x * sin(rotation) + offsetvUv.y * cos(rotation)
    // );
    // rotatedvUv += vec2(0.5, 0.5);
    // float starH = intensity / distance(vec2(
    //     rotatedvUv.x * scaleX + (0.5 - 0.5 * scaleX),
    //     rotatedvUv.y * scaleY + (0.5 - 0.5 * scaleY)
    // ), vec2(0.5));
    // float starV = intensity / distance(vec2(
    //     rotatedvUv.x * scaleY + (0.5 - 0.5 * scaleY),
    //     rotatedvUv.y * scaleX + (0.5 - 0.5 * scaleX)
    // ), vec2(0.5));
    // float strength = starH * starV;

    // Pattern 33 - Cel shaded circle
    // float strength = step(0.2, distance(vUv, vec2(0.5)));

    // Pattern 34 - Cel shaded circle
    // float strength = abs(distance(vUv, vec2(0.5)) - 0.25);

    // Pattern 35 - Cel shaded circle outline
    // float strength = step(0.02, abs(distance(vUv, vec2(0.5)) - 0.25));

    // Pattern 36 - Cel shaded circle outline inverted
    // float strength = 1.0 - step(0.02, abs(distance(vUv, vec2(0.5)) - 0.25));

    // Pattern 37 - Cel shaded circle outline distorted one axis
    // vec2 distortedvUv = vec2(
    //     vUv.x,
    //     vUv.y + 0.1 * (sin(vUv.x * 30.0))
    //     );
    // float strength = 1.0 - step(0.02, abs(distance(distortedvUv, vec2(0.5)) - 0.25));

    // Pattern 38 - Cel shaded circle outline distorted both axis
    // vec2 distortedvUv = vec2(
    //     vUv.x + 0.1 * (sin(vUv.y * 30.0)),
    //     vUv.y + 0.1 * (sin(vUv.x * 30.0))
    //     );
    // float strength = 1.0 - step(0.02, abs(distance (distortedvUv, vec2(0.5)) - 0.25));

        // Pattern 98 - Cel shaded circle outline very distorted both axis
    // vec2 distortedvUv = vec2(
    //     vUv.x + 0.1 * (sin(vUv.y * 80.0)),
    //     vUv.y + 0.1 * (sin(vUv.x * 80.0))
    //     );
    // float strength = 1.0 - step(0.02, abs(distance (distortedvUv, vec2(0.5)) - 0.25));

    // Pattern 40 - Radial gradient
    // float strength = 1.0 - atan(vUv.y, vUv.x);

    // Pattern 41 - Radient gradient starting from center
    // float strength = atan(vUv.x - 0.5, vUv.y - 0.5);

    // Pattern 42 - Radient gradient starting from center
    // float strength = (atan(vUv.x - 0.5, vUv.y - 0.5) + PI) / PI * 0.5;
    
    // Pattern 43 - Repeating gradients starting from center
    // float strength = mod((atan(vUv.x - 0.5, vUv.y - 0.5) + PI) / PI * 0.5, 0.05) * 20.0;

    // Pattern 44 - Sunburst using sinus on angle gradient
    // float angle = (atan(vUv.x - 0.5, vUv.y - 0.5) + PI) / PI * 0.5;
    // angle = sin(angle * 80.0);
    // float strength = angle;

    // Pattern 45 - Wavy circle
    // float angleGradient = (atan(vUv.x - 0.5, vUv.y - 0.5) + PI) / PI * 0.5;
    // float sunburst = sin(angleGradient * PI * 24.0);
    // float radius = 0.25 + sunburst * 0.02;
    // float strength = 1.0 - step(0.01, abs(distance(vUv, vec2(0.5)) - radius));

    // Pattern 46 - Perlin Noise
    // float strength = cnoise(vUv * 10.0);

    // Pattern 47 - Cel shaded Perlin Noise
    // float noise = cnoise(vUv * 10.0);
    // float step = step(0.1, noise);
    // float strength = step;

    // Pattern 48 - Perlin Noise Roads
    // float strength = 1.0 - abs(cnoise(vUv * 10.0));

    // Pattern 49 - Parlin Noise Sinus
    // float noise = 1.0 - abs(cnoise(vUv * 10.0));
    // float strength = sin(noise * 20.0);

    // Pattern 50 - Perlin Noise Sinus Sharp
    float noise = 1.0 - abs(cnoise(vUv * 10.0));
    float sinusoid = sin(noise * 20.0);
    float strength = step(0.7, sinusoid);

    // Colored version
    vec3 blackColor = vec3(0.0);
    vec3 uvColor = vec3(vUv, 1.0);
    float clamped = clamp(strength, 0.0, 1.0);
    vec3 mixedColor = mix(blackColor, uvColor, clamped);
    gl_FragColor = vec4(mixedColor, 1.0);


    // Black and white version
    // gl_FragColor = vec4(vec3(strength), 1.0);
}