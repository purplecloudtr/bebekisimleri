-- Supabase > SQL Editor > New query içinde tamamını çalıştır.
begin;
create table if not exists public.baby_names (
  name text primary key check (char_length(name) between 1 and 60),
  gender text not null check (gender in ('kiz','erkek','ortak')),
  meaning text not null,
  theme text not null,
  source_url text not null check (source_url like 'https://%')
);
alter table public.baby_names enable row level security;
revoke all on public.baby_names from anon, authenticated;
grant select on public.baby_names to anon, authenticated;
drop policy if exists "baby_names_public_read" on public.baby_names;
create policy "baby_names_public_read" on public.baby_names
  for select to anon, authenticated using (true);
-- Ziyaretçiler listeyi okuyabilir. Ekleme/değiştirme/silme izni verilmez.
insert into public.baby_names (name, gender, meaning, theme, source_url) values
('Duru', 'kiz', 'Berrak; bulanık olmayan.', 'Sadelik', 'https://sozluk.gov.tr/?ara=duru'),
('Duygu', 'kiz', 'Bir olayın ya da kişinin iç dünyamızda oluşturduğu his.', 'Duygular', 'https://sozluk.gov.tr/gts?ara=duygu'),
('Ece', 'kiz', 'Kraliçe; güzel kadın anlamlarında kullanılan ad.', 'Zarafet', 'https://www.haberturk.com/ece-isminin-anlami-nedir-ece-ismi-ne-demek-ve-ne-anlama-gelir-3550047'),
('Özlem', 'kiz', 'Birine ya da bir şeye yeniden kavuşma isteği.', 'Duygular', 'https://sozluk.gov.tr/gts?ara=%C3%B6zlem'),
('Sevgi', 'kiz', 'Yakınlık, ilgi ve bağlılık hissettiren duygu.', 'Duygular', 'https://sozluk.gov.tr/gts?ara=sevgi'),
('Barış', 'erkek', 'Savaşın sona erdiği durum; uyum ve karşılıklı anlayış ortamı.', 'Uyum', 'https://sozluk.gov.tr/gts?ara=bar%C4%B1%C5%9F'),
('Berk', 'erkek', 'Sert, sağlam ve dayanıklı.', 'Güç', 'https://www.haberturk.com/ne-demek/berk-ne-anlama-gelir'),
('Ozan', 'erkek', 'Şair.', 'Sanat', 'https://sozluk.gov.tr/gts?ara=ozan'),
('Umut', 'erkek', 'İstenen bir şeyin gerçekleşebileceğine dair beklenti.', 'Duygular', 'https://nek.istanbul.edu.tr/ekos/TEZ/53410.pdf#page=94'),
('Deniz', 'ortak', 'Yeryüzündeki geniş ve birbirine bağlı tuzlu su kütleleri.', 'Doğa', 'https://sozluk.gov.tr/gts?ara=deniz'),
('Ekin', 'ortak', 'Tarlaya ekilen tahılın, ekimden harmana kadar olan hâli.', 'Doğa', 'https://sozluk.gov.tr/gts?ara=ekin'),
('Yağmur', 'ortak', 'Bulutlardan yeryüzüne su damlaları hâlinde düşen yağış.', 'Doğa', 'https://www.haberturk.com/yagmur-isminin-anlami-nedir-yagmur-ismi-ne-demek-ve-ne-anlama-gelir-3559192')
on conflict (name) do update set
  gender=excluded.gender, meaning=excluded.meaning,
  theme=excluded.theme, source_url=excluded.source_url;
commit;
