/*
This is the main game controller, it is in charge of keeping track of
and changing game states
The GAME_STATE enum and global variables are established below
VERY IMPORTANT that this object is persistent
*/

enum GAME_STATE {
	TITLE,			//on the title screen
	LEVEL_SELECT,	//selecting levels on the title screen
	INTRO,			//sequence played when starting a new game
	TUTORIAL,		//ditto above
	LEVEL,			//levels 1-5
	FAILED,			//failed a level
	RESULTS,		//results screen after level is finished
	ENDING,			//sequence played when level 5 is completed
	FREEPLAY		//unlockable mode, no time limits or objectives
};
global.level_number = 0;
	//track what level the player is on
	//0 = level 1, 1 = level 2, etc, max of 4

enum TUTORIAL_STATE {
	START,
	IN_PC,
	ALU,
	CLOCK,
	ICP,
	ID,
	SRAM,
	END
};
tuto_state = TUTORIAL_STATE.START;

enum SUBSTATE {
	DEFAULT,		//player is not doing anything
	JOB_CHOSEN,		//player has selected a paper but not gone into the computer yet
	IN_COMPUTER,			//player is inside the CPU looking for parts to fix
	IN_MINIGAME		//player has correctly chosen a broken part and is in a minigame
};
global.game_state = GAME_STATE.TITLE;
	//global game state variable
global.substate = SUBSTATE.DEFAULT;
	//substate variable, tracks what the player is doing within levels

global.active_part = noone;
	//global variable to track which CPU part is currently being fixed
	//if a CPU is active it will be set to that instance's ID
	//otherwise it will be set to noone
	//when a CPU is active the player will be taken to the minigame room
global.part_list = [];
	//global array to track what parts currently need to be fixed

global.level_timers = [
60 * 4,		//4 minutes
60 * 3,		//3 minutes
60 * 2,		//2 minutes
60 * 3,		//2 minutes
60 * 4		//3 minutes
];
	//array containing the values which the death timer will be set each level

global.death_timer = global.level_timers[global.level_number];
	//if the death timer reaches 0, the player fails the level and must restart
	//every time a minigame is failed, 15 seconds is subtracted from the timer
timebar_current = global.death_timer;
timebar_max = timebar_current;

timer_x = 860;
timer_y = 100;

timebar_x = 750;
timebar_y = 40;
timebar_w = 400;
timebar_h = 40;

global.max_parts = [2, 3, 3, 4, 5];
	//array dictating how many parts can be broken on a single CPU for each level
	//ex. level 1 can only have up to 2 parts broken at a time

//spawn flags
intro_box_spawned = false;
tuto_box_spawned = false;
first_folder_spawned = false;
pc_spawned = false;
minigame_spawned = false;
all_parts_fixed = true;
back_main_spawned = false;
//resetting these flags is handled internally within the substate switch case

global.money = 0;
	//player must earn a certain amount of money to pass each level
	//fixing CPU parts awards money, more parts fixed = more money
	//every failed minigame halves money
money_reqs = [50, 70, 90, 120, 200];
global.money_req = money_reqs[global.level_number];
global.saved_money = 0;
won_level = false;

//go_button_spawned = false;

global.game_finished = false;
	//flag to check if player has completed the whole game