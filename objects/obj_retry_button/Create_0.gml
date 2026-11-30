//UNEMPLOYED screen (Dark Souls "YOU DIED" style)
//"UNEMPLOYED" slowly fades in and grows in the middle of the screen,
//then "Retry" fades in near the bottom of the screen.
//Click Retry (or press Enter/Space) once the prompt has appeared.

fail_timer = 0;			//seconds since this screen appeared

title_delay = 0.5;		//pause before UNEMPLOYED starts to appear
title_fade = 2.5;		//seconds for UNEMPLOYED to fully fade in
prompt_delay = 3.2;		//when Retry starts to appear
prompt_fade = 1.0;		//seconds for Retry to fade in

title_alpha = 0;
title_scale = 0.92;
prompt_alpha = 0;

screen_cx = room_width / 2;
title_y = room_height * 0.43;
retry_y = room_height * 0.85;

retry_col = make_color_rgb(150, 150, 150);

retry_hover = false;
retry_w = 120;	//updated in Draw once the text size is known
retry_h = 50;

audio_play_sound(snd_failed_game, 1, false);