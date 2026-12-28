# Mytos pronto para lançar dentro da lei — 28/12/2026

Pacote preparado com calma, para revisar e subir quando decidir.
Nada aqui precisa ser publicado hoje.

## O que tem neste pacote

- `index.html` — site novo, com tudo abaixo, sem tirar nada do que já funcionava
  (capa, mural, amigos, comunidades com capa, mensagens, sino com contador,
  MYTOS IA arrastável, emojis).
- `sql-lancamento.txt` — SQL separado, para colar no Supabase sem a conversa junto.
- `mytos-ia-nome.txt` — conferência do nome da IA (ver item 6).
- Este LEIA-ME.

## O que foi feito, item por item

### 1. Excluir conta pelo usuário (LGPD)
No **Perfil → Privacidade e segurança → Excluir minha conta**.
Abre uma janela explicando o que some para sempre e pede para digitar
**EXCLUIR** em maiúsculas. Confirmando, apaga: perfil e foto, publicações,
comentários, curtidas, amizades e pedidos, mensagens, conversas com a
MYTOS IA, notificações, bloqueios e a conta de login.
Comunidade criada pela pessoa **passa para o participante mais antigo**;
se ela estiver sozinha na comunidade, a comunidade é apagada junto.
A trava é no banco: a função `delete_my_account` só apaga quem está
logado chamando (`auth.uid()`), ninguém apaga a conta de outro.
Limite honesto: as fotos são apagadas da pasta do usuário no
armazenamento em melhor esforço; cópias de segurança do provedor seguem
o prazo técnico dele, como está escrito na Privacidade.

### 2. Denúncia
Botão discreto **⚑ Denunciar** em publicações do mural, comentários,
publicações de comunidade, perfis (em Encontrar pessoas, Meus amigos e
no perfil público) e comunidades (na lista e dentro dela).
Motivos: spam/golpe, ofensa/assédio, conteúdo impróprio, outro,
com detalhes opcionais. Grava na tabela nova `reports`.

### 3. Bloqueio
Botão **🚫 Bloquear** ao lado de denunciar (pessoas, autores de posts e
comentários, perfil público). Quem foi bloqueado:
- some de Encontrar pessoas, Meus amigos e do seu mural/comentários;
- tem a amizade/pedidos desfeitos na hora;
- **não consegue** te mandar pedido de amizade nem mensagem privada —
  trava no banco (gatilho), vale mesmo fora da tela.
Desbloquear: **Perfil → Pessoas bloqueadas → Desbloquear**.

### 4. Moderação do dono
Logado com **silvamichel02@yahoo.com.br**, aparece no Perfil o botão
**🛡️ Moderação — denúncias**: lista as denúncias abertas com motivo,
data e detalhes, com **Remover (dono)** do conteúdo denunciado e
**✓ Marcar resolvida**. O botão 🛡️ Remover também aparece direto em
publicações, comentários e comunidades quando você está logado —
para outra pessoa, ele nem aparece, e a permissão de verdade é do
banco (policies só para o seu e-mail), não só esconder o botão.
Denúncia de perfil não apaga a pessoa automaticamente: você abre o
perfil, avalia, remove o conteúdo dela se for o caso e marca resolvida.

### 5. Termos e Privacidade completos + aceite no cadastro
As janelinhas de rascunho foram substituídas pelos textos completos
aprovados em 28/12/2026 (com a IA do Google/Gemini citada).
No cadastro, agora tem a caixinha obrigatória
**"Li e aceito os Termos de Uso e a Política de Privacidade"**,
com links que abrem os textos sem sair do cadastro. Sem marcar,
a conta não é criada. A data do aceite fica guardada no cadastro.
Termos/Privacidade também ficaram acessíveis no Perfil.

### 6. Nome da IA
No Mytos, a IA agora é **MYTOS IA** em tudo — o "Bella IA" que aparecia
nas respostas saiu dos textos do site. A Edge Function foi conferida:
a personalidade já se apresenta como MYTOS IA, não precisa mexer.
Detalhe e trecho de garantia em `mytos-ia-nome.txt`.

## Ordem de subida (quando decidir)

1. **SQL primeiro:** Supabase do **Mytos** → SQL Editor → apague tudo
   que estiver lá → cole o `sql-lancamento.txt` inteiro → **Run**.
   Tem que aparecer **Success**. Pode rodar de novo sem medo.
2. **Depois o site:** suba o `index.html` no GitHub substituindo o
   atual (os ícones e o `mytos-ia.png` já estão no servidor).
3. Espere um minutinho e teste com duas contas (roteiro abaixo).

Se subir o site antes do SQL, nada quebra: os botões novos só avisam
que não deu, até o SQL rodar.

## Como testar com duas contas

Use a sua conta (dono) e uma segunda conta de teste.

1. **Denúncia:** na conta de teste, denuncie uma publicação sua
   (motivo spam). Na sua conta: Perfil → 🛡️ Moderação — a denúncia
   tem que estar lá. Marque resolvida e confira que some da lista.
2. **Remoção do dono:** na sua conta, confira o botão
   🛡️ Remover (dono) numa publicação da conta de teste e remova.
   Na conta de teste, esse botão não pode aparecer em nada seu.
3. **Bloqueio:** na conta de teste, bloqueie a sua conta.
   Você some de Encontrar pessoas dela. Da sua conta, tente mandar
   pedido de amizade e mensagem privada para ela: não pode chegar.
   Desbloqueie no Perfil dela e confira que volta.
4. **Aceite no cadastro:** abra a capa deslogado, tente criar conta
   sem marcar a caixinha: não pode criar. Toque nos links de Termos
   e Privacidade e confira os textos completos com data de 28/12/2026.
5. **Excluir conta (só na conta de teste!):** Perfil → Excluir minha
   conta → digite errado primeiro (não pode apagar), depois digite
   EXCLUIR. A conta some e volta para a capa. Tente entrar de novo
   com ela: não pode entrar.
6. **Nome da IA:** toque no personagem, mande "Olá" e confira que
   responde como MYTOS IA, sem "Bella" em lugar nenhum.

## O que cada recurso cobre da lei

- **LGPD:** exclusão de conta e dados pelo próprio usuário (direito de
  eliminação), política de privacidade completa dizendo o que coleta,
  para que usa e quem processa (Supabase e Google/Gemini), aceite
  registrado no cadastro e contato do responsável.
- **Marco Civil da Internet:** canal de denúncia dentro da plataforma
  e ferramenta do dono para remover conteúdo ilícito ao ser notificado,
  que é o dever principal do provedor.
- **Cadastro 18+** já existia e continua, com os Termos deixando a
  regra e a remoção de conta de menor claras.

## Aviso honesto

Isto **reduz o risco e deixa a casa arrumada, mas não substitui
advogado**. Os Termos e a Privacidade são rascunhos bem feitos, sem
revisão jurídica. Antes de divulgar em escala ou cobrar qualquer
valor, vale uma revisão de advogado — principalmente LGPD, menores
de idade e conteúdo de usuários.

Ainda faltam, fora deste pacote, na ordem da análise de 28/12:
tirar os "Carregando...", conteúdo inicial (5–10 posts, 2–3
comunidades, grupo pequeno de convidados) e conferir a recuperação
de senha de ponta a ponta. Push com app fechado e chamadas de
vídeo/ligação ficam para depois do lançamento.
