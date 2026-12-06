if (mouse_check_button_pressed(mb_left) and place_meeting(x,y,obj_mouse)){
    if (global.precisao >= 2){
        global.dialogue = [
        ["Passar a noite do nosso único dia sem aula da semana para ir na calourada com você...?",global.def_color,spr_bo_corado,"Bo"],
        ["Parece meio supérfluo, mas imagino que se formos juntes ainda conseguimos tirar algum proveito. Vou gostar de analisar as roupas, especialmente a que você escolher.",global.def_color,spr_bo_corado,"Bo"],
        ["A vida é bela! Você e Jamie vão para a calourada e se divertem muito, vivendo uma noite memorável! ",global.def_color,noone,"Narrador"],
        ["Enquanto estava ali, olhando para seus olhos, não conseguia evitar de pensar: Será que isso… É só o início?",global.def_color,noone,"Narrador"]
    ]
        }else{global.dialogue = [
        ["Hmm, eu podia pensar em uma maneira mais educada de dizer isso, mas prefiro ir direto ao ponto: Não quero ir na calourada com você, seria improdutivo.",global.def_color,spr_bo_chateade,"Bo"],
        ["Pois é... A noite foi um tanto solitária e deprimente para sua primeira calourada, mas não desanime! Isso foi só o início.",global.def_color,noone,"Narrador"],
        ]
    }
    
    alarm[0] = 1
}
