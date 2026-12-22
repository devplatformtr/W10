# W10 — Windows 10 uzaktan erişim hazırlığı

Bu depo, kullanıcıya ait bir Windows 10 bilgisayarı veya Windows VPS üzerinde güvenli uzaktan erişim kurulumunu hazırlamak içindir.

## Erişim yöntemleri

- **Tarayıcı:** Chrome Remote Desktop. Kurulum ve Google hesabıyla oturum açma işlemleri Windows makinesinde kullanıcı tarafından tamamlanır.
- **RDP:** Tailscale özel ağı üzerinden Windows Uzak Masaüstü. RDP sunucusu Windows 10 Pro, Enterprise veya Education sürümü gerektirir; Windows 10 Home gelen RDP bağlantısı kabul etmez.

> GitHub Actions kalıcı Windows masaüstü sunucusu değildir. Depo yalnızca kurulum dosyalarını saklar; Windows makinenin kendisini barındırmaz.

## Kurulum

1. Windows makinesinde yönetici PowerShell açın.
2. Bu depodaki `scripts/Prepare-Windows10.ps1` dosyasını indirin ve çalıştırın.
3. Tailscale'i resmi sitesinden kurup aynı hesapla hem Windows makinesinde hem telefonunuzda oturum açın.
4. Windows'ta Chrome Remote Desktop kurulumunu tamamlayın.
5. RDP için Tailscale IP adresini kullanın. İnternete TCP 3389 portunu açmayın.

## Güvenlik

- Tailscale ve Google hesaplarında çok faktörlü kimlik doğrulamayı etkinleştirin.
- Güçlü, benzersiz Windows parolası kullanın.
- Parola, erişim anahtarı, kurtarma kodu veya kişisel token'ları bu depoya koymayın.
- Script, RDP güvenlik duvarı kurallarını yalnızca Tailscale CGNAT aralığına (`100.64.0.0/10`) sınırlar.

## Destek durumu

Windows 10'un standart desteği 14 Ekim 2025'te sona ermiştir. Mümkünse desteklenen bir Windows sürümü kullanın veya uygun ESU kapsamını değerlendirin.

## Script

`scripts/Prepare-Windows10.ps1` yalnızca temel RDP ayarlarını yapar. Tailscale/Chrome Remote Desktop hesabına giriş yapmaz ve kimlik bilgisi saklamaz.


## W10 web portalı

Depoda telefon ve bilgisayarda kullanılabilen bir web arayüzü bulunur: `index.html`.

### Ücretsiz GitHub Pages yayını

1. Depoda **Settings → Pages** bölümünü açın.
2. **Build and deployment → Source** alanında **Deploy from a branch** seçin.
3. Branch olarak **main**, klasör olarak **/(root)** seçin ve **Save** düğmesine basın.
4. Yayın adresi: https://devplatformtr.github.io/W10/

GitHub Pages yayını herkese açıktır. Depoya parola, kullanıcı adı, token veya başka bir gizli bilgi koymayın.

### Windows masaüstüne canlı bağlantı

GitHub Pages yalnızca web sayfasını barındırır; Windows sanal bilgisayarını çalıştırmaz. Gerçek Windows masaüstüne tarayıcıdan erişmek için ayrıca sürekli açık bir Windows makinesi/sanal makinesi ve HTTPS ile korunan bir uzak masaüstü ağ geçidi gerekir.

Ağ geçidi hazır olduğunda yalnızca herkese açık HTTPS adresini `config.js` içindeki `remoteDesktopUrl` alanına yazın. Kimlik bilgilerini bu dosyaya koymayın. Ayrıntılar için `docs/WEB-PORTAL.md` dosyasına bakın.


## Tarayıcı üzerinden ev bilgisayarına erişim (ücretsiz)

Web portalının gerçek Windows masaüstüne açılması için ana bilgisayara MeshCentral kurulabilir. MeshCentral, tarayıcıdan masaüstü ve dosya yönetimi sağlar. Bu kurulumda web sunucusu evdeki Windows PC'de çalışır; GitHub Pages yalnızca giriş sayfasıdır.

1. Windows PC'ye resmi MeshCentral Windows Installer'ı kurun.
2. Kurulumda çok kullanıcılı sunucu seçeneğini açık bırakın ve LAN Mode ile başlayın.
3. Yalnızca kendi yönetici hesabınızı oluşturun. Kurulumdan sonra yeni hesap kaydını kapatın.
4. Aynı bilgisayara MeshCentral Agent'ı kurup cihazı kendi hesabınıza ekleyin.
5. Tailscale Serve ile MeshCentral web hizmetini yalnızca kendi tailnet'inize açın.
6. Oluşan HTTPS tailnet URL'sini `config.js` içindeki `remoteDesktopUrl` alanına yazın.

Ayrıntılı adımlar ve güvenlik notları: [docs/MESHCENTRAL-SETUP.md](docs/MESHCENTRAL-SETUP.md).

**Güvenlik:** Ev PC'si açık ve Tailscale'e bağlı kalmalıdır. Telefonda/diğer bilgisayarda da Tailscale açık olmalıdır. Modem üzerinde 80, 443 veya 3389 portlarını internete yönlendirmeyin. GitHub Pages'e MeshCentral parolası veya erişim anahtarı koymayın.
