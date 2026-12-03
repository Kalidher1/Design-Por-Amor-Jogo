function button_highlight(object_to_track,border_size){
	
	var xx2 = x + sprite_width/2
	var yy2 = y + sprite_height/2

	if place_meeting(x,y,object_to_track){
		
		draw_set_color(c_black)
		draw_set_alpha(0.9)
		draw_rectangle(x - border_size - sprite_width/2,y - border_size - sprite_height/2,xx2 + border_size,yy2 + border_size,false)
	}
}

function button_highlight_character(object_to_track,border_size){
	
	var xx2 = x + sprite_width/2
	var yy2 = y + sprite_height/2

	if place_meeting(x,y,object_to_track){
		
		draw_set_color(c_gray)
		draw_set_alpha(0.35)
		draw_rectangle(x - border_size - sprite_width/2,y - border_size - sprite_height/2,xx2 + border_size,yy2 + border_size,false)
	}
}

function button_text(received_text){	
		if (place_meeting(x,y,obj_mouse)){text = "[wave]"+ received_text}else
		{
			text = received_text
		}	
}

function show_buttons(b1 = noone,b2 = noone,b3 = noone,b4 = noone,b5 = noone){
    show_debug_message("RODEI")
    
    if (b1 != noone){
        instance_create_layer(1366/2,768/2 - 240,"Instances",b1)   
    }
    if (b2 != noone){
        instance_create_layer(1366/2,768/2 - 120,"Instances",b2)   
    }
    if (b3 != noone){
        instance_create_layer(1366/2,768/2 - 0,"Instances",b3)   
    }
    if (b4 != noone){
        instance_create_layer(1366/2,768/2 + 120,"Instances",b4)   
    }
    if (b5 != noone){
        instance_create_layer(1366/2,768/2 + 240,"Instances",b5)   
    }
}

function show_buttons_pretendentes(b1,b2){

    instance_create_layer(1366/2,768/2 + 160,"Instances",b1)   
    instance_create_layer(1366/2,768/2 + 280,"Instances",b2)   
}

function clear_buttons(){
    instance_destroy(obj_button)
}