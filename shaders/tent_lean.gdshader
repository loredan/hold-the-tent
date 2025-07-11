shader_type canvas_item;

uniform float lean_amount : hint_range(-1.0, 1.0) = 0.0;
uniform float pivot_y : hint_range(-1.0, 1.0) = 0.0;

void vertex() {
	float height = abs(VERTEX.y * 2.0);
	VERTEX.x += (VERTEX.y - height / 2.0 * pivot_y) * sin(-lean_amount * 1.57079632679);
	VERTEX.y -= (VERTEX.y - height / 2.0 * pivot_y) * (1.0 - cos(-lean_amount * 1.57079632679));
	
}

void fragment() {
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
