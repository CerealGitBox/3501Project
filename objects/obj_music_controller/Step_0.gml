switch global.game_state {
	case GAME_STATE.TITLE:
		if (current != noone) audio_sound_gain(current, 0, 100);
		music_playing = false;
	break;
	case GAME_STATE.LEVEL:
		if (!music_playing) {
			current = audio_play_sound(mus_main, 1, true);
			music_playing = true;
		}
		if (instance_exists(obj_minigame_Clock)) {
			audio_sound_gain(current, 0, 1000);
		} else {
			audio_sound_gain(current, 1, 1000);
		}
	break;
	case GAME_STATE.FAILED:
		audio_sound_gain(current, 0, 100);
		music_playing = false;
	break;
	case GAME_STATE.RESULTS:
		if (!music_playing) {
			current = audio_play_sound(mus_results, 1, true);
			music_playing = true;
		}
	break;
}