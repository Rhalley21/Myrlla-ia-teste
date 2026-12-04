-- =========================================================
-- Myrlla Lara Beauty Studio · banco de dados (Supabase)
-- Cole tudo no SQL Editor do Supabase e clique em RUN.
-- =========================================================

-- 1) Quem é administradora (troque pelo e-mail da Myrlla)
create table if not exists public.admins (
  email text primary key
);
insert into public.admins(email) values ('EMAIL_DA_MYRLLA@exemplo.com')
on conflict do nothing;

-- 2) Configurações (horários, pausa, serviços e durações)
create table if not exists public.settings (
  id int primary key default 1 check (id = 1),
  data jsonb not null,
  updated_at timestamptz default now()
);
insert into public.settings(id, data) values (1, '{"hours": {"0": null, "1": [540, 1080], "2": [540, 1080], "3": [540, 1080], "4": [540, 1080], "5": [540, 1080], "6": [540, 780]}, "lunch": [720, 780], "step": 30, "maxDays": 60, "services": [{"id": "alg-acrigel", "name": "Alongamento em Acrigel", "cat": "Alongamentos", "min": 90, "price": 120, "on": true}, {"id": "alg-fiber", "name": "Alongamento em Fiber Tips", "cat": "Alongamentos", "min": 120, "price": 130, "on": true}, {"id": "alg-fibra", "name": "Alongamento em fibra de vidro", "cat": "Alongamentos", "min": 120, "price": 150, "on": true}, {"id": "alg-gel", "name": "Alongamento em gel", "cat": "Alongamentos", "min": 90, "price": 100, "on": true}, {"id": "alg-pes", "name": "Alongamento nos pés", "cat": "Alongamentos", "min": 120, "price": 120, "on": true}, {"id": "alg-dedoes", "name": "Alongamento dedões dos pés", "cat": "Alongamentos", "min": 30, "price": 30, "on": true}, {"id": "esm-maos", "name": "Esmaltação em gel mãos", "cat": "Esmaltação e gel", "min": 60, "price": 50, "on": true}, {"id": "esm-pes", "name": "Esmaltação em gel nos pés", "cat": "Esmaltação e gel", "min": 60, "price": 50, "on": true}, {"id": "banho-gel", "name": "Banho em gel", "cat": "Esmaltação e gel", "min": 70, "price": 80, "on": true}, {"id": "blindagem", "name": "Blindagem", "cat": "Esmaltação e gel", "min": 60, "price": 70, "on": true}, {"id": "manicure", "name": "Manicure", "cat": "Manicure e pedicure", "min": 40, "price": 25, "on": true}, {"id": "pedicure", "name": "Pedicure", "cat": "Manicure e pedicure", "min": 40, "price": 25, "on": true}, {"id": "man-alg", "name": "Manutenção de alongamentos", "cat": "Manutenção", "min": 80, "price": 90, "on": true}, {"id": "man-postica", "name": "Manutenção postiça em gel", "cat": "Manutenção", "min": 60, "price": 40, "on": true}, {"id": "remocao", "name": "Remoção de procedimentos", "cat": "Manutenção", "min": 30, "price": 30, "on": true}, {"id": "post-gel", "name": "Postiça em gel", "cat": "Postiça e decoração", "min": 60, "price": 60, "on": true}, {"id": "post-real", "name": "Postiça realista", "cat": "Postiça e decoração", "min": 60, "price": 40, "on": true}, {"id": "unhas-3d", "name": "Unhas em 3D", "cat": "Postiça e decoração", "min": 20, "price": 15, "on": true}, {"id": "unhas-enc", "name": "Unhas encapsuladas", "cat": "Postiça e decoração", "min": 20, "price": 10, "on": true}, {"id": "mk-beauty", "name": "Maquiagem Beauty", "cat": "Maquiagem", "min": 60, "price": 60, "on": true}, {"id": "mk-prof", "name": "Maquiagem profissional", "cat": "Maquiagem", "min": 90, "price": 100, "on": true}, {"id": "mk-social", "name": "Maquiagem social", "cat": "Maquiagem", "min": 60, "price": 80, "on": true}, {"id": "sobrancelha", "name": "Design de sobrancelhas", "cat": "Sobrancelhas", "min": 20, "price": 20, "on": true}]}'::jsonb)
on conflict (id) do nothing;

-- 3) Agendamentos e bloqueios
create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  day date not null,
  start_min int not null check (start_min >= 0 and start_min < 1440),
  end_min int not null check (end_min > start_min and end_min <= 1440),
  kind text not null default 'appt' check (kind in ('appt','block')),
  status text not null default 'confirmado' check (status in ('confirmado','cancelado','concluido')),
  client_name text,
  client_phone text,
  notes text,
  service_ids text[],
  services jsonb,
  price numeric default 0,
  label text,
  by_studio boolean default false,
  cancel_token uuid not null default gen_random_uuid(),
  created_at timestamptz default now(),
  slot int4range generated always as (
    int4range((day - date '2000-01-01') * 1440 + start_min,
              (day - date '2000-01-01') * 1440 + end_min)
  ) stored,
  -- É ISTO que impede dois agendamentos no mesmo horário:
  constraint sem_conflito exclude using gist (slot with &&) where (status = 'confirmado')
);
create index if not exists bookings_day on public.bookings(day);

-- 4) Funções
create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins
                 where lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));
$$;

-- Horários ocupados (sem nenhum dado pessoal), para todas as clientes
create or replace function public.public_busy(p_from date, p_to date)
returns table(day date, start_min int, end_min int)
language sql stable security definer set search_path = public as $$
  select b.day, b.start_min, b.end_min from public.bookings b
  where b.status = 'confirmado' and b.day between p_from and least(p_to, p_from + 200);
$$;

-- Reserva: o servidor confere serviços, duração, preço e horário
create or replace function public.book(p_day date, p_start int, p_services text[],
                                       p_name text, p_phone text, p_notes text default '')
returns table(id uuid, token uuid, end_min int, price numeric, names text[])
language plpgsql security definer set search_path = public as $$
#variable_conflict use_column
declare
  s jsonb; h jsonb; l jsonb; el jsonb;
  v_dur int := 0; v_tot numeric := 0; v_names text[] := '{}';
  v_today date; v_now int; v_step int; v_max int; v_id uuid; v_tok uuid; i int; v_phone text; v_open int;
begin
  select data into s from public.settings where public.settings.id = 1;
  if s is null then raise exception 'not_configured'; end if;
  if coalesce(length(trim(p_name)), 0) < 3 then raise exception 'invalid_name'; end if;
  if length(regexp_replace(coalesce(p_phone, ''), '\D', '', 'g')) < 10 then raise exception 'invalid_phone'; end if;
  if coalesce(cardinality(p_services), 0) = 0 or cardinality(p_services) > 10
     or cardinality(array(select distinct unnest(p_services))) <> cardinality(p_services) then
    raise exception 'invalid_service';
  end if;
  for i in 1 .. cardinality(p_services) loop
    select value into el from jsonb_array_elements(s -> 'services')
     where value ->> 'id' = p_services[i] and coalesce((value ->> 'on')::boolean, true) limit 1;
    if el is null then raise exception 'invalid_service'; end if;
    v_dur := v_dur + (el ->> 'min')::int;
    v_tot := v_tot + coalesce((el ->> 'price')::numeric, 0);
    v_names := v_names || (el ->> 'name');
    el := null;
  end loop;

  h := s -> 'hours' -> (extract(dow from p_day)::int::text);
  if h is null or jsonb_typeof(h) <> 'array' then raise exception 'closed'; end if;
  if p_start < (h ->> 0)::int or p_start + v_dur > (h ->> 1)::int then raise exception 'outside_hours'; end if;
  v_step := coalesce((s ->> 'step')::int, 30);
  if (p_start - (h ->> 0)::int) % v_step <> 0 then raise exception 'invalid_time'; end if;
  l := s -> 'lunch';
  if jsonb_typeof(l) = 'array' and p_start < (l ->> 1)::int and p_start + v_dur > (l ->> 0)::int then
    raise exception 'lunch';
  end if;
  v_today := (now() at time zone 'America/Fortaleza')::date;
  v_now := extract(hour from (now() at time zone 'America/Fortaleza'))::int * 60
         + extract(minute from (now() at time zone 'America/Fortaleza'))::int;
  v_max := coalesce((s ->> 'maxDays')::int, 60);
  if p_day < v_today or (p_day = v_today and p_start <= v_now + 30) then raise exception 'past'; end if;
  if p_day > v_today + v_max then raise exception 'too_far'; end if;

  -- Proteção contra agenda lotada de mentira: no máximo 3 agendamentos futuros por telefone
  v_phone := right(regexp_replace(p_phone, '\D', '', 'g'), 9);
  if not public.is_admin() then
    select count(*) into v_open from public.bookings b
     where b.kind = 'appt' and b.status = 'confirmado' and b.day >= v_today
       and right(regexp_replace(coalesce(b.client_phone, ''), '\D', '', 'g'), 9) = v_phone;
    if v_open >= 3 then raise exception 'too_many'; end if;
  end if;

  begin
    insert into public.bookings(day, start_min, end_min, client_name, client_phone, notes,
                                service_ids, services, price, by_studio)
    values (p_day, p_start, p_start + v_dur, left(trim(p_name), 120), left(trim(p_phone), 40),
            left(coalesce(trim(p_notes), ''), 500), p_services, to_jsonb(v_names), v_tot, public.is_admin())
    returning public.bookings.id, public.bookings.cancel_token into v_id, v_tok;
  exception when exclusion_violation then
    raise exception 'slot_taken';
  end;
  return query select v_id, v_tok, p_start + v_dur, v_tot, v_names;
end;
$$;

-- "Meus agendamentos" da cliente (pelos códigos guardados no celular dela)
create or replace function public.my_bookings(p_tokens uuid[])
returns table(id uuid, day date, start_min int, end_min int, services jsonb, price numeric,
              status text, notes text, token uuid)
language sql stable security definer set search_path = public as $$
  select b.id, b.day, b.start_min, b.end_min, b.services, b.price, b.status, b.notes, b.cancel_token
  from public.bookings b
  where b.kind = 'appt' and b.cancel_token = any (p_tokens[1:50]);
$$;

create or replace function public.cancel_booking(p_token uuid) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  update public.bookings set status = 'cancelado'
   where cancel_token = p_token and kind = 'appt' and status = 'confirmado'
     and day >= (now() at time zone 'America/Fortaleza')::date;
  return found;
end;
$$;

-- 5) Segurança: clientes só usam as funções acima; dados pessoais só a Myrlla vê
alter table public.admins   enable row level security;
alter table public.settings enable row level security;
alter table public.bookings enable row level security;

drop policy if exists "settings leitura" on public.settings;
create policy "settings leitura" on public.settings for select using (true);
drop policy if exists "settings admin" on public.settings;
create policy "settings admin" on public.settings for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

drop policy if exists "bookings admin" on public.bookings;
create policy "bookings admin" on public.bookings for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- Permissões explícitas (projetos novos do Supabase não liberam tabelas sozinhos)
grant usage on schema public to anon, authenticated;
grant select on public.settings to anon, authenticated;
grant update on public.settings to authenticated;
grant select, insert, update, delete on public.bookings to authenticated;

revoke all on function public.book(date, int, text[], text, text, text) from public;
grant execute on function public.public_busy(date, date) to anon, authenticated;
grant execute on function public.book(date, int, text[], text, text, text) to anon, authenticated;
grant execute on function public.my_bookings(uuid[]) to anon, authenticated;
grant execute on function public.cancel_booking(uuid) to anon, authenticated;
grant execute on function public.is_admin() to anon, authenticated;
