**[Türkçe](#nilly-nano) · [English](README.md) · [GitHub](https://github.com/nextbig-app/nilly-nano-tts) · [Hugging Face](https://huggingface.co/nextbigapp/Nilly-Nano-TTS)**

![NextBigApp tarafından geliştirilen Nilly Nano](charts/github-cover.png)

# Nilly Nano

**[NextBigApp](https://nextbig.app) tarafından geliştirilen Türkçe metinden sese modeli** · INT8 · Çevrimdışı

Nilly Nano, 1,05 MB’lık tek bir model dosyasıyla Türkçe metni sese dönüştürür. Apple Watch Ultra 2’de 8 dakika 17,8 saniyelik sesi 13,95 saniyede üretti. İlk indirmeden sonra internet bağlantısı, bulut hesabı veya API anahtarı gerekmez.

**Cihaz üzerinde çalışmak için tasarlandı.** Nilly Nano telefonda, saatte, dizüstü bilgisayarda ve tek kartlı bilgisayarlarda ağ veya sunucu olmadan çalışır. Motor; metin normalleştirmeden telaffuza, okuyucudan vokodere kadar Rust ile geliştirildi. Python, makine öğrenmesi çerçevesi veya GPU gerektirmez.

[Kurulum](#kurulum) · [Nilly Mini](#nilly-mini-ile-tanışın) · [Ses örnekleri](#ses-örnekleri) · [HTTP API](#http-api) · [Performans](#performans) · [Sınırlamalar](#sınırlamalar)

## Ses örnekleri

[**01 · Karşılama**](samples/welcome.wav)

https://github.com/user-attachments/assets/2284e499-b9ef-412a-ba77-d3684aa362e2

[**02 · Saat**](samples/time.wav)

https://github.com/user-attachments/assets/99b120f6-6bda-4099-a26a-deb16cb20f7f

[**03 · İndirim**](samples/discount.wav)

https://github.com/user-attachments/assets/fd428eef-2f60-4ba8-a924-4ccd40565e5a

![Üç kaydın ayrı ayrı ölçeklenmiş ses dalgaları](charts/voice-prints.png)

| Kayıt | Modele verilen metin |
| --- | --- |
| [1,96 sn](samples/welcome.wav) | Bugün size nasıl yardımcı olabilirim? |
| [2,69 sn](samples/time.wav) | Toplantı yarın saat 14:30’da başlayacak. |
| [2,88 sn](samples/discount.wav) | Bu hafta tüm kitaplarda %25 indirim var. |

## Kurulum

### 1. Bilgisayarınıza uygun paketi indirin

Linux veya macOS’ta Terminal’i açıp `uname -sm` komutunu çalıştırın. Aşağıdaki tablodan çıktıyla eşleşen paketi seçin. [GitHub Releases](https://github.com/nextbig-app/nilly-nano-tts/releases/tag/v1.0.0) sayfasından da indirebilirsiniz. Windows’ta **Ayarlar → Sistem → Hakkında → Sistem türü** alanını kontrol edin. 64 bit Intel veya AMD için AMD64, ARM tabanlı bilgisayar için ARM64, 32 bit Windows için i686 paketini seçin.

**Model dosyası** · [runtime/nilly-nano-int8.bin](https://github.com/nextbig-app/nilly-nano-tts/blob/main/runtime/nilly-nano-int8.bin) · 1.051.880 bayt

İlk kurulumda platform paketini indirin. Model ve çalıştırılabilir dosya birlikte gelir. Yalnızca modeli yeniliyorsanız dosyayı aynı sürümün çalıştırılabilir dosyasının yanına, `runtime/` klasörüne koyun.

| Platform | Paket |
| --- | --- |
| Windows x64 · Intel / AMD | [nilly-nano-windows-amd64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-windows-amd64.zip) |
| Windows ARM64 | [nilly-nano-windows-arm64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-windows-arm64.zip) |
| Windows x86 · 32-bit · SSE2 | [nilly-nano-windows-i686.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-windows-i686.zip) |
| `Linux x86_64` · Intel veya AMD | [nilly-nano-linux-amd64.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-linux-amd64.tar.gz) |
| `Linux i686` · SSE2 destekli 32 bit x86 | [nilly-nano-linux-i686.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-linux-i686.tar.gz) |
| `Linux aarch64` · ARM64, 64 bit Raspberry Pi OS dahil | [nilly-nano-linux-arm64.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-linux-arm64.tar.gz) |
| `Darwin arm64` · Apple silicon | [nilly-nano-macos-arm64.tar.gz](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-macos-arm64.tar.gz) |
| iPhone · iOS 18 ve üzeri | [nilly-nano-ios-arm64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-ios-arm64.zip) |
| Apple Watch · watchOS 11 ve üzeri | [nilly-nano-watchos-arm64.zip](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/nilly-nano-watchos-arm64.zip) |

[SHA-256 doğrulama değerleri](https://github.com/nextbig-app/nilly-nano-tts/releases/download/v1.0.0/SHA256SUMS) · Her pakette aynı INT8 model dosyası bulunur.

### 2. Paketi açın

**Windows** · ZIP dosyasına sağ tıklayıp **Tümünü ayıkla** seçeneğini kullanın. İçinde `runtime` klasörü olan dizinde PowerShell açın. 64 bit Intel veya AMD bilgisayarda aşağıdaki komutları çalıştırın. Diğer sürümlerde `amd64` yerine `arm64` veya `i686` yazın.

```powershell
.\runtime\nilly-nano-windows-amd64.exe "Merhaba." -o hello.wav
Invoke-Item .\hello.wav
```

`hello.wav` açıldığında kurulum tamamdır. Aşağıdaki örneklerde `./nilly-nano` yerine aynı EXE yolunu, HTTP örneklerinde `curl.exe` kullanın. EXE dosyasını çift tıklamak yerine PowerShell’den çalıştırın. Dosyalar dijital olarak imzalanmamıştır.

**Linux ve macOS**

Dosyayı İndirilenler klasörüne kaydedin ve o klasörde bir terminal açın. Aynı adlı eski bir klasör varsa yeni bir klasörde başlayın.

**64 bit Intel veya AMD işlemcili Linux**

```bash
tar -xzf nilly-nano-linux-amd64.tar.gz
cd nilly-nano-linux-amd64
```

**Apple işlemcili Mac**

```bash
tar -xzf nilly-nano-macos-arm64.tar.gz
cd nilly-nano-macos-arm64
```

Raspberry Pi veya ARM64 Linux için iki Linux komutunda da `amd64` yerine `arm64`, 32 bit x86 için `i686` yazın. Depoyu Git ile klonladıysanız doğrudan depo klasörüne geçin. `nilly-nano` başlatıcısını ve `runtime/` klasörünü birlikte tutun. Yönetici yetkisi, derleyici veya Python gerekmez.

### 3. İlk sesinizi üretin

```sh
./nilly-nano "Bugün size nasıl yardımcı olabilirim?" -o greeting.wav
```

Bulunduğunuz klasörde `greeting.wav` oluşur. Dosyayı çift tıklayarak dinleyin. Mac’te `afplay greeting.wav` komutunu da kullanabilirsiniz. Her denemede yeni bir dosya adı seçin.

Daha yavaş okuma için hızı %90’a düşürebilirsiniz.

```sh
./nilly-nano --speed 0.9 "Toplantı yarın saat 14:30’da başlayacak." -o slower.wav
```

Python 3 kullanıyorsanız `python3 examples/synthesize.py "Merhaba." hello.wav` komutunu deneyin.

### iPhone ve Apple Watch

Mac’te ilgili ZIP dosyasını açın. Xcode’da `NillyDemo.xcodeproj` projesini açıp **Signing & Capabilities** bölümünde kendi ekibinizi seçin ve benzersiz bir uygulama kimliği girin. Hedef olarak fiziksel ARM64 cihazınızı seçip **Run** düğmesine basın. Uygulama açıldığında **Speak** düğmesine dokunun. Kütüphane derlenmiş olarak gelir. Uygulamanın imzalanması gerekir. Simülatör desteklenmez.

## HTTP API

Yerel sunucuyu başlatın. Model bellekte kalır ve sunucu yalnızca aynı bilgisayardan gelen bağlantıları kabul eder.

```sh
./nilly-nano --port 10086
```

İkinci bir terminalde aşağıdaki komutu çalıştırın. WAV yanıtı, cümlenin tamamı seslendirildiğinde gelir.

```sh
curl --fail --silent --show-error http://127.0.0.1:10086/v1/audio/speech \
  -H 'Content-Type: application/json' \
  -d '{"input":"Bu hafta tüm kitaplarda %25 indirim var.","response_format":"wav"}' \
  -o discount.wav
```

Ham PCM akışı için `response_format` alanını çıkartın. İlk parça en fazla 960 örnek, yani 40 ms ses içerir.

```sh
curl --fail --silent --show-error --no-buffer http://127.0.0.1:10086/v1/audio/speech \
  -H 'Content-Type: application/json' \
  -d '{"input":"Bugün size nasıl yardımcı olabilirim?"}' \
  -o greeting.pcm
```

| Alan | Geçerli değerler |
| --- | --- |
| `input` | Zorunlu metin, en fazla 20.000 karakter. Tamamını tek istekte gönderin. |
| `response_format` | `pcm` (varsayılan, başlıksız, işaretli 16 bit, little-endian) veya `wav` |
| `speed` | 0,5–2,0 arası, varsayılan 1,0 |
| `sample_rate` | Yalnızca 24000 |

JSON gövdesi 256 KiB’ı aşmamalı. `Content-Length` başlığını gönderin. Son HTTP parçası gelmezse akış eksik kalmıştır. `curl` mevcut dosyaların üzerine yazabilir.

### Sorun giderme

| Sorun | Çözüm |
| --- | --- |
| `Permission denied` | AMD64 Linux için `chmod +x nilly-nano runtime/nilly-nano-linux-amd64` komutunu çalıştırın. Diğer platformlarda dosya adını uyarlayın. |
| Model doğrulama hatası | Modeli ve çalıştırılabilir dosyayı aynı sürüm paketinden alın. |
| WAV dosyası zaten var | Yeni bir çıktı adı seçin. |
| HTTP 422 | Hızı, örnekleme hızını ve metni kontrol edin. Karmaşık kodları yazıyla ifade edin. |

## Performans

Beş fiziksel cihazın her birinde 29 farklı metin, toplam 194 istekte 497,8 saniyelik ses üretti. Her metnin ses süresi beş cihazda da aynıydı.

| Cihaz | Çalışma biçimi | Gerçek zamana göre hız | İlk ses p50 / p95 |
| --- | --- | ---: | ---: |
| MacBook Pro · M4 Max | Yerel HTTP | 257,70× | 7,13 / 13,55 ms |
| MacBook Air · M1 | Yerel HTTP | 182,71× | 9,78 / 19,19 ms |
| Raspberry Pi 4 · 4 GB | Yerel HTTP | 13,86× | 134,35 / 249,30 ms |
| iPhone 17 Pro | Doğrudan Rust | 209,67× | 8,40 / 17,32 ms |
| Apple Watch Ultra 2 | Doğrudan Rust | 35,69× | 50,04 / 101,48 ms |

![Cihazlara göre üretim hızı ve ilk ses gecikmesi](charts/device-performance.png)

Hız, bir saniyede üretilen sesin saniye cinsinden süresidir. İlk ses, ilk 960 PCM örneğinin hazır olduğu anı ölçer. Model yükleme, bağlantı kurma ve oynatma süreleri hariçtir. Aralık 2026’da her cihazda tek bir seri test yapıldı. Her grupta beş ısınma isteğinin ardından 24 genel cümle altışar kez, sayı ağırlıklı beş metin onar kez işlendi.

### Bir dakikalık ses üretiminin CPU enerjisi

![Genel metinlerde bir dakikalık ses üretimi için Nilly Nano’nun CPU enerjisi M4 Max’te 1,25 J, M1’de 1,17 J, iPhone 17 Pro’da 1,57 J ve Apple Watch Ultra 2’de 0,173 J oldu.](charts/energy-efficiency.png)

Aynı cihazdaki modelleri karşılaştırın. Her model ve cihaz için ısınma sonrasında 136 isteği sırayla işledik. Ses oynatmadan, uygulamanın CPU enerjisinden boşta tüketimi çıkardık. Çubuklar medyanı, ince çizgiler ise 24 genel metinle yapılan dört turun ve sayı ağırlıklı beş metinle yapılan sekiz turun en düşük ve en yüksek değerlerini gösteriyor.

Apple Watch’ta yalnızca Nano’yu test ettik. Ölçüm, cihazın toplam pil tüketimini ve ses kalitesini kapsamıyor. [Yöntem ve ölçüm verileri](charts/energy-efficiency.json)

### İlk açılışta ses üretimi

Yerel test uygulamamızla yapılan tek tanıtım denemesinde model yükleme dahil ilk ses iPhone’da **26,75 ms**, saatte **53,40 ms** sürdü. Apple Watch modeli 24,45 ms’de yükledi ve 28,94 ms sonra ilk ses verisini üretti.

![iPhone ve Apple Watch üzerinde model yükleme, ilk ses ve oynatma süreleri](charts/mobile-startup.png)

Uygulama, 6,188 saniyelik tanıtımın tamamını ürettikten sonra oynatma komutunu verdi. Bu komut iPhone’da 166,78 ms, saatte 434,33 ms sonra gönderildi. Uygulamanın açılış süresi ve hoparlörden ilk sesin duyulduğu an ölçülmedi.

## Model

996.823 parametrenin 889.749’u metni akustik özelliklere dönüştüren okuyucuya, 107.074’ü sesi oluşturan vokodere aittir. Model INT8 ağırlıklar, FP16 ölçekler ve ek FP16 ağırlıklar içerir. Rust çalışma zamanı hesaplamaları FP32 ile yapar. Çıktı 24 kHz, tek kanallı, 16 bit PCM veya WAV biçimindedir. 1,05 MB yalnızca model dosyasının boyutudur.

## Sınırlamalar

Nilly Nano tek bir nötr Türkçe ses sunar. Ses klonlama ve duygu kontrolü yoktur. Özel adları ve kodları kullanmadan önce deneyin. iPad, Android ve Raspberry Pi 5 için cihaz ölçümümüz yok.

150 çağrı merkezi cümlesinde sayı, para birimi, boşluk ve eklerin eşdeğer yazımları kabul edildiğinde 139 cümle hatasız çözümlendi. Kelime hata oranı %0,964, karakter hata oranı %0,216 oldu. Birebir eşleşmede bu oranlar %5,01 ve %2,37 oldu.

![150 cümlede kelime ve karakter hata oranları](charts/reading-errors.png)

Bu cümleler geliştirme sırasında da kullanıldı. Ölçümler Türkçe faster-whisper large-v3, FP32 ve 5 ışınlı arama ile yapıldı. Konuşma tanıma hataları sonuçları etkiler. Dinleyici tercihi ölçülmedi.

### Telefon hattında doğruluk

TR-TTS-Bench içindeki ilk 500 kritik metni 300–3400 Hz telefon filtresi ve G.711 A-law kodlamasıyla değerlendirdik. Tüm işaretli ayrıntıların doğru olması gerekiyordu. **500 metnin 420’si geçti.** Ses üretilemeyen 10 metni başarısız saydık.

![Telefon hattında tüm ayrıntıları doğru aktarılan metinlerin oranları](charts/call-details.png)

Tutarların 207/233’ü, tarihlerin 144/156’sı, telefon numaralarının 65/86’sı ve **IBAN’ların yalnızca 4/25’i** doğru aktarıldı. Kritik numaraları ayrıca doğrulayın. Daha geniş 5.000 metinlik kümede 3.832 metin için ses üretildi. %76,64’lük bu oran yalnızca kapsamı gösterir.

## Nilly Mini ile tanışın

**Bu film Nilly Mini’yi tanıtıyor.** NextBigApp’in çağrı merkezi görüşmeleri için geliştirdiği Nilly Mini, Nilly Nano’dan ayrı bir Türkçe ses modelidir. Yukarıdaki üç WAV kaydı ve bu sayfadaki cihaz ölçümleri Nilly Nano’ya aittir.

https://github.com/user-attachments/assets/a1132f1d-849c-4d2b-81b5-5b18d3001adb

**Nilly Mini · Çağrı merkezinde bir gün** · Türkçe · 1 dk 41 sn

[YouTube’da izle](https://youtu.be/msisIXIChHY) · [Nilly Mini’yi dinle ve karşılaştır](https://nextbig.app/apps/tap-grow/turkish-voice-model) · [MP4’ü aç](https://nextbig.app/nilly-mini/nilly-mini.mp4)

## Lisans

**[Nilly Nano Community License 1.0](https://github.com/nextbig-app/nilly-nano-tts/blob/v1.0.0/LICENSE)** model ağırlıklarını ve çalışma zamanını kapsar. Kişisel, akademik ve ticari kullanım ücretsizdir. Kendi sunucunuzda çalıştırabilir, üretilen sesleri ticari amaçla kullanabilir ve modeli uygulamanızın veya cihazınızın bir parçası olarak dağıtabilirsiniz.

- Ürününüzde, hizmetinizde, yayınınızda veya herkese açık çalışmanızda **Nilly Nano by NextBigApp** ifadesine yer verin. Hakkında ekranı, belgeler veya açıklama yeterlidir. Her ses kaydında sözlü atıf gerekmez.
- Uygulamayla birlikte lisansı da dağıtın. Modeli veya çalışma zamanını bağımsız bir paket olarak dağıtamaz, satamaz veya kendi modeliniz olarak yeniden markalayamazsınız.
- Bağımsız bir metinden sese API’sine ücretli erişim sunmak için [NextBigApp’ten ayrı bir lisans alın](https://nextbig.app/contact).

[Örnek kodlar MIT lisanslıdır](https://github.com/nextbig-app/nilly-nano-tts/blob/v1.0.0/examples/LICENSE). Üçüncü taraf bileşenlerin kendi lisansları geçerlidir.
