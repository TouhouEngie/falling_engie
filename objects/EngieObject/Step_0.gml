x_speed = 0;

if (keyboard_check(vk_left) || keyboard_check(ord("A"))) {
	x_speed = -movement_speed;
	image_xscale = 1;
} else if (keyboard_check(vk_right) || keyboard_check(ord("D"))) {
	x_speed = movement_speed;
	image_xscale = -1;
}

// solid interaction
if (place_meeting(x, y+1, ObjectSolid) || y == 69375) {
	y_speed = 0;
	elapsed_time = 0;
} else {
	elapsed_time += 0.0002; // fps lock?
	y_speed += (acceleration * elapsed_time);
	if (y_speed >= 20) {
		// terminal velocity, else the player clips into the bottom
		y_speed = 20;
	}
	current_score += y_speed;	
}
move_and_collide(x_speed, y_speed, ObjectSolid);

// damage - healthbar system soon?
if (place_meeting(x, y+16, ObjectDamage)) {
	current_score = 0;
	room_restart();
}

if (place_meeting(x, y+16, PortalObject)) {
	x = irandom(room_width - 32);
	y = irandom(room_height - 1024);
	current_score += 1000;
}

if (place_meeting(x, y+16, GoalObject)) {
	// win condition!
	event_perform(ev_draw_normal, 0);
}

// don't go out of bounds
if (x > room_width - 16) {
	x = 0;
} else if (x < -16) {
	x = room_width - 32;
}


