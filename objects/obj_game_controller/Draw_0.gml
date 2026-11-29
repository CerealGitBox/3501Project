switch global.game_state {
	case GAME_STATE.TUTORIAL:
		if (tuto_state != TUTORIAL_STATE.END) draw_sprite(spr_cpu_back, 0, 960, 540);
		switch tuto_state {
			case TUTORIAL_STATE.ALU:
				draw_sprite(spr_part_ALU_mask, 0, 960, 540);
			break;
			case TUTORIAL_STATE.CLOCK:
				draw_sprite(spr_part_Clock_mask, 0, 960, 540);
			break;
			case TUTORIAL_STATE.ICP:
				draw_sprite(spr_part_ICP_mask, 0, 960, 540);
			break;
			case TUTORIAL_STATE.ID:
				draw_sprite(spr_part_InsDec_mask, 0, 960, 540);
			break;
			case TUTORIAL_STATE.SRAM:
				draw_sprite(spr_part_SRAM_mask, 0, 960, 540);
			break;
		}
	break;
}