if (room = rm_nome and obj_textbox.textbox = 0 and trigger1 = false){
    instance_create_depth(1366/2 + 400,768/2,0,obj_prot_masc)
    instance_create_depth(1366/2 + 0,768/2,0,obj_prot_fem)
    instance_create_depth(1366/2 - 400,768/2,0,obj_prot_nb)
    trigger1=true
}