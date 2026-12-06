	var _x1 = ((1920)/10)*0.07
	var _x2 = ((1920)/10)*7.3
	var _y1 = ((1080/10) * 5.35) 

if (array_length(global.dialogue) <= current_line){textbox = 0}
if (textbox = 1){
    
    if (global.dialogue[current_line][2] != noone){
        pretendente_atual = global.dialogue[current_line][2]
        draw_sprite_ext(pretendente_atual, 0, 1366/2,768/2+240,0.19,0.19,0,c_white,1)
    }
    
	draw_sprite_ext(spr_textbox,0,_x1 + 27, _y1 - 70, 2.7, 0.5, 0, c_white, 1)
	
	draw_sprite_ext(spr_mouse,round(0.5 * sin(global.timer * 0.07) + 0.5),_x2 - 170,_y1 + 60,0.7,0.7,0,c_white,1)
	
	draw_set_font(fnt_textbox)
    draw_set_halign(fa_left)
    draw_set_valign(fa_top)
    
    if (global.dialogue[current_line][3] != noone){
        draw_set_alpha(1)
        if (global.dialogue[current_line][3] = "Narrador"){draw_set_color(#B31161)}
        if (global.dialogue[current_line][3] = "April"){draw_set_color(#5b95b3)}
        if (global.dialogue[current_line][3] = "Bo"){draw_set_color(#FFd402)}
        if (global.dialogue[current_line][3] = "Jamie"){draw_set_color(#FF006b)}
        if (global.dialogue[current_line][3] = "René"){draw_set_color(#93C353)}
        if (global.dialogue[current_line][3] = "William"){draw_set_color(#FF3128)}
        if (global.dialogue[current_line][3] = global.nome and global.pronome = "Ele/Dele"){draw_set_color(#FF7605)}
        if (global.dialogue[current_line][3] = global.nome and global.pronome = "Ela/Dela"){draw_set_color(#E395BC)}
        if (global.dialogue[current_line][3] = global.nome and global.pronome = "Elu/Delu"){draw_set_color(#BB8CB3)}
        draw_text(_x1 + 80, _y1 - 50, global.dialogue[current_line][3])
    }
    
	var scribble_object = scribble(global.dialogue[current_line][0])
	scribble_object.starting_format("fnt_textbox",global.dialogue[current_line][1])
	scribble_object.wrap(_x2 - 300)
	scribble_object.animation_speed(0.5)
	scribble_object.draw(_x1 + 80, _y1 - 10, typist)
    
	if (keyboard_check_pressed(vk_enter) or mouse_check_button_pressed(mb_left)) 
	{
		current_line += 1
	}
}
else{current_line = 0}
