-- SPDX-License-Identifier: GPL-3.0-only
-- Copyright (C) 2026 Despical
-- RVPanel | Despical
local builtin=require
local registry={}
local language="Türkçe"
local english={
    ["Sarı"]="Yellow",
    ["Yeşil"]="Green",
    ["Kırmızı"]="Red",
    ["Sol alt"]="Bottom left",
    ["Sağ alt"]="Bottom right",
    ["Sol üst"]="Top left",
    ["Sağ üst"]="Top right",
    ["Alt orta"]="Bottom center",
    ["Üst orta"]="Top center",
    ["Paneli açıp kapatan tuş. Yeni tuş atamak için tıkla."]="Click to assign a new key for opening and closing the panel.",
    ["Tamir ve kontak gibi kısa bildirimleri gösterir."]="Show brief messages for repairs, ignition and other actions.",
    ["Sadece menü arka planının görünürlüğünü değiştirir."]="Change the opacity of the panel background.",
    ["Seçtiğin parçaları tamir eder. Araç dışındaysan en yakın karavanı bulur."]="Repair selected parts. On foot, target the nearest RV in range.",
    ["Aracın hasar korumasını açar veya kapatır."]="Toggle damage protection for the RV.",
    ["Karavana gelen yeni hasarı engeller. Oyuncu koruması ayrıdır."]="Prevent new damage to the RV. Player protection is separate.",
    ["Araç dışındayken tamirin erişebildiği mesafe."]="Maximum repair distance when outside the RV.",
    ["Eksik dış panelleri geri takar ve gövde sağlığını hesaplar."]="Reattach missing panels and recalculate body health.",
    ["Motor ve şasi dahil aracın kayıtlı hasarını sıfırlar."]="Clear recorded damage to the engine and frame.",
    ["Tekerlek bağlantılarını ve vidaları onarır."]="Repair wheel mounts and screws.",
    ["Tamir sırasında karavanın yönünü koruyup yana yatıklığı ve eğimi sıfırlar."]="Level the RV during repairs while keeping its heading.",
    ["Otomatik, 4x4 ve orijinal çekiş arasında geçiş yapar."]="Cycle between Auto, 4x4 and Stock drive modes.",
    ["Otomatik: Patinajda önleri devreye alır.\n4x4: Dört tekeri kullanır.\nOrijinal: Aracın kendi çekişini geri getirir."]="Auto engages the front wheels on slip. Stock restores the original drive.",
    ["Düşük değer, daha az patinajda ön tekerleri devreye alır."]="Lower values engage the front wheels with less slip.",
    ["Tutuş geri gelince ön çekişin bırakılacağı en erken süre."]="Minimum time before front drive disengages after grip returns.",
    ["Çekişin değişebileceği en yüksek hız. Virajda geçiş ertelenebilir."]="Limit speed for drive changes. Turns may delay engagement.",
    ["Sürücü koltuğunda veya karavanın yakınında motoru açıp kapatır."]="Start or stop the engine from the driver's seat or nearby.",
    ["Araç dışından kontağa erişebileceğin mesafe."]="Maximum ignition range outside the RV.",
    ["Motor kapalıyken W ile otomatik marş alır."]="Press W to start the engine automatically.",
    ["Kontak tuşuyla stop ettiğinde, tekrar aynı tuşa basana kadar otomatik marşı engeller."]="After a manual stop, use the ignition key again to allow automatic starts.",
    ["Sürücü koltuğunda iç ve dış kamera arasında geçiş yapar."]="Switch between first and third person while driving.",
    ["İlk sürüşe aracın arkasındaki kamerayla başlarsın."]="Begin your first drive with the camera behind the RV.",
    ["Dış kameranın araçtan başlangıç uzaklığı."]="Initial distance between the camera and the RV.",
    ["Dış kameranın karavana göre yüksekliği."]="Height of the external camera above the RV.",
    ["Tekerleğin her kademesinde kameranın hareket edeceği mesafe."]="Camera movement per scroll step.",
    ["Kamera, aracın hareketlerini küçük bir gecikmeyle takip eder."]="Follow the RV with a slight delay.",
    ["Geri kaydırınca dış kameraya geçer. En yakında ileri kaydırınca tekrar içeri girer."]="Scroll back to enter third person. Zoom all the way in to return to first person.",
    ["Gaz ve hız durumuna göre ileri vitesleri otomatik seçer."]="Select forward gears based on throttle and speed.",
    ["S ile fren yapar, araç yavaşlayınca geri vitese geçer. W ileri sürüşü seçer."]="S brakes and then reverses at low speed. W selects drive.",
    ["Devir veya hız düşünce motor zorlanmadan vites küçültür."]="Downshift when speed or engine RPM drops.",
    ["Gaz verirken devir bu sınırın altına inerse vites küçültmeyi dener."]="Try a downshift below this RPM while accelerating.",
    ["Hız bu değerin altına düşünce birinci vitese iner."]="Select first gear below this speed.",
    ["Hız bu değerin altına düşünce üst viteslerden ikinciye iner."]="Drop from higher gears to second below this speed.",
    ["Kısa hız düşüşlerinde gereksiz vites değişimini önleyen bekleme süresi."]="Wait before downshifting to ignore brief dips in speed.",
    ["Bir basış turboyu açar, ikinci basış kapatır."]="Press once to enable turbo and again to turn it off.",
    ["Yalnızca tuşa basılı tuttuğun sürece turbo verir."]="Use turbo only while holding the key.",
    ["Sürekli: Bir basışla açılır, tekrar basınca kapanır.\nBasılı: Tuşu bıraktığında turbo durur.\nİkisi: Her iki tuş da çalışır."]="Toggle stays on. Hold stops on release. Both enables both keys.",
    ["Motorun turbo gücünü ayarlar. Yüksek değerlerde tutuş zorlaşabilir."]="Adjust boost strength. Higher values can reduce traction.",
    ["Kendi karakterinin hasar korumasını açar veya kapatır."]="Toggle damage protection for your character.",
    ["Karakterinin hasar almasını engeller. Tek oyuncuda veya host olduğunda çalışır."]="Prevent player damage in solo play or as the host.",
    ["Araç korumalı"]="RV protected",
    ["Çekiş"]="Drive",
    ["Dış kamera"]="Third person",
    ["Ölümsüz"]="Invincible",
    ["Bu özellik etkinken gösterge yazısını ekranda gösterir."]="Show a HUD label while this feature is active.",
    ["Gösterge adını düzenle. Enter kaydeder, sağ tık iptal eder."]="Edit the label. Enter saves and right-click cancels.",
    ["Durunca Space basılıysa 0,2 sn, değilse 0,7 sn sonra P’ye geçer. W veya S ile kalk."]="Park after 0.2 s at rest with Space held, or 0.7 s otherwise. Press W or S to move.",
    ["Sadece bu göstergenin yazı rengini değiştirir."]="Change the text color of this indicator only.",
    ["Yalnız bu bölümün tuşlarını ve ayarlarını geri yükler."]="Restore the controls and settings for this tab only.",
    ["Bu göstergenin yazı boyutunu ayarlar."]="Set the font size for this label.",
    ["Oklarla konum seç veya Taşı ile yazıyı sürükle."]="Use the arrows for presets or select Move to drag the label.",
    ["Sürekli tek basışla açılıp kapanır. Basılı, tuşu bırakınca durur. İkisi her iki tuşu kullanır."]="Toggle stays on until pressed again. Hold stops on release. Both enables both keys.",
    ["Otomatik patinajda önleri devreye alır. 4x4 sürekli çalışır. Orijinal oyun ayarını kullanır."]="Auto engages front drive on slip. 4x4 stays engaged. Stock restores the original setup.",
    ["Panel ayarları"]="Panel settings",
    ["Tamir ve koruma"]="Repair & guard",
    ["Çekiş sistemi"]="Drivetrain",
    ["Motor kontrolü"]="Engine control",
    ["Şanzıman"]="Transmission",
    ["Ölümsüzlük sadece kendi karakterini korur."]="Invincibility protects your own character only.",
    ["Panel dilini, menü tuşunu ve bildirimleri yönet."]="Choose your language, panel key and notifications.",
    ["Düzeltme açıkken tamir tuşu aracı da tekerleri üzerine indirir."]="Enable leveling to put the RV back on its wheels during repairs.",
    ["Otomatik mod düşük hızda patinajı algılar ve ön tekerleri devreye alır."]="Auto engages the front wheels when the rear wheels slip at low speed.",
    ["Kontak tuşuyla araç dışından da motoru açıp kapat."]="Use the ignition key from inside or near the RV.",
    ["Dış kameranın konumunu ve tekerlekle yakınlaştırmayı ayarla."]="Adjust third-person view and scroll wheel zoom.",
    ["Vites küçültme ve otomatik park ayarlarını düzenle."]="Choose when to downshift and park automatically.",
    ["Turboyu sürekli aç veya yalnızca tuşu basılı tutarken kullan."]="Toggle turbo or hold a key for a short boost.",
    ["Sol Shift"]="Left Shift",
    ["Sağ Shift"]="Right Shift",
    ["Sol Alt"]="Left Alt",
    ["Sağ Alt"]="Right Alt",
    ["Boşluk"]="Space",
    ["Orta fare"]="Middle mouse",
    ["Gösterge"]="Indicator",
    ["Zaman"]="Time",
    ["Saat"]="Time",
    ["Hava durumu"]="Weather",
    ["Güneşli"]="Sunny",
    ["Bulutlu"]="Cloudy",
    ["Yağmurlu"]="Rainy",
    ["Sisli"]="Foggy",
    ["Yağmur şiddeti (%)"]="Rain intensity (%)",
    ["Hava sistemi bekleniyor"]="Waiting for the weather system",
    ["Saati değiştirmeden havayı seç. Oyun seçeneği hava kontrolünü oyuna bırakır."]="Choose weather independently of time. Game returns control to the game.",
    ["Kaydırıcı yağmuru seçer. %0 yağışı durdurur, %100 en yoğun yağıştır."]="Moving the slider selects Rainy. 0% stops the rain and 100% gives the heaviest rain.",
    ["Özel saat"]="Custom time",
    ["Gündüz ışığı (%)"]="Day brightness (%)",
    ["Öğle ışığı (%)"]="Noon brightness (%)",
    ["Alacakaranlık (%)"]="Twilight (%)",
    ["Gece ışığı (%)"]="Night brightness (%)",
    ["Sürükleyerek saati seç. Oklar birer dakika değiştirir."]="Drag to set the time. Use the arrows for one-minute adjustments.",
    ["Gündüz parlaklığı. %100 oyunun kendi değeridir."]="Daylight brightness. 100% uses the original value.",
    ["Öğleye yaklaşırken gündüzden bu değere yumuşak geçiş yapılır."]="Daylight blends into this brightness around noon.",
    ["Gün doğumu ve gün batımının parlaklığını ayarlar."]="Adjust the brightness of sunrise and sunset.",
    ["Daha karanlık geceler için azalt. %100 oyunun kendi değeridir."]="Lower for darker nights. 100% restores the original brightness.",
    ["Günün saati"]="Time of day",
    ["Oyun"]="Game",
    ["Gündüz"]="Day",
    ["Öğle"]="Noon",
    ["Gece"]="Night",
    ["Gün döngüsü"]="Day cycle",
    ["Tam gün (dk)"]="Full day (min)",
    ["Gökyüzü bekleniyor"]="Waiting for the sky to load",
    ["Saati, hava durumunu ve ışığı ayarla."]="Adjust the time, weather and lighting.",
    ["Oyun eski saati geri getirir. Gündüz 09.00, öğle 12.00, gece 22.00."]="Game restores the original time. Day starts at 09:00, noon at 12:00 and night at 22:00.",
    ["Saat seçilen zamandan ilerler. Kapatınca seçilen saate geri döner."]="Time advances from the preset. Turn this off to return to the selected time.",
    ["Oyunda 24 saatin kaç gerçek dakikada geçeceğini belirler."]="Real minutes per full 24-hour cycle.",
    ["Yazı rengi  /  "]="Text color  /  ",
    ["Gösterge adını geri yükle  •  "]="Restore label  •  ",
    ["Özel"]="Custom",
    ["Taşı"]="Move",
    ["Yeni tuşa bas"]="Press a key",
    ["Açık"]="On",
    ["Kapalı"]="Off",
    ["Tüm ayarları sıfırla"]="Reset all settings",
    ["Bu mod Despical tarafından geliştirilmiştir. Ulaşmak için tıklayın."]="Developed by Despical. Click to get in touch.",
    ["Yeni tuşa bas. Sağ tıkla vazgeç."]="Press a new key. Right-click or press Esc to cancel.",
    ["Enter ile kaydet, sağ tıkla vazgeç. Ctrl + A tüm yazıyı seçer."]="Enter saves. Right-click cancels. Ctrl + A selects all text.",
    ["Bu mod sıfırlansın mı?"]="Reset this feature?",
    ["Tüm ayarlar sıfırlansın mı?"]="Reset all settings?",
    [" ayarları ve tuşları"]=" settings and key bindings",
    ["Tuşlar, panel ve sekiz özelliğin ayarları"]="Panel settings and all eight features",
    ["varsayılan değerlere dönecek."]="will return to their defaults.",
    ["Vazgeç"]="Cancel",
    ["Sıfırla"]="Reset",
    ["Yazıyı sürükle ve bırak    /    Sağ tıkla vazgeç"]="Drag the label and release    /    Right-click to cancel",
    ["Otomatik vites"]="Automatic transmission",
    ["S ile geri vites"]="Reverse with S",
    ["Durunca P’ye geç"]="Park when stopped",
    ["Düşük devir desteği"]="Downshift assist",
    ["Alt devir (RPM)"]="Low RPM threshold",
    ["1. vitese in (km/h)"]="First gear (km/h)",
    ["2. vitese in (km/h)"]="Second gear (km/h)",
    ["Kamera değiştir"]="Switch camera",
    ["Dış kamerayla başla"]="Start in third person",
    ["Yükseklik (cm)"]="Height (cm)",
    ["Zoom adımı"]="Zoom step",
    ["Yumuşak takip"]="Smooth follow",
    ["Tekerlekle kamera geçişi"]="Scroll to switch views",
    ["Menzilde karavan yok"]="No RV in range",
    ["Uzaktan kontrol için host gerekli"]="Remote ignition requires the host",
    ["Motor kapalı"]="Engine off",
    ["Marş"]="Starting engine",
    ["Uzaktan erişim (m)"]="Remote range (m)",
    ["Gazla çalıştır"]="Start with W",
    ["Elle stop edince kilitle"]="Respect manual stop",
    ["Motor çalışıyor"]="Engine running",
    ["Hasar koruması kapalı"]="RV protection off",
    ["Koruma için host gerekli"]="RV protection requires the host",
    ["Hasar koruması açık"]="RV protection on",
    ["Koruma uygulanamadı"]="Could not apply protection",
    ["Koruma tuşu"]="Protection key",
    ["Hasar koruması"]="Damage protection",
    ["Gövde"]="Body panels",
    ["Motor ve şasi"]="Engine and frame",
    ["Tekerler ve vidalar"]="Wheels and screws",
    ["Aracı düzelt"]="Level RV",
    ["Tamir için host gerekli"]="Repair requires the host",
    ["Tamir seçenekleri kapalı"]="All repair options are off",
    ["   Araç düzeltildi"]="   RV leveled",
    ["   Araç düzeltilemedi"]="   Leveling failed",
    ["Eksik tamir"]="Partial repair",
    ["Oyuncu koruması kapalı"]="Player protection off",
    ["Karakter bekleniyor"]="Waiting for character",
    ["Oyuncu koruması için host gerekli"]="Player protection requires the host",
    ["Oyuncu koruması açık"]="Player protection on",
    ["Ölümsüzlük tuşu"]="Invincibility key",
    ["Ölümsüzlük"]="Invincibility",
    ["Mod değiştir"]="Cycle drive mode",
    ["Kayma eşiği (%)"]="Slip threshold (%)",
    ["Bırakma süresi (sn)"]="Release delay (s)",
    ["Geçiş hızı (km/h)"]="Speed limit (km/h)",
    ["Çekiş: "]="Drive: ",
    ["Sürekli turbo"]="Toggle turbo",
    ["Basılı tut"]="Hold for turbo",
    ["İkisi"]="Both",
    ["Sürekli"]="Toggle",
    ["Basılı"]="Hold",
    ["Güç çarpanı"]="Boost multiplier",
    ["Turbo açık"]="Turbo on",
    ["Turbo kapalı"]="Turbo off",
    ["Ayarlar kaydedilemedi"]="Could not save settings",
    ["Ekranda göster"]="Show on screen",
    ["Gösterge yazısı"]="Label text",
    ["Yazı boyutu"]="Font size",
    ["Yazı rengi"]="Text color",
    ["Bu modu sıfırla"]="Reset this feature",
    ["Menü"]="Menu key",
    ["Arka plan (%)"]="Background (%)",
    ["Ayarlar sıfırlandı"]="Settings reset",
    [" kullanımda: "]=" already used by ",
    ["Turuncu"]="Orange",
    ["Beyaz"]="White",
    ["Turkuaz"]="Teal",
    ["Mavi"]="Blue",
    ["Pembe"]="Pink",
    ["Motor"]="Engine",
    ["Otomatik"]="Auto",
    ["Kamera"]="Camera",
    ["Oyuncu"]="Player",
    ["Karavan"]="RVPanel",
    ["Kontak"]="Ignition",
    ["Tamir"]="Repair",
    ["Orijinal"]="Stock",
    ["Kontrol"]="Mode",
    ["Konum"]="Position",
    ["Bildirimler"]="Notifications",
    ["Dil"]="Language",
    ["Fare 4"]="Mouse 4",
    ["Fare 5"]="Mouse 5",
    ["Bekleme (sn)"]="Delay (s)",
    ["Mesafe (cm)"]="Distance (cm)",
    ["Menzil (m)"]="Range (m)",
    [" oto"]=" auto",
    ["Panel dilini anında değiştirir. Özel gösterge adları korunur."]="Switch languages immediately. Custom labels are preserved.",
 }
local function tr(v)
    if language=="English" then return english[v] or v end
    return v
end
local function hudText(m,v)
    if v==m.defaultLabel then return tr(v) end
    return v
end
local release="v1.0.0"
local palette={"Turuncu","Beyaz","Sarı","Yeşil","Turkuaz","Mavi","Pembe","Kırmızı"}
local spots={"Sol alt","Sağ alt","Sol üst","Sağ üst","Alt orta","Üst orta"}
local function cycle(v,d)
    for i,n in ipairs(spots) do if n==v then return spots[(i-1+d)%#spots+1] end end
    return spots[1]
end
local function clamp(v,a,b) return math.min(b,math.max(a,v)) end
local function require(n) return registry[n] or builtin(n) end

registry["tips"]=(function()
local help={
Panel={open="Paneli açıp kapatan tuş. Yeni tuş atamak için tıkla.",
tips="Tamir ve kontak gibi kısa bildirimleri gösterir.",
opacity="Sadece menü arka planının görünürlüğünü değiştirir."},
RVFullRepair={key="Seçtiğin parçaları tamir eder. Araç dışındaysan en yakın karavanı bulur.",
guardKey="Aracın hasar korumasını açar veya kapatır.",
protect="Karavana gelen yeni hasarı engeller. Oyuncu koruması ayrıdır.",
range="Araç dışındayken tamirin erişebildiği mesafe.",
body="Eksik dış panelleri geri takar ve gövde sağlığını hesaplar.",
internal="Motor ve şasi dahil aracın kayıtlı hasarını sıfırlar.",
wheels="Tekerlek bağlantılarını ve vidaları onarır.",
upright="Tamir sırasında karavanın yönünü koruyup yana yatıklığı ve eğimi sıfırlar."},
RVReal4x4={key="Otomatik, 4x4 ve orijinal çekiş arasında geçiş yapar.",
mode="Otomatik: Patinajda önleri devreye alır.\n4x4: Dört tekeri kullanır.\nOrijinal: Aracın kendi çekişini geri getirir.",
slip="Düşük değer, daha az patinajda ön tekerleri devreye alır.",
delay="Tutuş geri gelince ön çekişin bırakılacağı en erken süre.",
limit="Çekişin değişebileceği en yüksek hız. Virajda geçiş ertelenebilir."},
RVEngineControl={key="Sürücü koltuğunda veya karavanın yakınında motoru açıp kapatır.",
range="Araç dışından kontağa erişebileceğin mesafe.",
auto="Motor kapalıyken W ile otomatik marş alır.",
hold="Kontak tuşuyla stop ettiğinde, tekrar aynı tuşa basana kadar otomatik marşı engeller."},
RVCamera={key="Sürücü koltuğunda iç ve dış kamera arasında geçiş yapar.",
start="İlk sürüşe aracın arkasındaki kamerayla başlarsın.",
distance="Dış kameranın araçtan başlangıç uzaklığı.",
height="Dış kameranın karavana göre yüksekliği.",
step="Tekerleğin her kademesinde kameranın hareket edeceği mesafe.",
smooth="Kamera, aracın hareketlerini küçük bir gecikmeyle takip eder.",
scroll="Geri kaydırınca dış kameraya geçer. En yakında ileri kaydırınca tekrar içeri girer."},
RVAutomatic={enabled="Gaz ve hız durumuna göre ileri vitesleri otomatik seçer.",
reverse="S ile fren yapar, araç yavaşlayınca geri vitese geçer. W ileri sürüşü seçer.",
kick="Devir veya hız düşünce motor zorlanmadan vites küçültür.",
rpm="Gaz verirken devir bu sınırın altına inerse vites küçültmeyi dener.",
first="Hız bu değerin altına düşünce birinci vitese iner.",
second="Hız bu değerin altına düşünce üst viteslerden ikinciye iner.",
delay="Kısa hız düşüşlerinde gereksiz vites değişimini önleyen bekleme süresi."},
RVTurbo={key="Bir basış turboyu açar, ikinci basış kapatır.",
hold="Yalnızca tuşa basılı tuttuğun sürece turbo verir.",
mode="Sürekli: Bir basışla açılır, tekrar basınca kapanır.\nBasılı: Tuşu bıraktığında turbo durur.\nİkisi: Her iki tuş da çalışır.",
power="Motorun turbo gücünü ayarlar. Yüksek değerlerde tutuş zorlaşabilir."},
RVTime={weather="Saati değiştirmeden havayı seç. Oyun seçeneği hava kontrolünü oyuna bırakır.",
 rain="Kaydırıcı yağmuru seçer. %0 yağışı durdurur, %100 en yoğun yağıştır.",
 custom="Sürükleyerek saati seç. Oklar birer dakika değiştirir.",
 dayLight="Gündüz parlaklığı. %100 oyunun kendi değeridir.",
 noonLight="Öğleye yaklaşırken gündüzden bu değere yumuşak geçiş yapılır.",
 duskLight="Gün doğumu ve gün batımının parlaklığını ayarlar.",
 nightLight="Daha karanlık geceler için azalt. %100 oyunun kendi değeridir.",
 period="Oyun eski saati geri getirir. Gündüz 09.00, öğle 12.00, gece 22.00.",
 cycle="Saat seçilen zamandan ilerler. Kapatınca seçilen saate geri döner.",
 minutes="Oyunda 24 saatin kaç gerçek dakikada geçeceğini belirler."},
RVPlayerGuard={key="Kendi karakterinin hasar korumasını açar veya kapatır.",
enabled="Karakterinin hasar almasını engeller. Tek oyuncuda veya host olduğunda çalışır."}}
local labelsHUD={
 RVFullRepair={"Araç korumalı",true},RVReal4x4={"Çekiş",true},RVEngineControl={"Motor",false},
 RVCamera={"Dış kamera",false},RVAutomatic={"Otomatik",false},RVTurbo={"Turbo",true},
 RVTime={"Saat",false},RVPlayerGuard={"Ölümsüz",true}}
local function hint(m,o)
    if o[1]=="language" then return "Panel dilini anında değiştirir. Özel gösterge adları korunur." end
    if o[1]=="hud" then return "Bu özellik etkinken gösterge yazısını ekranda gösterir." end
    if o[1]=="label" then return "Gösterge adını düzenle. Enter kaydeder, sağ tık iptal eder." end
    if o[1]=="park" then return "Durunca Space basılıysa 0,2 sn, değilse 0,7 sn sonra P’ye geçer. W veya S ile kalk." end
    if o[1]=="color" then return "Sadece bu göstergenin yazı rengini değiştirir." end
    if o[1]=="reset" then return "Yalnız bu bölümün tuşlarını ve ayarlarını geri yükler." end
    if o[1]=="size" then return "Bu göstergenin yazı boyutunu ayarlar." end
    if o[1]=="pos" then return "Oklarla konum seç veya Taşı ile yazıyı sürükle." end
    if m.id=="RVTurbo" and o[1]=="mode" then return "Sürekli tek basışla açılıp kapanır. Basılı, tuşu bırakınca durur. İkisi her iki tuşu kullanır." end
    if m.id=="RVReal4x4" and o[1]=="mode" then return "Otomatik patinajda önleri devreye alır. 4x4 sürekli çalışır. Orijinal oyun ayarını kullanır." end
    return help[m.id][o[1]]
end
return {hint=hint,labels=labelsHUD}

end)()

registry["layout"]=(function()
-- All dimensions are local Slate units. Drawing and hit testing use the same boxes.
local M={W=940,H=612}
local titles={Panel="Panel ayarları",RVFullRepair="Tamir ve koruma",RVReal4x4="Çekiş sistemi",
    RVEngineControl="Motor kontrolü",RVCamera="Kamera",RVAutomatic="Şanzıman",RVTurbo="Turbo",RVPlayerGuard="Oyuncu",RVTime="Zaman"}
local desc={RVTime="Saati, hava durumunu ve ışığı ayarla.",RVPlayerGuard="Ölümsüzlük sadece kendi karakterini korur.",Panel="Panel dilini, menü tuşunu ve bildirimleri yönet.",
 RVFullRepair="Düzeltme açıkken tamir tuşu aracı da tekerleri üzerine indirir.",
 RVReal4x4="Otomatik mod düşük hızda patinajı algılar ve ön tekerleri devreye alır.",
 RVEngineControl="Kontak tuşuyla araç dışından da motoru açıp kapat.",
 RVCamera="Dış kameranın konumunu ve tekerlekle yakınlaştırmayı ayarla.",
 RVAutomatic="Vites küçültme ve otomatik park ayarlarını düzenle.",
 RVTurbo="Turboyu sürekli aç veya yalnızca tuşu basılı tutarken kullan."}
local labels={LeftShift="Sol Shift",RightShift="Sağ Shift",LeftAlt="Sol Alt",RightAlt="Sağ Alt",SpaceBar="Boşluk",
 MiddleMouseButton="Orta fare",ThumbMouseButton="Fare 4",ThumbMouseButton2="Fare 5"}
local function fmt(v)
    if type(v)=="number" then return (string.format("%g",v):gsub("[.,]",language=="English" and "." or ",")) end
    return tr(labels[v] or v)
end
local function slide(o,mx)
    local p=math.min(1,math.max(0,(mx-574)/178))
    if o[1]=="custom" then return math.min(1439,math.floor(p*144+0.5)*10) end
    local ticks=math.floor((o[5]-o[4])/o[6]+0.5)
    local n=o[4]+math.floor(p*ticks+0.5)*o[6]
    return math.min(o[5],math.floor(n*100+0.5)/100)
end
function M.paint(s,draw)
    local mx,my=s.mx,s.my
    local m=s.mods[s.tab]
    local hit
    local function over(x,y,w,h)
        return mx>=x and my>=y and mx<x+w and my<y+h
    end
    local function box(x,y,w,h,color,text,size,align,ink)
        if draw then draw(x,y,w,h,color,tr(text),size,align,ink) end
    end
    local function text(x,y,w,h,t,size,ink,align)
        box(x,y,w,h,"clear",t,size,align,ink)
    end
    box(0,0,940,612,"base")
    box(0,0,238,612,"side")
    text(26,25,200,46,"Karavan",28,"accent")
    text(28,72,180,28,release,15,"muted")
    local function nav(i,y)
        local selected=s.tab==i
        local hot=over(13,y,215,47)
        if hot then hit={tab=i} end
        box(13,y,215,47,selected and "active" or hot and "hover" or "clear")
        if selected then text(15,y,26,47,">",20,"accent",2) end
        text(selected and 43 or 28,y,184,47,titles[s.mods[i].id],17,(s.alert and s.alert[i]) and "red" or (selected or hot) and "accent" or "white")
    end
    for i=2,#s.mods do nav(i,109+(i-2)*51) end
    box(22,529,192,1,"line")
    nav(1,542)
    text(272,18,548,47,titles[m.id],26,"accent")

    local close=over(871,19,51,52)
    box(876,24,41,41,"Button_Empty_01","X",18,2,close and "accent" or "white")
    if close then hit={close=true} end
    local tip,ty
    local off=s.offset or 0
    local count=#m.options
    if count>6 then
        local h=470*6/count
        box(917,103,4,470,"track")
        box(916,103+(470-h)*off/(count-6),6,h,"accent")
        if over(914,103,13,470) then hit={offset=math.floor((my-103)/470*(count-6)+0.5)} end
    end
    local gap=0
    for i=off+1,math.min(count,off+8) do
        local o=m.options[i]
        if o[1]=="hud" or o[1]=="reset" then
            local start=102+(i-1-off)*56+gap
            if start+128>590 then break end
            if o[1]=="hud" then text(273,start+23,400,46,"Gösterge",26,"accent") end
            gap=gap+74
        end
        local y=102+(i-1-off)*56+gap
        if y+54>590 then break end
        if over(271,y,637,54) and not s.capture and not s.drag and not s.editbuf then
            tip,ty=require("tips").hint(m,o),y
        end
        local left,width=271,637
        local hot=over(left,y,width,54)
        local conflict=s.conflicts and s.conflicts[o]
        local v=m.cfg[o[1]]
        local focus=s.capture and i==s.row
        box(left,y,width,54,conflict and "warning" or (hot or focus) and "hover" or "clear")
        box(left,y+54,width,1,"line")
        text(276,y,285,54,o[4]=="action" and "" or o[2],17,conflict and "red" or (focus or hot or i==s.row) and "accent" or "white")
        if o[4]=="action" then
            if hot then hit={reset="single"} end
            box(271,y,637,54,hot and "warning" or "active",o[2],17,2,"red")
        elseif o[1]=="color" then
            for j,name in ipairs(palette) do
                local xx=556+(j-1)*43
                local hover=over(xx,y+6,42,42)
                if hover then hit={row=i,value=name};tip=tr("Yazı rengi  /  ")..tr(name) end
                if hover or v==name then box(xx+3,y+9,36,36,v==name and "white" or "muted") end
                box(xx+5,y+11,32,32,"dark")
                box(xx+8,y+14,26,26,name)

            end
        elseif o[4]=="text" then
            if hot then hit={row=i,edit=true} end
            local editing=s.editbuf~=nil
            local value=editing and s.editbuf or hudText(m,v)
            local custom=value~=tr(o[3])
            box(554,y+7,342,40,s.all and "hover" or "popup")
            if draw then draw(560,y+7,custom and 286 or 330,40,"clear",editing and value.."|" or value,14,2,editing and "accent" or "white") end
            box(554,y+46,342,2,editing and "accent" or "track")
            if custom then
                local reset=over(850,y+7,46,40)
                if reset then hit={row=i,value=o[3]};tip=tr("Gösterge adını geri yükle  •  ")..tr(o[3]) end
                local ink=reset and "accent" or "white"
                box(849,y+14,1,26,"line")
                -- Draw a return arrow without needing a special font glyph.
                box(866,y+20,15,3,ink);box(879,y+20,3,15,ink);box(868,y+32,13,3,ink)
                for k=0,4 do box(863+k,y+20-k,3,3,ink);box(863+k,y+20+k,3,3,ink) end
            end
        elseif o[4]=="place" then
            for _,d in ipairs({-1,1}) do
                local xx=d==-1 and 552 or 729
                local hover=over(xx,y+4,40,46)
                if hover then hit={row=i,value=cycle(v,d)} end
                text(xx,y,40,54,d==-1 and "<" or ">",20,hover and "accent" or "white",2)
            end
            text(592,y,137,54,v:find(",") and "Özel" or v,16,"accent",2)
            local move=over(780,y+7,116,40)
            box(780,y+7,116,40,move and "hover" or "active","Taşı",16,2,move and "accent" or "white")
            if move then hit={row=i,move=true} end
        elseif o[4]=="key" then
            if hot then hit={row=i,bind=true} end
            if conflict then text(585,y,309,54,"[ "..fmt(focus and s.rejected or v).." ]",17,"red",3)
            elseif focus then text(585,y,309,54,"Yeni tuşa bas",16,"accent",3)
            elseif v:match("^F%d+$") or v:match("^[A-Z]$") then
                box(853,y+11,32,32,"Button_"..v)
            else
                text(585,y,309,54,"[ "..fmt(v).." ]",15,hot and "accent" or "white",3)
            end
        elseif type(v)=="boolean" then
            if hot then hit={row=i,value=not v} end
            text(710,y,115,54,v and "Açık" or "Kapalı",16,v and "accent" or "muted",3)
            box(854,y+12,30,30,"Button_Empty_01",v and "X" or "",14,2,"accent")
        elseif type(o[4])=="table" then
            local left=o[1]=="weather" and 451 or o[1]=="period" and 468 or 552
            local w=math.floor((903-left)/#o[4])
            for j,opt in ipairs(o[4]) do
                local xx=left+(j-1)*w
                local hover=over(xx,y+4,w,46)
                if hover then hit={row=i,value=opt} end
                text(xx,y,w,54,opt,o[1]=="weather" and 13 or o[1]=="period" and 14 or 16,(v==opt or hover) and "accent" or "white",2)
                if v==opt then box(xx+15,y+46,w-30,3,"accent") end
            end
        else
            local px=math.floor(178*(v-o[4])/(o[5]-o[4])+0.5)
            local drag=over(564,y+5,198,44) or s.drag==i
            if drag then hit={row=i,drag=true,value=slide(o,mx)} end
            box(574,y+25,178,4,"track")
            box(574,y+25,math.max(px,1),4,px>0 and "accent" or "clear")
            box(569+px,y+17,10,20,drag and "white" or "accent")
            for _,d in ipairs({-1,1}) do
                local xx=d==-1 and 769 or 865
                local hovered=over(xx,y+5,36,44)
                if hovered and not s.drag then hit={row=i,value=math.max(o[4],math.min(o[5],math.floor((v+d*o[6])*100+0.5)/100))} end
                text(xx,y,36,54,d==-1 and "<" or ">",20,hovered and "accent" or "white",2)
            end
            if o[1]=="custom" then
                text(801,y,68,54,string.format("%02d:%02d",v//60,v%60),14,"accent",2)
            else text(801,y,68,54,fmt(v),16,"accent",2) end
        end
    end
    if s.drag then hit={row=s.drag,drag=true,value=slide(m.options[s.drag],mx)} end
    if m.id=="Panel" then

        local reset=over(273,468,624,52)
        box(273,468,624,52,reset and "warning" or "active","Tüm ayarları sıfırla",17,2,"red")
        if reset then hit={reset=true} end
        box(273,539,624,1,"line")
        local hot=over(273,544,623,48)
        if hot then hit={link=true} end
        text(273,544,623,48,"Bu mod Despical tarafından geliştirilmiştir. Ulaşmak için tıklayın.",14,hot and "accent" or "white",2)
    end
    if s.capture then tip=s.note~="" and s.note or "Yeni tuşa bas. Sağ tıkla vazgeç." end
    if s.editbuf and not tip then tip="Enter ile kaydet, sağ tıkla vazgeç. Ctrl + A tüm yazıyı seçer." end
    local line,rest=tr(tip or desc[m.id]),""
    if utf8.len(line)>61 then
        local cut=utf8.offset(line,62)
        local prefix=line:sub(1,cut-1):match("^(.*) ")
        if prefix then rest=line:sub(#prefix+2);line=prefix end
    end
    text(273,64,630,20,line,13,s.capture and s.note~="" and "red" or "muted")
    text(273,84,630,19,rest,13,"muted")
    if s.confirm then
        hit=nil
        box(0,0,940,612,"veil")
        box(193,184,554,244,"popup")
        text(206,205,528,44,s.confirm=="single" and "Bu mod sıfırlansın mı?" or "Tüm ayarlar sıfırlansın mı?",23,"accent",2)
        text(211,256,518,30,s.confirm=="single" and (tr(titles[m.id])..tr(" ayarları ve tuşları")) or "Tuşlar, panel ve sekiz özelliğin ayarları",16,"white",2)
        text(211,286,518,30,"varsayılan değerlere dönecek.",16,"white",2)
        for i,t in ipairs({"Vazgeç","Sıfırla"}) do
            local xx=221+(i-1)*257
            local hot=over(xx,348,241,52)
            box(xx,348,241,52,hot and "hover" or "track",t,17,2,i==2 and "red" or "white")
            if hot then hit={confirm=i==2} end
        end
    end
    return hit
end
return M
end)()

registry["screen"]=(function()
-- Never query UWidget ownership on global search results. Templates can
-- have no live widget owner, and the native call can crash before Lua returns.
local function root(x)
    local fallback
    for _,p in ipairs(FindAllOf("CanvasPanel") or {}) do
        if x.valid(p) then
            local name=p:GetFullName()
            local live=name:find("/Engine/Transient",1,true) or name:find("PersistentLevel",1,true)
            if live and name:find("WidgetTree",1,true) and not name:find("Default__",1,true)
                and not name:find("Archetype",1,true) and not name:find("REINST_",1,true) then
                if name:match("WG_PlayerHUDShared_C_%d+[%.:]WidgetTree[%w_]*[%.:]CanvasPanel") then
                    return p
                end
                if name:match("WG_PlayerHUD_C_%d+[%.:]WidgetTree[%w_]*[%.:]InWorldCaptionCanvas") then
                    fallback=p
                end
            end
        end
    end
    return fallback
end
local L=require("layout")
local api={}
local function rgb(hex,a)
    local function c(i) return (tonumber(hex:sub(i,i+1),16)/255)^2.2 end
    return {R=c(1),G=c(3),B=c(5),A=a or 1}
end
local colors={veil=rgb("060503",0.62),dim=rgb("090704",0.34),popup=rgb("16130f",0.99),clear=rgb("000000",0),white=rgb("fff7e5"),dark=rgb("18150f"),base=rgb("13120f",0.84),
 side=rgb("090c0e",0.65),accent=rgb("ff900e"),active=rgb("000000",0.40),red=rgb("ff5252"),warning=rgb("ca1616",0.33),
 muted=rgb("dddbce",0.77),line=rgb("fff4d9",0.18),row=rgb("100e08",0.23),hover=rgb("ff990e",0.12),
 button=rgb("fff4d9",0.14),hilite=rgb("ff980e",0.25),track=rgb("ece1c5",0.45)}
for i,hex in ipairs({"ff900e","fff7e5","ffdd47","83ea6d","48efda","70beff","ff98d8","ff6254"}) do
    colors[palette[i]]=rgb(hex)
end
local resources={}
local function asset(name)
    if resources[name]==false then return end
    if resources[name] and resources[name]:IsValid() then return resources[name] end
    local dir=name=="Beige_Miracle_Font" and "Font/Fredoka/" or "UI/PlayerHUD/Icons/"
    local id="/Game/Ride/"..dir..name.."."..name
    local ok,res=pcall(function()
        local a=StaticFindObject(id)
        if a and a:IsValid() then return a end
        return LoadAsset(id)
    end)
    if ok and res and res:IsValid() then
        resources[name]=res
        print("[RVPanel] Using "..name.."\n")
        return res
    end
    resources[name]=false
    print("[RVPanel] Asset unavailable: "..name.."\n")
end
local layer,status,canvas,owner,tree,pool=nil,nil,nil,nil,nil,{}
local pointer=nil
local function library(kind) return StaticFindObject("/Script/UMG.Default__"..kind) end
local function construct(k)
    local obj=StaticConstructObject(StaticFindObject("/Script/UMG."..k),tree)
    assert(obj and obj:IsValid(),"Cannot create "..k)
    return obj
end
local function attach(parent,obj,ax,ay,z)
    local p={X=ax,Y=ay}
    local slot=parent:AddChildToCanvas(obj)
    slot:SetAnchors({Minimum=p,Maximum=p})
    slot:SetAlignment(p)
    slot:SetZOrder(z)
    return slot
end
local function border(parent,ax,ay,z)
    local bg=construct("Border")
    bg:SetPadding({Left=0,Top=0,Right=0,Bottom=0})
    bg:SetVisibility(3)
    local slot=attach(parent,bg,ax,ay,z)
    return {bg=bg,slot=slot}
end
local function caption(b,t,size,align,ink)
    if b.size~=size then
        local label=construct("TextBlock")
        local font=asset("Beige_Miracle_Font")
        if font then pcall(function() label.Font.FontObject=font end) end
        label.Font.Size=size
        pcall(function()
            label:SetShadowOffset({X=1,Y=1.5})
            label:SetShadowColorAndOpacity({R=0,G=0,B=0,A=0.52})
        end)
        b.bg:SetContent(label)
        b.label=label;b.size=size;b.text=nil;b.align=nil
    end
    if b.text~=t then b.label:SetText(FText(t));b.text=t end
    if b.align~=align then
        b.bg:SetHorizontalAlignment(align)
        b.bg:SetVerticalAlignment(2)
        b.align=align
    end
    if b.ink~=ink then b.bg:SetContentColorAndOpacity(colors[ink]);b.ink=ink end
end
local index,iconIndex
local icons={}
local function rect(px,py,w,h,color,t,size,align,ink)
    index=index+1
    if color:sub(1,7)=="Button_" then
        local tex=asset(color)
        if tex then
            iconIndex=iconIndex+1
            local icon=icons[iconIndex]
            if not icon then icon=border(layer,0,0,index*2);icons[iconIndex]=icon end
            if icon.order~=index then icon.slot:SetZOrder(index*2);icon.order=index end
            if icon.key~=color then
                icon.bg:SetBrushFromTexture(tex)
                icon.bg:SetBrushColor(colors.white)
                icon.key=color
            end
            if icon.px~=px or icon.py~=py then icon.slot:SetPosition({X=px,Y=py});icon.px,icon.py=px,py end
            if icon.w~=w or icon.h~=h then icon.slot:SetSize({X=w,Y=h});icon.w,icon.h=w,h end
            if icon.hidden then icon.bg:SetVisibility(3);icon.hidden=false end
        elseif not t then t=color:sub(8);size=16;align=2;ink="white" end
        color=tex and "clear" or "button"
    end
    local b=pool[index]
    if not b then b=border(layer,0,0,index*2+1);pool[index]=b end
    if b.hidden then b.bg:SetVisibility(3);b.hidden=false end
    if b.px~=px or b.py~=py then b.slot:SetPosition({X=px,Y=py});b.px,b.py=px,py end
    if b.w~=w or b.h~=h then b.slot:SetSize({X=w,Y=h});b.w,b.h=w,h end
    if b.color~=color or color=="base" or color=="side" then b.bg:SetBrushColor(colors[color]);b.color=color end
    if t then caption(b,t,size,align or 1,ink or "white")
    elseif b.text and b.text~="" then b.label:SetText(FText(""));b.text="" end
end
function api.release(x)
    local p=pointer
    pointer=nil
    if not p or not x.valid(p.pc) then return end
    if p.look then pcall(function() p.pc:SetIgnoreLookInput(false) end) end
    if p.move then pcall(function() p.pc:SetIgnoreMoveInput(false) end) end
    if p.mode then pcall(function() library("WidgetBlueprintLibrary"):SetInputMode_GameOnly(p.pc,false) end) end
    if p.changedCursor then
        pcall(function() if p.pc.CurrentMouseCursor==1 then p.pc.CurrentMouseCursor=p.originalCursor end end)
    end
    pcall(function() p.pc.bShowMouseCursor=p.shown end)
end
function api.hide(x)
    api.release(x)
    if x.valid(layer) then layer:SetVisibility(1) end
end
-- Keep look/move locks balanced. Unreal can reset the cursor independently
-- of the panel when it captures the mouse or replaces the controlled pawn.
local function applyPointerMode(pc)
    library("WidgetBlueprintLibrary"):SetInputMode_GameAndUIEx(pc,CreateInvalidObject(),0,false,false)
end
function api.ensurePointer(x)
    local pc=x.pc
    if pointer and not x.same(pointer.pc,pc) then api.release(x) end
    local first=not pointer
    if first then
        pointer={pc=pc,shown=pc.bShowMouseCursor==true,pawn=x.pawn}
        pointer.look=pcall(function() pc:SetIgnoreLookInput(true) end)
        pointer.move=pcall(function() pc:SetIgnoreMoveInput(true) end)
        pcall(function() pointer.originalCursor=pc.CurrentMouseCursor end)
    end
    local p=pointer
    local held=x.raw("LeftMouseButton") or x.raw("RightMouseButton")
    local hidden=not pc.bShowMouseCursor
    if hidden then pc.bShowMouseCursor=true end
    if type(p.originalCursor)=="number" and pc.CurrentMouseCursor==0 then
        pc.CurrentMouseCursor=1
        p.changedCursor=true
    end
    if hidden or (p.held and not held) or not x.same(p.pawn,x.pawn) then p.refresh=true end
    p.held,p.pawn=held,x.pawn
    if p.refresh and (first or not held) and x.frame>=(p.retry or 0) then
        local ok=pcall(applyPointerMode,pc)
        if ok then p.mode=not p.shown;p.refresh=false end
        p.retry=x.frame+(ok and 3 or 30)
        pc.bShowMouseCursor=true
    end
end
function api.mouse(x)
    local pc=x.pc
    if not pointer then api.ensurePointer(x) end
    local lib=library("WidgetLayoutLibrary")
    local dpi=math.max(0.1,lib:GetViewportScale(pc))
    local v=lib:GetViewportSize(pc)
    local w,h=v.X/dpi,v.Y/dpi
    local pos=lib:GetMousePositionOnViewport(pc)
    local scale=math.max(0.1,math.min(1.23,(w-36)/L.W,(h-36)/L.H))
    local inside=pos.X>=0 and pos.Y>=0 and pos.X<w and pos.Y<h
    if inside and (pointer.inside==false or api.width~=w or api.height~=h) then pointer.refresh=true end
    pointer.inside=inside
    api.width,api.height,api.mx,api.my=w,h,pos.X,pos.Y
    return (pos.X-w/2)/scale+L.W/2,(pos.Y-h/2)/scale+L.H/2,scale
end
local widgets={}
local function widget(id,z)
    local b=widgets[id]
    if not b then
        b=border(canvas,0,0,z)
        b.bg:SetBrushColor(colors.clear)
        widgets[id]=b
    end
    b.used=true
    if b.hidden then b.bg:SetVisibility(3);b.hidden=false end
    return b
end
local function position(b,x,y,w,h)
    if b.x~=x or b.y~=y then b.slot:SetPosition({X=x,Y=y});b.x,b.y=x,y end
    if b.w~=w or b.h~=h then b.slot:SetSize({X=w,Y=h});b.w,b.h=w,h end
end
local function geometry(p,c,w,h,sw,sh,stack)
    p.w=math.min(w,sw-16);p.h=math.min(h,sh-16)
    p.rx=math.max(1,sw-p.w-16);p.ry=math.max(1,sh-p.h-16)
    local a,b=c.pos:match("^(%d+),(%d+)$")
    if a or p.u then
        p.x=8+clamp(p.u or tonumber(a)/10000,0,1)*p.rx
        p.y=8+clamp(p.v or tonumber(b)/10000,0,1)*p.ry
    else
        local right=c.pos:find("Sağ")
        local middle=c.pos:find("orta")
        local bottom=c.pos:find("alt") or c.pos=="Alt orta"
        local inset=bottom and 68 or (c.pos=="Üst orta" and clamp(sh*0.18,110,185) or 22)
        local left=c.pos=="Sol alt" and math.min(405,sw*0.32) or 22
        p.x=clamp(right and sw-p.w-22 or middle and (sw-p.w)/2 or left,8,p.rx+8)
        p.y=clamp(bottom and sh-inset-stack-p.h or inset+stack,8,p.ry+8)
    end
end
function api.coords(p,c)
    if not p.w then return end
    p.mx,p.my=api.mx,api.my
    geometry(p,c,p.w,p.h,api.width,api.height,p.stack)
end
local function renderHUD(x,s)
    local p=s and s.place
    local sw,sh=api.width,api.height
    if not sw or (not s and x.frame%20==0) then
        local lib=library("WidgetLayoutLibrary")
        local v=lib:GetViewportSize(x.pc)
        local dpi=math.max(0.1,lib:GetViewportScale(x.pc))
        sw,sh=v.X/dpi,v.Y/dpi
        api.width,api.height=sw,sh
    end
    if sw<40 or sh<40 then return end
    for _,b in pairs(widgets) do b.used=false end
    if p then
        local dim=widget("dim",1001)
        dim.bg:SetBrushColor(colors.dim)
        position(dim,0,0,sw,sh)
    end
    if p and not p.dx then
        local tip=widget("guide",1002)
        caption(tip,tr("Yazıyı sürükle ve bırak    /    Sağ tıkla vazgeç"),math.min(25,math.max(16,math.floor(sw/35))),2,"white")
        position(tip,0,sh*0.5-28,sw,56)
    end
    local stacks={}
    for _,m in ipairs(x.hud) do
        local placing=p and p.id==m.id
        if p and m.visible and not placing then
            local prev=widgets[m.id]
            if prev and prev.h then stacks[m.cfg.pos]=(stacks[m.cfg.pos] or 0)+prev.h+2 end
        elseif m.visible or placing then
            local c=m.cfg
            local b=widget(m.id,999)
            local txt=m.titleHUD
            if b.text~=txt or b.size~=c.size or b.ink~=c.color then
                caption(b,txt,c.size,2,c.color)
                b.tw,b.th=utf8.len(txt)*c.size*1.12+24,c.size*2+8
                pcall(function()
                    b.bg:ForceLayoutPrepass()
                    local d=b.label:GetDesiredSize()
                    if d.X>0 and d.Y>0 then b.tw,b.th=d.X+24,d.Y+10 end
                end)
            end
            if b.placing~=placing then
                b.slot:SetZOrder(placing and 1003 or 999)
                b.bg:SetBrushColor(colors.clear)
                b.placing=placing
            end
            local scale=math.min(1,(sw-16)/b.tw,(sh-16)/b.th)
            if b.scale~=scale or b.scaledLabel~=b.label then
                if scale<1 or b.scale then b.label:SetRenderScale({X=scale,Y=scale}) end
                b.scale=scale;b.scaledLabel=b.label
            end
            local g=placing and p or b.geo or {}
            if not placing then b.geo=g end
            g.stack=stacks[c.pos] or 0
            geometry(g,c,b.tw*scale,b.th*scale,sw,sh,g.stack)
            position(b,g.x,g.y,g.w,g.h)
            stacks[c.pos]=g.stack+g.h+2
        end
    end
    for _,b in pairs(widgets) do
        if not b.used and not b.hidden then b.bg:SetVisibility(1);b.hidden=true end
    end
end

local function clear(x)
    for _,b in pairs(widgets) do if x.valid(b.bg) then pcall(function() b.bg:RemoveFromParent() end) end end
    widgets={}
    for _,w in pairs({layer,status and status.bg}) do
        if x.valid(w) then pcall(function() w:RemoveFromParent() end) end
    end
    icons={}
    layer,status,canvas,owner,tree,pool=nil,nil,nil,nil,nil,{}
end
local lastScale,shown,dirty
local function render(x,s,msg)
    if not x.valid(canvas) or not x.same(owner,x.pc) then
        clear(x)
        if not s and msg=="" then
            local any=false
            for _,m in ipairs(x.hud) do if m.visible then any=true end end
            if not any then return end
        end
        local parent=assert(root(x),"HUD canvas not ready")
        tree=parent:GetOuter()
        assert(x.valid(tree),"HUD unavailable")
        canvas,owner=parent,x.pc
        shown=false;lastScale=nil;dirty=nil
    end
    renderHUD(x,s)
    if s and s.place then s=nil;msg="" end
    if msg~="" and not status then
        status=border(canvas,0.5,1,1000)
        status.slot:SetAutoSize(true)
        status.slot:SetPosition({X=0,Y=-46})
        status.bg:SetBrushColor(colors.clear)
        status.bg:SetPadding({Left=16,Top=10,Right=16,Bottom=10})
    end
    local tint=(x.awd or x.shield or x.immortal) and "accent" or "white"
    if status and (status.old~=msg or status.tint~=tint) then
        if msg~="" then caption(status,msg,16,1,tint);status.tint=tint end
        status.bg:SetVisibility(msg=="" and 1 or 3);status.old=msg
    end
    if not s then
        if shown and layer then layer:SetVisibility(1) end
        shown=false;dirty=nil;return
    end
    if not layer then
        layer=construct("CanvasPanel")
        layer:SetVisibility(1)
        local slot=attach(canvas,layer,0.5,0.5,1100)
        slot:SetSize({X=L.W,Y=L.H});slot:SetPosition({X=0,Y=0})
        x.log("RV panel mounted")
    end
    if lastScale~=s.scale then layer:SetRenderScale({X=s.scale,Y=s.scale});lastScale=s.scale end
    local signature=table.concat({s.mx,s.my,s.tab,s.row,tostring(s.capture),tostring(s.confirm),s.note,s.rev,tostring(s.all),s.offset or 0,s.editbuf or "-",tostring(s.editbuf~=nil),#s.mods,tostring(s.drag)},":")
    if dirty~=signature then
        colors.base.A=s.mods[1].cfg.opacity/100; colors.side.A=colors.base.A*0.48
        index,iconIndex=0,0;L.paint(s,rect)
        for i=iconIndex+1,#icons do
            if not icons[i].hidden then icons[i].bg:SetVisibility(1);icons[i].hidden=true end
        end
        for i=index+1,#pool do
            if not pool[i].hidden then pool[i].bg:SetVisibility(1);pool[i].hidden=true end
        end
        dirty=signature
    end
    if not shown then layer:SetVisibility(3);shown=true end
end
local again=0
function api.draw(x,s,msg)
    if x.time<again and not s then return true end
    local ok,err=pcall(render,x,s,msg)
    if not ok then
        x.log("Panel render: "..tostring(err));again=x.time+3
        clear(x);api.release(x)
    end
    return ok
end
return api

end)()

registry["RVTime"]=(function()
-- Ultra Dynamic Sky uses a decimal 0..2400 clock, with 100 units per hour.
local presets={["Gündüz"]=900,["Öğle"]=1200,["Gece"]=2200}
local sky,saved,clock,settle,last,search,reported
local light,refresh,adjustAt
local function lighting(x,c)
    if refresh and x.time<refresh then return end
    refresh=x.time+0.3
    local t=sky["Time of Day"]
    local blend=clamp(1-math.abs(t-1200)/300,0,1)
    blend=blend*blend*(3-2*blend)
    local day=c.dayLight+(c.noonLight-c.dayLight)*blend
    local function apply(k,pct,scale)
        local base=light[k]
        if base==nil then
            local ok,v=pcall(function() return sky[k] end)
            base=ok and type(v)=="number" and v or false
            light[k]=base
        end
        if base==false then return end
        local value=scale and base*pct/100 or base+math.log(pct/100,2)
        if math.abs(sky[k]-value)>0.0001 then sky[k]=value end
    end
    apply("Exposure Bias Day",day)
    apply("Exposure Bias Dawn/Dusk",c.duskLight)
    apply("Exposure Bias Night",c.nightLight)
    apply("Night Brightness",c.nightLight,true)
    if light.exposure==false then
        local need=day~=100 or c.duskLight~=100 or c.nightLight~=100
        if sky["Apply Exposure Settings"]~=need then
            local ok=pcall(function() sky["Set Apply Exposure Settings"](sky,need) end)
            if not ok then sky["Apply Exposure Settings"]=need end
        end
    end
end
local function valid(x,a)
    return x.valid(a) and x.same(a:GetWorld(),x.pc:GetWorld())
end
-- The weather actor reads these manual overrides when building its global state.
-- Leave its selected preset, random events, and the sky clock running underneath.
local weatherKeys={"Cloud Coverage","Rain","Fog","Wind Intensity","Snow","Dust","Thunder/Lightning"}
local weatherModes={
    ["Güneşli"]={0,0,0,2,0,0,0},
    ["Bulutlu"]={5,0,1,2.5,0,0,0},
    ["Yağmurlu"]={7.5,7,3,4,0,0,0},
    ["Sisli"]={3,0,10,1,0,0,0}
}
local weatherActor,before,weatherAt,weatherWarning
local function releaseWeather(x)
    if before and x.valid(weatherActor) then
        for k,v in pairs(before) do
            pcall(function() weatherActor[k]=v end)
        end
    end
    weatherActor,before,weatherAt,weatherWarning=nil,nil,nil,nil
end
local function acquireWeather(x)
    for _,a in ipairs(FindAllOf("Ultra_Dynamic_Weather_C") or {}) do
        if valid(x,a) then
            local snapshot={}
            local ok=pcall(function()
                for _,k in ipairs(weatherKeys) do
                    local flag=k.." - Manual Override"
                    local value,enabled=a[k],a[flag]
                    if type(value)~="number" or type(enabled)~="boolean" then return end
                    snapshot[k],snapshot[flag]=value,enabled
                end
                weatherActor,before=a,snapshot
            end)
            if ok and before then return true end
        end
    end
end
local function weatherTick(x,c)
    local mode=weatherModes[c.weather]
    if not mode then
        if before or weatherAt then releaseWeather(x) end
        return
    end
    if weatherAt and x.time<weatherAt then return end
    if not valid(x,weatherActor) then
        if before then releaseWeather(x) end
        weatherAt=x.time+2
        if not acquireWeather(x) then
            if not weatherWarning then x.notify("Hava sistemi bekleniyor");weatherWarning=true end
            return
        end
    end
    weatherAt=x.time+0.4
    weatherWarning=nil
    for i,k in ipairs(weatherKeys) do
        local flag=k.." - Manual Override"
        local value=mode[i]
        if c.weather=="Yağmurlu" and k=="Rain" then value=c.rain/10 end
        if weatherActor[k]~=value then weatherActor[k]=value end
        if not weatherActor[flag] then weatherActor[flag]=true end
    end
end


local function transition(a,value)
    a["Transition Time of Day"](a,value,1.2,0,2.0,true)
end
local function reset(x)
    if saved and valid(x,sky) then
        local a,original=sky,saved
        saved=nil
        if not pcall(transition,a,original.time) then a["Time of Day"]=original.time end
        a["Animate Time of Day"]=original.animate
    end
    saved,clock,adjustAt,last=nil,nil,nil,nil
end
local function bind(x,active)
    if valid(x,sky) then return true end
    sky,saved,clock=nil,nil,nil
    if search and x.time<search then return false end
    search=x.time+2
    for _,a in ipairs(FindAllOf("Ultra_Dynamic_Sky_C") or {}) do
        if valid(x,a) and type(a["Time of Day"])=="number" and type(a["Animate Time of Day"])=="boolean" then
            sky=a;light={};refresh=nil
            pcall(function() light.exposure=a["Apply Exposure Settings"] end)
            reported=false
            return true
        end
    end
    if active and not reported then x.notify("Gökyüzü bekleniyor");reported=true end
    return false
end
local function update(x,c)
    local start=c.period=="Özel" and c.custom*100/60 or presets[c.period]
    if not start and not sky and c.nightLight==100 and c.dayLight==100 and c.noonLight==100 and c.duskLight==100 then return end
    if not bind(x,start~=nil) then return end
    lighting(x,c)
    if not start then
        if saved then reset(x) end
        return
    end
    if adjustAt and x.time<adjustAt then return end
    if not clock then
        saved=saved or {time=sky["Time of Day"],animate=sky["Animate Time of Day"]}
        sky["Animate Time of Day"]=false
        clock=start
        local ok=pcall(transition,sky,start)
        settle=x.time+(ok and 1.3 or 0)
        if not ok then sky["Time of Day"]=start end
        last=settle
    elseif x.time>=settle and x.time-last>=0.1 then
        if c.cycle then clock=(clock+(x.time-last)*40/c.minutes)%2400 end
        last=x.time
        if sky["Animate Time of Day"] then sky["Animate Time of Day"]=false end
        if math.abs(sky["Time of Day"]-clock)>0.001 then sky["Time of Day"]=clock end
    end
end
return {title="Time",short="Zaman",options={
    {"period","Günün saati","Oyun",{"Oyun","Gündüz","Öğle","Gece","Özel"}},
    {"cycle","Gün döngüsü",false},
    {"minutes","Tam gün (dk)",30,5,120,5},
    {"custom","Özel saat",1110,0,1439,1},
    {"weather","Hava durumu","Oyun",{"Oyun","Güneşli","Bulutlu","Yağmurlu","Sisli"}},
    {"rain","Yağmur şiddeti (%)",70,0,100,1},
    {"dayLight","Gündüz ışığı (%)",100,10,200,5},
    {"noonLight","Öğle ışığı (%)",100,10,200,5},
    {"duskLight","Alacakaranlık (%)",100,10,200,5},
    {"nightLight","Gece ışığı (%)",55,10,200,5}},
    change=function(x,c,id)
        refresh=nil
        if id=="weather" or id=="rain" then
            if id=="rain" and not x.resetting then c.weather="Yağmurlu" end
            weatherAt=nil
            if c.weather=="Oyun" then releaseWeather(x) end
        elseif id=="custom" and not x.resetting then
            c.period="Özel";clock=nil;adjustAt=x.time+0.16
        elseif id=="period" then
            adjustAt=nil
            if c.period=="Oyun" then c.cycle=false;reset(x);return end
            clock=nil;search=nil
        elseif id=="cycle" then
            if c.cycle and c.period=="Oyun" then c.period="Gündüz" end
            if not c.cycle then clock=nil end
        end
    end,
    tick=function(x,c)
        local ok,err=pcall(weatherTick,x,c)
        if not ok then
            releaseWeather(x)
            if not weatherWarning then x.log("Weather: "..tostring(err)) end
            weatherWarning=true;weatherAt=x.time+3
        end
        update(x,c)
    end,
    timeLabel=function()
        if not clock then return "" end
        local minutes=math.floor(clock*0.6+0.0001)%1440
        return string.format(" %02d:%02d",minutes//60,minutes%60)
    end}
end)()


registry["RVAutomatic"]=(function()
-- W selects drive. S brakes until the vehicle is slow enough to reverse.
local prior,owner,locked,registered
local still,parked,parkedCar=0,false,nil
local retryPark,manualPark=0,false
local function releasePark(a)
    still=0
    if not parked then return end
    parked=false;parkedCar=nil
    if a.HandbrakeApplied then a:SetHandbrakeInput(false) end
    a:UpdateWheelLocks()
    a:WakePhysics()
end
local firstLaunch,startAt=true,0
local shiftingUntil,lowTime,retryAt,reverseGear=0,0,0,false
local gas,brake,override=0,0,false
local function writePedals()
    local a=owner.car
    if gas==0 and a.ThrottleInput~=0 then a:SetThrottleInput(0) end
    if a.BrakeInput~=brake then a:SetBrakeInput(brake) end
    if gas~=0 and a.ThrottleInput~=gas then a:SetThrottleInput(gas) end
end
local function apply()
    if locked or not owner or not override then return end
    locked=true
    local ok,err=pcall(writePedals)
    locked=false
    if not ok then owner.log(err);override=false end
end
local function hook(ctx)
    if not locked and owner and override and owner.same(ctx:get(),owner.car) then apply() end
end
local function begin(x,c)
    retryPark,manualPark=0,false
    still,parked=0,c.park and x.same(parkedCar,x.car) and x.car.Shifter==0 or false
    if not c.enabled or not x.car then return end
    local a=x.car
    prior={a.UseGearbox,a.AutomaticTransmission,a.AutomaticShifterPositon}
    shiftingUntil,lowTime,retryAt,reverseGear=0,0,0,false
    gas,brake,override=0,0,false
    firstLaunch=true;startAt=0
    owner=x
    a.UseGearbox=false
    a.AutomaticShifterPositon=false
    if not registered then
        registered=true
        for _,name in ipairs({"SetThrottleInput","SetBrakeInput"}) do
            local ok,e=pcall(RegisterHook,"/VehicleSystemPlugin/AVS_Vehicle.AVS_Vehicle_C:"..name,hook)
            if not ok then x.log(e) end
        end
    end
end
local function finish(x)
    if prior and x.valid(x.car) then
        gas,brake=0,0;apply()
        if parked then parkedCar=x.car end
        x.car.UseGearbox=prior[1]
        x.car.AutomaticTransmission=prior[2]
        x.car.AutomaticShifterPositon=prior[3]
    end
    prior,owner,override=nil,nil,false
end
local function selectDrive(x,launch)
    local a=x.car
    locked=true
    local ok,e=pcall(function()
        a:SetThrottleInput(0);a:SetBrakeInput(0)
        a.AutomaticTransmission=true
        if a.Shifter~=3 then a:SetShifterPosition(3) end
        if launch then
            if a.HandbrakeApplied and not x.raw("SpaceBar") then a:SetHandbrakeInput(false) end
            if a.IsClutchDown then a:SetClutchState(false) end
            a.GearInput=1
            if a.CurrentGear~=1 and not a.isShifting then a:ChangeGear() end
            a:UpdateWheelLocks()
            a:WakePhysics()
        elseif a.GearInput~=1 then a.GearInput=1 end
    end)
    locked=false
    if not ok then x.log("Drive setup: "..tostring(e)) end
    reverseGear=false;shiftingUntil=0;lowTime=0;retryAt=x.time+0.45
    x.log("Drive selected, automatic enabled")
end
local function drive(x,c,speed)
    local a=x.car
    local w,s=x.down("W"),x.down("S")
    if c.park and x.down("SpaceBar") then w,s=false,false end
    if x.same(x.ignitionCar,a) then firstLaunch=true;x.ignitionCar=nil end
    if not a.EngineRunning then firstLaunch=true end
    if parked and a.EngineRunning and ((w and not s) or (s and not w and c.reverse)) then
        releasePark(a);firstLaunch=true
    end
    local was=override
    override=false
    gas,brake=0,0
    if w and not s then
        if not a.EngineRunning then
            firstLaunch=true
            if not x.engineControl and x.time>=startAt then
                startAt=x.time+5
                a:StartEngine()
            end
            if not a.EngineRunning then
                gas,brake,override=0,1,true
                apply()
                return
            end
        end
        if parked then releasePark(a);firstLaunch=true end
        local launch=firstLaunch and math.abs(speed)<3
        if launch or a.Shifter~=3 or reverseGear then selectDrive(x,launch) end
        firstLaunch=false
        if speed< -2.5 then brake=1 else gas=1 end
    elseif s and not w and c.reverse and speed<2.5 then
        if a.Shifter~=1 or not reverseGear then
            a:SetThrottleInput(0);a:SetBrakeInput(0)
            a.AutomaticTransmission=false
            if a.Shifter~=1 then a:SetShifterPosition(1) end
            a:SetManualGear(0)
            reverseGear=true;shiftingUntil=0;lowTime=0
            x.log("Reverse selected")
        end
        gas=1
    elseif s then brake=1 end
    if a.Shifter~=1 then reverseGear=false end
    override=was or ((w or s) and c.reverse)
    apply()
    override=(w or s) and c.reverse
end

return {title="Automatic Transmission",short="Vites",options={
    {"enabled","Otomatik vites",true},{"reverse","S ile geri vites",true},{"park","Durunca P’ye geç",true},
    {"kick","Düşük devir desteği",true},{"rpm","Alt devir (RPM)",1500,700,3000,100},
    {"first","1. vitese in (km/h)",10,3,23,1},{"second","2. vitese in (km/h)",24,12,50,2},
    {"delay","Bekleme (sn)",0.3,0.1,1,0.1}},
enter=begin,leave=finish,
change=function(x,c,id)
    if id=="enabled" then if x.valid(x.car) then releasePark(x.car) end;finish(x);begin(x,c)
    elseif id=="park" and not c.park and x.valid(x.car) then releasePark(x.car) end
end,
tick=function(x,c)
    if not x.car or not prior then return end
    local car=x.car
    local speed=x.speed()
    if car.UseGearbox then car.UseGearbox=false end
    if car.AutomaticShifterPositon then car.AutomaticShifterPositon=false end
    drive(x,c,speed)
    if c.park then
        local space=x.raw("SpaceBar")
        if x.raw("P") then
            parked,parkedCar,still,manualPark=false,nil,0,true
        elseif parked and car.Shifter==0 then
            -- Space release can clear the handbrake after the gear was already locked.
            if not car.HandbrakeApplied and x.time>=retryPark then
                car:SetHandbrakeInput(true);car:UpdateWheelLocks();retryPark=x.time+0.25
            end
            return
        else
            local v=car:GetVelocity()
            local stopped=v.X*v.X+v.Y*v.Y+v.Z*v.Z<156.25
            if not stopped or x.raw("W") or x.raw("S") or space then manualPark=false end
            if parked then parked,parkedCar,still=false,nil,0 end
            if stopped and not manualPark and (space or (not x.raw("W") and not x.raw("S") and car.ThrottleInput<0.01)) then
                still=still+x.dt
                if still>=(space and 0.2 or 0.7) and x.time>=retryPark then
                    retryPark=x.time+0.3
                    car:SetThrottleInput(0)
                    if car.Shifter~=0 then
                        pcall(function() car:HandleParkInput() end)
                        if car.Shifter~=0 then car:SetShifterPosition(0) end
                    end
                    car:SetHandbrakeInput(true)
                    parked=car.Shifter==0
                    parkedCar=parked and car or nil
                    firstLaunch=true;reverseGear=false;still=0
                    car:UpdateWheelLocks()
                    return
                end
            else still=0 end
        end
    end
    if car.Shifter==1 and c.reverse then
        car.AutomaticTransmission=false
        return
    end
    if car.Shifter~=3 or speed<2 then shiftingUntil=0 end
    local automatic=x.time>=shiftingUntil
    if car.AutomaticTransmission~=automatic then car.AutomaticTransmission=automatic end
    if car.Shifter~=3 or not car.EngineRunning or not c.kick or car.isShifting or x.time<retryAt then
        lowTime=0;return
    end
    local n=car.CurrentGear
    if n<=1 then lowTime=0;return end
    local km=math.abs(speed)
    local target=n
    local rpm=car.RPM or 0
    local low=(rpm>0 and rpm<=1 and rpm<c.rpm/6000) or (rpm>1 and rpm<c.rpm)
    local limit=math.max(c.first+3,c.second)
    if km<c.first then target=1
    elseif n>=3 and km<limit then target=2
    elseif low and (x.down("W") or car.ThrottleInput>0.15) and km<limit*(n-1)*0.85 then target=n-1 end
    if target==n then lowTime=0;return end
    lowTime=lowTime+x.dt
    if lowTime>=c.delay then
        car.AutomaticTransmission=false
        car:SetManualGear(target)
        shiftingUntil=x.time+0.60;retryAt=x.time+1.0;lowTime=0
        x.log("Downshift "..n.." -> "..target)
    end
end}



end)()

registry["RVCamera"]=(function()
local original,third,zoom
local function move(car,c)
    local boom=car.CameraArm
    local p=third and {X=0,Y=0,Z=c.height} or original.xyz
    boom:K2_SetRelativeLocation(p,false,{},false)
    boom.TargetArmLength=third and zoom or original.length
    boom.bEnableCameraLag=(third and c.smooth) or (not third and original.lag)
end
return {status=function() return third end,title="Third Person Camera",short="Kamera",options={
    {"key","Kamera değiştir","B","key"},{"start","Dış kamerayla başla",false},
    {"distance","Mesafe (cm)",1150,300,3000,50},{"height","Yükseklik (cm)",300,50,750,25},
    {"step","Zoom adımı",125,25,300,25},{"smooth","Yumuşak takip",true},{"scroll","Tekerlekle kamera geçişi",true}},
enter=function(x,c)
    local boom=x.car.CameraArm
    local v=boom.RelativeLocation
    original={length=boom.TargetArmLength,lag=boom.bEnableCameraLag,xyz={X=v.X,Y=v.Y,Z=v.Z}}
    if third==nil then third=c.start end
    zoom=zoom or c.distance
    if third then move(x.car,c) end
end,
change=function(x,c,id)
    if id=="distance" then zoom=c.distance end
    if id=="start" then third=c.start end
    if original and x.car then move(x.car,c) end
end,
tick=function(x,c)
    if not x.car or not original or x.menu then return end
    if x.press(c.key) then third=not third;move(x.car,c)
    elseif not third and c.scroll and x.wheel("MouseScrollDown") then
        third=true;zoom=250+c.step;move(x.car,c)
    elseif third then
        local delta=x.wheel("MouseScrollUp") and -1 or x.wheel("MouseScrollDown") and 1 or 0
        if delta<0 and c.scroll and zoom-c.step<=250 then
            third=false;zoom=c.distance;move(x.car,c)
        elseif delta~=0 then zoom=math.max(250,math.min(3500,zoom+c.step*delta));move(x.car,c) end
    end
end,
leave=function(x,c)
    if not original then return end
    local was=third;third=false;move(x.car,c);third=was;original=nil
end}

end)()

registry["RVEngineControl"]=(function()
local locked,pending,stopUntil=nil,nil,0
local function request(x,car)
    x.ignitionCar=car;pending={car=car,at=x.time}
    x.log("Ignition requested")
    car:StartEngine()
end
local function toggle(x,c)
    local car=x.target(c.range)
    if not car then x.notify("Menzilde karavan yok");return end
    if not x.car and not car:HasAuthority() then x.notify("Uzaktan kontrol için host gerekli");return end
    if car.EngineRunning or (pending and x.same(pending.car,car)) then
        locked=car;pending=nil;stopUntil=x.time+1
        if car.EngineRunning then car:ToggleEngine() else car:SetEngineRunning(false) end
        x.notify("Motor kapalı")
    else
        locked=nil;stopUntil=0
        request(x,car)
        x.notify("Marş")
    end
end
return {title="Engine Control",short="Motor",options={
    {"key","Kontak","F8","key"},{"range","Uzaktan erişim (m)",50,5,250,5},
    {"auto","Gazla çalıştır",true},{"hold","Elle stop edince kilitle",true}},
tick=function(x,c)
    x.engineControl=true
    if pending then
        if not x.valid(pending.car) then pending=nil
        elseif pending.car.EngineRunning then
            pending=nil;x.log("Ignition complete");x.notify("Motor çalışıyor")
        elseif x.time-pending.at>5 then
            pending=nil;x.log("Ignition timeout")
        end
    end
    if x.press(c.key) then toggle(x,c);return end
    local car=x.car
    if not car then return end
    if car.EngineRunning then
        if x.time>=stopUntil and x.same(locked,car) then locked=nil end
        return
    end
    if not c.auto or (x.same(locked,car) and (c.hold or x.time<stopUntil)) then return end
    if pending and x.same(pending.car,car) then return end
    if x.down("W") or (x.down("S") and car.Shifter==1) then request(x,car) end
end}


end)()

registry["RVFullRepair"]=(function()
local lastFix = 0
local failed = false
local function Log(msg) print("[RVFullRepair] "..msg.."\n") end
local function attempt(label, fn)
    local ok, err = pcall(fn)
    if not ok then failed=true; Log(label .. ": " .. tostring(err)) end
end

local function repairWheel(w)
    if not w or not w:IsValid() then return end
    attempt("Wheel mount", function()
    local mount = w.AttachPoint
    if mount and mount:IsValid() and mount.HasWheel == false then
        mount:SetHasWheel(true, {})
    end
    end)
    local damage = w.ScrewDamage
    local holes = w.ScrewHoles
    for i = 1, #damage do
        if damage[i] ~= 0 then damage[i] = 0 end
    end
    w:OnRep_ScrewDamage()
    for i = 1, #holes do
        local hole = holes[i]
        if hole and hole:IsValid() and (hole.IsScrewedIn == false or (hole.ScrewAmount or 1) < 1) then
            attempt("Screw", function() hole:ScrewIn() end)
        end
    end
end

local channels = {"Engine","Frame","Tire.FL","Tire.FR","Tire.RL","Tire.RR"}
local function repairSystems(car)
    local damage = car.CurrentDamage
    local seen, report = {}, {}
    for i = 1, #damage do
        local entry = damage[i]
        local tag = entry.Tag.TagName:ToString()
        local before = entry.Value
        if before ~= 0 then entry.Value = 0 end
        seen[tag:lower()] = true
        report[#report+1] = tag .. "=" .. tostring(before) .. "->" .. tostring(damage[i].Value)
    end
    -- Preserve all existing tags. Rebuild missing rows after a v1 repair.
    for _, suffix in ipairs(channels) do
        local tag = "DamageType." .. suffix
        if not seen[tag:lower()] then
            local index = #damage + 1
            -- UE4SS TArray expands on index access. Write fields on the live struct.
            local entry = damage[index]
            entry.Tag.TagName = FName(tag)
            entry.Value = 0
            report[#report+1] = entry.Tag.TagName:ToString() .. "=" .. tostring(entry.Value)
        end
    end
    car:OnRep_CurrentDamage()
    Log("Systems: " .. table.concat(report, ", "))
end

local function checkSystems(car)
    local damage = car.CurrentDamage
    local total, rows = 0, {}
    for i = 1, #damage do
        local entry = damage[i]
        total = total + math.abs(entry.Value)
        rows[entry.Tag.TagName:ToString():lower()] = entry.Value
    end
    for _, suffix in ipairs(channels) do
        local value = rows[("DamageType." .. suffix):lower()]
        if value ~= 0 then Log(suffix .. " remaining: " .. tostring(value)) end
    end
    if total>0 then failed=true end
    Log("Remaining damage: " .. tostring(total) .. ", channels: " .. tostring(#damage))
end

local function repair(car,c)
    failed=false
    if not car or not car:IsValid() or not car:HasAuthority() then
        Log("Repair requires a nearby RV and host authority")
        return
    end
    if os.time() - lastFix < 2 then return end
    lastFix = os.time()
    if c.wheels then for _, key in ipairs({"Wheel_FL","Wheel_FR","Wheel_RL","Wheel_RR"}) do
        attempt(key, function() repairWheel(car[key]) end)
    end
    end
    if c.body then attempt("Panels", function()
    local slots, parts = car.RepairableSocketNames, car.RepairableSocketTruckParts
    for i = 1, math.min(#slots, #parts) do
        attempt("Body " .. i, function()
            local part = parts[i]
            if not part or not part:IsValid() then
                local result = {}
                car:RepairShield(slots[i], result)
            end
        end)
    end
    end)
    attempt("Recalculate", function() car:RecalculateShieldHealth() end)
    end
    if c.internal then attempt("Systems", function() repairSystems(car) end)
    attempt("Readback", function() checkSystems(car) end)
    end
    car:UpdateShieldBarWidget(true)
    Log("Repair processed. Shield " .. tostring(car.CurrentShieldHealth) .. "/" .. tostring(car.BaseShieldHealth))
    return true
end


-- The RV's Hit graph checks the same flag that HandleGodMode writes.
local protected,prior,nextCheck=nil,nil,0
local function release(x)
    if x.valid(protected) and protected:HasAuthority() and prior~=nil then
        protected.bCanBeDamaged=prior
    end
    protected,prior=nil,nil
    x.shield=false
end
local function protect(x,car)
    if not x.valid(car) or not car:HasAuthority() then return false end
    if not x.same(protected,car) then
        release(x)
        if type(car.bCanBeDamaged)~="boolean" then return false end
        prior=car.bCanBeDamaged
        protected=car
    end
    if car.bCanBeDamaged then car.bCanBeDamaged=false end
    x.shield=car.bCanBeDamaged==false
    nextCheck=x.time+0.2
    return x.shield
end
local function switch(x,c,on)
    if not on then
        release(x);x.notify("Hasar koruması kapalı");return
    end
    local target=x.target(c.range)
    if not target then c.protect=false;x.notify("Menzilde karavan yok");return end
    if not protect(x,target) then
        c.protect=false;release(x);x.notify("Koruma için host gerekli");return
    end
    x.notify("Hasar koruması açık")
end
local function guard(x,c)
    if x.press(c.guardKey) then
        c.protect=not c.protect
        switch(x,c,c.protect)
        x.save()
    end
    if not c.protect then return end
    if not x.valid(protected) then x.shield=false end
    if x.time>=nextCheck or (x.car and not x.same(x.car,protected)) then
        nextCheck=x.time+0.2
        local car=x.car or protected
        if x.valid(car) and not protect(x,car) then
            release(x);c.protect=false;x.save();x.notify("Koruma uygulanamadı")
        end
    end
end


return {title="Full Repair",short="Tamir",options={
    {"key","Tamir","F6","key"},{"guardKey","Koruma tuşu","F5","key"},{"protect","Hasar koruması",false},
    {"range","Menzil (m)",12,5,100,1},
    {"body","Gövde",true},{"internal","Motor ve şasi",true},{"wheels","Tekerler ve vidalar",true},
    {"upright","Aracı düzelt",false}},
change=function(x,c,id) if id=="protect" then switch(x,c,c.protect) end end,
tick=function(x,c)
    guard(x,c)
    if not x.press(c.key) then return end
    local car=x.target(c.range)
    if not car then x.notify("Menzilde karavan yok");return end
    if not car:HasAuthority() then x.notify("Tamir için host gerekli");return end
    if not c.body and not c.internal and not c.wheels and not c.upright then x.notify("Tamir seçenekleri kapalı");return end
    if repair(car,c) then
        local result=""
        if c.upright then
            local ok,err=pcall(function()
                local rot=car:K2_GetActorRotation()
                if math.abs(rot.Pitch)<1 and math.abs(rot.Roll)<1 then return end
                local p=car:K2_GetActorLocation()
                local lift=math.max(math.abs(rot.Roll),math.abs(rot.Pitch))>60 and 100 or 18
                car:TeleportVehicle({X=p.X,Y=p.Y,Z=p.Z+lift},{Pitch=0,Yaw=rot.Yaw,Roll=0},false)
                result="   Araç düzeltildi"
            end)
            if not ok then Log(err);result="   Araç düzeltilemedi" end
        end
        x.notify(tr(failed and "Eksik tamir" or "Tamir").."   /   "..tostring(car.CurrentShieldHealth).." / "..tostring(car.BaseShieldHealth)..tr(result))
    end
end}

end)()

registry["RVPlayerGuard"]=(function()
-- Only the local character, including the controller's cached driver.
local saved,checkAt,last=nil,0,nil
local function character(x)
    local p=x.car and x.pc.CachedDriver or x.pc.Pawn
    if x.valid(p) and p:GetClass():GetFName():ToString()=="BP_FirstPersonCharacter_C" then return p end
end
local function release(x)
    local old=saved
    saved=nil;x.immortal=false
    if old and x.valid(old.p) then
        old.p.Invulnerable=old.inv
        old.p.bCanBeDamaged=old.damage
    end
end
local function update(x,c,announce)
    if not c.enabled then
        release(x)
        if announce then x.notify("Oyuncu koruması kapalı") end
        return
    end
    local p=character(x)
    if not p then
        if announce then x.notify("Karakter bekleniyor") end
        return
    end
    if saved and not x.same(saved.p,p) then release(x) end
    if not p:HasAuthority() then
        if announce or last~="client" then x.notify("Oyuncu koruması için host gerekli") end
        last="client";c.enabled=false;x.save();return
    end
    if not saved then
        assert(type(p.Invulnerable)=="boolean" and type(p.bCanBeDamaged)=="boolean","Character damage flags unavailable")
        saved={p=p,inv=p.Invulnerable,damage=p.bCanBeDamaged}
    end
    if not p.Invulnerable then p.Invulnerable=true end
    if p.bCanBeDamaged then p.bCanBeDamaged=false end
    x.immortal=p.Invulnerable and not p.bCanBeDamaged
    if announce then x.notify("Oyuncu koruması açık") end
end
return {title="Player Guard",short="Oyuncu",options={
    {"key","Ölümsüzlük tuşu","F4","key"},{"enabled","Ölümsüzlük",false}},
change=function(x,c,id) if id=="enabled" then update(x,c,true) end end,
tick=function(x,c)
    if x.press(c.key) then c.enabled=not c.enabled;update(x,c,true);x.save()
    elseif c.enabled and x.time>=checkAt then checkAt=x.time+0.2;update(x,c,false) end
end}

end)()

registry["RVReal4x4"]=(function()
local base,active,expires,elapsed,ready=nil,false,0,0,0
local pairsBySide={{"Wheel_FL","Wheel_RL"},{"Wheel_FR","Wheel_RR"}}
local modes={"Otomatik","4x4","Orijinal"}
local function start(x)
    base=nil;active=false;expires=0;elapsed=0;ready=0
    local a=x.car
    if not a.NumDrivingWheels or a.NumDrivingWheels<1 then return end
    local original={n=a.NumDrivingWheels}
    for i,side in ipairs(pairsBySide) do
        local f,r=a[side[1]],a[side[2]]
        if not x.valid(f) or not x.valid(r) then return end
        local fc,rc=f.WheelConfig,r.WheelConfig
        if type(fc.InvertTorque)~="boolean" or type(rc.InvertTorque)~="boolean" then return end
        original[i]={drive=fc.IsDrivingWheel,invert=fc.InvertTorque,sign=rc.InvertTorque}
    end
    base=original
    x.log("Front torque polarity L/R "..tostring(base[1].invert).."/"..tostring(base[2].invert)..
        " rear "..tostring(base[1].sign).."/"..tostring(base[2].sign))
end
local function set(x,on)
    if not base or on==active then return end
    local a=x.car
    for _,side in ipairs(pairsBySide) do if not x.valid(a[side[1]]) then return end end
    for i,side in ipairs(pairsBySide) do
        local f,b=a[side[1]],base[i]
        if on then f.WheelConfig.InvertTorque=b.sign end
        f:SetIsDrivingWheel(on or b.drive)
        if not on then f.WheelConfig.InvertTorque=b.invert end
        f:UpdateRotationConstraint()
    end
    a.NumDrivingWheels=on and 4 or base.n
    active=on;ready=x.time+0.8
    x.log(on and "4x4 engaged" or "4x4 released")
end
local function slip(a,c)
    local l,r=a.Wheel_RL,a.Wheel_RR
    if l.IsWheelInAir or r.IsWheelInAir then return true end
    local rear=math.max(math.abs(l.RotationSpeed),math.abs(r.RotationSpeed))
    local front=(math.abs(a.Wheel_FL.RotationSpeed)+math.abs(a.Wheel_FR.RotationSpeed))*0.5
    return rear>math.max(4,front*(1+c.slip/100)) or math.max(math.abs(l.Skid),math.abs(r.Skid))>c.slip/100
end
return {title="Real 4x4",short="4x4",options={
    {"key","Mod değiştir","F7","key"},{"mode","Çekiş","Otomatik",modes},
    {"slip","Kayma eşiği (%)",35,10,100,5},{"delay","Bırakma süresi (sn)",2,0.5,6,0.5},
    {"limit","Geçiş hızı (km/h)",18,5,35,1}},
enter=start,
leave=function(x) set(x,false);base=nil;x.badge="";x.awd=false end,
tick=function(x,c)
    local a=x.car
    if not a then return end
    if not base then start(x);if not base then return end end
    if x.press(c.key) then
        for i,v in ipairs(modes) do if v==c.mode then c.mode=modes[i%3+1];break end end
        x.save();x.notify(tr("Çekiş: ")..tr(c.mode))
    end
    local speed=math.abs(x.speed())
    local straight=math.abs(a.SteeringInput or 0)<0.21
    local slow=speed<2
    local stable=(slow or (straight and speed<=c.limit)) and not a.isShifting
    local contact=not a.Wheel_FL.IsWheelInAir and not a.Wheel_FR.IsWheelInAir
    local auto=c.mode=="Otomatik"
    local demand=auto and contact and a.ThrottleInput>0.12 and not a.HandbrakeApplied and a.BrakeInput<0.1 and slip(a,c)
    elapsed=demand and (elapsed+x.dt) or 0
    if elapsed>=0.30 then expires=x.time+c.delay end
    if not auto then expires=0 end
    local want=c.mode=="4x4" or (auto and x.time<expires)
    if stable and (slow or x.time>=ready) then
        if want and contact and (straight or slow) then set(x,true)
        elseif not want and (slow or a.ThrottleInput<0.2 or c.mode=="Orijinal") then set(x,false) end
    end
    local label=active and "4x4" or "4x2"
    if want~=active then label=label.." > "..(want and "4x4" or "4x2") end
    x.awd=active
    x.badge=label..(auto and tr(" oto") or "")
end}

end)()

registry["RVTurbo"]=(function()
local latched,active,prior,strength,renew=false,false,0,nil,0
local function stop(x)
    if not active then return end
    active=false
    if x.car and x.valid(x.car) and math.abs(x.car.ActiveBoost-strength)<0.01 then
        x.car:ResetFuelBoost()
        if prior>0 then
            x.car.ActiveBoost=prior;x.car:OnRep_ActiveBoost()
        end
    end
end
local function reset(x)
    latched=false;stop(x)
end
return {status=function() return active end,title="Turbo",short="Turbo",options={
    {"key","Sürekli turbo","M","key"},{"hold","Basılı tut","LeftShift","key"},
    {"mode","Kontrol","İkisi",{"İkisi","Sürekli","Basılı"}},
    {"power","Güç çarpanı",2,1.25,4,0.25}},
enter=function() latched=false;active=false end,
leave=reset,change=reset,
tick=function(x,c)
    if not x.car then return end
    if x.press(c.key) and c.mode~="Basılı" then
        latched=not latched;x.notify(latched and "Turbo açık" or "Turbo kapalı")
    end
    local request=latched or (c.mode~="Sürekli" and x.down(c.hold))
    if not request or not x.car.EngineRunning then stop(x);return end
    if active and x.time<renew then return end
    if not active then prior=x.car.ActiveBoost or 0 end
    strength=c.power
    if x.car:HasAuthority() then
        if x.car.ActiveBoost~=strength then
            x.car.ActiveBoost=strength
            x.car:OnRep_ActiveBoost()
        end
        renew=x.time+1
    else
        x.pc:Server_AddTurboFuel(x.car,1.5,strength)
        renew=x.time+1
    end
    active=true
end}

end)()

-- RV Panel. Only the game thread touches live Unreal objects.
local H = require("UEHelpers")
local ui = require("screen")
local mods, hotkeys, keyCache, keys, blocked = {}, {}, {}, {}, {}
local x = {dt=0, time=0, frame=0, badge="", notice="", untilTime=0}
local function log(s) print("[RVPanel] "..tostring(s).."\n") end
local errors={}
local function safe(id,fn,...)
    if not fn then return end
    local ok,err=pcall(fn,...)
    if not ok and errors[id]~=err then log(id.." "..tostring(err)); errors[id]=err end
end
x.log=log
function x.notify(msg)
    x.notice=tr(msg); x.untilTime=x.time+2.4; log(msg)
end
function x.valid(a) return a and a:IsValid() end
function x.same(a,b) return x.valid(a) and x.valid(b) and a:GetAddress()==b:GetAddress() end
local class="BP_Vehicle_Winnebago_01_C"
function x.target(range)
    if x.car then return x.car end
    local nearest,dist=nil,range*100
    for _,car in ipairs(FindAllOf(class) or {}) do
        if x.valid(car) and x.same(car:GetWorld(),x.pc:GetWorld()) then
            local d=x.pc.Pawn:GetDistanceTo(car)
            if d<=dist then nearest,dist=car,d end
        end
    end
    return nearest
end
function x.speed()
    local v=x.car:GetVelocity()
    local f=x.car:GetActorForwardVector()
    return (v.X*f.X+v.Y*f.Y+v.Z*f.Z)*0.036
end
local function key(k)
    if not keyCache[k] then keyCache[k]={KeyName=FName(k)} end
    return keyCache[k]
end
function x.raw(k) return x.pc:IsInputKeyDown(key(k)) end
function x.down(k) return not x.menu and not blocked[k] and x.raw(k) end
function x.press(k) return not x.menu and keys[k] and not blocked[k] end
function x.wheel(k) return not x.menu and x.pc:WasInputKeyJustPressed(key(k)) end
for c=65,90 do hotkeys[#hotkeys+1]=string.char(c) end
for i=1,12 do if i~=10 then hotkeys[#hotkeys+1]="F"..i end end -- F10 opens UE4SS console
for k in ("One Two Three Four Five Six Seven Eight Nine Zero LeftShift RightShift LeftAlt RightAlt SpaceBar MiddleMouseButton ThumbMouseButton ThumbMouseButton2 Insert Delete Home End"):gmatch("%S+") do hotkeys[#hotkeys+1]=k end
local allowed={}
for _,k in ipairs(hotkeys) do allowed[k]=true end
local settings={}
local cfgpath="RVPanel.ini"
if os.getenv and os.getenv("LOCALAPPDATA") then cfgpath=os.getenv("LOCALAPPDATA").."/Ride/Saved/RVPanel.ini" end
local function load()
    local file=io.open(cfgpath,"r")
    if not file then return end
    for line in file:lines() do
        local k,v=line:match("^([%w%.]+)=(.+)$")
        if k then settings[k]=v end
    end
    file:close()
end
safe("settings",load)
if not settings["Panel.version"] and settings["RVCamera.key"]=="V" then settings["RVCamera.key"]="B" end
settings["RVReal4x4.hud"]=settings["RVReal4x4.hud"] or settings["RVReal4x4.icon"]
local function save()
    local f=io.open(cfgpath,"w")
    if not f then x.notify("Ayarlar kaydedilemedi");return end
    f:write("Panel.version=7\n")
    for _,m in ipairs(mods) do
        for _,o in ipairs(m.options) do if o[4]~="action" then f:write(m.id,".",o[1],"=",tostring(m.cfg[o[1]]),"\n") end end
    end
    f:close()
end
x.save=save
local function add(id,m)
    m.id=id;m.cfg={}
    local h=require("tips").labels[id]
    if h then
        m.defaultLabel=h[1]
        table.insert(m.options,{"hud","Ekranda göster",h[2]})
        table.insert(m.options,{"label","Gösterge yazısı",h[1],"text"})
        table.insert(m.options,{"size","Yazı boyutu",16,10,32,1})
        table.insert(m.options,{"pos","Konum","Sol alt","place"})
        table.insert(m.options,{"color","Yazı rengi",palette[1],palette})
        table.insert(m.options,{"reset","Bu modu sıfırla",false,"action"})
    end
    for _,o in ipairs(m.options) do
        local value=settings[id.."."..o[1]]
        local v=o[3]
        if o[4]=="key" then
            if allowed[value] then v=value end
        elseif type(o[4])=="table" then
            for _,choice in ipairs(o[4]) do if choice==value then v=value end end
        elseif type(v)=="boolean" then
            if value=="true" or value=="false" then v=value=="true" end
        elseif o[4]=="place" then
            for _,n in ipairs(spots) do if n==value then v=n end end
            if value and value:match("^%d+,%d+$") then v=value end
        elseif o[4]=="text" then
            if value and utf8.len(value) and utf8.len(value)<=18 then v=value end
        elseif tonumber(value) then v=math.min(o[5],math.max(o[4],tonumber(value))) end
        if o[1]=="custom" then v=math.floor(v) end
        m.cfg[o[1]]=v
    end
    table.insert(mods,m)
    log("Loaded "..id)
end
local ids={"RVFullRepair","RVReal4x4","RVEngineControl","RVCamera","RVAutomatic","RVTurbo","RVPlayerGuard","RVTime"}
local panel={title="Panel",options={{"open","Menü","Insert","key"},{"tips","Bildirimler",true},{"opacity","Arka plan (%)",85,20,100,5},{"language","Dil",next(settings) and "Türkçe" or "English",{"Türkçe","English"}}}}
add("Panel",panel)
language=panel.cfg.language
for _,id in ipairs(ids) do add(id,require(id)) end
local tab,row,capture,note=2,1,false,""
local previous={}
local function sample(k)
    local down=x.raw(k)
    keys[k]=down and not previous[k]
    previous[k]=down
    if not down then blocked[k]=nil end
end
local buf,selected,repeatKey,repeatAt
local letters={SpaceBar=" ",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9",Zero="0",
    LeftBracket="ğ",RightBracket="ü",Semicolon="ş",Apostrophe="i",Comma="ö",Period="ç",Hyphen="-",I="ı"}
local upper={["ı"]="I",i="İ",["ğ"]="Ğ",["ü"]="Ü",["ş"]="Ş",["ö"]="Ö",["ç"]="Ç"}
for i=65,90 do local k=string.char(i);letters[k]=letters[k] or k:lower() end
local function input()
    keys={}
    local seen={}
    local function read(k) if not seen[k] then sample(k);seen[k]=true end end
    for _,m in ipairs(mods) do for _,o in ipairs(m.options) do if o[4]=="key" then read(m.cfg[o[1]]) end end end
    if x.menu then
        for _,k in ipairs({"Escape","Up","Down","Left","Right","Enter","PageUp","PageDown","BackSpace","LeftMouseButton","RightMouseButton"}) do read(k) end
        if buf then
            read("LeftShift");read("RightShift");read("LeftControl");read("RightControl")
            for k in pairs(letters) do read(k) end
        end
        if capture then for _,k in ipairs(hotkeys) do read(k) end end
    end
end
local layout=require("layout")
local drag,rev,pending=nil,0,false
local state={mods=mods,mx=-100,my=-100,scale=1}
local function finishDrag()
    drag=nil
    if pending then pending=false;safe("save",save) end
end
local function change(m,o,v)
    local old=m.cfg[o[1]]
    local selectMode=not x.resetting and ((o[1]=="custom" and m.cfg.period~="Özel") or (o[1]=="rain" and m.cfg.weather~="Yağmurlu"))
    if old==v and not selectMode then return end
    m.cfg[o[1]]=v
    if o[1]=="language" then language=v;x.untilTime=0 end
    rev=rev+1
    if o[1]~="hud" and o[1]~="label" and o[1]~="size" and o[1]~="pos" and o[1]~="color" then safe(m.id.." setting",m.change,x,m.cfg,o[1],old) end
    if drag then pending=true else safe("save",save) end
end
-- Keep the controller polling keys, but take the vehicle out of the
-- input stack until the closing mouse press has also been released.
local muted,mutedPC
local function restoreVehicle()
    local pawn,pc=muted,mutedPC
    muted,mutedPC=nil,nil
    if x.valid(pc) then
        pc:EnableInput(pc)
        if x.valid(pawn) then pawn:EnableInput(pc) end
    end
end
local function vehicleInput()
    if mutedPC and (not x.same(mutedPC,x.pc) or not x.same(muted,x.pc.Pawn)) then restoreVehicle() end
    if x.menu and not mutedPC then
        local pc=x.pc
        muted,mutedPC=pc.Pawn,pc
        muted:DisableInput(pc)
        pc:DisableInput(pc)
    elseif mutedPC and not x.menu and not x.raw("LeftMouseButton") and not x.raw("Escape") then
        restoreVehicle()
    end
end
local function close()
    state.confirm=nil;state.place=nil;buf=nil;x.menu=false;capture=false;note=""
    finishDrag()
    ui.hide(x)
    log("Panel closed")
end
local function conflicts()
    local seen,marked,tabs={},{},{}
    for i,m in ipairs(mods) do
        for j,o in ipairs(m.options) do
            if o[4]=="key" then
                local k=m.cfg[o[1]]
                local first=seen[k]
                if first then
                    marked[first.option]=true;marked[o]=true
                    tabs[first.tab]=true;tabs[i]=true
                else seen[k]={option=o,tab=i} end
            end
        end
    end
    if capture and note~="" then
        marked[mods[tab].options[row]]=true;tabs[tab]=true
        if state.rejected and seen[state.rejected] then
            local first=seen[state.rejected]
            marked[first.option]=true;tabs[first.tab]=true
        end
    end
    state.conflicts=marked;state.alert=tabs
end
local function sync()
    state.all=buf and selected;state.editbuf=buf;state.tab=tab;state.row=row;state.capture=capture
    state.note=note;state.drag=drag;state.rev=rev
end
local function listen()
    capture=true;note=""
    for _,k in ipairs(hotkeys) do previous[k]=x.raw(k) end
end
local function edit(v)
    buf=v;selected=false;repeatKey=nil
    for k in pairs(letters) do previous[k]=x.raw(k) end
end
local function menu()
    local open=panel.cfg.open
    if x.menu and keys.Escape then
        if capture then capture=false;note="";state.rejected=nil
        elseif state.place or state.confirm then state.place=nil;state.confirm=nil
        elseif buf then buf=nil
        else close() end
        return
    end
    if buf then
        if keys.RightMouseButton then buf=nil;return end
        if keys.Enter or keys.LeftMouseButton or (not letters[open] and keys[open]) then
            local m=mods[tab]
            local o=m.options[row]
            local name=buf:match("^%s*(.-)%s*$")
            change(m,o,name==tr(o[3]) and o[3] or name~="" and name or m.cfg[o[1]])
            buf=nil
            if keys.Enter then return end
        else
            if keys.A and (previous.LeftControl or previous.RightControl) then
                selected=true;repeatKey=nil;return
            end
            if repeatKey and not previous[repeatKey] then repeatKey=nil end
            local function typed(k)
                if keys[k] then repeatKey=k;repeatAt=x.time+0.42;return true end
                if repeatKey==k and x.time>=repeatAt then repeatAt=x.time+0.065;return true end
            end
            if typed("BackSpace") then
                buf=(selected or buf=="") and "" or buf:sub(1,utf8.offset(buf,-1)-1);selected=false
            end
            for k,v in pairs(letters) do
                if typed(k) then
                    if selected then buf="";selected=false end
                    if language=="English" then
                        v=({I="i",Comma=",",Period=".",Apostrophe="'",Semicolon=";",LeftBracket="[",RightBracket="]"})[k] or v
                        if previous.LeftShift or previous.RightShift then v=v:upper() end
                    elseif previous.LeftShift or previous.RightShift then v=upper[v] or v:upper() end
                    if utf8.len(buf)<18 then buf=buf..v end
                end
            end
            return
        end
    end
    if (state.confirm or state.place) and (keys.RightMouseButton or keys[open]) then
        state.confirm=nil;state.place=nil;return
    end
    if keys[open] and not capture then
        blocked[open]=true
        if x.menu then close();return end
        x.menu=true;log("Panel open")
        previous.Escape=x.raw("Escape")
        previous.LeftMouseButton=x.raw("LeftMouseButton")
        previous.RightMouseButton=x.raw("RightMouseButton")
        for _,m in ipairs(mods) do safe(m.id.." menu",m.menu,x,m.cfg) end
    end
    if not x.menu then return end
    if tab>#mods then tab=1;row=1 end
    local m=mods[tab]
    local o=m.options[row]
    local ok,mx,my,scale=pcall(ui.mouse,x)
    if ok then state.mx,state.my,state.scale=mx,my,scale
    elseif errors.mouse~=mx then errors.mouse=mx;log("Mouse: "..tostring(mx)) end
    if drag and not previous.LeftMouseButton then finishDrag() end
    if state.place then
        local p=state.place
        if not p.w then return end
        ui.coords(p,m.cfg)
        if keys.LeftMouseButton and p.mx>=p.x and p.mx<=p.x+p.w and p.my>=p.y and p.my<=p.y+p.h then
            p.dx,p.dy=p.mx-p.x,p.my-p.y
        end
        if p.dx then
            p.u=clamp((p.mx-p.dx-8)/p.rx,0,1)
            p.v=clamp((p.my-p.dy-8)/p.ry,0,1)
            if not previous.LeftMouseButton then
                change(m,o,math.floor(p.u*10000+0.5)..","..math.floor(p.v*10000+0.5))
                state.place=nil
            end
        end
        return
    end
    if state.confirm then
        if keys.LeftMouseButton then
            local hit=layout.paint(state)
            if hit then
                local single=state.confirm=="single"
                state.confirm=nil
                if hit.confirm then
                    drag=-1;x.resetting=true
                    for _,feature in ipairs(single and {m} or mods) do
                        for _,item in ipairs(feature.options) do if item[1]~="language" then change(feature,item,item[3]) end end
                    end
                    x.resetting=nil;finishDrag();x.notify("Ayarlar sıfırlandı")
                end
            end
        end
        return
    end
    local function scroll(off)
        state.offset=math.max(0,math.min(#m.options-6,off))
        row=math.max(state.offset+1,math.min(row,state.offset+6))
    end
    if not drag and not capture and #m.options>6 then
        if x.pc:WasInputKeyJustPressed(key("MouseScrollDown")) then scroll((state.offset or 0)+1)
        elseif x.pc:WasInputKeyJustPressed(key("MouseScrollUp")) then scroll((state.offset or 0)-1) end
        o=m.options[row]
    end
    sync()
    if keys.LeftMouseButton or drag then
        local hit=layout.paint(state)
        if hit and hit.close then close();return end
        if capture then capture=false;note="";return end
        if hit and hit.reset then state.confirm=hit.reset;return end
        if hit and hit.link then H.GetKismetSystemLibrary():LaunchURL("https://despical.dev");return end
        if hit and hit.offset then scroll(hit.offset);return end
        if hit and hit.tab then state.offset=0;tab=hit.tab;row=1;return end
        if hit and hit.row then
            row=hit.row
            if hit.move then state.place={id=m.id}
            elseif hit.edit then edit(hudText(m,m.cfg.label))
            elseif hit.bind then listen()
            else
                if hit.drag then drag=row end
                change(m,m.options[row],hit.value)
            end
        end
        return
    end
    if capture then
        if keys.BackSpace or keys.RightMouseButton then capture=false;note="";return end
        for _,k in ipairs(hotkeys) do
            if keys[k] then
                for _,other in ipairs(mods) do
                    for _,item in ipairs(other.options) do
                        if item~=o and item[4]=="key" and other.cfg[item[1]]==k then state.rejected=k;note=k..tr(" kullanımda: ")..(language=="English" and other.title or other.short or other.title);return end
                    end
                end
                blocked[k]=true;change(m,o,k);capture=false;note="";return
            end
        end
        return
    end
    if keys.Left or keys.Right then
        state.offset=0;tab=(tab-1+(keys.Left and -1 or 1))%#mods+1;row=1;note=""
    elseif keys.Up or keys.Down then
        row=(row-1+(keys.Up and -1 or 1))%#m.options+1;note=""
        scroll(math.max(row-6,math.min(row-1,state.offset or 0)))
    elseif keys.Enter or keys.PageUp or keys.PageDown then
        local v=m.cfg[o[1]]
        local step=keys.PageDown and -1 or 1
        if o[4]=="action" then if keys.Enter then state.confirm="single" end
        elseif o[4]=="place" then if keys.Enter then state.place={id=m.id} else change(m,o,cycle(v,step)) end
        elseif o[4]=="text" then edit(hudText(m,v)) elseif o[4]=="key" then listen()
        elseif type(o[4])=="table" then
            for i,a in ipairs(o[4]) do if a==v then change(m,o,o[4][(i-1+step)%#o[4]+1]);break end end
        elseif type(v)=="boolean" then change(m,o,not v)
        else change(m,o,math.min(o[5],math.max(o[4],math.floor((v+step*o[6])*100+0.5)/100))) end
    end
end
local function display()
    local badge=""
    x.hud=mods
    for _,m in ipairs(mods) do
        local c=m.cfg
        m.visible=c.hud and ((m.timeLabel and m.timeLabel()~="") or (m.id=="RVFullRepair" and x.shield) or (m.id=="RVPlayerGuard" and x.immortal)
            or (x.car and ((m.id=="RVReal4x4" and x.badge~="") or (m.id=="RVEngineControl" and x.car.EngineRunning)
            or (m.id=="RVAutomatic" and c.enabled) or (m.status and m.status()))))
        m.titleHUD=c.label and (hudText(m,c.label)..(m.id=="RVReal4x4" and " "..x.badge or m.timeLabel and m.timeLabel() or ""))
    end
    if x.time<x.untilTime and panel.cfg.tips then badge=x.notice end
    sync()
    if x.menu then conflicts() end
    if not ui.draw(x,x.menu and state or nil,badge) and x.menu then close() end
end

panel.short="Ayar"
local function callAll(event)
    for _,m in ipairs(mods) do safe(m.id.." "..event,m[event],x,m.cfg) end
end
local function detach()
    safe("Restore vehicle",restoreVehicle)
    if x.valid(x.car) then callAll("leave") end
    x.car=nil;x.badge=""
end
local wait=0
local function tick()
    x.frame=x.frame+1

    if not x.valid(x.pc) or not x.valid(x.pc.Pawn) then
        if mutedPC then safe("Input restore",restoreVehicle) end
        if x.car then detach();x.pawn=nil end
        if x.menu then close() end
        x.pawn=nil
        if wait>0 then wait=wait-1;return end
        wait=25;x.pc=nil
        for _,p in ipairs(FindAllOf("PlayerController") or {}) do
            if x.valid(p) and p:IsLocalController() and x.valid(p.Pawn) then x.pc=p;wait=0;break end
        end
        if not x.pc then return end
    end
    local pc=x.pc
    local now=H.GetGameplayStatics():GetTimeSeconds(pc)
    x.dt=math.max(0,math.min(0.1,now-(x.last or now)));x.last=now;x.time=x.time+x.dt
    local pawn=pc.Pawn
    if not x.same(pawn,x.pawn) then
        detach();x.pawn=pawn
        if pawn:GetClass():GetFName():ToString()==class then x.car=pawn;callAll("enter") end
    end
    input()
    if x.menu then safe("Cursor",ui.ensurePointer,x) end
    menu()
    safe("Vehicle input",vehicleInput)
    callAll("tick")
    safe("HUD",display)
end
LoopInGameThreadAfterFrames(1,function() safe("frame",tick);return false end)
log("Ready "..release)
