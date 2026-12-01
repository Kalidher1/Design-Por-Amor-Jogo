	var _x1 = ((1920)/10)*0.07
	var _x2 = ((1920)/10)*7.3
	var _y1 = ((1080/10) * 5.35) 
    
	draw_sprite_ext(spr_textbox,0,_x1 + 27, _y1 - 70, 2.7, 0.5, 0, c_white, 1)
	
	draw_sprite_ext(spr_mouse,round(0.5 * sin(global.timer * 0.07) + 0.5),_x2 - 170,_y1 + 60,0.7,0.7,0,c_white,1)
    
    draw_set_colour(c_white)
    
    var scribble_object = scribble("E qual o seu nome?  ")
	scribble_object.starting_format("fnt_textbox",c_white)
	scribble_object.wrap(_x2 - 300)
	scribble_object.animation_speed(0.5)
	scribble_object.draw(_x1 + 60, _y1 - 40, typist)

    draw_set_font(fnt_textbox)
    draw_text(_x1 + 400, _y1 - 40,  $"{keyboard_string}")
    
    if (keyboard_check_pressed(vk_enter) or mouse_check_button_pressed(mb_left) and keyboard_string != "") 
    {
        global.nome = keyboard_string
        instance_create_depth(0,0,0,obj_fade)
        obj_fade.target = rm_intro
        instance_destroy()
    }
    
