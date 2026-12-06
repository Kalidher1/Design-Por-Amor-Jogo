if (mouse_check_button_pressed(mb_left) and place_meeting(x,y,obj_mouse)){
    if (global.experimentacao >= 2){
        global.dialogue = [
        ["Ir na calourada com você? Claro, por que não? Você parece uma pessoa com ideias muito interessantes, quero te conhecer mais. Vamos quebrar tudo!!",global.def_color,spr_jamie_corada,"Jamie"],
        ["A vida é bela! Você e Jamie vão para a calourada e se divertem muito, vivendo uma noite memorável! ",global.def_color,noone,"Narrador"],
        ["Enquanto estava ali, olhando para seus olhos, não conseguia evitar de pensar: Será que isso... É só o início?",global.def_color,noone,"Narrador"]
    ]
        }else{global.dialogue = [
        ["Ir na calourada com você? Não, valeu, acho que nós temos posicionamentos muito diferentes, não acho que me divertiria com você.",global.def_color,spr_jamie_chateada,"Jamie"],
        ["Pois é... A noite foi um tanto solitária e deprimente para sua primeira calourada, mas não desanime! Isso foi só o início.",global.def_color,noone,"Narrador"],
        ]
    }
    
    alarm[0] = 1
}