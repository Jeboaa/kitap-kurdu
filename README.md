<p align="center"><img src="kitap-kurdu.svg" width="128" alt="Kitap Kurdu"></p>

# Kitap Kurdu

[English below](#english)

PDF ve EPUB'ları e-kitap gibi okumak için sade, hafif, dokunmaya uygun bir okuyucu. Android telefonda,
[omalauncher](https://github.com/SimonSchubert/omalauncher) içinde çalışan Arch Linux ARM için yazıldı;
GTK4 olan masaüstü Linux'ta da çalışır.

Arayüz Türkçe ve İngilizce: sistem dili Türkçeyse Türkçe, başka her dilde kendiliğinden İngilizce açılır
(telefonda, Türkiye saat dilimi Türkçe sayılır; `KITAP_KURDU_LANG=tr` ya da `en` ile seçilebilir). Kitapların
dili fark etmez: her dilde PDF ve EPUB okunur.

Yalnızca okumak için: bölme, birleştirme ya da düzenleme yok.

- **E-mürekkep gibi ekran**: e-ink, sepya ve gece temaları (☀ ◐ ☾); göz yormayan sayfa ve yazı.
- **Metin modu**: PDF'in yazısı ekrana göre yeniden akar; yazı boyutu A− / A+ ile değişir.
- **EPUB**: bölümler, içindekiler, kapak ve resimler; ek bir kütüphane gerekmez.
- **Dokunma**: sola/sağa kaydırarak ya da ekranın kenarlarına dokunarak sayfa çevirme; sayfaya çift
  dokunarak 1x → 2x → 3x yakınlaştırma. İki parmakla yakınlaştırma hazır, launcher çoklu dokunmayı
  ilettiğinde çalışacak ([omalauncher#522](https://github.com/SimonSchubert/omalauncher/issues/522)).
- **Çift sayfa taramaları**: yan yana taranmış iki kitap sayfası ortadan bölünüp tek tek gösterilir
  (⋯ › Çift sayfayı böl ile kapatılabilir).
- **Kitaplık**: soluk kapak üzerinde okunur kitap adı, köşede PDF/EPUB etiketi; kaldığın yer ve yüzde.
- **Telefondaki klasörler**: omalauncher'da Linux'a izin verilen klasörlerdeki kitaplar listelenir;
  dokununca `~/Kitap Kurdu Kitaplığı` içine kopyalanıp açılır.
- **Yer imleri ve notlar, kitapta arama, yazı seçip kopyalama** (⋯ › Seç) ve **kitabı paylaşma**.

## Kurulum

Telefonun Linux'unda (root olarak):

```sh
git clone https://github.com/Jeboaa/kitap-kurdu
cd kitap-kurdu
./install.sh
```

Kurulum betiği pacman ile `python-gobject gtk4 poppler-glib python-cairo python-pillow` paketlerini kurar.
Sonra uygulama listesinden **Kitap Kurdu**'nu açın ya da `kitap-kurdu kitap.pdf` yazın. Kaldırmak için
`./uninstall.sh`.

Ayarlar, kaldığın yerler ve kapaklar `~/.local/share/kitap-kurdu` içinde durur. Hiçbir şey internete
gönderilmez.

### Masaüstü Linux'ta

Arch'ta aynı `./install.sh` ile kurulur. Başka dağıtımlarda paketleri kendi paket yöneticinizle kurup
(GTK4, PyGObject, Poppler GLib, pycairo, Pillow; ör. Debian/Ubuntu'da
`python3-gi gir1.2-gtk-4.0 gir1.2-poppler-0.18 python3-gi-cairo python3-pil`) `kitap-kurdu` dosyasını
PATH'e kopyalamak yeter. Masaüstünde "＋ Aç" masaüstünün dosya seçicisini açar ve kitaplar yerinde
açılır (kopyalanmaz), "Paylaş" yerine "Klasörde göster" vardır; telefon klasörleri bölümü yalnız
telefonda görünür.

## Lisans

MIT

---

<a id="english"></a>

# Kitap Kurdu (English)

*Kitap kurdu* is Turkish for "bookworm". A simple, light, touch-friendly reader for reading PDFs and EPUBs
like e-books. Written for Arch Linux ARM running inside [omalauncher](https://github.com/SimonSchubert/omalauncher)
on an Android phone; it runs on desktop Linux with GTK4 too.

The interface is in English and Turkish: Turkish when the system language is Turkish, English for every other
language, chosen by itself (on the phone, a Turkish time zone counts as Turkish; set `KITAP_KURDU_LANG=en` or `tr`
to choose). Books can be in any language.

For reading only: no splitting, merging or editing.

- **An e-ink-like screen**: e-ink, sepia and night themes (☀ ◐ ☾), easy on the eyes.
- **Text mode**: a PDF's text reflows to the screen; text size with A− / A+.
- **EPUB**: chapters, table of contents, cover and images, with no extra libraries.
- **Touch**: swipe left/right or tap the screen's edges to turn pages; double-tap a page to zoom
  1x → 2x → 3x. Pinch-to-zoom is ready and will work once the launcher forwards multi-touch
  ([omalauncher#522](https://github.com/SimonSchubert/omalauncher/issues/522)).
- **Two-page scans**: pages scanned side by side are split down the middle and shown one at a time
  (⋯ › Çift sayfayı böl turns this off).
- **Library**: a faded cover with the title readable over it and a PDF/EPUB badge in the corner;
  where you left off, and how far.
- **Phone folders**: books in the folders you let Linux reach in omalauncher are listed; a tap copies
  one into `~/Kitap Kurdu Kitaplığı` and opens it.
- **Bookmarks and notes, search in the book, selecting and copying text** (⋯ › Seç) and **sharing the book**.

## Install

In the phone's Linux (as root):

```sh
git clone https://github.com/Jeboaa/kitap-kurdu
cd kitap-kurdu
./install.sh
```

The script installs `python-gobject gtk4 poppler-glib python-cairo python-pillow` with pacman. Then open
**Kitap Kurdu** from the app drawer, or run `kitap-kurdu book.pdf`. `./uninstall.sh` removes it.

Settings, reading positions and covers are kept in `~/.local/share/kitap-kurdu`. Nothing is sent to the
internet.

### On desktop Linux

On Arch, the same `./install.sh`. On other distributions, install the packages with their package manager
(GTK4, PyGObject, Poppler GLib, pycairo, Pillow; on Debian/Ubuntu
`python3-gi gir1.2-gtk-4.0 gir1.2-poppler-0.18 python3-gi-cairo python3-pil`) and copy `kitap-kurdu`
into your PATH. On a desktop "＋ Aç" opens the desktop's file chooser and books open where they are
(nothing is copied), "Paylaş" becomes "Klasörde göster" (show in folder), and the phone folders section
shows only on the phone.

## License

MIT
