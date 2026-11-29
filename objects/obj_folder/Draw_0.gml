if ((global.substate == SUBSTATE.DEFAULT ||
global.substate == SUBSTATE.JOB_CHOSEN) && room == rm_main) {
	if (global.folder_open_id != id) draw_self();
}