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
if (room = rm_mapa and obj_textbox.textbox = 0){
    show_buttons(obj_diagramacao,obj_estetica,obj_experimentacao,obj_precisao,obj_software)
}
if (room = rm_diagramacao and obj_textbox.textbox = 0){
    show_buttons(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "william"
    obj_elogio.valor = 1
    obj_elogio.text = "Modelo Industrial"
    
    if(global.pronome = "Elu/Delu"){
        obj_elogio.texto = [
            ["Acho que aquele modelo industrial do sistema produtivo, o pensamento de que o idealizador e quem executa não sejam sempre a mesma pessoa",c_white,spr_william,global.nome],
            ["Que torna o designer não só um artesão.", c_white, spr_william, global.nome],
            ["Ah! Mas é claro! Na época eles não tinham a definição do trabalho de um designer bem definido, e o trabalho seguia uma linha mais artesanal.",c_white,spr_william_corado,"William"],
            ["Faz todo sentido, acho que agora consigo pensar novamente, obrigado!", c_white, spr_william_corado, "William"],
            ["+1 em Diagramação",c_red,noone,"Narrador"],
            ["Incrível! Por isso não se deve subestimar o poder de prestar atenção na aula!",c_white,noone,"Narrador"],
            ["Se chegar atrasade mais vezes for te render uma companhia pra calourada, é melhor investir nisso!",c_white,noone,"Narrador"]
        ]
    }
    if(global.pronome = "Ela/Dela"){
        obj_elogio.texto = [
            ["Acho que aquele modelo industrial do sistema produtivo, o pensamento de que o idealizador e quem executa não sejam sempre a mesma pessoa",c_white,spr_william,global.nome],
            ["Que torna o designer não só um artesão.", c_white, spr_william, global.nome],
            ["Ah! Mas é claro! Na época eles não tinham a definição do trabalho de um designer bem definido, e o trabalho seguia uma linha mais artesanal.",c_white,spr_william_corado,"William"],
            ["Faz todo sentido, acho que agora consigo pensar novamente, obrigado!", c_white, spr_william_corado, "William"],
            ["+1 em Diagramação",c_red,noone,"Narrador"],
            ["Incrível! Por isso não se deve subestimar o poder de prestar atenção na aula!",c_white,noone,"Narrador"],
            ["Se chegar atrasada mais vezes for te render uma companhia pra calourada, é melhor investir nisso!",c_white,noone,"Narrador"]
        ]
    }
    if(global.pronome = "Ele/Dele"){
        obj_elogio.texto = [
            ["Acho que aquele modelo industrial do sistema produtivo, o pensamento de que o idealizador e quem executa não sejam sempre a mesma pessoa",c_white,spr_william,global.nome],
            ["Que torna o designer não só um artesão.", c_white, spr_william, global.nome],
            ["Ah! Mas é claro! Na época eles não tinham a definição do trabalho de um designer bem definido, e o trabalho seguia uma linha mais artesanal.",c_white,spr_william_corado,"William"],
            ["Faz todo sentido, acho que agora consigo pensar novamente, obrigado!", c_white, spr_william_corado, "William"],
            ["+1 em Diagramação",c_red,noone,"Narrador"],
            ["Incrível! Por isso não se deve subestimar o poder de prestar atenção na aula!",c_white,noone,"Narrador"],
            ["Se chegar atrasado mais vezes for te render uma companhia pra calourada, é melhor investir nisso!",c_white,noone,"Narrador"]
        ]
    }
    
    obj_falarmerda.alvo = "william"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Pensamento Estético"
    
    obj_falarmerda.texto = [
        ["A falta de pensamento estético e planejamento de acordo com os fundamentos de design, obviamente.",c_white,spr_william,global.nome],
        ["Mas mesmo nas civilizações mais antigas a estética já era refinada e o equilíbrio visual já fazia com que as pessoas se encaixassem nas bases do design por instinto...",c_white,spr_william_chateado,"William"],
        ["Acho que vou pensar mais sobre isso, obrigado.",c_white,spr_william_chateado,"William"],
        ["+1 em Diagramação",c_red,noone,"Narrador"],
        ["É a primeira aula e você já dá uma bola fora com um possível par para a calourada, acho que um bom termo igualmente antigo pra isso seria: Ficou a ver navios!",c_white,noone,"Narrador"]
    ]
    
    
}