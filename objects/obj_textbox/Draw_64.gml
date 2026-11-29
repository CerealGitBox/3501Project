depth = 0;
draw_sprite_ext(box_sprite, box_subimg, box_x, box_y,
1, 1, 0, c_white, box_alpha);

var element = scribble(text_arr[text_i]);
element.wrap(1068);
element.starting_format("fnt_main", c_white);
element.draw(txt_x, txt_y, typist);