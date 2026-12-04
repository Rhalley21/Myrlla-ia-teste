/* =====================================================================
   CONFIGURAÇÃO DO SITE — edite só este arquivo
   ===================================================================== */
window.SITE_CONFIG = {

  /* 1) AGENDA ONLINE
     Todos os botões de agendar do site levam para este endereço. */
  agendaUrl: 'https://rhalley21.github.io/agenda-myrlla/',

  /* 2) WHATSAPP (só números, com 55 + DDD) */
  whatsapp: '5589999270458',

  /* 3) TABELA DE VALORES (reserva)
     Com a agenda ligada, a tabela do site usa os serviços e preços cadastrados
     no Painel da Myrlla. Esta lista só aparece se a agenda
     não responder.
     Para ocultar a duração de um serviço, deixe duracao: ''
     Para adicionar uma descrição curta, preencha desc: '...' */
  servicos: [
    { categoria: 'Alongamentos', itens: [
      { nome: 'Alongamento em gel',              desc: '', preco: 'R$ 100', duracao: '1h30' },
      { nome: 'Alongamento em acrigel',          desc: '', preco: 'R$ 120', duracao: '1h30' },
      { nome: 'Alongamento em fiber tips',       desc: '', preco: 'R$ 130', duracao: '2h' },
      { nome: 'Alongamento em fibra de vidro',   desc: '', preco: 'R$ 150', duracao: '2h' },
      { nome: 'Manutenção de alongamentos',      desc: '', preco: 'R$ 90',  duracao: '1h20' },
      { nome: 'Alongamento nos pés',             desc: '', preco: 'R$ 120', duracao: '' },
      { nome: 'Alongamento dedões dos pés',      desc: '', preco: 'R$ 30',  duracao: '' }
    ]},
    { categoria: 'Unhas em gel', itens: [
      { nome: 'Banho em gel',                    desc: '', preco: 'R$ 80', duracao: '1h10' },
      { nome: 'Blindagem',                       desc: '', preco: 'R$ 70', duracao: '1h' },
      { nome: 'Esmaltação em gel nas mãos',      desc: '', preco: 'R$ 50', duracao: '1h' },
      { nome: 'Esmaltação em gel nos pés',       desc: '', preco: 'R$ 50', duracao: '' },
      { nome: 'Postiça em gel',                  desc: '', preco: 'R$ 60', duracao: '1h' },
      { nome: 'Manutenção postiça em gel',       desc: '', preco: 'R$ 40', duracao: '1h' },
      { nome: 'Postiça realista',                desc: '', preco: 'R$ 40', duracao: '1h' },
      { nome: 'Remoção de procedimentos',        desc: '', preco: 'R$ 30', duracao: '30min' }
    ]},
    { categoria: 'Mãos e pés', itens: [
      { nome: 'Manicure',                        desc: '', preco: 'R$ 25', duracao: '40min' },
      { nome: 'Pedicure',                        desc: '', preco: 'R$ 25', duracao: '40min' }
    ]},
    { categoria: 'Nail art', itens: [
      { nome: 'Unhas em 3D',                     desc: '', preco: 'R$ 15', duracao: '20min' },
      { nome: 'Unhas encapsuladas',              desc: '', preco: 'R$ 10', duracao: '20min' }
    ]},
    { categoria: 'Maquiagem', itens: [
      { nome: 'Maquiagem beauty',                desc: '', preco: 'R$ 60',  duracao: '1h' },
      { nome: 'Maquiagem social',                desc: '', preco: 'R$ 80',  duracao: '1h' },
      { nome: 'Maquiagem profissional',          desc: '', preco: 'R$ 100', duracao: '1h30' }
    ]},
    { categoria: 'Sobrancelhas', itens: [
      { nome: 'Design de sobrancelhas',          desc: '', preco: 'R$ 20', duracao: '20min' }
    ]}
  ]
};

/* Banco de dados da agenda (Supabase) — usado só para mostrar no site
   os serviços e preços cadastrados no Painel da Myrlla. */
window.MYRLLA_CONFIG = {
  SUPABASE_URL: "https://vkvhtfnvrrhtdpwnuedf.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_kVaByQuUEsn7zQsx8LSM6w_X3DLrLMX"
};
