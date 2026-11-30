//TEST MODE (only when the main game isn't running): after a round ends,
//R or Enter replays and 1-5 picks the level
if (test_mode && test_result != "") {
	if (keyboard_check_pressed(ord("R")) || keyboard_check_pressed(vk_enter)) room_restart();
	else {
		for (var _k = 1; _k <= 5; _k++) {
			if (keyboard_check_pressed(ord(string(_k)))) { global.level_number = _k - 1; room_restart(); }
		}
	}
	exit; //round is over: freeze the minigame
}

switch global.substate {
case SUBSTATE.IN_MINIGAME:
	var _pc = instance_find(obj_pc, 0);
	if (icp_state != ICP_STATE.OTHER) {
		timer -= delta_time / 1000000
		timebar_current = timer;
	}
		
	switch icp_state {
		case ICP_STATE.FETCH:
			if (point_in_rectangle(mouse_x, mouse_y,
			hex_rect_x1, hex_rect_y1, hex_rect_x2+hex_w, hex_rect_y2+hex_h)) {
				if (mouse_check_button_pressed(mb_left)) {
					if (point_in_rectangle(mouse_x, mouse_y,
					hex_x_pos[hex_index], hex_y_pos[hex_index],
					hex_x_pos[hex_index]+hex_w, hex_y_pos[hex_index]+hex_h)) {
						timer = level_timers[global.level_number];
						icp_state = ICP_STATE.DECODE;
					} else {
						icp_state = ICP_STATE.OTHER;
						failed_minigame = true;
					}
				}
			}
		break;
		case ICP_STATE.DECODE:
			player_text = keyboard_string;
			if (keyboard_check_pressed(vk_enter) && string_length(player_text) > 0) {
				//typed text that isn't a number counts as a wrong answer instead of crashing
				var _num = undefined;
				try { _num = real(player_text); } catch (_e) { _num = undefined; }
				if (_num != undefined && _num == dec_answers[answers_submitted]) {
					answers_submitted++;
					player_text = "";
					keyboard_string = "";
					if (answers_submitted >= array_length(dec_answers)) {
						timer = level_timers[global.level_number];
						icp_state = ICP_STATE.EXECUTE;
					}
				} else {
					icp_state = ICP_STATE.OTHER;
					failed_minigame = true;
				}
			}
		break;
		case ICP_STATE.EXECUTE:
			player_text = keyboard_string;
			if (keyboard_check_pressed(vk_enter) && string_length(player_text) > 0) {
				if (player_text == string(dec_ans)) {
					player_text = "";
					keyboard_string = "";
					timer = level_timers[global.level_number];
					icp_state = ICP_STATE.WRITE;
				} else {
					icp_state = ICP_STATE.OTHER;
					failed_minigame = true;
				}
			}
		break;
		case ICP_STATE.WRITE:
			if (point_in_rectangle(mouse_x, mouse_y, yes_button_x, button_y,
			yes_button_x+sprite_get_width(spr_mg_button_yes)*button_scale,
			button_y+sprite_get_height(spr_mg_button_yes)*button_scale)) {
				if (mouse_check_button_pressed(mb_left)) {
					if (faulty) {
						icp_state = ICP_STATE.OTHER;
					} else {
						failed_minigame = true;
						icp_state = ICP_STATE.OTHER;
					}
				}
			}
			if (point_in_rectangle(mouse_x, mouse_y, no_button_x, button_y,
			no_button_x+sprite_get_width(spr_mg_button_no)*button_scale,
			button_y+sprite_get_height(spr_mg_button_no)*button_scale)) {
				if (mouse_check_button_pressed(mb_left)) {
					if (!faulty) {
						icp_state = ICP_STATE.OTHER;
					} else {
						failed_minigame = true;
						icp_state = ICP_STATE.OTHER;
					}
				}
			}
		break;
		case ICP_STATE.OTHER:
			if (!failed_minigame) {
				show_debug_message("WON");
				audio_play_sound(snd_mg_win, 1, false);
				if (test_mode) { test_finish("PASSED (level " + string(global.level_number + 1) + ") - the ICP was " + (faulty ? "faulty" : "working")); exit; }
				parent_part.broken = false;
				_pc.parts_fixed++;
				global.substate = SUBSTATE.IN_COMPUTER;
				transition_start(rm_pc, sq_fadeout_white, sq_fadein_white);
			} else {
				show_debug_message("FAILED");
				audio_play_sound(snd_mg_failed, 1, false);
				if (test_mode) { test_finish("FAILED (level " + string(global.level_number + 1) + ") - the ICP was " + (faulty ? "faulty" : "working")); exit; }
				parent_part.broken = false;
				parent_part.failed = true;
				_pc.parts_failed++;
				global.substate = SUBSTATE.IN_COMPUTER;
				transition_start(rm_pc, sq_fadeout, sq_fadein);
			}
		break;
	}
		
break;
}