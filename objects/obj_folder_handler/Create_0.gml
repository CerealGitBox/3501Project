var _fps = game_get_speed(gamespeed_fps);
spawn_intervals = [
_fps * 15,	//level 1
_fps * 14,	//level 2
_fps * 12,	//level 3
_fps * 10,	//level 4
_fps * 8	//level 5
];
	//array of cooldown times for making a new folder on each level
on_cooldown = true;
	//bool to check if cooldown is active, no new folder can spawn if true
spawn_timer = spawn_intervals[global.level_number];
	//when timer reaches 0, on_cooldown is set to false