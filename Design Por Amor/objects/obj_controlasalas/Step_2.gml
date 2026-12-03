#region Introdução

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

if (room = rm_diagramacao and trigger2 = 2){

}
#endregion
#region Diagramação William

if (room = rm_diagramacao and obj_textbox.textbox = 0 and trigger2 = 1 and !instance_exists(obj_button)){
    if(global.pronome = "Elu/Delu"){
       global.dialogue = [
            ["Se chegar atrasade mais vezes for te render uma companhia pra calourada, é melhor investir nisso!",c_white,noone,"Narrador"]
        ]
    }
    if(global.pronome = "Ela/Dela"){
        global.dialogue = [
            ["Se chegar atrasada mais vezes for te render uma companhia pra calourada, é melhor investir nisso!",c_white,noone,"Narrador"]
        ]
    }
    if(global.pronome = "Ele/Dele"){
        global.dialogue = [
            ["Se chegar atrasado mais vezes for te render uma companhia pra calourada, é melhor investir nisso!",c_white,noone,"Narrador"]
        ]
    }
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
    trigger2 = 2
}


if (room = rm_diagramacao and obj_textbox.textbox = 0 and trigger2 = 0 ){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "william"
    obj_elogio.valor = 1
    obj_elogio.text = "Acho que aquele modelo industrial do sistema produtivo, o pensamento de que no idealizador\n e quem executa não sejam sempre a mesma pessoa, que torna o designer..."
    
    obj_elogio.texto = [
        ["Acho que aquele modelo industrial do sistema produtivo, o pensamento de que o idealizador e quem executa não sejam sempre a mesma pessoa, que torna o designer não só um artesão.",c_white,spr_william,global.nome],
        ["Ah! Mas é claro! Na época eles não tinham a definição do trabalho de um designer bem definido, e o trabalho seguia uma linha mais artesanal.",c_white,spr_william_corado,"William"], 
        ["Faz todo sentido, acho que agora consigo pensar novamente, obrigado!", c_white, spr_william_corado, "William"], 
        ["+1 em Diagramação",c_red,noone,"Narrador"], 
        ["Incrível! Por isso não se deve subestimar o poder de prestar atenção na aula!",c_white,noone,"Narrador"]
    ]

    obj_falarmerda.alvo = "william"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "A falta de pensamento estético e planejamento de acordo com os \nfundamentos de design, obviamente."
    
    obj_falarmerda.texto = [
        ["Mas mesmo nas civilizações mais antigas a estética já era refinada e o equilíbrio visual já fazia com que as pessoas se encaixassem nas bases do design por instinto...",c_white,spr_william_chateado,"William"],
        ["Acho que vou pensar mais sobre isso, obrigado.",c_white,spr_william_chateado,"William"],
        ["+1 em Diagramação",c_red,noone,"Narrador"],
        ["É a primeira aula e você já dá uma bola fora com um possível par para a calourada, acho que um bom termo igualmente antigo pra isso seria: Ficou a ver navios!",c_white,noone,"Narrador"]
    ]
    
    trigger2 = 1
}

#endregion
#region Precisão Bo
if (room = rm_precisao and obj_textbox.textbox = 0){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
    
    obj_elogio.alvo = "bo"
    obj_elogio.text = "Menos é mais! O layout super decorado e as funções desnecessárias dariam espaço para algo \nclean e prático."
    obj_elogio.valor = 1
    
    obj_elogio.texto = [
        ["Falou como um verdadeiro modernista! Não adianta colocar tudo em um produto só se ele não faz nenhuma das funções de maneira satisfatória.",c_white,spr_bo_corado,"Bo"],
        ["+1 de Precisão!",c_yellow,noone,"Narrador"],
        ["Não é que a discussão sobre formas geométricas acabou rendendo uma aula que te fez impressionar um possível par para a calourada?",c_white,noone,"Narrador"],
        ["Kandinsky e Mies Van der Rohe estariam muito orgulhosos de você, se não estivessem mortos há mais de 50 anos!",c_white,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "bo"
    obj_falarmerda.text = "O design é para todos, seriam adicionadas mais funções para suprir as necessidades do máximo \nde pessoas com um único produto."
    obj_falarmerda.valor = -1
    
    obj_falarmerda.texto = [
        ["Ah... acho que você tá precisando estudar mais um pouco... Mas eu te mando um pdf ótimo assim que eu resolver isso aqui *suspira*",c_white,spr_bo_chateade,"Bo"],
        ["-1 de Precisão",c_yellow,noone,"Narrador"],
        ["É… Acho que você tá precisando estudar mais mesmo. Será que achando um tutorial de como despoluir visualmente um celular a coisa melhora pro seu lado?",c_white,noone,"Narrador"]
    ]
}
#endregion
#region Experimentação Jamie

if (room = rm_experimentacao and obj_textbox.textbox = 0){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "jamie"
    obj_elogio.valor = 1
    obj_elogio.text = "Você poderia usar os materiais que estão sobrando aqui no ateliê, acho que daria pra fazer \nalgo bem legal com o que poderia simplesmente ser jogado fora!"
    obj_elogio.texto = [
        ["CARACOLES SABE MUITO!! Gostei que você tá absorvendo os princípios do DIY, isso é muito Punk da sua parte!",c_white,spr_jamie_corada,"Jamie"],
        ["+1 de Experimentação",c_white,noone,"Narrador"],
        ["Selo de visionária logo de cara! É melhor já ir pensando em que peças dar um trato caso queira a convidar para a calourada.",c_white,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "jamie"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "A jaqueta já é bonita do jeito que está, por ser lisa ela acaba virando uma peça funcional e \nadequada a várias ocasiões."
    
    if (global.pronome = "Elu/Delu"){
        obj_falarmerda.texto = [ 
            ["Aula errada, novate, tô vendo que ainda precisa desenvolver seu lado de expressão, quando passar alguns semestres talvez te peça opinião sobre algo assim de novo.",c_white,spr_jamie_chateada,"Jamie"],
            ["-1 de experimentação",c_white,noone,"Narrador"],        
            ["Você sequer prestou atenção na aula??",c_white,noone,"Narrador"],
            ["Vê se aprende algo sobre se posicionar por meio do design e do que se veste antes de pensar em convidar alguém pra calourada.",c_white,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        obj_falarmerda.texto = [ 
            ["Aula errada, novata, tô vendo que ainda precisa desenvolver seu lado de expressão, quando passar alguns semestres talvez te peça opinião sobre algo assim de novo.",c_white,spr_jamie_chateada,"Jamie"],
            ["-1 de experimentação",c_white,noone,"Narrador"],        
            ["Você sequer prestou atenção na aula??",c_white,noone,"Narrador"],
            ["Vê se aprende algo sobre se posicionar por meio do design e do que se veste antes de pensar em convidar alguém pra calourada.",c_white,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ele/Dele"){
        obj_falarmerda.texto = [ 
            ["Aula errada, novato, tô vendo que ainda precisa desenvolver seu lado de expressão, quando passar alguns semestres talvez te peça opinião sobre algo assim de novo.",c_white,spr_jamie_chateada,"Jamie"],
            ["-1 de experimentação",c_white,noone,"Narrador"],        
            ["Você sequer prestou atenção na aula??",c_white,noone,"Narrador"],
            ["Vê se aprende algo sobre se posicionar por meio do design e do que se veste antes de pensar em convidar alguém pra calourada.",c_white,noone,"Narrador"]
        ]
    }
}
#endregion
#region Estética René
if (room = rm_estetica and obj_textbox.textbox = 0){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)

    obj_elogio.alvo = "rene"
    obj_elogio.valor = 1
    obj_elogio.text = "Nossa, super entendo! É realmente muito difícil escolher uma opção quando se coloca paixão em \ncada ideia, então talvez você tenha que..."
    
    obj_elogio.texto = [
        ["Nossa, super entendo! É realmente muito difícil escolher uma opção quando se coloca paixão em cada ideia, então talvez você tenha que se perguntar:",c_white,spr_rene,global.nome],
        ["Qual dos esboços você considera o mais apaixonante?",c_white,spr_rene,global.nome],
        ["Ah! Como pude não pensar nisso antes?",c_white,spr_rene_corada,"René"],
        ["Não é sobre o resultado ser alguma coisa ótima visualmente, mas sim o processo artesanal ser prazeroso e cativante de se realizar, desse modo irei definitivamente amar o projeto por completo.",c_white,spr_rene_corada,"René"],
        ["Muito Obrigada!",c_white,spr_rene_corada,"René"],
        ["+1 de Estética",c_white,noone,"Narrador"],
        ["Já dizia Walter Crane: “as belas artes são aquelas em que a mão, a cabeça e o coração da pessoa se unem”.",c_white,noone,"Narrador"],
        ["Será que as suas mãos e coração irão se unir com os de René se ela aceitar ir na calourada com você? ",c_white,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "rene"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Hm... Isso parece tão complicado, não é mais fácil comprar um pronto no shopping?"
    
    obj_falarmerda.texto = [
        ["Personalidade se compra no shopping, queride?",c_white,spr_rene_chateada,"René"],
        ["Julgando você agora, eu diria que é óbvio que não.",c_white,spr_rene_chateada,"René"],
        ["É bom pensar um pouquinho mais em ser alguém autêntico e fazer algo com as próprias mãos se quer ter um futuro nessa área.",c_white,spr_rene_chateada,"René"],
        ["-1 de Estética",c_white,noone,"Narrador"],
        ["Primeiro dia de aula e você já cai na real que tem a profundidade de uma poça, arrumar alguns hobbys manuais cairia bem, né?",c_white,noone,"Narrador"]
    ]
}
#endregion
#region Softwares April
if (room = rm_software and obj_textbox.textbox = 0){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
    
    obj_falarmerda.alvo = "april"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o \ntrabalho no futuro..."
    
    if (global.pronome = "Elu/Delu"){
        obj_falarmerda.texto = [
            ["Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o trabalho no futuro, deveríamos estar aprendendo a escrever prompts ao invés desses programas.",c_white,spr_april,global.nome],
            ["É, era o que eu temia... Não deveria ter te chamado pra conversar, aparentemente você já é melhor amigue do chat GPT.",c_white,spr_april_chateade,"April"],
            ["-1 de software",c_white,noone,"Narrador"],
            ["Vê se toma vergonha nessa cara! Esse jogo foi feito por artistas independentes e humanos, imbecil! Agora nem nós achamos que você merece companhia pra calourada.",c_white,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        obj_falarmerda.texto = [
            ["Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o trabalho no futuro, deveríamos estar aprendendo a escrever prompts ao invés desses programas.",c_white,spr_april,global.nome],
            ["É, era o que eu temia... Não deveria ter te chamado pra conversar, aparentemente você já é melhor amiga do chat GPT.",c_white,spr_april_chateade,"April"],
            ["-1 de software",c_white,noone,"Narrador"],
            ["Vê se toma vergonha nessa cara! Esse jogo foi feito por artistas independentes e humanos, imbecil! Agora nem nós achamos que você merece companhia pra calourada.",c_white,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ele/Dele"){
        obj_falarmerda.texto = [
            ["Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o trabalho no futuro, deveríamos estar aprendendo a escrever prompts ao invés desses programas.",c_white,spr_april,global.nome],
            ["É, era o que eu temia... Não deveria ter te chamado pra conversar, aparentemente você já é melhor amigo do chat GPT.",c_white,spr_april_chateade,"April"],
            ["-1 de software",c_white,noone,"Narrador"],
            ["Vê se toma vergonha nessa cara! Esse jogo foi feito por artistas independentes e humanos, imbecil! Agora nem nós achamos que você merece companhia pra calourada.",c_white,noone,"Narrador"]
        ]
    }
    
    obj_elogio.alvo = "april"
    obj_elogio.valor = 1
    if (global.pronome = "Elu/Delu"){obj_elogio.text = "Sinceramente, fiquei um pouco perdide, são muitas coisas \npra assimilar logo de cara, mas acho que vou me acostumar com o tempo..."}
    if (global.pronome = "Ela/Dela"){obj_elogio.text = "Sinceramente, fiquei um pouco perdida, são muitas coisas \npra assimilar logo de cara, mas acho que vou me acostumar com o tempo..."}
    if (global.pronome = "Ele/Dele"){obj_elogio.text = "Sinceramente, fiquei um pouco perdido, são muitas coisas \npra assimilar logo de cara, mas acho que vou me acostumar com o tempo..."}

    if (global.pronome = "Elu/Delu"){
        obj_elogio.texto = [
            ["Sinceramente, fiquei um pouco perdide, são muitas coisas pra assimilar logo de cara, mas acho que vou me acostumar com o tempo.",c_white,spr_april,global.nome],
            ["Vou tentar começar a praticar em casa minhas ilustrações nos programas, devo ir pegando jeito!",c_white,spr_april,global.nome],
            ["Hah, fico feliz em encontrar outra alma curiosa pelo âmbito tecnológico por aqui e não usa o Chat gpt pra se limpar.",c_white,spr_april_corade,"April"],
            ["Se precisar de companhia e for de madrugada, óbvio, você pode, hm, me mandar mensagem.",c_white,spr_april_corade,"April"],
            ["+1 de software",c_white,noone,"Narrador"],
            ["Mandou bem! Um convite para estudar já é mais um passo perto do convite para a calourada!",c_white,noone,"Narrador"],
            ["Agora você só precisa ficar sem dormir à noite esperando uma chance de conversar com elu.",c_white,noone,"Narrador"]
        ]
    }
    
}



#endregion
