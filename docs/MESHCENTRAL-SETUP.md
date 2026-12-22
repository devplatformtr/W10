# W10: MeshCentral ile özel tarayıcı erişimi

Bu kurulum, evdeki Windows PC'yi sürekli açık bir ana bilgisayar olarak kullanır. Windows veya MeshCentral GitHub üzerinde çalışmaz; GitHub Pages yalnızca portala ait statik web sayfasıdır.

## Gerekenler

- Windows 10 Pro PC (güncel güvenlik yamaları uygulanmış olmalı).
- Tailscale PC'de ve erişecek telefon/bilgisayarda kurulu ve aynı tailnet'e bağlı.
- MeshCentral Windows Installer ve MeshCentral Agent.
- Ev PC açık ve internete bağlı.

## 1. MeshCentral sunucusunu Windows'a kur

Resmî Windows kurulum belgesi:
https://docs.meshcentral.com/install/windows/

Resmî Windows Installer:
https://meshcentral.com/tools/MeshCentralInstaller.exe

Kurulum sihirbazında:
- Multi-user Server: açık (giriş ve hesap kullanımı için).
- Auto-update Server: açık bırakılabilir.
- Server Mode: ilk kurulumda LAN Mode ile başlayın.
- Router/modem üzerinde port yönlendirmesi yapmayın.

Kurulum bittiğinde sihirbazın verdiği yerel web adresini yalnızca bu PC'de açın. İlk yönetici hesabını oluşturun. Güçlü ve benzersiz bir parola seçin; parolayı GitHub'a veya bu depoya yazmayın.

Yönetici hesabı oluşturulduktan sonra açık kayıtları kapatın. MeshCentral'ın `meshcentral-data/config.json` dosyasındaki ana `domains` bölümünde `newAccounts` değerini `0` yapın (varsa ayarı düzenleyin) ve servisi yeniden başlatın. Böylece başkaları kendi hesabını açamaz.

## 2. Windows bilgisayarını MeshCentral'a ekle

MeshCentral portalında bir cihaz grubu oluşturun:
- Type: Manage using a software agent.
- Add Agent → Windows seçin.
- İndirilen Mesh Agent'ı bu Windows PC'de yönetici olarak çalıştırıp Install seçin.
- Cihazın portalda görünmesini bekleyin. Ardından cihazın Desktop bölümünü açın.

MeshCentral belgeleri: https://docs.meshcentral.com/meshcentral/

## 3. İlk bağlantıyı yalnızca kendi PC'de dene

MeshCentral'ın yerel sayfasını açıp yönetici hesabınla giriş yap. Bu PC'nin cihaz listesinde göründüğünü doğrula ve Desktop sekmesinden kendi masaüstüne bağlanmayı dene.

## 4. Tailscale Serve ile özel HTTPS erişimi

Önce Windows'ta Tailscale'in bağlı olduğunu kontrol et. PowerShell'i Yönetici olarak aç ve:

    tailscale status

MeshCentral web sunucusunun kullandığı HTTPS portunu kurulumun verdiği adresten doğrula. Varsayılan genellikle 443'tür; doluysa başka porta geçebilir. Örneğin sunucu 443'te çalışıyorsa:

    tailscale serve --https=8443 https+insecure://127.0.0.1:443

Komut, HTTPS sertifikası için tailnet'te izin gerekirse bir onay bağlantısı gösterir. Onayı ver. Serve, hizmeti yalnızca aynı Tailscale ağına (tailnet) açar; herkese açık internet yayını yapmaz.

Komutun verdiği `https://...ts.net:8443` adresini not edin. `tailscale serve status` ile kontrol edin.

MeshCentral başka HTTPS portunda çalışıyorsa komuttaki son portu ona göre değiştirin. Komut başarısız olursa hata mesajını incelemeden başka portları internete açmayın.

## 5. GitHub W10 portalına bağla

Yalnızca Tailscale HTTPS Serve adresini `config.js` içindeki `remoteDesktopUrl` alanına girin:

    window.W10_CONFIG = {
      remoteDesktopUrl: "https://SENIN-CIHAZIN.tailnet.ts.net:8443"
    };

Bu dosya herkese açık olduğu için içine kullanıcı adı, parola, token veya özel anahtar koymayın. Tailscale Serve adresi yalnızca tailnet üyesi cihazlardan açılabilir. GitHub Pages'den bu bağlantı yeni sekmede açılır.

## Güvenlik ve sınırlar

- Tailscale Serve yalnızca tailnet cihazlarına erişim verir. Telefonda/diğer bilgisayarda Tailscale açık ve aynı hesapta olmalıdır.
- MeshCentral girişini güçlü, benzersiz parola ile koruyun; mümkünse iki adımlı doğrulamayı etkinleştirin.
- Modemde 80, 443, 3389 veya MeshCentral portlarına yönlendirme yapmayın.
- RDP 3389'u internete açmayın.
- Ev PC kapalı/uykuda veya internet/Tailscale bağlantısı kesikse erişim olmaz.
- Bu yöntem ayrı bulut Windows sunucusu değildir. Evdeki PC'nin kendisine uzaktan erişim sağlar.
- MeshCentral yönetici hesabı ve cihaz erişim bilgileri depoya eklenmemelidir.
