-- Interacoes por mapa e por caractere do tile. (O ChatGPT nao mexe neste ficheiro.)
-- clue   = examinar: regista a pista (texto em data/clues.lua)
-- item   = apanhar: regista o item (data/items.lua) e a pista associada
-- stages = varias pistas em sequencia no mesmo objeto
-- day    = dia minimo (por omissao: day_available da pista)
return {
  moinho = {
    ["~"] = { clue = "obj_moinho_rio" },
    M = { clue = "obj_moinho_corpo" },
    w = { clue = "obj_moinho_roda" },
    b = { clue = "obj_moinho_ponte" },
    h = { clue = "obj_moinho_barril" },
    r = { item = "corda", clue = "obj_moinho_corda" },
    d = { item = "diario_moleiro", clue = "diario_moleiro" },
  },
  parteira = {
    B = { clue = "obj_parteira_cama" },
    C = { clue = "obj_parteira_armario" },
    l = { item = "carta_parteira", clue = "carta_parteira" },
    S = { clue = "obj_parteira_biombo" },
    H = { clue = "obj_parteira_ervas" },
    f = { clue = "obj_parteira_tabuas" },
  },
  floresta = {
    T = { clue = "obj_floresta_arvores" },
    b = { clue = "obj_floresta_silvas" },
    L = { clue = "obj_floresta_tronco" },
    s = { clue = "obj_floresta_toco" },
    t = { item = "brinquedo_crianca", clue = "brinquedo_crianca" },
    h = { item = "pagina_pacto_2", clue = "obj_floresta_tronco_oco", day = 3 },
    p = { clue = "obj_floresta_pedras" },
  },
  igreja = {
    G = { clue = "obj_igreja_lapides" },
    A = { clue = "obj_igreja_altar" },
    N = { item = "pagina_pacto_1", clue = "obj_igreja_nicho", day = 4 },
    m = { item = "martelo", clue = "martelo_encontrado" },
    o = { clue = "obj_igreja_inscricao" },
    s = { clue = "obj_igreja_confessionario" },
  },
  ferraria = {
    F = { clue = "obj_ferraria_forja" },
    A = { clue = "obj_ferraria_bigorna" },
    C = { clue = "obj_ferraria_carvao" },
    o = { clue = "obj_ferraria_bancada" },
    h = { clue = "obj_ferraria_saco" },
    t = { clue = "obj_ferraria_tenaz" },
  },
  poco = {
    ["~"] = { clue = "obj_poco_agua" },
    S = { stages = { "obj_poco_pedra", "nome_marido_viuva", "nome_gravado" } },
    p = { clue = "obj_poco_pedestais" },
    R = { stages = { "obj_poco_circulo", "origem_pacto" } },
    r = { item = "pagina_pacto_3", clue = "obj_poco_raizes", day = 6 },
    c = { clue = "obj_poco_velas" },
  },
  praca = {
    -- o poco da Praca e o sitio da confissao do Padre (dia 5)
    W = { special = "confissao" },
  },
}
