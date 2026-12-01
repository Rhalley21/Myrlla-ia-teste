/* =====================================================================
   CONFIGURAÇÃO DO SITE — edite só este arquivo
   ===================================================================== */
window.SITE_CONFIG = {

  /* 1) AGENDA ONLINE
     Cole aqui o link da "Agenda de horários" do Google Agenda
     (pode colar o link OU o código <iframe> inteiro que o Google gera).
       Calendly ............ https://calendly.com/seu-usuario
       Google Agenda ....... https://calendar.google.com/calendar/appointments/schedules/XXXX?gv=true
     Enquanto estiver vazio (''), o site mostra um formulário que envia o pedido
     de horário pelo WhatsApp. */
  bookingUrl: '',

  /* 2) WHATSAPP (só números, com 55 + DDD) */
  whatsapp: '5589999270458',

  /* 3) TABELA DE VALORES
     ⚠️ VALORES DE EXEMPLO — troque pelos preços reais antes de publicar.
     Para ocultar a duração de um serviço, deixe duracao: '' */
  servicos: [
    { categoria: 'Unhas', itens: [
      { nome: 'Alongamento em gel',            desc: 'Fibra ou molde, com esmaltação em gel',  preco: 'R$ 120',      duracao: '2h30' },
      { nome: 'Manutenção do alongamento',     desc: 'Até 21 dias após a aplicação',           preco: 'R$ 80',       duracao: '1h30' },
      { nome: 'Banho de gel',                  desc: 'Na unha natural, mais resistência',      preco: 'R$ 70',       duracao: '1h30' },
      { nome: 'Esmaltação em gel',             desc: 'Brilho e duração de até 3 semanas',      preco: 'R$ 45',       duracao: '1h' },
      { nome: 'Nail art',                      desc: 'Desenhos, foil, strass e efeitos',        preco: 'a partir de R$ 5 / unha', duracao: '' },
      { nome: 'Remoção',                       desc: 'Remoção segura do gel',                  preco: 'R$ 30',       duracao: '40min' }
    ]},
    { categoria: 'Maquiagem', itens: [
      { nome: 'Maquiagem social',              desc: 'Festas, eventos e ensaios',              preco: 'R$ 100',      duracao: '1h' },
      { nome: 'Maquiagem para formandas',      desc: 'Longa duração para a noite toda',        preco: 'R$ 150',      duracao: '1h30' },
      { nome: 'Maquiagem para noivas',         desc: 'Com teste prévio',                       preco: 'a partir de R$ 250', duracao: '2h' }
    ]},
    { categoria: 'Sobrancelhas', itens: [
      { nome: 'Design de sobrancelha',         desc: 'Mapeamento e design personalizado',      preco: 'R$ 30',       duracao: '30min' },
      { nome: 'Design com henna',              desc: 'Preenchimento e definição',              preco: 'R$ 40',       duracao: '45min' }
    ]}
  ]
};
