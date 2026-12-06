if (mouse_check_button_pressed(mb_left) and place_meeting(x,y,obj_mouse)){
    if (global.diagramacao >= 2){
        global.dialogue = [
        ["Puxa vida, um convite para a calourada… Eu cordialmente aceito, irei adorar te conhecer melhor! Também posso aproveitar para mostrar meus melhores passos de dança, hehe.",global.def_color,spr_william_corado,"William"],
        ["A vida é bela! Você e William vão para a calourada e se divertem muito, vivendo uma noite memorável! ",global.def_color,noone,"Narrador"],
        ["Enquanto estava ali, olhando para seus olhos, não conseguia evitar de pensar: Será que isso... É só o início?",global.def_color,noone,"Narrador"]
    ]
        }else{global.dialogue = [
        ["Ah... Sinto muito mesmo, mas não me vejo desfrutando do evento com você, obrigado pelo convite, de toda forma.",global.def_color,spr_william_chateado,"William"],
        ["Pois é... A noite foi um tanto solitária e deprimente para sua primeira calourada, mas não desanime! Isso foi só o início.",global.def_color,noone,"Narrador"],
        ]
    }
    
    alarm[0] = 1
    
}