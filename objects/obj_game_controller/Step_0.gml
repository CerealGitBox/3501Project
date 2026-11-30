var _mus = instance_find(obj_music_controller, 0);
if (global.substate == SUBSTATE.IN_COMPUTER ||
global.substate == SUBSTATE.IN_MINIGAME) {
	if (point_in_rectangle(mouse_x, mouse_y, 750, 0, 1150, 100)) {
		timer_y = lerp(timer_y, 100, 0.1);
		timebar_y = lerp(timebar_y, 40, 0.1);
	} else {
		timer_y = lerp(timer_y, -100, 0.1);
		timebar_y = lerp(timebar_y, -400, 0.1);
	}
}

switch global.game_state {
	case GAME_STATE.TITLE:
		if (!instance_exists(obj_start_button)) {
			instance_create_layer(752, 832, "Instances", obj_start_button);
		}
	break;
	
	case GAME_STATE.INTRO:
		if (!global.mid_transition) {
			if (!intro_box_spawned) {
				make_textbox(global.intro_text, 0, 8, snd_text);
				instance_create_layer(0, 0, "Instances", obj_elfguy);
				intro_box_spawned = true;
			}
			if (!instance_exists(obj_textbox) && intro_box_spawned) {
				global.game_state = GAME_STATE.TUTORIAL; //!!this should be TUTORIAL by default
			}
		}
	break;
	
	case GAME_STATE.TUTORIAL:
		if (!tuto_box_spawned) {
				make_textbox(global.tutorial_text, 0, array_length(global.tutorial_text)-1, snd_text);
				instance_create_layer(0, 0, "Instances", obj_elfguy);
			tuto_box_spawned = true;
		}
		
		var _tbox = instance_find(obj_textbox, 0);
		switch tuto_state {
			case TUTORIAL_STATE.START:
				if (_tbox.text_i == 3) tuto_state = TUTORIAL_STATE.ALU;
			break;
			case TUTORIAL_STATE.ALU:
				if (_tbox.text_i == 6) tuto_state = TUTORIAL_STATE.CLOCK;
			break;
			case TUTORIAL_STATE.CLOCK:
				if (_tbox.text_i == 9) tuto_state = TUTORIAL_STATE.ICP;
			break;
			case TUTORIAL_STATE.ICP:
				if (_tbox.text_i == 13) tuto_state = TUTORIAL_STATE.ID;
			break;
			case TUTORIAL_STATE.ID:
				if (_tbox.text_i == 16) tuto_state = TUTORIAL_STATE.SRAM;
			break;
			case TUTORIAL_STATE.SRAM:
				if (_tbox.text_i == 19) tuto_state = TUTORIAL_STATE.END;
			break;
		}
		
		if (!instance_exists(obj_textbox) && intro_box_spawned) {
			global.game_state = GAME_STATE.LEVEL;
		}
	break;
	
	case GAME_STATE.LEVEL:
		if (global.death_timer > 0) {
			global.death_timer -= delta_time / 1000000;
			timebar_current = global.death_timer;
		} else {
			show_debug_message("GAME OVER");
			transition_start(rm_fail, sq_fadeout, sq_fadein);
			global.game_state = GAME_STATE.FAILED;
		}
		
		if (global.money >= money_reqs[global.level_number]) {
			won_level = true;
		}
		
		if (won_level) {
			transition_start(rm_results, sq_fadeout, sq_fadein);
			global.game_state = GAME_STATE.RESULTS;
		}
		
		switch global.substate {
		case SUBSTATE.DEFAULT:
			if (room == rm_main) {
				if (!global.viewing_ref) {
					timer_y = lerp(timer_y, 100, 0.1);
					timebar_y = lerp(timebar_y, 40, 0.1);
				} else {
					timer_y = lerp(timer_y, -100, 0.1);
					timebar_y = lerp(timebar_y, -400, 0.1);
				}
				back_main_spawned = false;
				if (!first_folder_spawned) {
					instance_create_layer(0, 0, "Instances", obj_folder_handler);
					instance_create_layer(103, 798, "Instances", obj_folder);
					instance_create_layer(1920, 656, "Instances", obj_phone);
					show_debug_message("PHONE SPAWNED");
					first_folder_spawned = true;
					mus_set = false;
				}
			}
		break;
		
		case SUBSTATE.JOB_CHOSEN:
			if (!pc_spawned) {
				instance_create_layer(720, -500, "Instances", obj_pc);
				pc_spawned = true;
			}
			if (room == rm_pc) {
				global.substate = SUBSTATE.IN_COMPUTER;
			}
		break;
		
		case SUBSTATE.IN_COMPUTER:
			minigame_spawned = false;
			var _pc = instance_find(obj_pc, 0);
			if (_pc != noone && _pc.parts_spawned) {
				all_parts_fixed = array_length(global.part_instances) > 0;
				for (var i = 0; i < array_length(global.part_instances); i++) {
					var _part = global.part_instances[i];
					if (_part.broken) {
						all_parts_fixed = false;
						break;
					}
				}
				
				if (all_parts_fixed && !back_main_spawned && !global.mid_transition) {
					instance_create_layer(70, 773, "Instances", obj_back_to_main);
					pc_spawned = false;
					back_main_spawned = true;
				}
			}
		break;
		
		case SUBSTATE.IN_MINIGAME:
			if (room == rm_minigame) {
				if (!minigame_spawned) {
					var _mg = instance_create_layer(0, 0, "Instances",
					global.active_part.minigame);
					_mg.parent_part = global.active_part;
					minigame_spawned = true;
				}
			}
		break;
		
		}
	break;
	
	case GAME_STATE.RESULTS:
		if (!mus_set) {
			audio_sound_gain(_mus.current, 0, 100);
			_mus.music_playing = false;
			mus_set = true;
		}
	break;
}