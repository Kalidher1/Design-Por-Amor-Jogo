#region Introdução

if (room = rm_nome){
    global.dialogue = [
        ["Já pensou em conhecer de perto os períodos e movimentos da história do design? Mas... Bem de perto, cara a cara!?", global.def_color,noone,"Narrador"],
        ["Então embarque nessa jornada para testar seus conhecimentos... E seu coração~", global.def_color, noone,"Narrador"],
        ["Mas antes... [delay,500]Quem é você?", global.def_color,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_intro){
    global.dialogue = [
        ["Ah, o início de semestre... Uma nova jornada, mas a mesma labuta!",global.def_color,noone,"Narrador"],
        ["O início das aulas é  um período delicado, mas o que tem sua atenção no momento é um outro desafio... ",global.def_color,noone,"Narrador"],
        ["A [rainbow]Calourada[/rainbow]! O maior evento do início de semestre, e o melhor de tudo, um dia em que a aula foi cancelada para proveito total dos alunos.",global.def_color,noone,"Narrador"],
        ["Mas qual o desafio nisso? Pois bem, um dia de folga pede uma saída com amigos, mas seus colegas não estão na vibe de curtição...",global.def_color,noone,"Narrador"],
        ["Cabe a você então encontrar uma companhia para essa noite especial!",global.def_color,noone,"Narrador"],
        ["Mas cada coisa tem seu momento, e ainda resta uma semana inteira para decidir seu destino. Que comecem as aulas!",global.def_color,noone,"Narrador"],
        
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
    
}

if (room = rm_veteranos){
    global.dialogue = [
        ["Ao chegar no campus você se depara com a mais alta classe do design, os veteranos. Vamos ouvir o que eles têm a dizer.",global.def_color,noone,"Narrador"],
        // William
        ["O nome é William, pronomes ele/dele, tenho 24 anos e estou no quinto semestre!",global.def_color,spr_william,"William"],
        ["Minha dica para a volta às aulas esse ano é que não esqueçam nunca as origens! Toda boa ideia, seja a mão, seja no digital, começa com papel e caneta, o tradicional nunca falha!",global.def_color,spr_william,"William"],
        ["Caso precisem estou sempre aqui para auxiliar, só não peçam minha ajuda com Illustrator, hahaha",global.def_color,spr_william,"William"],
        // Bo
        ["Podem me chamar de Bo, uso qualquer pronome, tenho 22 anos e estou no terceiro semestre.",global.def_color,spr_bo,"Bo"],
        ["Minha dica para vocês é lembrar que o design não é só enfeite, a forma segue a função e toda boa escolha tem um porquê.",global.def_color,spr_bo,"Bo"],
        ["Se precisarem de mim provavelmente vou estar ocupado, mas não custa nada tentar",global.def_color,spr_bo,"Bo"],
        // Jamie
        ["Fala galera nova, me chamo Jamie, pronomes ela/delu, tenho 25 anos e tô no sexto semestre!",global.def_color,spr_jamie,"Jamie"],
        ["Minha dica pras suas cabecinhas jovens é que o design não precisa e nem deve caber em alguma caixinha, se tentarem forçar isso em vocês, explodam a caixa!!!",global.def_color,spr_jamie,"Jamie"],
        ["É isso, precisando tamo aí. Caso façam uma revolução, não se esqueçam de mim.",global.def_color,spr_jamie,"Jamie"],
        // René
        ["Bom dia a todes, meu nome é René, me identifico como ela/dela, tenho 23 anos e estou cursando o quarto semestre.",global.def_color,spr_rene,"René"],
        ["Minha dica para vocês é a de buscarem enxergar o design além de fórmulas prontas e repetições.",global.def_color,spr_rene,"René"],
        ["Prestem atenção aos mínimos detalhes e ao que está ao seu redor para se inspirarem e criarem peças únicas.",global.def_color,spr_rene,"René"],
        ["Caso precisem da minha assistência com algo, avaliem se realmente não conseguem resolver sozinhes primeiro, se deve desenvolver autonomia como designer desde cedo.",global.def_color,spr_rene,"René"],
        //April
        ["Olá, hm, meu nome é April, me identifico como elu/delu, tenho 21 anos e estou no terceiro semestre.",global.def_color,spr_april,"April"],
        ["Uma dica pra dar a vocês? Acho que seria pegar pra aprender os softwares logo no início porque nunca vão aprender tudo o que precisa nas aulas.",global.def_color,spr_april,"April"],
        ["Então, é, tenham curiosidade e busquem tutoriais e informações.",global.def_color,spr_april,"April"],
        ["Se quiserem minha ajuda, só façam questão de ser de madrugada.",global.def_color,spr_april,"April"],
        ["E se querem arquivos crackeados é só mandar mensagem que eu vejo o que posso fazer. [delay,700]Ã? Não podia falar isso?",global.def_color,spr_april,"April"],
    ]   
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_mapa){
    global.dialogue = [
        ["Primeira aula do novo semestre! Qual optativa você vai fazer hoje?",global.def_color,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}
#endregion
#region Aulas
if (room = rm_diagramacao){
    global.diagramacao += 2
    show_debug_message(instance_number(obj_fade))
    global.dialogue = [
        ["Você se atrasa um pouco para a aula e se senta no primeiro lugar vazio que encontra, ansiose para descobrir as maravilhas do mundo da impressão.",global.def_color,noone,"Narrador"],
        ["Por ter chego tarde você perde -10 de vitalidade por conta do olhar feio do seu professor.",global.def_color,noone,"Narrador"],
        ["Mas em compensação por ter prestado muitíssima atenção (pelo medo de gerar antipatia com quem vai te avaliar), você ganha [c_red]+2 de diagramação![/color]",global.def_color,noone,"Narrador"],
        ["Ao seu lado um dos seus veteranos trabalha em um projeto de xilogravura.",global.def_color,noone,"Narrador"],
        ["Nossa, essa placa deve ter dado um trabalhão...",global.def_color,spr_william,global.nome],
        ["E vai continuar dando se eu não conseguir me concentrar *suspira*...ah, eu lembro de você da acolhida hoje mais cedo! Bom te ver.",global.def_color,spr_william,"William"],
        ["Hmmm...sabe, isso pode parecer estranho, mas acho que você pode me ajudar. Estou desde o início da aula com algo na mente, não paro de martelar isso na minha cabeça...",global.def_color,spr_william,"William"],
        [ $"{global.nome}, eu estava pensando, na época em que os métodos de impressão se resumiam aos que estou usando agora, artesanais...",global.def_color,spr_william,"William"],
        ["O que os impediam de serem considerados realmente design?",global.def_color,spr_william,"William"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_precisao){
    global.precisao += 2
    
    global.dialogue = [
        ["Você chega na hora e escolhe seu lugar perto da janela, ",global.def_color,noone,"Narrador"],
        ["observando o movimento no pátio enquanto a turma discute vigorosamente quais cores primárias um quadrado, um triângulo e um círculo deveriam representar",global.def_color,noone,"Narrador"],
        ["Aparentemente, seu palpite estava certo (Caso tenha esquecido, o quadrado seria vermelho, o círculo azul e o triângulo amarelo.)",global.def_color,noone,"Narrador"],
        ["+2 de precisão!",#FFd402,noone,"Narrador"],
        ["Alguns minutos depois, um dos seus veteranos senta ao seu lado e suspira alto.",global.def_color,noone,"Narrador"],
        ["Tudo bem aí? Você parece meio... [delay,600]Frustrade?",global.def_color,spr_bo,global.nome],
        ["Frustrada é pouco! Meu celular atualizou essa noite e virou uma verdadeira afronta!",global.def_color,spr_bo,"Bo"],
        ["Cada botão com uma cor, cada toque com um som, cada gesto e uma funcionalidade absurda!",global.def_color,spr_bo,"Bo"],
        ["Sinto muito, mas pelo menos ele ainda funciona... Né?",global.def_color,spr_bo,global.nome],
        ["Fala sério, se o último diretor da Bauhaus visse uma abominação dessas, o que você acha que ele diria?",global.def_color,spr_bo,"Bo"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_experimentacao){
    global.experimentacao += 2
    
    global.dialogue = [
        ["Você chega no ateliê com sangue nos olhos e a vontade de colocar em prática suas indignações contra o sistema capitalista.",global.def_color,noone,"Narrador"],
        ["Mas como você é novate, precisa sentar a bunda na cadeira e prestar atenção na aula.",global.def_color,noone,"Narrador"],
        ["Você ganha -5 de diversão mas aprende muito após ouvir sobre tantos designers inspiradores, e agora você tem ainda mais ideias de como acabar com o capitalismo!",global.def_color,noone,"Narrador"],
        ["Toma +2 de experimentação, você merece.",#FF006b,noone,"Narrador"],
        ["Ao final da aula, você ouve alguém te chamar num canto da sala.",global.def_color,noone,"Narrador"],
        [ $"Ei! {global.nome}! Pode dar um pulinho aqui e me ajudar com umas paradas?",global.def_color,spr_jamie,"Jamie"],
        ["Claro! O que foi?",global.def_color,spr_jamie,global.nome],
        ["Então, eu tô usando o meu tempo livre aqui pra trabalhar nas minhas customizações, e já que você é uma mente fresca e cheia de aspirações e sonhos...",global.def_color,spr_jamie,"Jamie"],
        ["Poderia me dar uma sugestão do que fazer com essa jaqueta?",global.def_color,spr_jamie,"Jamie"],
        ["Jamie te mostra uma jaqueta simples sem nenhuma estampa ou qualquer artifício chamativo.",global.def_color,spr_jamie,"Narrador"],
        ["Hora de mostrar como você é uma pessoa cheia de aspirações e sonhos!",global.def_color,spr_jamie,"Narrador"],
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_estetica){
    global.estetica += 2
    
    if (global.pronome = "Elu/Delu"){
        global.dialogue = [
            ["Você chega atrasade na aula porque se perdeu olhando a arquitetura do prédio, examinando cada entalhe e curva nos materiais.",global.def_color,noone,"Narrador"],
            ["A professora não te repreende pois aparentemente isso acontece com muitos alunos novos, então você consegue assistir ao restante da aula com tranquilidade e admiração.",global.def_color,noone,"Narrador"],
            ["+2 de estética para você e por todas as imagens deslumbrantes viajando na sua mente. ",#93C353,noone,"Narrador"],
            ["Sua concentração é interrompida com o barulho de unhas batendo raivosamente na mesa ao lado.",global.def_color,noone,"Narrador"],
            ["Com licença... Está tudo bem?",global.def_color,spr_rene_chateada,global.nome],
            [ $"Ah, é você {global.nome}, te vi na acolhida hoje de manhã.",global.def_color,spr_rene_chateada,"René"],
            ["Sendo sincera, nada está bem, é um desastre completo...",global.def_color,spr_rene_chateada,"René"],
            ["Eu tenho vários esboços de jóias que quero forjar mas são todos ótimos, não consigo decidir qual levar adiante!",global.def_color,spr_rene_chateada,"René"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        global.dialogue = [
            ["Você chega atrasada na aula porque se perdeu olhando a arquitetura do prédio, examinando cada entalhe e curva nos materiais.",global.def_color,noone,"Narrador"],
            ["A professora não te repreende pois aparentemente isso acontece com muitos alunos novos, então você consegue assistir ao restante da aula com tranquilidade e admiração.",global.def_color,noone,"Narrador"],
            ["+2 de estética para você e por todas as imagens deslumbrantes viajando na sua mente. ",global.def_color,noone,"Narrador"],
            ["Sua concentração é interrompida com o barulho de unhas batendo raivosamente na mesa ao lado.",global.def_color,noone,"Narrador"],
            ["Com licença... Está tudo bem?",global.def_color,spr_rene_chateada,global.nome],
            [ $"Ah, é você {global.nome}, te vi na acolhida hoje de manhã.",global.def_color,spr_rene_chateada,"René"],
            ["Sendo sincera, nada está bem, é um desastre completo...",global.def_color,spr_rene_chateada,"René"],
            ["Eu tenho vários esboços de jóias que quero forjar mas são todos ótimos, não consigo decidir qual levar adiante!",global.def_color,spr_rene_chateada,"René"]
        ]
    }
        if (global.pronome = "Ele/Dele"){
        global.dialogue = [
            ["Você chega atrasado na aula porque se perdeu olhando a arquitetura do prédio, examinando cada entalhe e curva nos materiais.",global.def_color,noone,"Narrador"],
            ["A professora não te repreende pois aparentemente isso acontece com muitos alunos novos, então você consegue assistir ao restante da aula com tranquilidade e admiração.",global.def_color,noone,"Narrador"],
            ["+2 de estética para você e por todas as imagens deslumbrantes viajando na sua mente. ",global.def_color,noone,"Narrador"],
            ["Sua concentração é interrompida com o barulho de unhas batendo raivosamente na mesa ao lado.",global.def_color,noone,"Narrador"],
            ["Com licença... Está tudo bem?",global.def_color,spr_rene_chateada,global.nome],
            [ $"Ah, é você {global.nome}, te vi na acolhida hoje de manhã.",global.def_color,spr_rene_chateada,"René"],
            ["Sendo sincera, nada está bem, é um desastre completo...",global.def_color,spr_rene_chateada,"René"],
            ["Eu tenho vários esboços de jóias que quero forjar mas são todos ótimos, não consigo decidir qual levar adiante!",global.def_color,spr_rene_chateada,"René"]
        ]
    }
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_software){
    global.software += 2
    
    global.dialogue = [
        ["Você chega na sala no horário e arruma uma mesa mais para o fundo da sala, mas já escuta barulhos incessantes de teclas.",global.def_color,noone,"Narrador"],
        ["A professora começa a dar os conteúdos do dia, enquanto muitas cabeças continuam abaixadas.",global.def_color,noone,"Narrador"],
        ["Você perde alguns neurônios aprendendo o básico de Illustrator e Photoshop, mas realiza a tarefa do dia com êxito, diferente de alguns colegas...",global.def_color,noone,"Narrador"],
        ["Você ganha +5 olhares feios mas +2 de software!",#5b95b3,noone,"Narrador"],
        ["Você está guardando suas coisas quando ouve sendo chamado em meio a um expressivo bocejo.",global.def_color,spr_april,"Narrador"],
        [ $"{global.nome}... É esse o seu nome, né? Só passando pra saber como tá sendo seu primeiro dia, eu meio que tenho essa obrigação, tipo como veterane e tal.",global.def_color,spr_april,"Narrador"],
        ["Você responde que está tudo ótimo, mas por algum motivo April continua te encarando, como se quisesse perguntar algo.",global.def_color,spr_april,"Narrador"],
        ["Você decide quebrar o gelo e lhe questiona se tem algo a dizer.",global.def_color,spr_april,"Narrador"],
        ["Então... O que você acha dessa cadeira, no geral? Tipo, percepções e tal.",global.def_color,spr_april,"April"],
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}
#endregion
#region Aohmossçar
if (room = rm_cantina){
    global.dialogue = [
        ["Finalmente chega uma das horas mais esperadas, o almoço! Porém parece que as mesas estão meio ocupadas, com quem você vai sentar?",global.def_color,noone,"Narrador"],
        ["Talvez essa seja uma oportunidade de conhecer melhor seus veteranos fora da sala de aula.",global.def_color,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}
if (room = rm_william){
    global.dialogue = [
        ["Você pega seu lanche do bar do Zé e se senta junto com um dos seus veteranos... William era o nome dele?",global.def_color,noone,"Narrador"],
        ["Ele parece estar meio abismado com algo, talvez uma ajuda seja bem vinda.",global.def_color,noone,"Narrador"],
        ["Não faz sentido, as risadinhas, os gestos, o que isso quer dizer?...",global.def_color,spr_william,"William"],
        ["Tudo bem aí, cara? Você parece meio encucado com alguma coisa... Precisa de ajuda?",global.def_color,spr_william,global.nome],
        [ $"Oi, {global.nome}! Acho que você pode me ajudar com uma coisa, mas pode parecer meio... Estranho.",global.def_color,spr_william,"William"],
        ["Você pode me dizer o que significa... 67?",global.def_color,spr_william,"William"],
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_bo){
    global.dialogue = [
        ["Você pega seu lanche do bar do Zé e se senta junto com ume de seus veteranos... Bo era o nome delu?",global.def_color,noone,"Narrador"],
        ["Ela tem um olhar focado e um caderno na mão... Seria muita falta de educação perguntar o que elu está fazendo...?",global.def_color,noone,"Narrador"],
        ["Hmm... Falta alguma coisa... Você, talvez eu tenha que me render a opinião alheia, infelizmente.",global.def_color,spr_bo,"Bo"],
        ["Estou desenhando uma saia para um projeto de uma das minhas optativas, mas sinto que tem algo que preciso adicionar para deixá-la verdadeiramente perfeita, o que acha?",global.def_color,spr_bo,"Bo"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_jamie){
    global.dialogue = [ 
        ["Você pega seu lanche do bar do Zé e se senta junto com uma de suas veteranas... Jamie era o nome dela?",global.def_color,noone,"Narrador"],
        ["De qualquer forma ela parece um tanto emburrada e está resmungando sozinha, você decide perguntar o que está acontecendo.",global.def_color,noone,"Narrador"],
        [ $"Aiai, {global.nome}, sabe, tem esse concurso de design experimental que eu inscrevi um trabalho meu...",global.def_color,spr_jamie,"Jamie"],
        ["Mas me deram a notícia de que ele foi retirado da competição por ser político demais! Eu tô furiosa! Você também não acha isso absurdo?",global.def_color,spr_jamie_chateada,"Jamie"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_rene){
    global.dialogue = [
        ["Você pega seu lanche do bar do Zé e se senta junto com uma de suas veteranas... René era o nome dela?",global.def_color,noone,"Narrador"],
        ["Julgando pela expressão pensativa em seu rosto, parece que ela precisa de uma opinião, você questiona o que está havendo.",global.def_color,noone,"Narrador"],
        ["Ah, não é nada de mais, apenas estou procurando inspirações para minha próxima henna, mas estou vendo que a tecnologia não me serve pra nada e terei que dar um jeito eu mesma.",global.def_color,spr_rene,"René"],
        ["Rápido! Dê uma opinião que a faça te achar um expert em henna!",global.def_color,spr_rene,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_april){
    global.dialogue = [
        ["Você pega seu lanche do bar do Zé e se senta junto com ume de sues veteranes... April era o nome delu?",global.def_color,noone,"Narrador"],
        ["Você o vê atualizando algum app do notebook ansiosamente a cada 5 segundos, curiose, você pergunta o que está havendo.",global.def_color,noone,"Narrador"],
        ["Bom, já que quer saber, e acho que se eu não responder você vai ficar fuçando do mesmo jeito...",global.def_color,spr_april,"April"],
        ["Eu tô esperando a Steam atualizar porque alguns jogos que estão na minha lista há eras vão entrar em promoção. Falando nisso, que tipo de jogo você curte?",global.def_color,spr_april,"April"],
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}
#endregion
#region Calourada
if (room = rm_calourada){
    global.dialogue = [
        ["E como ocorre em toda a primeira semana de aula, os dias pareceram passar voando, ",global.def_color,noone,"Narrador"],
        ["mesmo que nesse caso seja porque essa é apenas uma demonstração do jogo e os próximos dias existiram apenas na sua imaginação.",global.def_color,noone,"Narrador"],
        ["Mas tirando esse pequeno detalhe, enfim, a grande data esperada chegou! Quem você corajosamente convidará para desfrutar da sua primeira (e provavelmente última) calourada? ",global.def_color,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1    
}

#endregion