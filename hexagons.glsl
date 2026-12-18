// Pixel Hexagons - GLSL TOP pixel shader for TouchDesigner
// Paste into glsl1_pixel. Input 0: a Noise TOP (warps the grid).
// Uniforms (glsl1 > Vectors): uScale = 4, uTime = absTime.seconds,
// uWarp = 0.3 + op('bass')[0] * 2
uniform float uScale;
uniform float uTime;
uniform float uWarp;
layout(location = 0) out vec4 fragColor;

float hexDist(vec2 p){
    p = abs(p);
    return max(dot(p, normalize(vec2(1.0, 1.7320508))), p.x);
}

vec4 hexCoords(vec2 uv){
    vec2 r = vec2(1.0, 1.7320508);
    vec2 h = r * 0.5;
    vec2 a = mod(uv, r) - h;
    vec2 b = mod(uv - h, r) - h;
    vec2 gv = dot(a, a) < dot(b, b) ? a : b;
    return vec4(gv, uv - gv);
}

float hash(vec2 p){
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void main(){
    vec2 n = texture(sTD2DInputs[0], vUV.st).rg - 0.5;
    vec2 uv = vUV.st * uScale + n * uWarp;
    vec4 h = hexCoords(uv);
    float d = hexDist(h.xy);
    float rnd = hash(h.zw);
    float v = clamp(1.0 - d * 2.0, 0.0, 1.0);
    v = fract(v * 0.9 + rnd * 0.5 + uTime * 0.05);
    fragColor = TDOutputSwizzle(vec4(v, v, v, 1.0));
}
