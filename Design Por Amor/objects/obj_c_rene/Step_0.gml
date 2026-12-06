if (mouse_check_button_pressed(mb_left) and place_meeting(x,y,obj_mouse)){
    if (global.estetica >= 2){
        global.dialogue = [
        ["Um convite para a calourada? Pois eu aceito de bom grado, gostei de conversar com você nos últimos dias e acho que vai ser uma experiência muito proveitosa!",global.def_color,spr_rene_corada,"René"],
        ["Posso até te emprestar algumas das minhas jóias se quiser.",global.def_color,spr_rene_corada,"René"],
        ["A vida é bela! Você e René vão para a calourada e se divertem muito, vivendo uma noite memorável! ",global.def_color,noone,"Narrador"],
        ["Enquanto estava ali, olhando para seus olhos, não conseguia evitar de pensar: Será que isso... É só o início?",global.def_color,noone,"Narrador"]
    ]
        }else{global.dialogue = [
        ["Um convite para a calourada? Perdão, mas vou ter que recusar, não acho que temos muito em comum e prefiro passar meu tempo fazendo algo que me agrade.",global.def_color,spr_rene_chateada,"René"],
        ["Pois é... A noite foi um tanto solitária e deprimente para sua primeira calourada, mas não desanime! Isso foi só o início.",global.def_color,noone,"Narrador"],
        ]
    }
    
    alarm[0] = 1
}

