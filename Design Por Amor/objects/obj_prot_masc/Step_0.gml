// Inherit the parent event
event_inherited();

if (place_meeting(x,y,obj_mouse) and mouse_check_button_pressed(mb_left)){
    global.pronome = "nb"
    instance_create_depth(0,0,0,obj_prompt)
    clear_buttons()
}