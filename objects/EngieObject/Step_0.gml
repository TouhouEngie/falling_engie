x_speed = 0;

if (keyboard_check(vk_left) || keyboard_check(ord("A"))) {
	x_speed = -movement_speed;
} else if (keyboard_check(vk_right) || keyboard_check(ord("D"))) {
	x_speed = movement_speed;
}

if (place_meeting(x, y+1, ObjectSolid)) {
	y_speed = 0;
	elapsed_time = 0;
} else {
	elapsed_time += 0.0001; // fps lock?
	y_speed += (acceleration * elapsed_time);
	if (y_speed >= 20) {
		// terminal velocity
		y_speed = 20;
	}
	current_score += y_speed;	
}

move_and_collide(x_speed, y_speed, ObjectSolid);

if (place_meeting(x, y+16, ObjectDamage)) {
	current_score = 0;
	room_restart();
}