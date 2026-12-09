-- 레벨업 크리스마스 트리 꾸미기: Supabase 설정
-- Supabase 대시보드 → SQL Editor → New query 에 전체를 붙여 넣고 Run 하세요. (한 번만)

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.notes (
  id          uuid primary key default gen_random_uuid(),
  kind        text not null check (kind in ('thanks','wish')),
  text        text not null check (char_length(btrim(text)) between 1 and 200),
  name        text not null default '' check (char_length(name) <= 20),
  shape       text not null default 'ball' check (shape in ('ball','star','heart','bell','drop','cane','sock','mitten','cookie','gift','flake','snowman','moon','angel')),
  color       text not null default 'red' check (color in ('red','gold','blue','pink','silver','purple')),
  slot        integer not null default 0 check (slot between 0 and 5000),
  del_hash    text not null check (char_length(del_hash) = 64),
  created_at  timestamptz not null default now()
);

alter table public.notes enable row level security;

-- 웹페이지(anon)가 Data API로 이 표를 읽고 쓸 수 있게 명시적으로 허용
-- (새 프로젝트는 public 표를 자동으로 노출하지 않을 수 있어서 꼭 필요해요)
revoke all on table public.notes from anon, authenticated;
grant select, insert on table public.notes to anon, authenticated;

-- 누구나(로그인 없이) 쪽지를 읽고 걸 수 있어요. 수정·삭제는 바로 할 수 없어요.
drop policy if exists "anyone can read notes" on public.notes;
create policy "anyone can read notes" on public.notes
  for select to anon, authenticated using (true);

drop policy if exists "anyone can hang a note" on public.notes;
create policy "anyone can hang a note" on public.notes
  for insert to anon, authenticated with check (true);

-- 쪽지를 건 사람만 떼어낼 수 있어요. (걸 때 브라우저에 저장된 비밀 토큰으로 확인)
create or replace function public.delete_note(note_id uuid, token text)
returns boolean
language plpgsql
security definer
set search_path = public, extensions
as $$
declare n integer;
begin
  delete from public.notes
   where id = note_id
     and del_hash = encode(extensions.digest(token, 'sha256'), 'hex');
  get diagnostics n = row_count;
  return n > 0;
end;
$$;
revoke all on function public.delete_note(uuid, text) from public;
grant execute on function public.delete_note(uuid, text) to anon, authenticated;

-- 새 쪽지가 다른 사람 화면에도 바로 나타나도록 실시간 기능 켜기
do $$
begin
  alter publication supabase_realtime add table public.notes;
exception when duplicate_object then null;
end $$;
