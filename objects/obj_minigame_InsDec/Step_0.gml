switch global.substate {
	case SUBSTATE.IN_MINIGAME:
		var _pc = instance_find(obj_pc, 0);
		
		if (!answers_inputted && !failed_minigame) {
			if (timer > 0) {
				timer -= delta_time / 1000000;
				timebar_current = timer;
			} else {
				failed_minigame = true;
			}
			
			player_text = keyboard_string;
			if (keyboard_check_pressed(vk_enter)) {
				if (submitted_count < missing_digits) {
					if (player_text == "0" || player_text == "1") {
						array_push(player_inputs, player_text);
						submitted_count++;
						keyboard_string = "";
						player_text = "";
						if (submitted_count >= missing_digits) {
							answers_inputted = true;
						}
					} else {
						keyboard_string = "";
						player_text = "";
					}
				}
			}
		}
		
		if (answers_inputted) {
			keyboard_string = "";
			player_text = "";
		}
		
		if (answers_inputted && !answers_compared) {
			for (var i = 0; i < missing_digits; i++) {
				if (omissions[i] != player_inputs[i]) {
					show_debug_message("FAILED");
					failed_minigame = true;
				}
			
			}
			answers_compared = true;
		}
		
		if (answers_compared && !failed_minigame) {
			show_debug_message("MINIGAME WON");
			audio_play_sound(snd_mg_win, 1, false);
			parent_part.broken = false;
			_pc.parts_fixed++;
			global.substate = SUBSTATE.IN_COMPUTER;
			transition_start(rm_pc, sq_fadeout, sq_fadein);
		}
		
		if (failed_minigame) {
			audio_play_sound(snd_mg_failed, 1, false);
			parent_part.broken = false;
			parent_part.failed = true;
			_pc.parts_failed++;
			global.substate = SUBSTATE.IN_COMPUTER;
			transition_start(rm_pc, sq_fadeout, sq_fadein);
		}
		
	break;
}