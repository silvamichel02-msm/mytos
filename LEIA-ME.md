# Mytos — Medalha de Pioneiro + boas-vindas da MYTOS IA — 28/12/2026

Pacote de lançamento para divulgar nas férias, para amigos e grupos
de Veranópolis. Mensagens prontas em `divulgacao-veranopolis.md`.

## O que tem neste pacote

- `index.html` — site novo, com tudo abaixo, sem tirar nada do que já
  funcionava (capa, mural, amigos, comunidades com capa, mensagens,
  sino com contador, MYTOS IA arrastável, emojis, denúncia, bloqueio,
  moderação do dono, excluir conta, Termos/Privacidade).
- `sql-medalha-fundador.txt` — SQL separado, para colar no Supabase
  sem a conversa junto.
- `divulgacao-veranopolis.md` — mensagens prontas para colar.
- Este LEIA-ME.

## O que foi feito

### 1. Medalha 🎖️ de Pioneiro para os 100 primeiros
- Quem já se cadastrou ganha a medalha na **ordem de chegada**
  (data de criação do perfil): Pioneiro nº 1, nº 2, e assim por diante.
- Cadastro novo recebe o próximo número **automaticamente, no banco**,
  até completar 100. O 101º entra normal, sem medalha.
- O selo **🎖️ Pioneiro nº X** aparece no perfil da pessoa, no perfil
  público dela, nas publicações e comentários dela e em
  Encontrar pessoas / Meus amigos.
- **Não dá para manipular:** o número nasce no banco (contador +
  trava). O usuário não consegue se dar a medalha, mudar o número
  nem tomar o número de outro, nem mexendo direto na tabela.
  Número entregue não volta, nem se a conta for excluída — são os
  100 primeiros de verdade.

### 2. Boas-vindas da MYTOS IA na primeira entrada
- Na primeira vez que a pessoa entra depois de se cadastrar, abre uma
  janela acolhedora com o personagem da MYTOS IA, apresentando a rede
  e as comunidades, com botão **🌐 Explorar comunidades** e botão
  para fechar.
- Se ela for uma das 100 primeiras, a janela anuncia a medalha:
  "🎖️ Você é um dos 100 primeiros! Ganhou a medalha de Pioneiro
  nº X, que fica no seu perfil para sempre."
- **Não repete:** fica marcado no perfil (`welcome_seen_at`) e também
  no navegador. Quem já tinha conta vê uma única vez na próxima
  entrada — é o anúncio da medalha para quem já estava dentro.
- É texto fixo: **não chama a IA de verdade nem gasta cota** do Gemini.

Se subir o site antes do SQL, nada quebra: não aparece selo e as
boas-vindas aparecem uma vez por navegador, sem anunciar medalha.
Por isso a ordem abaixo é SQL primeiro.

## Ordem de subida

1. **SQL primeiro:** Supabase do **Mytos** → SQL Editor → apague tudo
   que estiver lá → cole o `sql-medalha-fundador.txt` inteiro →
   **Run**. Tem que aparecer **Success**. Pode rodar de novo sem medo.
2. **Depois o site:** suba o `index.html` no repositório do **Mytos**
   (não é o do Estude com a Bella), substituindo o atual. Os ícones
   e o `mytos-ia.png` já estão no servidor.
3. Espere um minutinho, recarregue o meumytos.com.br e teste (abaixo).
4. Só então divulgue, com as mensagens de `divulgacao-veranopolis.md`.

## Como testar

1. **Sua conta:** entre no Mytos. As boas-vindas da MYTOS IA abrem uma
   vez, anunciando sua medalha. Feche, saia e entre de novo: não pode
   abrir outra vez. No seu Perfil, o selo 🎖️ Pioneiro aparece embaixo
   do seu @.
2. **Conta nova de teste:** crie uma conta nova (outro e-mail), confirme
   se pedir, e entre. As boas-vindas abrem com o número de Pioneiro
   seguinte. Toque em **🌐 Explorar comunidades**: tem que ir para as
   comunidades. Saia e entre de novo: não repete.
3. **Selo nos outros lugares:** com a conta de teste, publique algo no
   mural e confira o selo na publicação; na sua conta, abra
   Encontrar pessoas e o perfil da conta de teste e confira o selo lá.
4. **Conferir a lista (opcional):** no SQL Editor do Mytos, rode a
   consulta que está comentada no fim do `sql-medalha-fundador.txt`
   para ver quem já é Pioneiro e com qual número.

## Aviso honesto

O código foi validado aqui (sintaxe, IDs sem duplicar e teste simulado
do fluxo: novo usuário vê boas-vindas uma vez, pioneiro vê o selo,
101º não ganha medalha), mas **não foi testado ao vivo** no seu
Supabase nem no site publicado — o SQL não foi rodado por mim e nada
foi publicado. Se algo não aparecer, me mande print que a gente
corrige na hora, como nas outras vezes.

## Correção de alinhamento — 29/12/2026

Em Encontrar pessoas, o selo verde "✓ Amigos" sobrepunha o @ da
pessoa. Corrigido só no visual (sem mexer em lógica nem SQL): nome,
@, selo de amizade e medalha de Pioneiro ficam empilhados na mesma
coluna, e Denunciar/Bloquear vão para uma linha própria embaixo do
cartão, em tamanho normal. Para aplicar, basta subir este
`index.html` novo no repositório do Mytos — o SQL já rodado continua
valendo, não precisa rodar de novo.

## Convite + selo Embaixador + contador — 29/12/2026

Acréscimo pedido em 29/12 ("Sim! Por gentileza"), para viralizar:

### O que entrou
1. **Contador na capa do visitante:** "🎖️ Restam X medalhas de
   Pioneiro", ao vivo. Quando acabarem: "As 100 medalhas de
   Pioneiro já foram entregues". A consulta devolve **só o
   número** — não lista usuários nem abre dado pessoal.
2. **Link de convite próprio:** `meumytos.com.br/?convite=<seu @>`,
   com cartão no seu Perfil (compartilhar/copiar) e botão também
   nas boas-vindas da MYTOS IA. Quem abre o link vê na capa
   "Você foi convidado por @..." e, ao se cadastrar, o banco
   registra quem convidou — **não dá para manipular nem trocar
   depois**, nem mexendo direto na tabela.
3. **Selo 🌟 Embaixador:** com 3 amigos cadastrados pelo seu link,
   o selo aparece no seu perfil, publicações, comentários e
   listas. No cartão de convite você vê seu progresso ("X de 3").
   O selo é contagem do banco: ninguém se dá o selo. Se um
   convidado excluir a conta, a contagem cai.
4. **Amigo esperando:** quem entra pelo seu link já recebe seu
   **pedido de amizade pendente** para aceitar (amizade não é
   forçada). Se já houver pedido/amizade ou bloqueio, nada é
   criado.

### Ordem de subida (desta vez)
1. **SQL novo primeiro:** Supabase do **Mytos** → SQL Editor →
   apague tudo → cole o `sql-convite-embaixador.txt` inteiro →
   **Run** → **Success**. Pode rodar de novo sem medo. O SQL da
   medalha que você já rodou continua valendo.
2. **Depois o site:** suba este `index.html` no repositório do
   **Mytos** (não o do Estude com a Bella).
3. Se subir o site antes do SQL, nada quebra: a capa mostra o
   texto genérico das medalhas e o cartão de convite aparece sem
   a contagem — mas convite só conta depois do SQL rodado.

### Como testar
1. **Capa:** saia da conta e abra o meumytos.com.br: o contador
   tem que mostrar quantas medalhas restam (100 menos as já
   entregues).
2. **Seu convite:** entre, abra o Perfil e confira o cartão
   "🌟 Convide e vire Embaixador", seu link e o progresso.
3. **Conta nova pelo link:** abra seu link numa janela anônima,
   crie uma conta de teste e entre: ela tem que receber seu
   pedido de amizade, e seu progresso sobe 1. Com 3 contas de
   teste pelo link, seu selo 🌟 Embaixador aparece.
4. **Boas-vindas:** conta nova vê o botão "🌟 Convidar amigos e
   virar Embaixador" na janela da MYTOS IA.

### Limites honestos
Validado aqui (sintaxe dos 8 scripts, 168 IDs sem duplicar e
teste simulado: contador com 97 restantes, convite recebido,
progresso 2 de 3, selo liberando no 3º convite e sem duplicar),
mas **não testado ao vivo** no seu Supabase — o SQL novo não foi
rodado por mim e nada foi publicado. Conta falsa criada só para
ganhar selo é um risco de qualquer programa de convite; a trava
aqui é que cada convite precisa ser um cadastro real, com
e-mail confirmado pelo fluxo atual. Se o @ de quem convida
mudar, o link antigo com o @ velho deixa de contar — compartilhe
o link novo do cartão no Perfil.
