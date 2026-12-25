RVPanel v1.0.0   /   RV There Yet?   /   Despical
https://despical.dev

TÜRKÇE

Oyun sırasında Insert tuşuna bas. İlk kurulum İngilizce açılır. Panel settings > Language > Türkçe seçeneğine tıkla. Önceki sürümden kalan ayarlarında dil seçimi yoksa panel Türkçe açılır. Değişiklikler otomatik kaydedilir.

KURULUM VE GÜNCELLEME
1. Oyunu kapat. Windows için RV There Yet? ile uyumlu UE4SS’i ayrıca kur. Geliştirme ortamında UE4SS 4.0.0 Experimental (35126df9) ve Unreal Engine 5.6 kullanıldı. Diğer sürümlerle uyumluluk doğrulanmadı.
2. Oyun dizininde Ride\Binaries\Win64\ue4ss\Mods klasörünü aç. Güncelleme yapıyorsan eski RVPanel klasörünü Mods dışına taşı. Eski bağımsız RVFullRepair, RVReal4x4, RVEngineControl, RVCamera, RVAutomatic, RVTurbo ve RVPlayerGuard klasörleri varsa onları da dışarı taşı. UE4SS ve ortak yardımcı klasörlerini koru.
3. Arşivdeki RVPanel klasörünü doğrudan Mods içine çıkar. Mods\RVPanel\Scripts\main.lua ve Mods\RVPanel\enabled.txt dosyalarını kontrol et. İç içe iki RVPanel klasörü oluşmamalı.
4. Oyuna gir. Insert çalışmazsa eski menü tuşunu kontrol et. ue4ss\UE4SS.log içinde [RVPanel] Ready satırını ara. Aynı girişleri veya araç sistemlerini yöneten başka modları birlikte çalıştırmaktan kaçın.

VARSAYILAN TUŞLAR
Insert    Paneli açar veya kapatır. Esc, etkin işlemi iptal eder veya menüyü kapatır.
F6        Bindiğin veya yakınındaki karavanı tamir eder. Aracı düzeltme seçeneği ayrıca açılır.
F5        Araç hasar korumasını açar veya kapatır.
F7        Otomatik, 4x4 ve Orijinal arasında geçiş yapar. Otomatik mod düşük hızda patinaja tepki verir.
F8        Motoru araç içinden veya yakınından çalıştırır ve durdurur. Elle durdurduğunda varsayılan olarak tekrar F8’e basana kadar W ile marş devre dışı kalır.
B         Sürüş kamerasını değiştirir. Tekerleği geri kaydırarak dışarı çıkabilir, yakınlaştırarak içeri dönebilirsin.
W / S     İleri sürüş / fren ve geri vites. Durduğunda Space basılıysa 0,2 saniye, sürüş tuşları serbestse 0,7 saniye sonra park devreye girer.
M         Turboyu açar veya kapatır. Sol Shift basılı tutulduğu sürece güç verir. Turbo sekmesinden birini veya ikisini seçebilirsin.
F4        Oyuncu ölümsüzlüğünü açar veya kapatır.

ZAMAN VE HAVA DURUMU
Zaman sekmesinden Güneşli, Bulutlu, Yağmurlu veya Sisli seçeneklerinden birini seç. Yağmur şiddetini değiştirdiğinde Yağmurlu seçilir. %0 yağışı durdurur, bulutlar kalır. Hava durumu satırındaki Oyun seçeneği saati değiştirmeden kontrolü oyuna bırakır. Haritada Ultra Dynamic Weather desteği gerekir.
Özel saat kaydırıcısı 10 dakika, yanındaki oklar bir dakika ilerletir veya geri alır. Gündüz, öğle, alacakaranlık ve gece ışığını ayrı ayrı ayarlayabilirsin. Gece başlangıçta %55. Orijinal ışık için dördünü de %100 yap. Bu ayarlar oyun saatinde de geçerlidir.
Oyun seçeneği önceki saati geri getirir. Gündüz 09.00, Öğle 12.00 ve Gece 22.00 olarak ayarlanır. Gün döngüsü seçtiğin saatten başlar. Bir gün varsayılan olarak 30 dakika sürer. Süreyi 5–120 dakika arasında ayarlayabilirsin. Döngüyü kapatırsan seçtiğin saate dönersin. Saat göstergesini ayrıca açabilirsin. Özellik haritaya ve oturuma bağlıdır.

Her sekmede aşağı kaydırarak Gösterge bölümüne ve sıfırlama düğmesine ulaşabilirsin. Taşı seçeneğiyle yazıyı sürükleyip bırak. Sağ tık iptal eder. Enter yazıyı kaydeder, Ctrl+A tümünü seçer. Tüm ayarları sıfırladığında dil tercihin korunur.

SINIRLAMALAR VE KALDIRMA
Tamir, koruma ve uzaktan kontak için tek oyunculu oturum veya oturum sahipliği gerekir. Katılımcılarda davranış değişebilir. Kamera ve gösterge ayarları yereldir. Çok oyunculuda oturum sahibinin onayını al. Modu kaldırmak, oyunun kaydettiği tamirleri geri almaz.
Oyunu kapat ve yalnızca Mods\RVPanel klasörünü kaldır. Tercihlerini de silmek istiyorsan %LOCALAPPDATA%\Ride\Saved\RVPanel.ini dosyasını kaldır. Güncellemede ayarları korumak için bu dosyayı bırak.

Sürüm 1.0.0   /   İlk iki dilli sürüm
