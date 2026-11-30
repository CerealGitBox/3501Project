if (global.game_state == GAME_STATE.LEVEL) {
	if (keyboard_check_pressed(ord("F"))) {
		if (!global.viewing_ref) {
			global.viewing_ref = true;
		} else {
			global.viewing_ref = false;
		}
	}
	var _len = array_length(ref_sprites)-1;
	if (global.viewing_ref) {
		y = lerp(y, 0, 0.1);
		if (keyboard_check_pressed(vk_right) && ref_page < _len) {
			ref_page++;
		}
		if (keyboard_check_pressed(vk_left) && ref_page > 0) {
			ref_page--;
		}
	} else {
		y = lerp(y, 1080, 0.1);
	}
}