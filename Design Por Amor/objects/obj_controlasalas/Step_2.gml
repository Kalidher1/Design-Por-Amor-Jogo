if (room = rm_nome and obj_textbox.textbox = 0 and trigger1 = false){
    instance_create_depth(1366/2 + 400,768/2,0,obj_prot_masc)
    instance_create_depth(1366/2 + 0,768/2,0,obj_prot_fem)
    instance_create_depth(1366/2 - 400,768/2,0,obj_prot_nb)
    trigger1=true
}
if (room = rm_intro and obj_textbox.textbox = 0){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_veteranos
}
if (room = rm_veteranos and obj_textbox.textbox = 0){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_mapa
}