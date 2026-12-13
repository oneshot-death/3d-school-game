shader_type canvas_item;

// Fraction of the paper area where the splatter is allowed to show (approximate).
uniform float coverage : hint_range(0.0, 1.0) = 0.7;
// Opacity of the visible ink. 1.0 = fully opaque.
uniform float visibility : hint_range(0.0, 1.0) = 1.0;
// Random offset into the noise field; set once per scene load by the script.
uniform vec2 seed = vec2(0.0);
// How big the blobs are. Higher = more, smaller blobs.
uniform float blob_scale = 3.0;
// Width/height of the node, so blobs stay round instead of stretched.
uniform float aspect = 1.0;
// How soft the blob edges are.
uniform float edge_softness : hint_range(0.0, 0.2) = 0.03;

float hash(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

float value_noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

// Layered noise: big blob shapes plus smaller wobbles on their edges.
float fbm(vec2 p) {
	float total = 0.0;
	float amp = 0.5;
	for (int i = 0; i < 4; i++) {
		total += value_noise(p) * amp;
		p *= 2.0;
		amp *= 0.5;
	}
	return total / 0.9375; // normalise to roughly 0..1
}

void fragment() {
	vec4 ink = texture(TEXTURE, UV);
	vec2 p = vec2(UV.x * aspect, UV.y) * blob_scale + seed;
	float n = fbm(p);
	// fbm values cluster around 0.5, so a linear threshold would be far off.
	// Map coverage onto the range where most noise values actually fall
	// (fitted from measurements) to get an approximate visible-area fraction.
	float threshold = mix(0.71, 0.25, coverage);
	float mask = smoothstep(threshold - edge_softness, threshold + edge_softness, n);
	if (coverage <= 0.0) mask = 0.0;
	if (coverage >= 1.0) mask = 1.0;
	COLOR = vec4(ink.rgb, ink.a * mask * visibility);
}
