return {
  aldous = {
    first = {
      { speaker = "Aldous", text = "O rio não devolve os mortos." },
      { speaker = "Elda", text = "O Moleiro não caiu sozinho." },
      { speaker = "Aldous", text = "A água empurra qualquer homem." },
    },
    ["repeat"] = {
      { speaker = "Aldous", text = "Outra vez o afogado?" },
      { speaker = "Aldous", text = "A memória também sabe mentir." },
    },
    after_clue_diario = {
      { speaker = "Aldous", text = "Leste o diário. Devia ficar fechado." },
      { speaker = "Elda", text = "Ele escreveu sobre uma corda." },
      { speaker = "Aldous", text = "Então sabes o que procurar." },
    },
  },

  moleiro = {
    knock = {
      { speaker = "O Moleiro", text = "O rio bate à tua porta, Elda." },
      { speaker = "O Moleiro", text = "Quem me empurrou ainda respira." },
    },
    correct = {
      { speaker = "O Moleiro", text = "A corda e o diário não mentem." },
      { speaker = "O Moleiro", text = "Aldous empurrou-me para o fundo." },
      { speaker = "O Moleiro", text = "A verdade soltou-me da água." },
    },
    wrong = {
      { speaker = "O Moleiro", text = "Essa não é a mão que me empurrou." },
      { speaker = "O Moleiro", text = "Uma vela apaga-se. A dívida fica." },
    },
  },

  nell = {
    first = {
      { speaker = "Nell", text = "A vila precisava de uma culpada." },
      { speaker = "Elda", text = "E a Parteira serviu-lhes." },
      { speaker = "Nell", text = "A casa vazia guarda uma verdade que ninguém quis ouvir." },
    },
    ["repeat"] = {
      { speaker = "Nell", text = "Ainda ouço a porta a fechar-se." },
      { speaker = "Nell", text = "Aquela casa ainda guarda o que a vila calou." },
    },
    after_clue_carta_parteira = {
      { speaker = "Nell", text = "A febre chegou antes dela." },
      { speaker = "Nell", text = "A carta devia ter limpado o nome." },
      { speaker = "Elda", text = "Mas a vila escolheu esquecer." },
    },
  },

  tobin = {
    first = {
      { speaker = "Tobin", text = "A minha irmã gostava de madeira." },
      { speaker = "Elda", text = "Ainda te lembras dela?" },
      { speaker = "Tobin", text = "Lembro-me do que não fiz." },
    },
    ["repeat"] = {
      { speaker = "Tobin", text = "A floresta não devolve ninguém." },
      { speaker = "Tobin", text = "Não me peças para esquecer." },
    },
    after_clue_brinquedo_crianca = {
      { speaker = "Tobin", text = "Fui eu que a deixei na mata." },
      { speaker = "Tobin", text = "A fome não me absolve." },
      { speaker = "Elda", text = "A lembrança fica. O brinquedo já seguiu." },
      { speaker = "Tobin", text = "Lembro-me de ti, minha irmã." },
    },
  },

  parteira = {
    knock = {
      { speaker = "A Parteira", text = "Chamaram-me culpada antes de ouvir." },
      { speaker = "A Parteira", text = "A minha porta fechou-se para sempre." },
    },
    correct = {
      { speaker = "A Parteira", text = "A carta diz quando a febre começou." },
      { speaker = "A Parteira", text = "Cheguei tarde. Não causei a morte." },
      { speaker = "A Parteira", text = "O meu nome pode descansar." },
    },
    wrong = {
      { speaker = "A Parteira", text = "Ainda repetes a mentira da vila." },
      { speaker = "A Parteira", text = "Uma vela apaga-se. A culpa fica." },
    },
  },

  crianca = {
    knock = {
      { speaker = "A Criança", text = "Ninguém guardou o meu nome." },
      { speaker = "A Criança", text = "A mata ficou maior que a vila." },
    },
    correct = {
      { speaker = "A Criança", text = "Tobin recebeu o meu brinquedo." },
      { speaker = "A Criança", text = "Alguém voltou a lembrar-se de mim." },
    },
    wrong = {
      { speaker = "A Criança", text = "Não basta dizer que me viste." },
      { speaker = "A Criança", text = "Uma vela apaga-se. O meu nome some." },
    },
  },

  ferreiro = {
    knock = {
      { speaker = "O Ferreiro", text = "Roubaram-me até o som do fogo." },
      { speaker = "O Ferreiro", text = "Devolve o que saiu da minha mão." },
    },
    correct = {
      { speaker = "O Ferreiro", text = "Reconheço cada marca no cabo." },
      { speaker = "O Ferreiro", text = "O martelo voltou ao seu dono." },
    },
    wrong = {
      { speaker = "O Ferreiro", text = "Esse ferro não é o meu." },
      { speaker = "O Ferreiro", text = "Uma vela apaga-se. A dívida aquece." },
    },
  },

  padre = {
    knock = {
      { speaker = "O Padre", text = "Três provas. Uma voz. Nenhuma fuga." },
      { speaker = "O Padre", text = "Confessa na praça o que a vila fez." },
      { speaker = "O Padre", text = "Junto ao poço da Praça, diante de todos." },
    },
    correct = {
      { speaker = "O Padre", text = "O rio, a carta e o altar falaram." },
      { speaker = "O Padre", text = "Disseste a verdade em voz alta." },
      { speaker = "O Padre", text = "O segredo já não me prende." },
    },
    wrong = {
      { speaker = "O Padre", text = "Falta uma prova na tua confissão." },
      { speaker = "O Padre", text = "Uma vela apaga-se. O segredo fica." },
    },
  },

  viuva = {
    knock = {
      { speaker = "A Viúva", text = "Deram o meu marido ao poço." },
      { speaker = "A Viúva", text = "Nem o nome deixaram na pedra." },
    },
    correct = {
      { speaker = "A Viúva", text = "Elias. O nome voltou à pedra." },
      { speaker = "A Viúva", text = "Agora a vila sabe quem perdeu." },
    },
    wrong = {
      { speaker = "A Viúva", text = "Esse não é o nome dele." },
      { speaker = "A Viúva", text = "Uma vela apaga-se. O poço espera." },
    },
  },

  fundador = {
    knock = {
      { speaker = "O Fundador", text = "A tua casa nasceu da minha dívida." },
      { speaker = "O Fundador", text = "Vem ao poço ver o preço." },
    },
    correct = {
      { speaker = "O Fundador", text = "Agora conheces o primeiro nome." },
      { speaker = "O Fundador", text = "Paga, foge ou quebra o pacto." },
      { speaker = "O Fundador", text = "A escolha também será tua culpa." },
    },
    wrong = {
      { speaker = "O Fundador", text = "Ainda não leste a origem." },
      { speaker = "O Fundador", text = "Uma vela apaga-se. A dívida vive." },
    },
    final_pay = {
      { speaker = "O Fundador", text = "Pagaste cada dívida. Os corvos podem partir." },
      { speaker = "O Fundador", text = "Mas Hollowmere não sobrevive ao preço que cobrou." },
      { speaker = "O Fundador", text = "O silêncio será a última testemunha." },
    },
    final_flee = {
      { speaker = "O Fundador", text = "A estrada abre-se, mas não te oferece liberdade." },
      { speaker = "O Fundador", text = "Levas a dívida no teu nome." },
      { speaker = "O Fundador", text = "Hollowmere seguirá onde fores." },
    },
    final_break = {
      { speaker = "O Fundador", text = "As páginas não te protegem daquilo que acordam." },
      { speaker = "O Fundador", text = "Queima o pacto, e a última dívida terá asas." },
      { speaker = "O Fundador", text = "O oitavo corvo usará a tua voz." },
    },
  },
}
