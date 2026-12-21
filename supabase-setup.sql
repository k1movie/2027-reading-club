-- 2027년 필사적으로 · Supabase 설정 (Supabase 대시보드 > SQL Editor에 붙여넣고 Run)
-- Secret Key는 사용하지 않고, 공개용 Publishable Key로 읽기·쓰기만 허용합니다.

-- 1) 멤버 구분 컬럼 추가, 작성 시각 기본값
alter table public.reviews add column if not exists member text;
alter table public.reviews alter column created_at set default now();

-- 2) RLS 켜기 + 정책 (조회와 작성만 허용, 수정/삭제 정책은 만들지 않음 = 금지)
alter table public.reviews enable row level security;

drop policy if exists "reviews_select_all" on public.reviews;
drop policy if exists "reviews_insert_members" on public.reviews;

create policy "reviews_select_all" on public.reviews
  for select to anon, authenticated
  using (true);

create policy "reviews_insert_members" on public.reviews
  for insert to anon, authenticated
  with check (
    member in ('청조','영화','보영','정연')
    and char_length(btrim(review_text)) between 1 and 100
    and char_length(btrim(book_title)) between 1 and 100
  );

-- 3) 실시간 반영(Realtime) 켜기
do $$
begin
  alter publication supabase_realtime add table public.reviews;
exception when duplicate_object then null;
end $$;

-- 4) 조회 속도용 인덱스
create index if not exists reviews_created_at_idx on public.reviews (created_at desc);
