# PeopleHub — İK Yönetim Sistemi

Ruby on Rails 8 ile geliştirilmiş, şirket içi kullanım için tasarlanmış **İnsan Kaynakları (HR/İK) yönetim platformu**.

Modern arayüz, rol bazlı yetkilendirme ve gerçek iş akışları (izin onayı, bordro, onboarding vb.) ile kurumsal bir İK yazılımı deneyimi sunar.

## Özellikler

### Temel İK
- Departman ve pozisyon yönetimi
- Çalışan kayıtları (sicil, maaş, departman, yönetici)
- İzin talebi ve onay akışı (çalışan → yönetici / İK)
- Devamsızlık ve mesai takibi
- Duyuru panosu
- Evrak yükleme (Active Storage)
- Bordro özeti
- Raporlama (CSV + yazdırılabilir HTML)
- Audit log (Türkçe işlem etiketleri)

### Gelişmiş Modüller
- **Profilim** — Kalan izin, kıdem, bordro ve izin geçmişi
- **Kalan izin hakkı** — Yıllık kota ve otomatik kontrol
- **Bildirimler** — Panel içi zil + e-posta (izin talepleri)
- **İzin takvimi** — Aylık görünüm
- **Performans değerlendirme** — 1–5 puan, hedef ve geri bildirim
- **İşe alım (ATS)** — İlan ve başvuru takibi
- **Onboarding** — Görev şablonları ve çalışana atama
- **Vardiya planı** — Vardiya tanımı ve haftalık atama
- **Fazla mesai** — Talep ve onay
- **Self-servis profil** — İK onaylı bilgi güncelleme
- **Organizasyon şeması** — Departman bazlı yapı
- **İK analitiği** — Grafikler ve metrikler
- **REST API v1** — JSON endpoint'ler

### Roller
| Rol | Yetkiler |
|-----|----------|
| **İK** | Tam erişim, raporlar, analitik, işe alım |
| **Yönetici** | Ekibi görüntüleme, izin onayı, performans |
| **Çalışan** | Kendi profili, izin talebi, bordro, evraklar |

## Teknoloji

- **Ruby** 3.3 · **Rails** 8.1
- **SQLite** (geliştirme) · **PostgreSQL**'e geçişe hazır
- **Bootstrap 5** + Bootstrap Icons
- **Hotwire** (Turbo + Stimulus)
- **Rails 8 Authentication** (session tabanlı giriş)
- **Active Storage** · **Action Mailer** · **Solid Queue**

## Kurulum

### Gereksinimler
- Ruby 3.3+
- Node.js 18+
- Bundler

### Adımlar

```bash
git clone https://github.com/sametozlu/rubyproje.git
cd rubyproje

bundle install
npm install
npm run build:css

rails db:migrate
rails db:seed

rails server
```

Tarayıcıda: **http://localhost:3000**

### Geliştirme (CSS izleme)

```bash
# Terminal 1
npm run watch:css

# Terminal 2
rails server
```

## Demo Hesaplar

Tüm hesapların şifresi: **`sifre123`**

| Rol | E-posta |
|-----|---------|
| İK | `ik@sirket.com` · `ik2@sirket.com` |
| Yönetici | `yonetici@sirket.com` · `satis.mudur@sirket.com` · `pazarlama.mudur@sirket.com` |
| Çalışan | `calisan@sirket.com` · `can.ozturk@sirket.com` · `selin.aydin@sirket.com` · ... |

Seed ile **18 kullanıcı** ve örnek departman, izin, bordro, iş ilanı verisi yüklenir.

## API (v1)

Oturum açtıktan sonra aynı cookie/session ile:

```http
GET /api/v1/employees
GET /api/v1/leave_requests
GET /api/v1/notifications
POST /api/v1/leave_requests
```

## Proje Yapısı

```
app/
├── controllers/     # Web + API controller'lar
├── models/          # User, Employee, LeaveRequest, ...
├── views/           # Bootstrap arayüz
├── services/        # NotificationService
└── mailers/         # İzin e-postaları
db/
├── migrate/         # Veritabanı şeması
└── seeds.rb         # Demo veriler
```

## Lisans

Bu proje eğitim ve portfolyo amaçlı geliştirilmiştir.

---

**Geliştirici:** [sametozlu](https://github.com/sametozlu)
