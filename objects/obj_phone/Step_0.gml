switch global.substate {
	case SUBSTATE.IN_COMPUTER:
		if (point_in_rectangle(mouse_x, mouse_y, phone_x, phone_y,
		phone_x+phone_w, phone_y+phone_h) && !global.hint_active) {
			x = lerp(x, phone_x, 0.1);
			if (mouse_check_button_pressed(mb_left)) {
				if (global.money >= cost) {
					global.money -= cost;
					if (cost < 50) cost += 10;
					global.hint_active = true;
				}
			}
		} else {
			x = lerp(x, 1920, 0.1);
		}
	break;
}

if (global.game_state == GAME_STATE.FAILED ||
global.game_state == GAME_STATE.RESULTS) {
	instance_destroy();
}