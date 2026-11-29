return {
  -- MOINHO E RIO | pistas e objetos examináveis disponíveis no Dia 1.
  obj_moinho_rio = {
    text = "A água corre contra a corrente por um instante, como se puxasse algo para baixo.",
    day_available = 1,
    source = "Moinho: examinar a água na margem do rio.",
  },
  obj_moinho_corpo = {
    text = "A madeira do moinho está escurecida pela humidade; há marcas recentes na porta lateral.",
    day_available = 1,
    source = "Moinho: examinar a estrutura do moinho.",
  },
  obj_moinho_roda = {
    text = "A roda range mesmo sem vento. Uma das pás tem fibras presas na madeira.",
    day_available = 1,
    source = "Moinho: examinar a roda junto ao rio.",
  },
  obj_moinho_ponte = {
    text = "A ponte cede no meio. Lama fresca cobre a margem onde alguém escorregou.",
    day_available = 1,
    source = "Moinho: examinar a ponte sobre o rio.",
  },
  obj_moinho_barril = {
    text = "O barril está vazio. A tampa fecha por dentro e abafa quase todo o som.",
    day_available = 1,
    source = "Moinho: examinar o barril usado como esconderijo.",
  },
  obj_moinho_corda = {
    text = "A corda está húmida e tem lama escura entranhada nas fibras.",
    day_available = 1,
    source = "Moinho: examinar o rolo de corda junto à roda.",
  },
  diario_moleiro = {
    text = "O diário regista uma discussão com Aldous e uma mão que empurrou o Moleiro da margem.",
    day_available = 1,
    source = "Moinho: ler o Diário do Moleiro na mesa interior.",
  },
  prova_moleiro = {
    text = "A descrição do diário coincide com as fibras e a lama presas na corda recuperada na margem. Aldous esteve ali.",
    day_available = 1,
    source = "Moinho: cruzar o Diário do Moleiro com a corda recolhida junto à roda.",
  },

  -- CASA DA PARTEIRA | a carta fica acessível no Dia 2.
  obj_parteira_cama = {
    text = "A cama está feita, embora ninguém durma aqui há anos. O lençol foi dobrado com cuidado.",
    day_available = 2,
    source = "Casa da Parteira: examinar a cama.",
  },
  obj_parteira_armario = {
    text = "O armário cheira a ervas secas. Restam frascos vazios e rótulos arrancados.",
    day_available = 2,
    source = "Casa da Parteira: examinar o armário.",
  },
  carta_parteira = {
    text = "A carta prova que a febre já avançava antes de a parteira chegar. A acusação não conta a história inteira.",
    day_available = 2,
    source = "Casa da Parteira: ler a carta guardada na mesa; Nell confirma a sua origem na Praça.",
  },
  obj_parteira_biombo = {
    text = "Atrás do biombo há marcas de mãos pequenas na parede, riscadas à altura de uma criança.",
    day_available = 2,
    source = "Casa da Parteira: examinar o biombo.",
  },
  obj_parteira_ervas = {
    text = "As ervas secas perderam o cheiro. Algumas foram colhidas depois da última geada.",
    day_available = 2,
    source = "Casa da Parteira: examinar a prateleira de ervas.",
  },
  obj_parteira_tabuas = {
    text = "Uma tábua range mais do que as outras. Há espaço vazio por baixo, mas nada resta lá dentro.",
    day_available = 2,
    source = "Casa da Parteira: examinar a tábua solta do chão.",
  },

  -- BORDA DA FLORESTA | Criança e segunda página, disponíveis no Dia 3.
  obj_floresta_arvores = {
    text = "As árvores crescem inclinadas para a vila, como se escutassem o que se diz lá dentro.",
    day_available = 3,
    source = "Floresta: examinar a linha de árvores.",
  },
  obj_floresta_silvas = {
    text = "As silvas guardam um pedaço de tecido infantil, já preso pelos espinhos.",
    day_available = 3,
    source = "Floresta: examinar as silvas junto ao trilho.",
  },
  obj_floresta_tronco = {
    text = "O tronco caiu sobre pegadas antigas. Uma delas é pequena e não volta para a vila.",
    day_available = 3,
    source = "Floresta: examinar o tronco caído.",
  },
  obj_floresta_toco = {
    text = "A madeira do toco tem uma marca feita por uma lâmina pequena. O brinquedo está perto.",
    day_available = 3,
    source = "Floresta: examinar o toco e recolher o brinquedo da Criança.",
  },
  brinquedo_crianca = {
    text = "O brinquedo tem a inicial T gravada por baixo. Tobin ainda guarda essa letra no nome da irmã.",
    day_available = 3,
    source = "Floresta: examinar o brinquedo de madeira encontrado junto ao toco.",
  },
  obj_floresta_pedras = {
    text = "As pedras do trilho formam marcas de passagem. Algumas são pequenas demais para botas adultas.",
    day_available = 3,
    source = "Floresta: examinar as pedras do trilho.",
  },
  obj_floresta_tronco_oco = {
    text = "O tronco oco esconde um embrulho seco, protegido da chuva e dos animais.",
    day_available = 3,
    source = "Floresta: examinar o tronco oco e obter a segunda Página do Pacto.",
  },
  pagina_pacto_2 = {
    text = "A página descreve crianças entregues à floresta quando a fome apertou. Um nome foi raspado.",
    day_available = 3,
    source = "Floresta: recolher e ler a página escondida no tronco oco.",
  },

  -- IGREJA E CEMITÉRIO | martelo, primeira página e terceira prova.
  obj_igreja_lapides = {
    text = "As lápides mais antigas não têm nomes. Só datas e a mesma marca de cinzel.",
    day_available = 4,
    source = "Igreja: examinar as lápides do cemitério.",
  },
  obj_igreja_altar = {
    text = "O altar tem sete marcas circulares. Uma delas está polida por mãos recentes.",
    day_available = 4,
    source = "Igreja: examinar o altar.",
  },
  obj_igreja_nicho = {
    text = "O nicho tem espaço para um livro e uma ferramenta. O pó foi removido há pouco.",
    day_available = 4,
    source = "Igreja: examinar o nicho de pedra.",
  },
  martelo_encontrado = {
    text = "O martelo do Ferreiro estava escondido atrás do altar. O roubo foi deliberado.",
    day_available = 4,
    source = "Igreja: recuperar o martelo escondido no nicho de pedra.",
  },
  obj_igreja_inscricao = {
    text = "A inscrição diz que a vila entregou sete vidas para manter o pacto. O Padre tentou ocultar o registo.",
    day_available = 4,
    source = "Igreja: ler a inscrição na lápide marcada.",
  },
  prova_pacto = {
    text = "O registo do altar confirma que as mortes foram ofertas do pacto, não acidentes isolados.",
    day_available = 4,
    source = "Igreja: comparar a inscrição da lápide com as marcas do altar.",
  },
  obj_igreja_confessionario = {
    text = "O confessionário tem riscos por dentro. Alguém tentou sair depois de fechar a porta.",
    day_available = 4,
    source = "Igreja: examinar o confessionário usado como esconderijo.",
  },
  pagina_pacto_1 = {
    text = "A primeira página descreve a primeira oferta feita para selar o pacto de Hollowmere.",
    day_available = 4,
    source = "Igreja: recolher a página escondida no nicho junto ao altar.",
  },

  -- FERRARIA | objetos de ambiente; nenhuma pista obrigatória depende desta área.
  obj_ferraria_forja = {
    text = "A forja está fria. A cinza foi mexida, mas ninguém acendeu o fogo hoje.",
    day_available = 4,
    source = "Ferraria: examinar a forja apagada.",
  },
  obj_ferraria_bigorna = {
    text = "A bigorna tem um espaço limpo onde o martelo costumava repousar.",
    day_available = 4,
    source = "Ferraria: examinar a bigorna.",
  },
  obj_ferraria_carvao = {
    text = "O carvão está húmido e inútil. Alguém apagou a forja à pressa.",
    day_available = 4,
    source = "Ferraria: examinar o carvão.",
  },
  obj_ferraria_bancada = {
    text = "A bancada está coberta de limalha. Uma marca retangular revela o lugar de uma ferramenta.",
    day_available = 4,
    source = "Ferraria: examinar a bancada de trabalho.",
  },
  obj_ferraria_saco = {
    text = "O saco está vazio por dentro, mas serve para ocultar alguém da rua.",
    day_available = 4,
    source = "Ferraria: examinar o saco usado como esconderijo.",
  },
  obj_ferraria_tenaz = {
    text = "A tenaz está dobrada. A ponta parece ter sido usada para arrancar um prego.",
    day_available = 4,
    source = "Ferraria: examinar a tenaz e a escória.",
  },

  confissao_padre = {
    text = "Elda confessou na Praça que a vila escondeu três verdades: a morte do Moleiro, a inocência da Parteira e as ofertas do pacto.",
    day_available = 5,
    source = "Praça: dizer em voz alta as três provas reunidas, antes da noite do Padre.",
  },

  -- POÇO DO PACTO | nome da Viúva, terceira página e origem do pacto.
  obj_poco_agua = {
    text = "A água não reflete o céu. Reflete apenas quem se aproxima da borda.",
    day_available = 6,
    source = "Poço: examinar a água escura.",
  },
  obj_poco_pedra = {
    text = "A pedra do pacto tem sete sulcos. Um deles ainda conserva o pó de uma inscrição antiga.",
    day_available = 6,
    source = "Poço: examinar a pedra do pacto.",
  },
  nome_marido_viuva = {
    text = "A pedra revela o nome Elias, marido da Viúva, oferecido em lugar da vila.",
    day_available = 6,
    source = "Poço: limpar a inscrição da pedra e ler o nome preservado no sulco.",
  },
  nome_gravado = {
    text = "O nome Elias voltou a ficar legível na pedra. A oferta deixou de ser anónima.",
    day_available = 6,
    source = "Poço: gravar novamente o nome Elias na pedra do pacto, depois de o descobrir.",
  },
  obj_poco_pedestais = {
    text = "Os pedestais estão vazios, à espera de folhas que não deviam sobreviver ao tempo.",
    day_available = 6,
    source = "Poço: examinar os pedestais das páginas.",
  },
  obj_poco_circulo = {
    text = "O círculo ritual tem espaço para sete sombras. Uma oitava marca foi riscada por cima.",
    day_available = 7,
    source = "Poço: examinar o círculo ritual no confronto final.",
  },
  obj_poco_raizes = {
    text = "As raízes apertam a pedra como dedos. Atrás delas há uma cavidade estreita.",
    day_available = 6,
    source = "Poço: examinar as raízes e alcançar a terceira Página do Pacto.",
  },
  pagina_pacto_3 = {
    text = "A última página revela que a família de Elda aceitou pagar o preço do pacto em nome da vila.",
    day_available = 6,
    source = "Poço: recolher a página escondida atrás das raízes, junto ao pedestal.",
  },
  obj_poco_velas = {
    text = "As velas ardem sem consumir cera. Cada chama parece guardar um nome.",
    day_available = 6,
    source = "Poço: examinar as velas do santuário.",
  },
  origem_pacto = {
    text = "O Fundador assinou o pacto e incluiu a família de Elda entre os seus guardiões. A dívida foi herdada.",
    day_available = 7,
    source = "Poço: ler a marca final que só se revela no sétimo dia, no círculo ritual.",
  },

  -- A confissão de Tobin e a lembrança da Criança nascem quando recebe o brinquedo.
  tobin_confissao = {
    text = "Tobin admite que deixou a irmã na floresta durante a fome e nunca regressou para a buscar.",
    day_available = 3,
    source = "Praça: Tobin confessa depois de Elda lhe mostrar e entregar o brinquedo.",
  },
  crianca_lembrada = {
    text = "Tobin aceita o brinquedo e diz o nome da irmã em voz alta. A Criança voltou a ser lembrada.",
    day_available = 3,
    source = "Praça: entregar o brinquedo a Tobin depois de encontrar a inicial T.",
  },
}
