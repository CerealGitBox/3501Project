//UNEMPLOYED in big red letters (sprite origin is its center)
if (title_alpha > 0) {
	draw_sprite_ext(spr_unemployed, 0, screen_cx, title_y,
	title_scale, title_scale, 0, c_white, title_alpha);
}

//Retry option near the bottom of the screen
if (prompt_alpha > 0) {
	draw_set_font(fnt_main);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_alpha(prompt_alpha);

	retry_w = string_width("Retry");
	retry_h = string_height("Retry");
	draw_set_color(retry_hover ? c_white : retry_col);
	draw_text(screen_cx, retry_y, retry_hover ? "> Retry <" : "Retry");

	//reset draw settings for everything else
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}
