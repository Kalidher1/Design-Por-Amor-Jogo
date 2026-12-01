if (played = false and place_meeting(x,y,obj_mouse)){
	//audio_play_sound(snd_button_hover,0,false,0.4)
	played = true
}
if (!place_meeting(x,y,obj_mouse)){played = false}