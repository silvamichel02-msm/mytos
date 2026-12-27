-- MYTOS — permissão para o DONO salvar a capa da comunidade
-- Rodar uma vez no Supabase: SQL Editor > colar > Run
-- (a coluna cover_url já foi criada; este SQL só corrige a permissão,
--  aceitando o dono tanto por created_by quanto por
--  community_members com role = 'owner')

alter table public.communities
    add column if not exists cover_url text;

create or replace function public.is_community_owner(cid uuid)
returns boolean
language sql
security definer
set search_path = public
stable
as $$
    select exists (
        select 1 from public.communities
        where id = cid and created_by = auth.uid()
    ) or exists (
        select 1 from public.community_members
        where community_id = cid
          and user_id = auth.uid()
          and role = 'owner'
    );
$$;

drop policy if exists "community owner updates own community"
    on public.communities;

create policy "community owner updates own community"
    on public.communities
    for update
    to authenticated
    using (public.is_community_owner(id))
    with check (public.is_community_owner(id));
