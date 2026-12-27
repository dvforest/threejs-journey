uniform float uStarScale;
uniform float uStarStreakLength;
uniform float uStarPower;
uniform float uStarRotation;
uniform float uSin;
uniform float uCos;

varying vec3 vColor;


void main(){
    float power = uStarPower;

    // Center coordinates at origin
    vec2 coords = gl_PointCoord - 0.5;

    // Rotation
    float x = coords.x;
    float y = coords.y;
    coords.x = x * uCos - y * uSin;
    coords.y = x * uSin + y * uCos;


    // Generate streaks
    coords /= uStarScale;
    float gradient = (1.0 - distance(vec2(0.0), coords)) * 0.5;

    vec2 streakXCoords = vec2(coords.x / uStarStreakLength, coords.y);
    float streakX = pow(1.0 - smoothstep(0.1, 0.5, distance(vec2(0.0), streakXCoords)), power);

    vec2 streakYCoords = vec2(coords.x, coords.y / uStarStreakLength);
    float streakY = pow(1.0 - smoothstep(0.1, 0.5, distance(vec2(0.0), streakYCoords)), power);

    float strength = streakX + streakY + gradient;

    // Final color
    vec3 color = mix(vec3(0.0), vColor, strength);

    gl_FragColor = vec4(color, 1.0);


}