switch(o_game.currentState){

	case(State.MainState):
		if(currentSprite != idleSprite && !instance_exists(o_ghost)){
			instance_create_layer(x,y,layer,o_ghost,{
				dmg: dmg,
				sprite_index: currentSprite,
				image_blend: c_red,
				image_speed: 10,
				move_x: move_x,
				move_y: move_y,
				spd: spd
			});
		}
		break;
	case(State.ActionState):
		instance_destroy(o_ghost);
		sprite_index = currentSprite;
		currentSprite = idleSprite;
		if(spd != 0){
			x += move_x * spd;
			y += move_y * spd;
			spd -= .5;
		}
		if(spd == 0 && done){
			spd = 0;
			image_speed = 0;
			alarm[0] = 50;
			done = false;
		}
	
}