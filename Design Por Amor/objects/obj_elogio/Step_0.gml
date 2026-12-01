// Inherit the parent event
event_inherited();

show_debug_message($"{alvo}  {valor}")

if (place_meeting(x,y,obj_mouse) and mouse_check_button_pressed(mb_left)){
    
    show_debug_message($"{alvo}  {valor}")
    adiciona_afinidade(alvo,valor)
    global.dialogue = texto
    alarm[0] = 1
    
}