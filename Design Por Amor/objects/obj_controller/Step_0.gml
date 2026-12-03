if (keyboard_check_pressed(vk_f9)){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "william"
    obj_elogio.valor = 2
    obj_elogio.text = "Acho que aquele modelo industrial do sistema produtivo, o pensamento de que no idealizador e \nquem executa não sejam sempre a mesma pessoa, que torna o designer não só um artesão."
    obj_elogio.texto = [
        [ "Você é muito mega fashion giga style",c_white,spr_william,global.nome],
        [ "Nossa, realmente sou muito fashion para ter o giga style", c_white, spr_william_corado , "William"]
    ]
    
    obj_falarmerda.alvo = "william"
    obj_falarmerda.valor = -2
    obj_falarmerda.text = "O Lestat é o melhor personagem de ITVW"
    obj_falarmerda.texto = [
        [ "O Lestat é o melhor personagem de ITVW", c_white,spr_william,global.nome],
        [ "TA MALUCO PORRA VSFD OTARIO ARMAND NO TOPOOOOOOOOO", c_white,spr_william_chateado,"William"]
    ]
}

if (keyboard_check_pressed(vk_f10)){
    debug = !debug
}

global.timer++