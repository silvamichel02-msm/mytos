-- MYTOS — Capa das comunidades
-- Rodar UMA vez no Supabase: SQL Editor > New query > colar > Run.
-- Sem isso o site continua funcionando (capa = degradê padrão),
-- mas a foto escolhida pelo dono não fica salva.

-- 1) Coluna da capa
alter table public.communities
    add column if not exists cover_url text;

-- 2) Só o proprietário pode atualizar a própria comunidade
--    (necessário para salvar a capa; se já existir uma política
--     de UPDATE mais permissiva, esta não atrapalha)
drop policy if exists "community owner updates own community"
    on public.communities;

create policy "community owner updates own community"
    on public.communities
    for update
    to authenticated
    using (created_by = auth.uid())
    with check (created_by = auth.uid());

-- A foto em si vai para o bucket "Avatar" que já existe
-- (mesmo da foto de perfil), na pasta do próprio usuário:
--   <id-do-usuario>/community-covers/<id-da-comunidade>-<data>.webp
-- Se o envio falhar, confira em Storage > Avatar > Policies
-- se usuário logado pode enviar (INSERT) para a própria pasta.
