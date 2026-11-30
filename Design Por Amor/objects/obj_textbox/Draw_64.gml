	var _x1 = ((1920)/10)*0.2
	var _x2 = ((1920)/10)*7.3
	var _y1 = ((1080/10) * 5.35)

if (textbox = 1){
	
	//if global.dialogue[current_line][2] = spr_portrait{
		
	draw_sprite_ext(spr_textbox,0,_x1 + 27, _y1 - 30, 2.7, 0.5, 0, c_white, 1)
	
	draw_sprite_ext(spr_mouse,round(0.5 * sin(global.timer * 0.07) + 0.5),_x2 - 140,_y1 + 110,4.5,4.5,0,c_white,1)
	
	//draw_sprite_ext(global.dialogue[current_line][2],0,_x1 + 60, _y1 + ( 5 * sin(global.timer*0.05)),8,8,0,c_white,1)
	draw_set_font(fnt_textbox)
	
	var scribble_object = scribble(global.dialogue[current_line][0])
	scribble_object.starting_format("fnt_textbox",global.dialogue[current_line][1])
	scribble_object.wrap(_x2 - 300)
	scribble_object.animation_speed(0.5)
	scribble_object.draw(_x1 + 135, _y1 + 10, typist)
	
	/*
	}else{
		
	draw_sprite_ext(spr_textbox,0,_x1 + 27, _y1 - 30, 2.7, 0.5, 0, c_white, 1)
	
	draw_sprite_ext(global.dialogue[current_line][2],0,_x2 - sprite_width - 85,_y1 + 15 + ( 5 * sin(global.timer*0.05)),-2.3,2.3,0,c_white,1)
	
	var scribble_object = scribble(global.dialogue[current_line][0])
	scribble_object.starting_format("fnt_textbox",global.dialogue[current_line][1])
	scribble_object.wrap(_x2 - 340)
	scribble_object.animation_speed(0.5)
	scribble_object.draw(_x1 + 75, _y1 + 10, typist)
	
	}
	*/
	
	if (keyboard_check_pressed(vk_enter) or mouse_check_button_pressed(mb_left)) //or keyboard_check_pressed(ord("E")))
	{
		current_line += 1
	}
	
}else{current_line = 0}
