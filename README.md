# Antigravity Windows Cursors

Google Antigravity tarayıcı ajanının minimalist, keskin ve yüksek kontrastlı imleç estetiğinden ilham alınarak hazırlanmış, çoklu çözünürlüklü (`32px`, `48px`, `64px`, `96px`) **Windows fare imleç paketi**.

![Antigravity Windows Cursors Preview](assets/preview.png)

## Paket İçeriği (9 İmleç)

| Windows Rolü | Dosya | Tasarım Özeti |
| :--- | :--- | :--- |
| **Normal Seçim (`Arrow`)** | `cursors/antigravity_arrow.cur` | Saf beyaz dolgu, `#0F0F12` yuvarlatılmış kontur ve yumuşak gölge |
| **Arka Planda Çalışıyor (`AppStarting`)** | `cursors/antigravity_working.ani` | Ana ok + yanında 18 karelik akıcı Antigravity mavisi dönen yükleme halkası |
| **Bağlantı Seçimi (`Hand`)** | `cursors/antigravity_hand.cur` | Ok ucunda mavi hedef/tıklama halkası (Halkalı Antigravity Oku) |
| **Metin Seçimi (`IBeam`)** | `cursors/antigravity_ibeam.cur` | Sade, kavisli omuzlu beyaz `I-Beam` |
| **Yatay Boyutlandırma (`SizeWE`)** | `cursors/antigravity_ew.cur` | Ayrık ikiz dart oklar ve merkezde mavi tutma noktası |
| **Dikey Boyutlandırma (`SizeNS`)** | `cursors/antigravity_ns.cur` | Ayrık ikiz dart oklar ve merkezde mavi tutma noktası |
| **Çapraz Boyutlandırma 1 (`SizeNWSE`)** | `cursors/antigravity_nwse.cur` | Ayrık ikiz dart oklar ve merkezde mavi tutma noktası |
| **Çapraz Boyutlandırma 2 (`SizeNESW`)** | `cursors/antigravity_nesw.cur` | Ayrık ikiz dart oklar ve merkezde mavi tutma noktası |
| **Taşıma (`SizeAll`)** | `cursors/antigravity_move.cur` | 4 yönlü ayrık dart oklar ve merkezde mavi tutma noktası |

> **High-DPI Uyumlu:** Tüm statik imleçler `32px`, `48px`, `64px` ve `96px`; animasyonlu imleç ise `32px`, `48px` ve `64px` boyutlarını içerir. Windows ekran ölçeğine (`%100` – `%300`) göre bulanıklaşmadan ölçeklenir.

---

## Kurulum (1 Tıkla)

1. Repoyu indirin (**Code → Download ZIP**) ve klasöre çıkarın.
2. **`install.bat`** dosyasına çift tıklayın (veya PowerShell üzerinden `.\install.ps1` çalıştırın).
3. Yönetici izni gerekmez; imleçler `%LocalAppData%\AntigravityCursor` klasörüne kopyalanır ve Windows'ta anında aktif edilir.

## Varsayılan İmleçlere Dönüş

İstediğiniz zaman **`uninstall.bat`** dosyasına çift tıklayarak (veya `.\uninstall.ps1` çalıştırarak) tüm imleçleri orijinal Windows varsayılanlarına geri döndürebilirsiniz.

---

## Kaynaktan Yeniden Üretme ve Özelleştirme

Tüm `.cur`, `.ani` dosyaları ve `assets/preview.png` görseli, harici hiçbir araca ihtiyaç duymadan saf PowerShell + .NET `System.Drawing` ile üretilmiştir. Boyutları, renkleri veya gölgeleri özelleştirip yeniden derlemek için:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\build_all.ps1
```

## Lisans

Bu proje [MIT Lisansı](LICENSE) altında sunulmaktadır.
