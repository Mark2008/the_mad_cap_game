shader_type canvas_item;

uniform float outline_thickness: hint_range(0.0, 8.0, 1.0) = 3.0;
uniform float dot_line_len: hint_range(0.0, 2.0, 0.01) = 1.0;
uniform int separation: hint_range(1, 10, 1) = 9;
uniform float thickness: hint_range(0.0, 0.5, 0.01);

bool is_in(vec2 uv, vec2 pixel_size) {
	vec2 sh = uv - 0.5;
	sh *= (1.0 + outline_thickness * 2.0 * pixel_size);
	float dist = length(sh);
	float ang = atan(sh.x, sh.y) + TIME * 1.2;

	if ((0.5-thickness <= dist && dist <= 0.5) && mod(ang * float(separation) / PI, 2) < dot_line_len) {
		return true;
	} else {
		return false;
	}
}

void fragment() {
	// circle
	if (is_in(UV, TEXTURE_PIXEL_SIZE)) {
		COLOR.rgb = vec3(1.0);
	} else {
	    bool flag = false;
        for (float y=outline_thickness; y>0.0; --y) {
            for (float x=0.0; x<=y; ++x) {
                if (length(vec2(x,y)) > outline_thickness) {
                	break;
                }

                vec2 look_at_uv[8] = {
                	UV + vec2(x, y) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(-x, y) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(x, -y) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(-x, -y) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(y, x) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(-y, x) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(y, -x) * TEXTURE_PIXEL_SIZE,
                	UV + vec2(-y, -x) * TEXTURE_PIXEL_SIZE
                };

                for (int d=0; d<8; ++d) {
                	if (is_in(look_at_uv[d], TEXTURE_PIXEL_SIZE)) {
                		flag = true;
                		break;
                	}
                }
                if (flag) break;
            }
            if (flag) break;
        }

        if (flag) {
            COLOR.rgb = vec3(0.0);
        } else {
            COLOR.a = 0.0;
        }
	}

	// outline
	if (COLOR.a == 0.0) {

	}

	//if (COLOR.a == 1.0) {
		//COLOR.rgb = vec3(0.0);
	//}

}

void circle() {

}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
