if (keyboard_check_pressed(vk_f6)){
    global.dialogue = [
    ["Textinho testando",c_white,spr_pretendente1,"René"],
    ["É, temos textos!!!",c_white,spr_pretendente1,"René"],
    ["De varias cores!", c_blue,spr_pretendente1,"René"],
    ["E com [wave]ONDINHAS[/wave] ou [rainbow]OUTRAS [wave]VIADAGENS[/rainbow][/wave]",c_white,spr_pretendente1,"René"]
] 

	obj_textbox.current_line = 0
	obj_textbox.textbox = 1
    
    
}

if (keyboard_check_pressed(vk_f7)){
    instance_create_depth(0,0,0,obj_promp)
}

if (keyboard_check_pressed(vk_f8)){
    show_buttons(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "rene"
    obj_elogio.valor = 2
    obj_elogio.text = "Flertar"
    obj_elogio.texto = [
        [ "Você é muito mega fashion giga style",c_white,spr_pretendente1,global.nome],
        [ "Nossa, realmente sou muito fashion para ter o giga style", c_white, spr_pretendente1 , "René"]
    ]
    
    obj_falarmerda.alvo = "rene"
    obj_falarmerda.valor = -2
    obj_falarmerda.text = "Falar Merda"
    obj_falarmerda.texto = [
        [ "O Lestat é o melhor personagem de ITVW", c_white,spr_pretendente1,global.nome],
        [ "TA MALUCO PORRA VSFD OTARIO ARMAND NO TOPOOOOOOOOO", c_white,spr_pretendente1,"René"]
    ]
}


if (keyboard_check_pressed(vk_f10)){
    debug = !debug
}

global.timer++