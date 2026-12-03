// Inherit the parent event
event_inherited();

if (image_alpha <= 1){
    image_alpha += 0.02
}

if (place_meeting(x,y,obj_mouse)){
    y +=  1.3 * sin(global.timer*0.05)
}else{y = originaly}


if (place_meeting(x,y,obj_mouse) and mouse_check_button_pressed(mb_left)){
    global.pronome = "Ela/Dela"
    instance_create_depth(0,0,0,obj_prompt)
    clear_buttons()
}