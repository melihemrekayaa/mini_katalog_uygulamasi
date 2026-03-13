# Mini Katalog Uygulaması

Bu proje, Flutter ile geliştirilmiş temel bir e-ticaret katalog uygulamasıdır. İçerisinde API'den gerçek verilerin çekilmesi, listelenmesi, detay sayfasına geçiş, arama/filtreleme ve basit bir sepet simülasyonu özellikleri barındırır.

## Özellikler
- **Dinamik Ürün Listeleme**: `fakestoreapi` kullanılarak ürünler JSON formatında anlık olarak çekilir ve GridView içerisinde listelenir.
- **Detay Ekranı**: Ürünlere tıklandığında `Navigator.push` ile detaylı ürün bilgileri, kategori etiketleri ve yıldız/puanlama sistemi gösterilir.
- **Arama Özelliği**: Ana sayfadaki arama çubuğu ile ürün adına veya kategorisine göre dinamik arama ve görüntüleme yapılabilir.
- **Sepet Simülasyonu**: Detay sayfasındaki "Sepete Ekle" butonu sayesinde ana ekrandaki sepet sayıcı artar ve kullanıcıya SnackBar ile Toast mesajı verilir.
- **Modern Arayüz**: Material 3 Design yönergeleri kullanılarak temiz ve estetik bir kullanıcı deneyimi sunulmuştur.

## Ekran Görüntüleri

| Ana Ekran | Arama Özelliği | Detay Sayfası |
| :---: | :---: | :---: |
| <img src="screenshots/1_ana_ekran.png" width="250"/> | <img src="screenshots/2_arama.png" width="250"/> | <img src="screenshots/3_detay.png" width="250"/> |

| Sepete Ekle Toastı | Sepet Sayısı Güncellemesi |
| :---: | :---: |
| <img src="screenshots/4_sepete_ekle.png" width="250"/> | <img src="screenshots/5_sepet_sayisi.png" width="250"/> |

## Kullanılan Teknolojiler
- **Flutter & Dart**: Mobil uygulama altyapısı ve iş mantığı.
- **`http` Paketi**: JSON verilerini çekmek için HTTP istekleri oluşturur. API olarak `https://fakestoreapi.com/products` kullanılmıştır.
- **Material 3**: Güncel Google UI kütüphanesi.

## Proje Klasör Yapısı
Proje temiz ve sürdürülebilir bir mimari sunması amacıyla şu şekilde bölümlendirilmiştir:
- `lib/models/`: `Product` modeli, JSON çözümleme (`fromJson`/`toJson`).
- `lib/services/`: API'den veri çeken ağ katmanı sınıfı (`DataService.getProducts()`).
- `lib/screens/`: Ana uygulama ekranları (`HomeScreen` ve `ProductDetailScreen`).
- `lib/widgets/`: Tekrar kullanılabilir arayüz elemanları (`ProductCard`).

## Kurulum ve Çalıştırma
Aşağıdaki adımları izleyerek projeyi indirin ve cihazınız/emülatörünüz üzerinde test edin:
1. Depoyu klonlayın:
   ```bash
   git clone <sizin-repo-linkiniz>
   ```
2. Proje dizinine girin:
   ```bash
   cd mini_katalog_uygulamasi
   ```
3. Gerekli paketleri indirin:
   ```bash
   flutter pub get
   ```
4. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

## Eğitim Kazanımları
Bu uygulama, bir haftalık Flutter eğitiminin son projesi olarak hazırlanmış olup aşağıdaki temel bilgileri kapsamakta ve pratikte uygulanmasını sağlamaktadır:
- `StatelessWidget` ve `StatefulWidget` kavramları ve State yönetimi oluşturulması.
- API'dan JSON verisi çekme süreci ve Dart objelerine (Model Sınıfları) bağlama.
- Çekilen görsellerin ağ üzerinden yüklenmesi (`Image.network`) ve hata/yükleniyor durumlarının yönetimi.
- `Navigator` yapısıyla sayfalar arası geçiş ve veri taşıma kavramlarının örneklenmesi.
- Custom UI widget'ları (`Card`, `Column`, `Row`, `GridView.builder`) ile modüler bileşenler kurgulama.
