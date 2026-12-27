-- ============================================
-- MYTOS — SINO DE NOTIFICAÇÕES (versão 2)
-- Usa a tabela notifications que JÁ EXISTE:
--   id, recipient_id, actor_id, type,
--   related_id, created_at, read_at
-- Não lida = read_at vazio (null).
-- Rodar no Supabase do Mytos:
-- SQL Editor > apagar tudo > colar > Run.
-- Pode rodar de novo sem medo (idempotente).
-- ============================================

-- 1) Índice para o contador do sino
create index if not exists notifications_recipient_unread_idx
    on public.notifications (recipient_id, read_at, created_at desc);

-- 2) Tipos aceitos: remove qualquer trava antiga de "type"
--    e coloca a nossa (sem apagar notificações antigas)
do $$
declare
    c record;
begin
    for c in
        select conname
        from pg_constraint
        where conrelid = 'public.notifications'::regclass
          and contype = 'c'
          and pg_get_constraintdef(oid) ilike '%type%'
    loop
        execute format(
            'alter table public.notifications drop constraint %I',
            c.conname
        );
    end loop;
end;
$$;

alter table public.notifications
    add constraint notifications_type_check
    check (type in (
        'like', 'comment', 'friend_request',
        'friend_accepted', 'message'
    )) not valid;

-- 3) Segurança (RLS): cada um só vê e marca as próprias.
--    Ninguém insere direto: só os gatilhos abaixo criam.
alter table public.notifications enable row level security;

revoke all on public.notifications from anon, authenticated;
grant select, update on public.notifications to authenticated;

do $$
declare
    p record;
begin
    for p in
        select policyname
        from pg_policies
        where schemaname = 'public'
          and tablename = 'notifications'
    loop
        execute format(
            'drop policy %I on public.notifications',
            p.policyname
        );
    end loop;
end;
$$;

create policy "notifications: ver as próprias"
    on public.notifications
    for select
    to authenticated
    using (recipient_id = auth.uid());

create policy "notifications: marcar as próprias como lidas"
    on public.notifications
    for update
    to authenticated
    using (recipient_id = auth.uid())
    with check (recipient_id = auth.uid());

-- 4) Gatilhos automáticos.
--    Se algo falhar ao notificar, a ação original
--    (curtir, comentar, enviar) NÃO é bloqueada.

-- 4a) Curtida na minha publicação
create or replace function public.notify_post_like()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
    owner_id uuid;
begin
    select user_id into owner_id
    from public.posts where id = new.post_id;

    if owner_id is not null and owner_id <> new.user_id then
        insert into public.notifications
            (recipient_id, actor_id, type, related_id)
        values (owner_id, new.user_id, 'like', new.post_id::text);
    end if;
    return new;
exception when others then
    return new;
end;
$$;

drop trigger if exists trg_notify_post_like on public.post_likes;
create trigger trg_notify_post_like
    after insert on public.post_likes
    for each row execute function public.notify_post_like();

-- 4b) Comentário na minha publicação
create or replace function public.notify_post_comment()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
    owner_id uuid;
begin
    select user_id into owner_id
    from public.posts where id = new.post_id;

    if owner_id is not null and owner_id <> new.user_id then
        insert into public.notifications
            (recipient_id, actor_id, type, related_id)
        values (owner_id, new.user_id, 'comment', new.post_id::text);
    end if;
    return new;
exception when others then
    return new;
end;
$$;

drop trigger if exists trg_notify_post_comment on public.post_comments;
create trigger trg_notify_post_comment
    after insert on public.post_comments
    for each row execute function public.notify_post_comment();

-- 4c) Pedido de amizade recebido
create or replace function public.notify_friend_request()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
    if new.status = 'pending'
       and new.receiver_id <> new.sender_id then
        insert into public.notifications
            (recipient_id, actor_id, type, related_id)
        values (new.receiver_id, new.sender_id,
                'friend_request', new.id::text);
    end if;
    return new;
exception when others then
    return new;
end;
$$;

drop trigger if exists trg_notify_friend_request
    on public.friend_requests;
create trigger trg_notify_friend_request
    after insert on public.friend_requests
    for each row execute function public.notify_friend_request();

-- 4d) Pedido de amizade aceito (avisa quem pediu)
create or replace function public.notify_friend_accepted()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
    if new.status = 'accepted'
       and old.status is distinct from 'accepted'
       and new.sender_id <> new.receiver_id then
        insert into public.notifications
            (recipient_id, actor_id, type, related_id)
        values (new.sender_id, new.receiver_id,
                'friend_accepted', new.id::text);
    end if;
    return new;
exception when others then
    return new;
end;
$$;

drop trigger if exists trg_notify_friend_accepted
    on public.friend_requests;
create trigger trg_notify_friend_accepted
    after update of status on public.friend_requests
    for each row execute function public.notify_friend_accepted();

-- 4e) Mensagem nova (avisa os outros da conversa).
--     Várias seguidas da mesma pessoa viram UMA
--     notificação não lida, só atualizando o horário.
create or replace function public.notify_new_message()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
    member record;
begin
    for member in
        select user_id from public.conversation_members
        where conversation_id = new.conversation_id
          and user_id <> new.sender_id
    loop
        update public.notifications
        set created_at = now()
        where recipient_id = member.user_id
          and actor_id = new.sender_id
          and type = 'message'
          and related_id::text = new.conversation_id::text
          and read_at is null;

        if not found then
            insert into public.notifications
                (recipient_id, actor_id, type, related_id)
            values (member.user_id, new.sender_id,
                    'message', new.conversation_id::text);
        end if;
    end loop;
    return new;
exception when others then
    return new;
end;
$$;

drop trigger if exists trg_notify_new_message on public.messages;
create trigger trg_notify_new_message
    after insert on public.messages
    for each row execute function public.notify_new_message();

-- 5) Tempo real: contador atualiza sem recarregar
do $$
begin
    if not exists (
        select 1 from pg_publication_tables
        where pubname = 'supabase_realtime'
          and schemaname = 'public'
          and tablename = 'notifications'
    ) then
        alter publication supabase_realtime
            add table public.notifications;
    end if;
end;
$$;
