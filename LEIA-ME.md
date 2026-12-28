# Painel do dono — Mytos

Página só sua para acompanhar a rede: total de usuários, cadastros de hoje e
dos últimos 7 dias, publicações, comentários, comunidades, mensagens,
denúncias abertas, usuários recentes (com busca), comunidades com número de
membros e as denúncias para resolver/remover sem sair do painel.

## Como colocar no ar (3 passos)

1. **Rode o SQL** `sql-painel-mytos.txt` no Supabase do projeto **Mytos**
   (SQL Editor → apague o que estiver lá → cole tudo → Run).
   Pode rodar de novo sem medo. É ele que libera só o seu e-mail a enxergar
   os totais da rede.
2. **Suba o `admin.html`** no GitHub, ao lado do `index.html` — atenção com
   carinho: no repositório **do Mytos**, não no do Estude com a Bella
   (hoje os dois se trocaram uma vez e o site do app mostrou o Mytos;
   corrigiu rápido, mas vale conferir o nome do repositório antes do upload).
3. Abra **meumytos.com.br/admin.html** e entre com o seu e-mail e a sua
   senha **do Mytos**.

## Segurança, em linguagem simples

- Qualquer pessoa pode abrir o endereço do painel, mas sem o seu login ela
  não vê nada: a trava é a regra no banco de dados (RLS), que só libera o
  e-mail `silvamichel02@yahoo.com.br`. Esconder o endereço não é a segurança.
- O painel só **lê** os números e as listas. As únicas ações de escrita são
  as da moderação que você já tinha dentro do site: marcar denúncia como
  resolvida e remover conteúdo denunciado (com confirmação antes).
- O total de mensagens é só o número — o painel não mostra o conteúdo das
  conversas de ninguém.

## Se algo vier zerado ou faltando

Confira se o SQL foi rodado no Supabase **do Mytos** (não no do app de
estudos). Sem ele, o painel mostra só o que um usuário comum enxerga.
