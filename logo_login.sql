-- Jalankan sekali di Supabase: SQL Editor > New query > Run.
-- Hanya mengembalikan gambar logo, bukan data lain.
create or replace function public.logo_sekolah(p_email text)
returns text
language sql
stable
security definer
set search_path = public
as $$
  select coalesce(nullif(b.data #>> '{sh,v,logoR}', ''), nullif(b.data #>> '{sh,v,logoL}', ''))
  from public.schools s
  join public.bos_data b on b.owner = s.user_id
  where lower(s.email) = lower(p_email)
  limit 1
$$;

grant execute on function public.logo_sekolah(text) to anon, authenticated;
