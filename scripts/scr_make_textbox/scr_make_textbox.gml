function make_textbox(_arr, _start, _end, _sound) {
	var _box = instance_create_layer(0, 0, "Instances", obj_textbox);
	_box.text_arr = _arr;
	_box.text_i = _start;
	_box.text_end = _end;
	_box.txt_sound = _sound;
}