var _space = keyboard_check_pressed(vk_space);

if (txt_sound != noone) typist.sound_per_char([txt_sound], 0.8, 1.2, " .,!?");

if (_space) {
	typist.skip();
	if (typist.get_state() == 1) {
		text_i++
		if (text_i > text_end) instance_destroy();
		typist.reset();
	}
}

if (point_in_rectangle(mouse_x, mouse_y, box_x, box_y,
box_x+sprite_get_width(spr_textbox), box_y+sprite_get_height(spr_textbox))) {
	if (box_alpha > 0.5) box_alpha -= 0.05;
} else {
	if (box_alpha < 1) box_alpha += 0.05;
}

//textbox animation
if (box_subimg > sprite_get_number(box_sprite)) {
	box_subimg = 0;
} else box_subimg += sprite_get_speed(box_sprite)/60