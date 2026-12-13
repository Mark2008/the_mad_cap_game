shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;
uniform float blur_amount : hint_range(0.0, 10.0) = 1.5;

void fragment() {
	float yee = 1.0 - clamp(length(UV - 0.5) * 2.0, 0.0, 1.0);
    vec3 result = textureLod(SCREEN_TEXTURE, SCREEN_UV, blur_amount * yee).rgb;
    COLOR.rgb = result;
	
	//COLOR.rgb = vec3(yee);
}