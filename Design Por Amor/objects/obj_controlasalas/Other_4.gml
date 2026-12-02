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
        ["Mas cada coisa tem seu momento, e ainda resta uma semana inteira para decidir seu destino. Que Começem as aulas!",c_white,noone,"Narrador"]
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

if (room = rm_diagramacao){
    global.dialogue = [
        ["Você se atrasa um pouco para a aula e se senta no primeiro lugar vazio que encontra, ansiose para descobrir as maravilhas do mundo da impressão.",c_white,noone,"Narrador"],
        ["Por ter chego tarde você perde 10 de vitalidade por conta do olhar feio do seu professor, mas em compensação por ter prestado muitíssima atenção.",c_white,noone,"Narrador"],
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