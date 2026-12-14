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