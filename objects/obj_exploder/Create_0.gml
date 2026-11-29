audio_play_sound(snd_explosion, 1, false);
global.death_timer -= 15;
global.money -= 10;
sprite_set_speed(sprite_index, 15, spritespeed_framespersecond);
image_speed = 1;