vec4 border(vec2 uv) {
  float p = (uv.x + uv.y) * 0.5 + umbriel_time * 0.2;
  float f = abs(fract(p) * 2.0 - 1.0);
  return mix(umbriel_palette_at(0.0), umbriel_palette_at(0.5), f) * umbriel_sample(uv).a;
}

