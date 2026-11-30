if (keyboard_check_pressed(vk_f6)){
    global.dialogue = [
    ["Textinho testando",c_white,spr_pretendente1],
    ["É, temos textos!!!",c_white,spr_pretendente1],
    ["De varias cores!", c_blue,spr_pretendente1],
    ["E com [wave]ONDINHAS[/wave] ou [rainbow]OUTRAS [wave]VIADAGENS[/rainbow][/wave]",c_white,spr_pretendente1]
] 

	obj_textbox.current_line = 0
	obj_textbox.textbox = 1
    
    
}

global.timer++