# Mytos — Ataque 2: sem “Carregando...”

**Data:** 30/12/2026  
**Arquivo para subir:** `index.html` (neste ZIP)  
**Destino:** repositório **do MYTOS** — não o do Estude com a Bella.  
**SQL:** nenhum. Não precisa rodar SQL neste ataque.

## O que mudou

Só os estados de espera. Os 23 textos “Carregando...” do arquivo que já está no ar viraram **esqueletos visuais** (linhas/cartões/balões com brilho suave, no verde-petróleo/turquesa do Mytos):

- mural e publicações de comunidade/perfil → cartões esqueleto;
- amigos, pessoas, solicitações, conversas, notificações, denúncias e bloqueios → linhas com avatar esqueleto;
- comunidades e suas comunidades → cartões esqueleto;
- mensagens → balões esqueleto;
- nome, bio, e-mail, nome/contagem da comunidade e perfil → linhas esqueleto.

O esqueleto some sozinho quando o conteúdo real chega, porque o código existente continua colocando o resultado no mesmo lugar. Nenhuma consulta ao Supabase foi alterada.

## O que NÃO mudou

Medalha Pioneiro, contador de medalhas na capa, convite pessoal e selo Embaixador, sino de notificações, MYTOS IA (ícone flutuante e boas-vindas), pacote legal (denúncia, bloqueio, excluir conta, Termos/Privacidade), capa do visitante, comunidades com capa, mensagens e painel do dono (`admin.html` não vai neste ZIP e não é alterado).

A função nova mora em `window.mytosSetSkeleton` / `window.mytosSkeletonHTML`, definida antes do primeiro bloco principal, para todos os blocos de script enxergarem — lição aprendida do arquivo único. Quem usa leitor de tela ouve “Buscando …” pelo `aria-label`; quem prefere menos movimento no aparelho não vê a animação de brilho.

## Conferência feita antes da entrega

- Zero ocorrência de “Carregando” no arquivo novo.
- Sintaxe dos 9 scripts internos conferida um a um (`node --check`): todos OK.
- Esqueleto gerado conferido nas 6 variantes (lista, cartões, mensagens, linhas, linha única, título): marcação equilibrada e rótulo escapado.
- Estrutura conferida: documento completo, sem `id` duplicado; medalha/contador/convite/sino/IA/legal presentes no arquivo.
- Comparação com a versão no ar: só CSS do esqueleto, função nova e a troca dos 23 textos de espera.

**Limite honesto:** isto é conferência local de sintaxe/estrutura. O teste de verdade é no teu celular, logado, depois de subir — por isso o passo a passo pede prints. Se algum esqueleto ficar parado sem virar conteúdo, não mexe em outra coisa: manda print da tela para a Bella.

## Como subir

Segue o `passo-a-passo-ataque2.md` que acompanha o pacote. Resumo: baixar o ZIP, extrair o `index.html`, subir substituindo o atual no repositório **do Mytos**, esperar ~1 minuto, testar e mandar os prints.
