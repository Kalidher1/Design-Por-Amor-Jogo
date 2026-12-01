if (room = rm_nome){
    global.dialogue = [
        ["Já pensou em conhecer de perto os períodos e movimentos da história do design? mas...bem de perto, cara a cara! ", c_white,noone,"Narrador"],
        ["Então embarque nessa jornada para testar seus conhecimentos…e seu coração~ ", c_white, noone,"Narrador"],
        ["Mas antes… [delay,200]Quem é você?", c_white,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}