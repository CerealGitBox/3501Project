switch global.substate {
	case SUBSTATE.DEFAULT:
		instance_destroy();
	break;
	
	case SUBSTATE.IN_COMPUTER:
		//DO NOT TOUCH THIS
		var _pc = instance_find(obj_pc, 0);
		spr_scale = _pc.cpu_scale;
		//THE FACT THAT THIS WORKS IS NOTHING SHORT OF A MIRACLE
		if (point_in_rectangle(mouse_x, mouse_y,
		(x-sprite_get_width(coll_sprite)/2)+x_off, y-sprite_get_height(coll_sprite)/2,
		(x+sprite_get_width(coll_sprite)/2)+x_off, y+sprite_get_height(coll_sprite)/2)) {
			if (mouse_check_button_pressed(mb_left)) {
				if (broken) {
					global.active_part = id;
					global.substate = SUBSTATE.IN_MINIGAME;
					obj_pc.cpu_scale = 0;
					transition_start(rm_minigame, sq_fadeout_white, sq_fadein_white);
				} else {
					show_debug_message("NOT BROKEN!!!!");
					global.death_timer -= 15;
				}
			}
		}
	break;
}

if (global.game_state == GAME_STATE.FAILED ||
global.game_state == GAME_STATE.RESULTS) {
	instance_destroy();
}