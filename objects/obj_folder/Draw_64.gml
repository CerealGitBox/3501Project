depth = 0;
if ((global.substate == SUBSTATE.DEFAULT ||
global.substate == SUBSTATE.JOB_CHOSEN) && room == rm_main) {
	//draw outline of dragged folder
	if ((global.dragging_id == id || hovering) && global.folder_open_id == noone) draw_sprite(spr_folder_outline, 0, x, y);

	//only draw text if the folder is currently open
	if (global.folder_open_id == id) {
		draw_sprite(spr_folder_open, 0, open_spr_x, open_spr_y);

		draw_text_scribble_ext(text_x, text_y,
		"[fnt_paper][c_black]"+inst.text, text_w);
	}
}
		