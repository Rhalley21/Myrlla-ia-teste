# Myrlla Lara Beauty Studio

Site do Myrlla Lara Beauty Studio — nail design, maquiagem e design de sobrancelhas em Valença do Piauí - PI.

## Agenda online (pasta `agenda/`)
O agendamento do site usa a agenda própria da Myrlla, que fica em `agenda/` e aparece dentro da seção "Agendar".
- Clientes agendam direto no site; o horário fica reservado na hora.
- Painel da Myrlla: `SEU-SITE/agenda/#admin` (link "Área da Myrlla" no rodapé).
- Serviços, preços e horários são editados no Painel e aparecem sozinhos na tabela de valores do site.
- Dados do banco (Supabase): `agenda/config.js`. Instruções completas em `agenda/LEIAME.md`.

## Editar valores e agenda
Tudo fica em **`config.js`** (dá para editar direto no GitHub, no ícone de lápis):
- `servicos` — tabela de valores. **Os preços atuais são de exemplo: troque antes de divulgar.**
- `bookingUrl` — link da agenda online (Calendly ou Agenda de horários do Google). Vazio = formulário que envia o pedido pelo WhatsApp.
- `whatsapp` — número com 55 + DDD.

## Publicar no GitHub Pages
1. Suba todos os arquivos desta pasta na raiz do repositório.
2. Em **Settings → Pages**, escolha a branch `main` e a pasta `/ (root)`.
3. O site fica em `https://SEU-USUARIO.github.io/NOME-DO-REPO/`.
