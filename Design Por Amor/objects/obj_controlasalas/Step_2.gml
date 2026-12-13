if (room = rm_start){room_goto(rm_menu)}

#region Introdução

if (room = rm_nome and obj_textbox.textbox = 0 and trigger1 = false){
    instance_create_depth(1366/2 + 400,768/2,100,obj_prot_masc)
    instance_create_depth(1366/2 + 0,768/2,100,obj_prot_fem)
    instance_create_depth(1366/2 - 400,768/2,100,obj_prot_nb)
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
if (room = rm_mapa and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade)){
    show_buttons(obj_diagramacao,obj_estetica,obj_experimentacao,obj_precisao,obj_software)
}

if (room = rm_diagramacao and trigger2 = 2){

}
#endregion
#region Diagramação William

if (room = rm_diagramacao and obj_textbox.textbox = 0 and t3 = 0 and !instance_exists(obj_button)){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "william"
    obj_elogio.valor = 1
    obj_elogio.text = "Acho que aquele modelo industrial do sistema produtivo, o pensamento de que o idealizador\n e quem executa não sejam sempre a mesma pessoa, que torna o designer..."
    
    obj_elogio.texto = [
        ["Acho que aquele modelo industrial do sistema produtivo, o pensamento de que o idealizador e quem executa não sejam sempre a mesma pessoa, que torna o designer não só um artesão.",global.def_color,spr_william,global.nome],
        ["Ah! Mas é claro! Na época eles não tinham a definição do trabalho de um designer bem definido, e o trabalho seguia uma linha mais artesanal.",global.def_color,spr_william_corado,"William"], 
        ["Faz todo sentido, acho que agora consigo pensar novamente, obrigado!", global.def_color, spr_william_corado, "William"], 
        ["+1 em Diagramação",#FF3128,noone,"Narrador"], 
        ["Incrível! Por isso não se deve subestimar o poder de prestar atenção na aula!",global.def_color,noone,"Narrador"]
    ]

    obj_falarmerda.alvo = "william"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "A falta de pensamento estético e planejamento de acordo com os \nfundamentos de design, obviamente."
    
    obj_falarmerda.texto = [
        ["Mas mesmo nas civilizações mais antigas a estética já era refinada e o equilíbrio visual já fazia com que as pessoas se encaixassem nas bases do design por instinto...",global.def_color,spr_william_chateado,"William"],
        ["Acho que vou pensar mais sobre isso, obrigado.",global.def_color,spr_william_chateado,"William"],
        ["-1 em Diagramação",#FF3128,noone,"Narrador"],
        ["É a primeira aula e você já dá uma bola fora com um possível par para a calourada, acho que um bom termo igualmente antigo pra isso seria: Ficou a ver navios!",global.def_color,noone,"Narrador"]
    ]
    
}

if (room = rm_diagramacao and obj_textbox.textbox = 0 and t3 = 1 and !instance_exists(obj_button)){
    instance_create_layer(x,y,"Fade",obj_fade)
    obj_fade.target = rm_cantina    
}

#endregion
#region Precisão Bo
if (room = rm_precisao and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t3 = 0){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
    
    obj_elogio.alvo = "bo"
    obj_elogio.text = "Menos é mais! O layout super decorado e as funções desnecessárias dariam espaço para algo \nclean e prático."
    obj_elogio.valor = 1
    
    obj_elogio.texto = [
        ["Falou como um verdadeiro modernista! Não adianta colocar tudo em um produto só se ele não faz nenhuma das funções de maneira satisfatória.",global.def_color,spr_bo_corado,"Bo"],
        ["+1 de Precisão!",#FFd402,noone,"Narrador"],
        ["Não é que a discussão sobre formas geométricas acabou rendendo uma aula que te fez impressionar um possível par para a calourada?",global.def_color,noone,"Narrador"],
        ["Kandinsky e Mies Van der Rohe estariam muito orgulhosos de você, se não estivessem mortos há mais de 50 anos!",global.def_color,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "bo"
    obj_falarmerda.text = "O design é para todos, seriam adicionadas mais funções para suprir as necessidades do máximo \nde pessoas com um único produto."
    obj_falarmerda.valor = -1
    
    obj_falarmerda.texto = [
        ["Ah... acho que você tá precisando estudar mais um pouco... Mas eu te mando um pdf ótimo assim que eu resolver isso aqui *suspira*",global.def_color,spr_bo_chateade,"Bo"],
        ["-1 de Precisão",#FFd402,noone,"Narrador"],
        ["É… Acho que você tá precisando estudar mais mesmo. Será que achando um tutorial de como despoluir visualmente um celular a coisa melhora pro seu lado?",global.def_color,noone,"Narrador"]
    ]
    
}

if (room = rm_precisao and obj_textbox.textbox = 0 and t3 = 1 and !instance_exists(obj_button)){
    instance_create_layer(x,y,"Fade",obj_fade)
    obj_fade.target = rm_cantina    
}
#endregion
#region Experimentação Jamie

if (room = rm_experimentacao and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t3 = 0){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "jamie"
    obj_elogio.valor = 1
    obj_elogio.text = "Você poderia usar os materiais que estão sobrando aqui no ateliê, acho que daria pra fazer \nalgo bem legal com o que poderia simplesmente ser jogado fora!"
    obj_elogio.texto = [
        ["CARACOLES SABE MUITO!! Gostei que você tá absorvendo os princípios do DIY, isso é muito Punk da sua parte!",global.def_color,spr_jamie_corada,"Jamie"],
        ["+1 de Experimentação",#FF006b,noone,"Narrador"],
        ["Selo de visionária logo de cara! É melhor já ir pensando em que peças dar um trato caso queira a convidar para a calourada.",global.def_color,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "jamie"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "A jaqueta já é bonita do jeito que está, por ser lisa ela acaba virando uma peça funcional e \nadequada a várias ocasiões."
    
    if (global.pronome = "Elu/Delu"){
        obj_falarmerda.texto = [ 
            ["Aula errada, novate, tô vendo que ainda precisa desenvolver seu lado de expressão, quando passar alguns semestres talvez te peça opinião sobre algo assim de novo.",global.def_color,spr_jamie_chateada,"Jamie"],
            ["-1 de experimentação",#FF006b,noone,"Narrador"],        
            ["Você sequer prestou atenção na aula??",global.def_color,noone,"Narrador"],
            ["Vê se aprende algo sobre se posicionar por meio do design e do que se veste antes de pensar em convidar alguém pra calourada.",global.def_color,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        obj_falarmerda.texto = [ 
            ["Aula errada, novata, tô vendo que ainda precisa desenvolver seu lado de expressão, quando passar alguns semestres talvez te peça opinião sobre algo assim de novo.",global.def_color,spr_jamie_chateada,"Jamie"],
            ["-1 de experimentação",#FF006b,noone,"Narrador"],        
            ["Você sequer prestou atenção na aula??",global.def_color,noone,"Narrador"],
            ["Vê se aprende algo sobre se posicionar por meio do design e do que se veste antes de pensar em convidar alguém pra calourada.",global.def_color,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ele/Dele"){
        obj_falarmerda.texto = [ 
            ["Aula errada, novato, tô vendo que ainda precisa desenvolver seu lado de expressão, quando passar alguns semestres talvez te peça opinião sobre algo assim de novo.",global.def_color,spr_jamie_chateada,"Jamie"],
            ["-1 de experimentação",#FF006b,noone,"Narrador"],        
            ["Você sequer prestou atenção na aula??",global.def_color,noone,"Narrador"],
            ["Vê se aprende algo sobre se posicionar por meio do design e do que se veste antes de pensar em convidar alguém pra calourada.",global.def_color,noone,"Narrador"]
        ]
    }
}

if (room = rm_experimentacao and obj_textbox.textbox = 0 and t3 = 1 and !instance_exists(obj_button)){
    instance_create_layer(x,y,"Fade",obj_fade)
    obj_fade.target = rm_cantina    
}

#endregion
#region Estética René
if (room = rm_estetica and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t3 = 0){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)

    obj_elogio.alvo = "rene"
    obj_elogio.valor = 1
    obj_elogio.text = "Nossa, super entendo! É realmente muito difícil escolher uma opção quando se coloca paixão em \ncada ideia, então talvez você tenha que..."
    
    obj_elogio.texto = [
        ["Nossa, super entendo! É realmente muito difícil escolher uma opção quando se coloca paixão em cada ideia, então talvez você tenha que se perguntar:",global.def_color,spr_rene,global.nome],
        ["Qual dos esboços você considera o mais apaixonante?",global.def_color,spr_rene,global.nome],
        ["Ah! Como pude não pensar nisso antes?",global.def_color,spr_rene_corada,"René"],
        ["Não é sobre o resultado ser alguma coisa ótima visualmente, mas sim o processo artesanal ser prazeroso e cativante de se realizar, desse modo irei definitivamente amar o projeto por completo.",global.def_color,spr_rene_corada,"René"],
        ["Muito Obrigada!",global.def_color,spr_rene_corada,"René"],
        ["+1 de Estética",#93C353,noone,"Narrador"],
        ["Já dizia Walter Crane: 'as belas artes são aquelas em que a mão, a cabeça e o coração da pessoa se unem'.",global.def_color,noone,"Narrador"],
        ["Será que as suas mãos e coração irão se unir com os de René se ela aceitar ir na calourada com você? ",global.def_color,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "rene"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Hm... Isso parece tão complicado, não é mais fácil comprar um pronto no shopping?"
    
    obj_falarmerda.texto = [
        ["Personalidade se compra no shopping, queride?",global.def_color,spr_rene_chateada,"René"],
        ["Julgando você agora, eu diria que é óbvio que não.",global.def_color,spr_rene_chateada,"René"],
        ["É bom pensar um pouquinho mais em ser alguém autêntico e fazer algo com as próprias mãos se quer ter um futuro nessa área.",global.def_color,spr_rene_chateada,"René"],
        ["-1 de Estética",#93C353,noone,"Narrador"],
        ["Primeiro dia de aula e você já cai na real que tem a profundidade de uma poça, arrumar alguns hobbys manuais cairia bem, né?",global.def_color,noone,"Narrador"]
    ]
    
    t3 = 1
}

if (room = rm_estetica and obj_textbox.textbox = 0 and t3 = 1 and !instance_exists(obj_button)){
    instance_create_layer(x,y,"Fade",obj_fade)
    obj_fade.target = rm_cantina
}
#endregion
#region Softwares April
if (room = rm_software and obj_textbox.textbox = 0 and t3 = 0 and !instance_exists(obj_button)){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
    
    obj_falarmerda.alvo = "april"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o \ntrabalho no futuro..."
    
    if (global.pronome = "Elu/Delu"){
        obj_falarmerda.texto = [
            ["Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o trabalho no futuro, deveríamos estar aprendendo a escrever prompts ao invés desses programas.",global.def_color,spr_april,global.nome],
            ["É, era o que eu temia... Não deveria ter te chamado pra conversar, aparentemente você já é melhor amigue do chat GPT.",global.def_color,spr_april_chateade,"April"],
            ["-1 de software",#5b95b3,noone,"Narrador"],
            ["Vê se toma vergonha nessa cara! Esse jogo foi feito por artistas independentes e humanos, imbecil! Agora nem nós achamos que você merece companhia pra calourada.",global.def_color,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        obj_falarmerda.texto = [
            ["Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o trabalho no futuro, deveríamos estar aprendendo a escrever prompts ao invés desses programas.",global.def_color,spr_april,global.nome],
            ["É, era o que eu temia... Não deveria ter te chamado pra conversar, aparentemente você já é melhor amiga do chat GPT.",global.def_color,spr_april_chateade,"April"],
            ["-1 de software",#5b95b3,noone,"Narrador"],
            ["Vê se toma vergonha nessa cara! Esse jogo foi feito por artistas independentes e humanos, imbecil! Agora nem nós achamos que você merece companhia pra calourada.",global.def_color,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ele/Dele"){
        obj_falarmerda.texto = [
            ["Só estou fazendo porque está nas obrigatórias, todo mundo sabe que a IA vai fazer todo o trabalho no futuro, deveríamos estar aprendendo a escrever prompts ao invés desses programas.",global.def_color,spr_april,global.nome],
            ["É, era o que eu temia... Não deveria ter te chamado pra conversar, aparentemente você já é melhor amigo do chat GPT.",global.def_color,spr_april_chateade,"April"],
            ["-1 de software",#5b95b3,noone,"Narrador"],
            ["Vê se toma vergonha nessa cara! Esse jogo foi feito por artistas independentes e humanos, imbecil! Agora nem nós achamos que você merece companhia pra calourada.",global.def_color,noone,"Narrador"]
        ]
    }
    
    obj_elogio.alvo = "april"
    obj_elogio.valor = 1
    if (global.pronome = "Elu/Delu"){obj_elogio.text = "Sinceramente, fiquei um pouco perdide, são muitas coisas \npra assimilar logo de cara, mas acho que vou me acostumar com o tempo..."}
    if (global.pronome = "Ela/Dela"){obj_elogio.text = "Sinceramente, fiquei um pouco perdida, são muitas coisas \npra assimilar logo de cara, mas acho que vou me acostumar com o tempo..."}
    if (global.pronome = "Ele/Dele"){obj_elogio.text = "Sinceramente, fiquei um pouco perdido, são muitas coisas \npra assimilar logo de cara, mas acho que vou me acostumar com o tempo..."}

    if (global.pronome = "Elu/Delu"){
        obj_elogio.texto = [
            ["Sinceramente, fiquei um pouco perdide, são muitas coisas pra assimilar logo de cara, mas acho que vou me acostumar com o tempo.",global.def_color,spr_april,global.nome],
            ["Vou tentar começar a praticar em casa minhas ilustrações nos programas, devo ir pegando jeito!",global.def_color,spr_april,global.nome],
            ["Hah, fico feliz em encontrar outra alma curiosa pelo âmbito tecnológico por aqui e não usa o Chat gpt pra se limpar.",global.def_color,spr_april_corade,"April"],
            ["Se precisar de companhia e for de madrugada, óbvio, você pode, hm, me mandar mensagem.",global.def_color,spr_april_corade,"April"],
            ["+1 de software",#5b95b3,noone,"Narrador"],
            ["Mandou bem! Um convite para estudar já é mais um passo perto do convite para a calourada!",global.def_color,noone,"Narrador"],
            ["Agora você só precisa ficar sem dormir à noite esperando uma chance de conversar com elu.",global.def_color,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        obj_elogio.texto = [
            ["Sinceramente, fiquei um pouco perdida, são muitas coisas pra assimilar logo de cara, mas acho que vou me acostumar com o tempo.",global.def_color,spr_april,global.nome],
            ["Vou tentar começar a praticar em casa minhas ilustrações nos programas, devo ir pegando jeito!",global.def_color,spr_april,global.nome],
            ["Hah, fico feliz em encontrar outra alma curiosa pelo âmbito tecnológico por aqui e não usa o Chat gpt pra se limpar.",global.def_color,spr_april_corade,"April"],
            ["Se precisar de companhia e for de madrugada, óbvio, você pode, hm, me mandar mensagem.",global.def_color,spr_april_corade,"April"],
            ["+1 de software",#5b95b3,noone,"Narrador"],
            ["Mandou bem! Um convite para estudar já é mais um passo perto do convite para a calourada!",global.def_color,noone,"Narrador"],
            ["Agora você só precisa ficar sem dormir à noite esperando uma chance de conversar com elu.",global.def_color,noone,"Narrador"]
        ]
    }
    if (global.pronome = "Ele/Dele"){
        obj_elogio.texto = [
            ["Sinceramente, fiquei um pouco perdido, são muitas coisas pra assimilar logo de cara, mas acho que vou me acostumar com o tempo.",global.def_color,spr_april,global.nome],
            ["Vou tentar começar a praticar em casa minhas ilustrações nos programas, devo ir pegando jeito!",global.def_color,spr_april,global.nome],
            ["Hah, fico feliz em encontrar outra alma curiosa pelo âmbito tecnológico por aqui e não usa o Chat gpt pra se limpar.",global.def_color,spr_april_corade,"April"],
            ["Se precisar de companhia e for de madrugada, óbvio, você pode, hm, me mandar mensagem.",global.def_color,spr_april_corade,"April"],
            ["+1 de software",#5b95b3,noone,"Narrador"],
            ["Mandou bem! Um convite para estudar já é mais um passo perto do convite para a calourada!",global.def_color,noone,"Narrador"],
            ["Agora você só precisa ficar sem dormir à noite esperando uma chance de conversar com elu.",global.def_color,noone,"Narrador"]
        ]
    }
    
}

if (room = rm_software and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade) and t3 = 1){
    instance_create_layer(x,y,"Fade",obj_fade)
    obj_fade.target = rm_cantina
}


#endregion
#region Aohmossçar William (Afton)

if (room = rm_cantina and !instance_exists(obj_button) and obj_textbox.textbox = 0){show_buttons(obj_april,obj_william,obj_jamie,obj_rene,obj_bo)}

if (room = rm_william and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t4 = 0){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
        
    obj_falarmerda.alvo = "william"
    obj_falarmerda.text = "67? Tipo, six seven? *gesticula com as mãos*"
    obj_falarmerda.valor = -1
    obj_falarmerda.texto = [
        ["Isso mesmo! A dias escuta as pessoas fazendo isso com as mãos falando de 67 e rindo, o que isso quer dizer?",global.def_color,spr_william,"William"],
        ["Ah, é um meme da internet, mas não acho que você vá entender... Por que você não pergunta pro ChatGPT?",global.def_color,spr_william,global.nome],
        ["Hmm, deixa pra lá... Não me dou muito bem com essas coisas mesmo, e também não acho que pessoas como a gente deveriam se misturar com isso",global.def_color,spr_william_chateado,"William"],
        ["-1 de diagramação",#FF3128,noone,"Narrador"],
        ["Antes que você possa sequer responder, William se levanta e se afasta com passos pesados.",global.def_color,noone,"Narrador"],
        ["Parece que você deu uma bola fora das grandes, melhor pensar duas vezes antes de sugerir IA para um artista.",global.def_color,noone,"Narrador"]
    ]
    
    obj_elogio.alvo = "william"
    obj_elogio.valor = 1
    obj_elogio.text = "É um meme, pra falar a verdade eu não entendo muito bem a graça, as vezes parece que as \ninformações hoje em dia são rápidas demais e muito focadas em 'hitar' para serem realmente..."
    obj_elogio.texto = [
        ["É um meme, pra falar a verdade eu não entendo muito bem a graça, as vezes parece que as informações hoje em dia são rápidas demais e muito focadas em 'hitar' para serem realmente entendidas e apreciadas.",global.def_color,spr_william,global.nome],
        ["Eu também não entendo muito bem essas piadas do pessoal mais novo, gosto dos bons e velhos trocadilhos hahaha. Querem ouvir um?",global.def_color,spr_william_corado,"William"],
        ["+1 de diagramação",#FF3128,noone,"Narrador"],
        ["Parece que sua opinião te rendeu uma boa companhia para o intervalo… E mais uma dúzia de piadas de tiozão.",global.def_color,noone,"Narrador"]
    ]
}
if (room = rm_william and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade) and t4 = 1){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_calourada
}

#endregion
#region Aohmossçar Bo

if (room = rm_bo and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t4 = 0){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
    
    obj_falarmerda.valor = -1
    obj_falarmerda.alvo = "bo"
    obj_falarmerda.text = "Já que é uma saia que tal deixá-la mais feminina? Mais babados, detalhes e cores \nbrilhantes com certeza vão deixar sua saia ainda mais linda!"

    obj_falarmerda.texto = [
        ["Não esperava esse pensamento retrógrado vindo de você, da última vez que eu chequei roupas não tinham gênero!",global.def_color,spr_bo_chateade,"Bo"],
        ["E até parece que vou ligar pra uma roupa ser 'bonitinha' ou não, me poupe!",global.def_color,spr_bo_chateade,"Bo"],
        ["-1 de precisão",#FFd402,noone,"Narrador"],
        ["Parece que você perdeu uma chance e um lugar para lanchar, melhor refletir sobre suas visões de estética e gênero.",global.def_color,noone,"Narrador"]
    ]
    
    obj_elogio.alvo = "bo"
    obj_elogio.valor = 1
    obj_elogio.text = "Se é uma saia, definitivamente precisa de bolsos! Todo mundo sabe que não adianta nada \nter uma saia bonitinha que não cabe nem uma carteira!"
    
    obj_elogio.texto = [
        ["Até que sua opinião não é tão inútil quanto imaginei, já cansei de ver saias nas lojas sem um único bolso ou com bolsos falsos, puro sexismo no design de vestuário se permite dizer.",global.def_color,spr_bo_corado,"Bo"],
        ["+1 de precisão",#FFd402,noone,"Narrador"],
        ["Bem pensado, você garantiu um lugar para almoçar ao lado de sue veterano e uma aula particular sobre sexismo e gênero no design.",global.def_color,noone,"Narrador"]
    ]
}
if (room = rm_bo and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade) and t4 = 1){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_calourada
}

#endregion
#region Aohmossçar Jamie

if (room = rm_jamie and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t4 = 0){
    show_buttons_pretendentes(obj_falarmerda,obj_elogio)
    
    obj_falarmerda.alvo = "jamie"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Na verdade, eu acho que esses lugares de premiação não combinam muito com política, não \né todo mundo que entende."

    obj_falarmerda.texto = [
        ["Nossa, bom saber que você não defende liberdade de expressão, um dos principais motivos do design existir é para ser usado como forma de militância!",global.def_color,spr_jamie_chateada,"Jamie"],
        ["Enfim, não estou a fim de fazer esse tipo de discurso agora.",global.def_color,spr_jamie_chateada,"Jamie"],
        ["-1 de experimentação",#FF006b,noone,"Narrador"],
        ["Enquanto você pensa que deveria ter escolhido melhor suas palavras, Jamie levanta da cadeira com uma cara pior do que ela estava antes de você abrir a boca.",global.def_color,noone,"Narrador"],
        ["Na próxima, vamos ter um pouco mais de empatia?",global.def_color,noone,"Narrador"]
    ]
    
    obj_elogio.alvo = "jamie"
    obj_elogio.valor = 1
    obj_elogio.text = "Totalmente! Como um ambiente de design experimental pode se considerar experimental sem \naceitar todos os tipos de ideias? Tanto no ambiente de premiação quanto na vida cotidiana..."

    obj_elogio.texto = [
        ["Totalmente! Como um ambiente de design experimental pode se considerar experimental sem aceitar todos os tipos de ideias?",global.def_color,spr_jamie,global.nome],
        [" Tanto no ambiente de premiação quanto na vida cotidiana deveríamos ter liberdade para expressarmos nossas ideias!",global.def_color,spr_jamie,global.nome],
        ["Não é?! Que bom que você me entende, eu precisava desabafar com alguém que não me acha exagerada. Ei, podíamos nos encontrar mais vezes pra ter esse tipo de conversa, né?",global.def_color,spr_jamie_corada,"Jamie"],
        ["+1 de experimentação",#FF006b,noone,"Narrador"],
        ["Você concorda com entusiasmo, passando o restante do almoço conversando com Jamie sobre questões sociais e um pouco de tudo. ",global.def_color,noone,"Narrador"],
        ["Apesar de estarem criticando os sistemas elitistas de seleção, há um sorriso besta que não consegue tirar do rosto.",global.def_color,noone,"Narrador"]
    ]
}

if (room = rm_jamie and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade) and t4 = 1){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_calourada
}

#endregion
#region Aohmossar René
if (room = rm_rene and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t4 = 0){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "rene"
    obj_elogio.valor = 1
    obj_elogio.text = "Você poderia fazer algo com insetos adornados contrastantes com a cor da henna que você \npretende usar e também empregar referências à natureza, combinam muito com o seu..."
    obj_elogio.texto = [
        ["Você poderia fazer algo com insetos adornados contrastantes com a cor da henna que você pretende usar e também empregar referências à natureza, combinam muito com o seu estilo exuberante.",global.def_color,spr_rene,global.nome],
        ["Sabe, eu não pedi sua opinião… Mas você deu sorte de que ela é válida, conte-me mais o que tem em mente.",global.def_color,spr_rene_corada,"René"],
        ["+1 de estética",#93C353,noone,"Narrador"],
        ["A sua intromissão rendeu várias horas de pesquisas e conversas, onde pôde conhecer melhor sua possível acompanhante para a calourada e seus encantos.",global.def_color,noone,"Narrador"],
        ["Além disso, o projeto de henna que vocês criaram juntes ficou divino!",global.def_color,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "rene"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Você poderia fazer algo minimalista, mas com referências pontuais a natureza, acho que combina\n com seu estilo elegante."
    obj_falarmerda.texto = [
        ["Sabe, eu não pedi sua opinião... Mas isso me clarifica em saber o que eu não quero. Minimalismo é pra quem não tem o que mostrar de si.",global.def_color,spr_rene_chateada,"René"],
        ["A elegância da natureza é expressa pela sua imensidão de camadas e detalhes, e a diversão está em analisar cada uma delas.",global.def_color,spr_rene_chateada,"René"],
        ["-1 de estética",#93C353,noone,"Narrador"],
        ["Essa foi a rejeição mais educada que recebeu de alguém nos últimos tempos, mas foi o bastante pro almoço ficar em um clima de constrangimento constante.",global.def_color,noone,"Narrador"],
        ["Talvez não seja uma boa estratégia interromper os pensamentos dela na próxima vez.",global.def_color,noone,"Narrador"]
    ]
}

if (room = rm_rene and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade) and t4 = 1){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_calourada
}
#endregion
#region Aohmossar April
if (room = rm_april and obj_textbox.textbox = 0 and !instance_exists(obj_button) and t4 = 0){
    show_buttons_pretendentes(obj_elogio,obj_falarmerda)
    
    obj_elogio.alvo = "april"
    obj_elogio.valor = 1
    obj_elogio.text = "Ah, eu gosto de vários estilos, já joguei um pouco de tudo, mas acho que meus preferidos sempre \nirão ser cozy games, mais especificamente os de dating."
    obj_elogio.texto = [
        ["Legal, eu gosto também! Não tem nada melhor do que cuidar de uma fazendinha enquanto paquera as pessoas da cidade depois de um dia estressante, ou ficar procurando gente nos corredores da escola.",global.def_color,spr_april_corade,"April"],
        ["+1 de software",#5b95b3,noone,"Narrador"],
        ["Poucos segundos depois disso, o computador de April atualizou revelando a tão esperada promoção!",global.def_color,noone,"Narrador"],
        ["Você e April passaram um longo tempo olhando os jogos e conversando sobre vários tipos e até jogaram um pouco juntos, você ficou feliz de conhecer um pouco mais delu e mal espera para fazer isso novamente em outro momento.",global.def_color,noone,"Narrador"]
    ]
    
    obj_falarmerda.alvo = "april"
    obj_falarmerda.valor = -1
    obj_falarmerda.text = "Jogos são coisa de criança, e ainda gastar dinheiro com isso? Nem pensar."
    obj_falarmerda.texto = [
        ["Olha, se você não curte algo totalmente inofensivo, não precisa diminuir os gostos de alguém baseado unicamente nos seus preconceitos. Isso sim soa meio criancisse da sua parte, sabe?",global.def_color,spr_april_chateade,"April"],
        ["-1 de software",#5b95b3,noone,"Narrador"],
        ["April suspira e leva seu computador para outra mesa e se senta com outras pessoas, te deixando sozinhe com seus pensamentos imaturos.",global.def_color,noone,"Narrador"],
        ["Você tá jogando um jogo nesse exato momento, hipócrita!",global.def_color,noone,"Narrador"]
    ]
}
if (room = rm_april and obj_textbox.textbox = 0 and !instance_exists(obj_button) and !instance_exists(obj_fade) and t4 = 1){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_calourada
}

#endregion
#region Calourada

if(room = rm_calourada and obj_textbox.textbox = 0 and global.escolheu = false){
    instance_create_layer(160,640,"Instances",obj_c_rene)
    instance_create_layer(384,576,"Instances",obj_c_april)
    instance_create_layer(640,608,"Instances",obj_c_bo)
    instance_create_layer(896,640,"Instances",obj_c_jamie)
    instance_create_layer(1184,608,"Instances",obj_c_william)
}
    

if (room = rm_calourada and global.escolheu = true and obj_textbox.textbox = 0){
    instance_create_layer(0,0,"Fade",obj_fade)
    obj_fade.target = rm_fim
}


#endregion
#region Tutorial
if (room = rm_tutorial1 and mouse_check_button_pressed(mb_left)){room_goto(rm_tutorial2)}
if (room = rm_tutorial2 and mouse_check_button_pressed(mb_left)){room_goto(rm_menu)}


#endregion