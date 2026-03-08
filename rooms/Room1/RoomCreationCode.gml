num_spikes = 1000;
for (i = 0; i < num_spikes; i++) {
	place_things(SmallSpikeObject, true);
	if (i % 3 == 0) {
		place_things(FireObject, true);
		place_things(SpikeObject, true);
	}
	if (i % 5 == 0) {
		place_things(PortalObject, false);
	}
	if (i % 10 == 0) {
		place_things(PlatformObject, false);
	}
}

function not_too_many_obstacles(xx, yy, obj) {
	list_of_doom_and_despair = ds_list_create()
	instance_position_list(xx, yy, obj, list_of_doom_and_despair, false);
	if (ds_list_size(list_of_doom_and_despair) > 3) {
		return false;
	} else {
		return true;
	}
}

function place_things(obj, booleam) {
	xx = irandom_range(0, 15) * 32;
	yy = irandom_range(5, 2160) * 32;
	if (booleam == true) {
		obj2 = ObjectDamage;
	} else {
		obj2 = obj;
	}
	if (instance_position(xx, yy, obj2) != "noone") && (not_too_many_obstacles(xx, yy, obj2)) {
		instance_create_depth(xx, yy, 1, obj);
	}
}
