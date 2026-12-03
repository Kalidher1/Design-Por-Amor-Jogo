// Inherit the parent event
event_inherited();

if (place_meeting(x,y,obj_mouse) and mouse_check_button_pressed(mb_left)){
    instance_create_depth(x,y,0,obj_fade)
    obj_fade.target = rm_experimentacao
}