# W10 web portalı

Bu depo için telefon ve bilgisayar tarayıcılarında açılabilen bir GitHub Pages arayüzü sağlanır.

## GitHub Pages'i açma

1. Depoda **Settings → Pages** bölümünü açın.
2. **Build and deployment → Source** alanında **Deploy from a branch** seçin.
3. Branch olarak **main**, klasör olarak **/(root)** seçin ve **Save** düğmesine basın.
4. Yayın tamamlandığında adres: https://devplatformtr.github.io/W10/

GitHub Pages'in ücretsiz plan kapsamı ve yayınlama seçenekleri için GitHub belgelerine bakın. Pages siteleri internete açık yayınlanır; bu nedenle depoya özel bilgi koymayın.

## Gerçek Windows bağlantısını ekleme

Sayfa Windows çalıştırmaz. Gerçek masaüstü bağlantısı için ayrıca:

- Sürekli açık bir Windows bilgisayar/sanal makine,
- Apache Guacamole gibi HTML5 uzak masaüstü ağ geçidi (web uygulaması ve guacd),
- Ağ geçidine HTTPS erişimi, kimlik doğrulama ve uygun erişim kısıtlamaları

gerekir.

Ağ geçidiniz güvenli HTTPS adresiyle hazır olduğunda, config.js içindeki remoteDesktopUrl alanına yalnızca herkese açık ağ geçidi adresini yazın. Örnek:

    window.W10_CONFIG = {
      remoteDesktopUrl: "https://remote.example.com/guacamole/"
    };

Bu adres gerçek bir örnek değildir; kendi HTTPS ağ geçidi adresinizle değiştirilmelidir. Portal düğmesi, adres tanımlandığında ağ geçidini yeni sekmede açar. Kimlik doğrulama ağ geçidinde yapılır.

## Güvenlik kuralları

- config.js herkese açıktır. Buraya parola, kullanıcı adı, erişim anahtarı, token veya kurtarma kodu koymayın.
- GitHub Pages özel bir giriş sistemi değildir; yayınlanan dosyaları herkes görüntüleyebilir.
- Uzak masaüstü ağ geçidini doğrudan internete açarken HTTPS ve güçlü kimlik doğrulama kullanın.
- RDP 3389 portunu herkese açık internete yönlendirmeyin.
- Bu portal yalnızca bağlantı arayüzüdür; sunucu, Windows lisansı veya Windows barındırma hizmeti sağlamaz.
