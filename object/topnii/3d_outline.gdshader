
shader_type spatial;
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled;
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform sampler2D depth_texture : hint_depth_texture, filter_nearest;

uniform int outline_mode : hint_range(1, 3, 1) = 3;
uniform float outline_intensity : hint_range(0.0, 5.0) = 1.0;
uniform bool _round = false;
uniform float outline_bias : hint_range(-10.0, 10.0) = 0.0;

uniform vec4 outline_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);

void vertex() {
    POSITION = vec4(VERTEX, 1.0);
}

void fragment() {
    ALBEDO = outline_color.rgb;

    vec2 screen_size = vec2(textureSize(screen_texture, 0));

    float px = 0.5 / screen_size.x;
    float py = 0.5 / screen_size.y;

    float d = texture(depth_texture, SCREEN_UV).x;
    float du = texture(depth_texture, SCREEN_UV + vec2(0.0, py)).x;
    float dd = texture(depth_texture, SCREEN_UV + vec2(0.0, -py)).x;
    float dr = texture(depth_texture, SCREEN_UV + vec2(px, 0.0)).x;
    float dl = texture(depth_texture, SCREEN_UV + vec2(-px, 0.0)).x;

    if (outline_mode == 1) {
        ALPHA = abs(d - du) + abs(d - dd) + abs(d - dl) + abs(d - dr);
        ALPHA *= 1000.0 * outline_intensity;

    } else if (outline_mode == 2) {
        ALPHA = abs(abs(d - du) - abs(d - dd))
              + abs(abs(d - dl) - abs(d - dr));

        ALPHA *= 3.0 * 50000.0 * outline_intensity;

    } else if (outline_mode == 3) {
        float dq = texture(depth_texture, SCREEN_UV + vec2(-px, py)).x;
        float de = texture(depth_texture, SCREEN_UV + vec2(px, py)).x;
        float dz = texture(depth_texture, SCREEN_UV + vec2(-px, -py)).x;
        float dc = texture(depth_texture, SCREEN_UV + vec2(px, -py)).x;

        ALPHA = abs(abs(d - du) - abs(d - dd))
              + abs(abs(d - dl) - abs(d - dr))
              + abs(abs(d - dq) - abs(d - dc))
              + abs(abs(d - dz) - abs(d - de));

        ALPHA *= 50000.0 * outline_intensity;
    }

    ALPHA += outline_bias;

    if (_round) {
        ALPHA = round(ALPHA);
    }

    ALPHA *= outline_color.a;
}
