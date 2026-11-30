//bad ending
instance_create_layer(x, y, "Instances", obj_exploder);
global.hint_active = false;
var _con = instance_find(obj_game_controller, 0);
_con.parts_fixed += parts_fixed;
_con.parts_broken += parts_failed;
global.saved_money += global.money;
instance_destroy();