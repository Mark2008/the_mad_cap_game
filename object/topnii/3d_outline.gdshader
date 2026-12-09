
shader_type spatial;
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled;
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform sampler2D depth_texture : hint_depth_texture, filter_nearest;

uniform float outline_threshold : hint_range(0.0, 0.2) = 0.0;
uniform float thickness : hint_range(1.0, 5.0) = 3.0;

uniform vec4 outline_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);

void vertex() {
    POSITION = vec4(VERTEX, 1.0);
}

void fragment() {
    ALBEDO = outline_color.rgb;

    vec2 screen_size = vec2(textureSize(screen_texture, 0));

    float px = 1.0 / screen_size.x;
    float py = 1.0 / screen_size.y;

    bool flag = false;

    float ht = thickness / 2.0;
    for (float ax = -ht; ax <= ht; ++ax) {
        for (float ay = -ht; ay <= ht; ++ay) {
            vec2 uv = SCREEN_UV + vec2(ax, ay) / screen_size;


            float d = texture(depth_texture, uv).x;
            float du = texture(depth_texture, uv + vec2(0.0, py)).x;
            float dd = texture(depth_texture, uv + vec2(0.0, -py)).x;
            float dr = texture(depth_texture, uv + vec2(px, 0.0)).x;
            float dl = texture(depth_texture, uv + vec2(-px, 0.0)).x;


            float dx = abs(2.0 * d - dl - dr) / px;
            float dy = abs(2.0 * d - du - dd) / py;

            float diff = dx + dy;

            if (diff > outline_threshold) {
                flag = true;
                break;
            }
        }
        if (flag) {
            break;
        }
    }

    if (flag) {
        ALBEDO = outline_color.rgb;
        ALPHA = 1.0;
    } else {
        ALPHA = 0.0;
    }

    // vec2 uv = SCREEN_UV;



}
