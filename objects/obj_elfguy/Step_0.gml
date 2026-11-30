if (instance_exists(obj_textbox)) {
	switch tbox_current_sprite {
		case spr_guy_default:
			sprite_x = default_x;
			sprite_y = default_y;
		break;
		case spr_guy_looking:
			sprite_x = looking_x;
			sprite_y = looking_y;
		break;
		case spr_guy_shocked:
			sprite_x = surprised_x;
			sprite_y = surprised_y;
		break;
	}

	var _box = instance_find(obj_textbox, 0);
	if (_box.text_arr == global.intro_text) {
		switch _box.text_i {
			case 2:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 5:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 6:
				tbox_current_sprite = spr_guy_shocked;
			break;
			default:
				tbox_current_sprite = spr_guy_default;
			break;
		}
	}
	if (_box.text_arr == global.tutorial_text) {
		switch _box.text_i {
			case 1:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 5:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 8:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 12:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 15:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 18:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 23:
				tbox_current_sprite = spr_guy_looking;
			break;
			case 26:
				tbox_current_sprite = spr_guy_shocked;
			break;
			default:
				tbox_current_sprite = spr_guy_default;
			break;
		}
	}
} else instance_destroy();