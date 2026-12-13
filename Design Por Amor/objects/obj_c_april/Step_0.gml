if (mouse_check_button_pressed(mb_left) and place_meeting(x,y,obj_mouse)){
    if (global.software >= 2){
        global.dialogue = [
        ["Ã? Eu e você na calourada? Bom... Geralmente eu não gosto desse tipo de evento mas, hm, meio que acho que eu iria curtir se fosse com a sua companhia.",global.def_color,spr_april_corade,"April"],
        ["Se flopar ainda podemos ir pra minha casa jogar ou assistir uns filmes.",global.def_color,spr_april_corade,"April"],
        ["A vida é bela! Você e April vão para a calourada e se divertem muito, vivendo uma noite memorável! ",global.def_color,noone,"Narrador"],
        ["Enquanto estava ali, olhando para seus olhos, não conseguia evitar de pensar: Será que isso... É só o início?",global.def_color,noone,"Narrador"]
    ]
        }else{global.dialogue = [
        ["Ã? Eu e você na calourada? Foi mal, mas não tô a fim de ir e não te conheço bem o suficiente pra fazer esse sacrifício.",global.def_color,spr_april_chateade,"April"],
        ["Pois é... A noite foi um tanto solitária e deprimente para sua primeira calourada, mas não desanime! Isso foi só o início.",global.def_color,noone,"Narrador"],
        ]
    }
    
    alarm[0] = 1
    
}
