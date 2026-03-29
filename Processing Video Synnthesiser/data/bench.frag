#ifdef GL_ES
precision mediump float;
#endif

uniform float u_time;
uniform vec2 u_resolution;

void main() {
    vec2 uv = gl_FragCoord.xy / u_resolution;
    float wave = sin(uv.x * 12.0 + u_time * 2.0) * sin(uv.y * 10.0 - u_time * 1.7);
    float v = wave * 0.5 + 0.5;
    vec3 col = vec3(v, v * 0.7, 1.0 - v);
    gl_FragColor = vec4(col, 1.0);
}
