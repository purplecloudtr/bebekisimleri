# Minik Bir İsim

Kız ve erkek bebekler için Türkçe isimleri ve anlamlarını keşfetmeye yardımcı olan erişilebilir bir web sitesi.

**Site:** https://purplecloudtr.github.io/bebekisimleri/

## Özellikler

- Supabase'den okunan 12 isimlik başlangıç seçkisi.
- Kız, erkek ve ortak kullanılan isim filtreleri; kız/erkek filtreleri ortak isimleri de içerir.
- İsim veya anlam araması ve filtre sonuçlarından rastgele öneri.
- Tarayıcıda kalıcı favoriler; kaynak bağlantıları.
- Klavye ve ekran okuyucu için etiketli kontroller, canlı durum mesajları, mobil görünüm.

## Çalıştırma

Bu depodaki `index.html`, Supabase'deki `bebek-isimleri` projesine bağlıdır. GitHub Pages ana dalın kök dizininden yayımlar. Derleme veya npm kurulumu gerekmez. Supabase JavaScript istemcisi jsDelivr üzerinden yüklenir.

İsimler `baby_names` tablosundan okunur. Anonim ziyaretçilere yalnızca okuma izni verilmiştir. İsim eklemek ya da anlam değiştirmek için Supabase Table Editor kullanılabilir; site yenilendiğinde güncel kayıtlar gelir.

Favoriler yalnızca tarayıcının localStorage alanına yazılır; cihazlar arasında eşitlenmez. Siteyi kullananlardan hesap açmaları istenmez.

## Başka bir Supabase projesine bağlamak

1. Supabase'de proje oluştur.
2. SQL Editor içinde `supabase.sql` dosyasını çalıştır. Tablo, başlangıç isimleri ve salt okuma izinleri oluşturulur. Mevcut isimlere ait anlamlar başlangıç verileriyle güncellenir.
3. `index.html` içindeki `SUPABASE_URL` ve `SUPABASE_PUBLISHABLE_KEY` değerlerini kendi projenin URL ve publishable anahtarıyla değiştir.
4. Dosyayı GitHub'a kaydet; Pages yayını tamamlanınca sayfayı yenile.

Publishable key tarayıcıda kullanılabilir. Gizli `service_role` veya `sb_secret_` anahtarı bu dosyaya konulmaz. İki bağlantı değeri de boş bırakılırsa sayfa açıkça **Örnek liste** gösterir. Bağlantı hatasında örnek veriye sessizce geçilmez.

## İsimlerin anlamları

Anlamlar kaynakların kısa özetleridir. Sözcük adı olan isimlerde TDK Güncel Türkçe Sözlük temel anlamları; Ece, Berk ve Yağmur için bağlantılı isim/sözcük açıklamaları; Umut için İstanbul Üniversitesi açık erişim tezindeki sözlük karşılaştırması kullanılmıştır. Her isim kartında kaynak bağlantısı vardır. Başlangıç seçkisinin kategorileri kullanım çeşitliliğini bütünüyle temsil etmez. İsimlerden kişilik veya gelecek tahmini yapılmaz.

## Dosyalar

- `index.html`: Arayüz, stiller ve istemci kodu.
- `supabase.sql`: Tablo, başlangıç isimleri ve salt okuma politikası.
- `README.md`: Kurulum ve kullanım bilgileri.

## Kontrol

- `baby_names` tablosundan API ile 12 kayıt okundu; HTTP 200 alındı.
- JavaScript söz dizimi ve HTML alan/etiket ilişkileri kontrol edildi.
- Kız filtresi 8, erkek filtresi 7, ortak isimler filtresi 3 başlangıç kaydını kapsar.
- `şair` araması Ozan sonucunu verir.

## Resmî teknik kaynaklar

- https://supabase.com/docs/guides/getting-started/api-keys
- https://supabase.com/docs/guides/database/postgres/row-level-security
- https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site
