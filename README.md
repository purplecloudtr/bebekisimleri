# Görev Listem

GitHub Pages + Supabase ile çalışan, Türkçe ve klavyeyle kullanılabilen görev listesi.
Görev ekleme, tamamlama, silme, filtreleme ve kalıcı kayıt içerir. Derleme gerektirmez.

## Hızlı kurulum

1. https://supabase.com/dashboard adresinde giriş yap. New project ile uygun bir ücretsiz organizasyonda `gorev-listem` projesini oluştur. Veritabanı parolasını kendin belirle ve güvenli bir yere kaydet; paylaşma. Projenin hazır olmasını bekle.
2. SQL Editor → New query içinde `supabase.sql` dosyasındaki kodun tamamını yapıştır ve Run düğmesine bas.
3. Authentication → Sign In / Providers içinde Anonymous Sign-Ins seçeneğini etkinleştir ve kaydet. Bu seçenek e-posta gerektirmeyen ayrı misafir oturumları sağlar. RLS her oturumun yalnızca kendi görevlerine erişmesine izin verir.
4. Projenin Connect veya Settings → API Keys / Data API bölümünden Project URL ve Publishable key değerlerini al. Eski projelerde tarayıcı için `anon` anahtarı da kullanılabilir. **service_role veya sb_secret_ kullanma.**
5. `index.html` dosyasında `const SUPABASE_URL = "";` ve `const SUPABASE_PUBLISHABLE_KEY = "";` satırlarının çift tırnakları arasına bu iki değeri yaz ve kaydet.
6. https://github.com/new adresinde Public bir `gorev-listem` deposu oluştur. `index.html`, `supabase.sql` ve `README.md` dosyalarını deponun ana dizinine yükle. ZIP dosyasını yükleme; önce çıkart.
7. GitHub deposunda Settings → Pages → Build and deployment → Source alanında **Deploy from a branch**, Branch alanında **main**, klasör olarak **/(root)** seçip Save düğmesine bas.
8. Pages bölümünde verilen adresi aç. Yayın birkaç dakika sürebilir. Üstte **Buluta bağlı** yazısını gördüğünde görev ekle, sayfayı yenile ve görevin kaldığını kontrol et.

## Deneme sürümü

İki Supabase değeri de boşsa sayfa açıkça **Deneme modu** gösterir. Görevler yalnızca o tarayıcının localStorage alanına yazılır. Bu mod Supabase bağlantısını doğrulamaz. Deneme verileri Supabase'e otomatik aktarılmaz.

## Oturum davranışı

Bu ilk sürüm misafir oturumu kullanır. Sayfa yenilenince aynı tarayıcıdaki oturum devam eder. Görevler başka cihazda veya gizli sekmede görünmez. Tarayıcının site verileri silinirse oturuma ve önceki görevlere erişim kaybolur. Cihazlar arası erişim için daha sonra e-posta ile giriş eklenebilir.

Supabase anonim girişleri için hız sınırlaması vardır; üretim ortamında CAPTCHA ve kötüye kullanım önlemleri ayrıca kurulmalıdır. Bu paket hızlı bir prototiptir.

## Kontrol

- Görev ekle; sayfayı yenile; kayıt durmalı.
- Tamamlandı olarak işaretle; Tamamlanan filtresinde görünmeli.
- Görevi silmeyi iptal et; görev kalmalı. Silmeyi onayla; kayıt kaybolmalı.
- Gizli sekmede aynı siteyi aç; diğer oturumun görevlerini görmemelisin.
- Tab ile alanlara ve düğmelere erişebilmelisin. İşlem sonuçları ekran okuyucunun durum alanında duyurulur.

## Resmî kaynaklar

- https://supabase.com/docs/guides/auth/auth-anonymous
- https://supabase.com/docs/guides/database/postgres/row-level-security
- https://supabase.com/docs/guides/getting-started/api-keys
- https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site

## Dosyalar

- `index.html`: Sayfa, stiller ve uygulama kodu.
- `supabase.sql`: Tablo, indeks ve kullanıcıya özel erişim kuralları.
- `README.md`: Kurulum ve kontrol adımları.
