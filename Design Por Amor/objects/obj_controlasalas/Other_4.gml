#region Introdução

if (room = rm_nome){
    global.dialogue = [
        ["Já pensou em conhecer de perto os períodos e movimentos da história do design? mas...bem de perto, cara a cara! ", c_white,noone,"Narrador"],
        ["Então embarque nessa jornada para testar seus conhecimentos...e seu coração~ ", c_white, noone,"Narrador"],
        ["Mas antes... [delay,500]Quem é você?", c_white,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_intro){
    global.dialogue = [
        ["Ah, o início de semestre... uma nova jornada, mas a mesma labuta!",c_white,noone,"Narrador"],
        ["O início das aulas é  um período delicado, mas o que tem sua atenção no momento é um outro desafio... ",c_white,noone,"Narrador"],
        ["A [rainbow]Calourada[/rainbow]! O maior evento do início de semestre, e o melhor de tudo, um dia em que a aula foi cancelada para proveito total dos alunos.",c_white,noone,"Narrador"],
        ["Mas qual o desafio nisso? Pois bem, um dia de folga pede uma saída com amigos, mas seus colegas não estão na vibe de curtição...",c_white,noone,"Narrador"],
        ["Cabe a você então encontrar uma companhia para essa noite especial!",c_white,noone,"Narrador"],
        ["Mas cada coisa tem seu momento, e ainda resta uma semana inteira para decidir seu destino. Que Começem as aulas!",c_white,noone,"Narrador"],
        
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
    
}

if (room = rm_veteranos){
    global.dialogue = [
        ["Ao chegar no campus você se depara com a mais alta classe do design, os veteranos. Vamos ouvir o que eles têm a dizer.",c_white,noone,"Narrador"],
        ["O nome é William, pronomes ele/dele, tenho 24 anos e estou no quinto semestre!",c_white,spr_william,"William"],
        ["Minha dica para a volta às aulas esse ano é que não esqueçam nunca as origens!",c_white,spr_william,"William"],
        ["Toda boa ideia, seja a mão, seja no digital, começa com papel é caneta, o tradicional nunca falha!",c_white,spr_william,"William"],
        ["Caso precisem estou sempre aqui para auxiliar, só não peçam minha ajuda com Illustrator hahaha",c_white,spr_william,"William"],
        ["Podem me chamar de Bo, uso qualquer pronome, tenho 22 anos e estou no terceiro semestre.",c_white,spr_bo,"Bo"],
        ["Minha dica para vocês é lembrar que o design não é só enfeite, a forma segue a função e toda boa escolha tem um porquê.",c_white,spr_bo,"Bo"],
        ["Se precisarem de mim provavelmente vou estar ocupado, mas não custa nada tentar",c_white,spr_bo,"Bo"],
        ["Fala galera nova, me chamo Jamie, pronomes ela/delu, tenho 25 anos e tô no sexto semestre!",c_white,spr_jamie,"Jamie"],
        ["Minha dica pras suas cabecinhas jovens é que o design não precisa e nem deve caber em alguma caixinha, se tentarem forçar isso em vocês, explodam a caixa!!!",c_white,spr_jamie,"Jamie"],
        ["É isso, precisando tamo aí. Caso façam uma revolução, não se esqueçam de mim.",c_white,spr_jamie,"Jamie"],
        ["Bom dia a todes, meu nome é René, me identifico como ela/dela, tenho 23 anos e estou cursando o quarto semestre.",c_white,spr_rene,"René"],
        ["Minha dica para vocês é a de buscarem enxergar o design além de fórmulas prontas e repetições.",c_white,spr_rene,"René"],
        ["Prestem atenção aos mínimos detalhes e ao que está ao seu redor para se inspirarem e criarem peças únicas.",c_white,spr_rene,"René"],
        ["Caso precisem da minha assistência com algo, avaliem se realmente não conseguem resolver sozinhes primeiro, se deve desenvolver autonomia como designer desde cedo.",c_white,spr_rene,"René"],
        ["Olá, hm, meu nome é April, me identifico como elu/delu, tenho 21 anos e estou no terceiro semestre.",c_white,spr_april,"April"],
        ["Uma dica pra dar a vocês? Acho que seria pegar pra aprender os softwares logo no início porque nunca vão aprender tudo o que precisa nas aulas.",c_white,spr_april,"April"],
        ["Então, é, tenham curiosidade e busquem tutoriais e informações.",c_white,spr_april,"April"],
        ["Se quiserem minha ajuda, só façam questão de ser de madrugada.",c_white,spr_april,"April"],
        ["E se querem arquivos crackeados é só mandar mensagem que eu vejo o que posso fazer. [delay,1000]Ã? Não podia falar isso?",c_white,spr_april,"April"],
    ]   
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_mapa){
    global.dialogue = [
        ["Primeira aula do novo semestre! Qual optativa você vai fazer hoje?",c_white,noone,"Narrador"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}
#endregion

#region Aulas
if (room = rm_diagramacao){
    global.diagramacao += 2
    
    global.dialogue = [
        ["Você se atrasa um pouco para a aula e se senta no primeiro lugar vazio que encontra, ansiose para descobrir as maravilhas do mundo da impressão.",c_white,noone,"Narrador"],
        ["Por ter chego tarde você perde 10 de vitalidade por conta do olhar feio do seu professor.",c_white,noone,"Narrador"],
        ["Mas em compensação por ter prestado muitíssima atenção (pelo medo de gerar antipatia com quem vai te avaliar), você ganha [c_red]+2 de diagramação![/color]",c_white,noone,"Narrador"],
        ["Ao seu lado um dos seus veteranos trabalha em um projeto de xilogravura.",c_white,noone,"Narrador"],
        ["Nossa, essa placa deve ter dado um trabalhão...",c_white,spr_william,global.nome],
        ["E vai continuar dando se eu não conseguir me concentrar *suspira*...ah, eu lembro de você da acolhida hoje mais cedo! Bom te ver.",c_white,spr_william,"William"],
        ["Hmmm...sabe, isso pode parecer estranho, mas acho que você pode me ajudar. Estou desde o início da aula com algo na mente, não paro de martelar isso na minha cabeça...",c_white,spr_william,"William"],
        [ $"{global.nome}, eu estava pensando, na época em que os métodos de impressão se resumiam aos que estou usando agora, artesanais",c_white,spr_william,"William"],
        ["O que os impediam de ser considerados realmente design?",c_white,spr_william,"William"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_precisao){
    global.precisao += 2
    
    global.dialogue = [
        ["Você chega na hora e escolhe seu lugar perto da janela, ",c_white,noone,"Narrador"],
        ["observando o movimento no pátio enquanto a turma discute vigorosamente quais cores primárias um quadrado, um triângulo e um círculo deveriam representar",c_white,noone,"Narrador"],
        ["Aparentemente, seu palpite estava certo (Caso tenha esquecido, o quadrado seria vermelho, o círculo azul e o triângulo amarelo.)",c_white,noone,"Narrador"],
        ["Você ganha +2 de precisão!",c_yellow,noone,"Narrador"],
        ["Alguns minutos depois, um dos seus veteranos senta ao seu lado e suspira alto.",c_white,noone,"Narrador"],
        ["Tudo bem aí? Você parece meio... [delay,600]Frustrade?",c_white,spr_bo,global.nome],
        ["Frustrada é pouco! Meu celular atualizou essa noite e virou uma verdadeira afronta!",c_white,spr_bo,"Bo"],
        ["Cada botão com uma cor, cada toque com um som, cada gesto e uma funcionalidade absurda!",c_white,spr_bo,"Bo"],
        ["Sinto muito, mas pelo menos ele ainda funciona... Né?",c_white,spr_bo,global.nome],
        ["Fala sério, se o último diretor da Bauhaus visse uma abominação dessas, o que você acha que ele diria?",c_white,spr_bo,"Bo"]
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_experimentacao){
    global.experimentacao += 2
    
    global.dialogue = [
        ["Você chega no ateliê com sangue nos olhos e a vontade de colocar em prática suas indignações contra o sistema capitalista.",c_white,noone,"Narrador"],
        ["Mas como você é novate, precisa sentar a bunda na cadeira e prestar atenção na aula.",c_white,noone,"Narrador"],
        ["Você ganha -5 de diversão mas aprende muito após ouvir sobre tantos designers inspiradores, e agora você tem ainda mais ideias de como acabar com o capitalismo!",c_white,noone,"Narrador"],
        ["Toma +2 de experimentação, você merece.",c_white,noone,"Narrador"],
        ["Ao final da aula, você ouve alguém te chamar num canto da sala.",c_white,noone,"Narrador"],
        [ $"Ei! {global.nome}! Pode dar um pulinho aqui e me ajudar com umas paradas?",c_white,spr_jamie,"Jamie"],
        ["Claro! O que foi?",c_white,spr_jamie,global.nome],
        ["Então, eu tô usando o meu tempo livre aqui pra trabalhar nas minhas customizações, e já que você é uma mente fresca e cheia de aspirações e sonhos...",c_white,spr_jamie,"Jamie"],
        ["Poderia me dar uma sugestão do que fazer com essa jaqueta?",c_white,spr_jamie,"Jamie"],
        ["Jamie te mostra uma jaqueta simples sem nenhuma estampa ou qualquer artifício chamativo.",c_white,spr_jamie,"Narrador"],
        ["Hora de mostrar como você é uma pessoa cheia de aspirações e sonhos!",c_white,spr_jamie,"Narrador"],
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_estetica){
    global.estetica += 2
    
    if (global.pronome = "Elu/Delu"){
        global.dialogue = [
            ["Você chega atrasade na aula porque se perdeu olhando a arquitetura do prédio, examinando cada entalhe e curva nos materiais.",c_white,noone,"Narrador"],
            ["A professora não te repreende pois aparentemente isso acontece com muitos alunos novos, então você consegue assistir ao restante da aula com tranquilidade e admiração.",c_white,noone,"Narrador"],
            ["+2 de estética para você e por todas as imagens deslumbrantes viajando na sua mente. ",c_white,noone,"Narrador"],
            ["Sua concentração é interrompida com o barulho de unhas batendo raivosamente na mesa ao lado.",c_white,noone,"Narrador"],
            ["Com licença… Está tudo bem?",c_white,spr_rene_chateada,global.nome],
            ["Ah, é você nome, te vi na acolhida hoje de manhã.",c_white,spr_rene_chateada,"René"],
            ["Sendo sincera, nada está bem, é um desastre completo...",c_white,spr_rene_chateada,"René"],
            ["Eu tenho vários esboços de jóias que quero forjar mas são todos ótimos, não consigo decidir qual levar adiante!",c_white,spr_rene_chateada,"René"]
        ]
    }
    if (global.pronome = "Ela/Dela"){
        global.dialogue = [
            ["Você chega atrasada na aula porque se perdeu olhando a arquitetura do prédio, examinando cada entalhe e curva nos materiais.",c_white,noone,"Narrador"],
            ["A professora não te repreende pois aparentemente isso acontece com muitos alunos novos, então você consegue assistir ao restante da aula com tranquilidade e admiração.",c_white,noone,"Narrador"],
            ["+2 de estética para você e por todas as imagens deslumbrantes viajando na sua mente. ",c_white,noone,"Narrador"],
            ["Sua concentração é interrompida com o barulho de unhas batendo raivosamente na mesa ao lado.",c_white,noone,"Narrador"],
            ["Com licença… Está tudo bem?",c_white,spr_rene_chateada,global.nome],
            ["Ah, é você nome, te vi na acolhida hoje de manhã.",c_white,spr_rene_chateada,"René"],
            ["Sendo sincera, nada está bem, é um desastre completo...",c_white,spr_rene_chateada,"René"],
            ["Eu tenho vários esboços de jóias que quero forjar mas são todos ótimos, não consigo decidir qual levar adiante!",c_white,spr_rene_chateada,"René"]
        ]
    }
        if (global.pronome = "Ele/Dele"){
        global.dialogue = [
            ["Você chega atrasado na aula porque se perdeu olhando a arquitetura do prédio, examinando cada entalhe e curva nos materiais.",c_white,noone,"Narrador"],
            ["A professora não te repreende pois aparentemente isso acontece com muitos alunos novos, então você consegue assistir ao restante da aula com tranquilidade e admiração.",c_white,noone,"Narrador"],
            ["+2 de estética para você e por todas as imagens deslumbrantes viajando na sua mente. ",c_white,noone,"Narrador"],
            ["Sua concentração é interrompida com o barulho de unhas batendo raivosamente na mesa ao lado.",c_white,noone,"Narrador"],
            ["Com licença… Está tudo bem?",c_white,spr_rene_chateada,global.nome],
            ["Ah, é você nome, te vi na acolhida hoje de manhã.",c_white,spr_rene_chateada,"René"],
            ["Sendo sincera, nada está bem, é um desastre completo...",c_white,spr_rene_chateada,"René"],
            ["Eu tenho vários esboços de jóias que quero forjar mas são todos ótimos, não consigo decidir qual levar adiante!",c_white,spr_rene_chateada,"René"]
        ]
    }
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}

if (room = rm_software){
    global.software += 2
    
    global.dialogue = [
        ["Você chega na sala no horário e arruma uma mesa mais para o fundo da sala, mas já escuta barulhos incessantes de teclas.",c_white,noone,"Narrador"],
        ["A professora começa a dar os conteúdos do dia, enquanto muitas cabeças continuam abaixadas.",c_white,noone,"Narrador"],
        ["Você perde alguns neurônios aprendendo o básico de Illustrator e Photoshop, mas realiza a tarefa do dia com êxito, diferente de alguns colegas...",c_white,noone,"Narrador"],
        ["Você ganha +5 olhares feios mas +2 de software!",c_white,noone,"Narrador"],
        ["Você está guardando suas coisas quando ouve sendo chamado em meio a um expressivo bocejo.",c_white,spr_april,"Narrador"],
        [ $"{global.nome}... É esse o seu nome, né? Só passando pra saber como tá sendo seu primeiro dia, eu meio que tenho essa obrigação, tipo como veterane e tal.",c_white,spr_april,"Narrador"],
        ["Você responde que está tudo ótimo, mas por algum motivo April continua te encarando, como se quisesse perguntar algo.",c_white,spr_april,"Narrador"],
        ["Você decide quebrar o gelo e lhe questiona se tem algo a dizer.",c_white,spr_april,"Narrador"],
        ["Então... O que você acha dessa cadeira, no geral? Tipo, percepções e tal.",c_white,spr_april,"April"],
    ]
    
    obj_textbox.current_line = 0
    obj_textbox.textbox = 1
}
#endregion