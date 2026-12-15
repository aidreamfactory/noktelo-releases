# Noktelo sürümleri

Yalnızca derlenmiş paketler ve `latest.json`. Kaynak kod burada yok.

## Telefon ve Tablet

- Android Telefon ve Tablet (genel APK): [noktelo-phone.apk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/android/noktelo-phone.apk)
- Huawei Telefon ve Tablet (Huawei ID + Google): [noktelo-huawei-phone.apk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/android/noktelo-huawei-phone.apk)
- Amazon Fire Tablet ve Telefon (Amazon + Google): [noktelo-amazon-phone.apk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/android/noktelo-amazon-phone.apk)

## TV

- Android TV / Google TV (genel APK): [noktelo-tv.apk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/android/noktelo-tv.apk)
- Amazon Fire TV (Fire OS APK): [noktelo-fire-tv.apk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/android/noktelo-fire-tv.apk)
- LG webOS 4 ve üstü (2018+): [noktelo.ipk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/webos/noktelo.ipk)
- LG webOS 3 (2016-2017): [noktelo-webos3.ipk](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/webos/noktelo-webos3.ipk)
- Samsung Tizen ve webOS uygulamaları kendini buradan günceller; ayrıca bir şey indirmek gerekmez.

## Bilgisayar

- Windows 10 ve 11 (64 bit, MSI): [noktelo-windows-1.0.0.msi](https://github.com/aidreamfactory/noktelo-releases/releases/download/windows-1.0.0/noktelo-windows-1.0.0.msi). Uygulama sonraki sürümleri kendisi indirip kurar.
## Diğer

- Sürüm bilgisi: [latest.json](https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/latest.json)
- Gizlilik politikası / Privacy policy: [PRIVACY.md](PRIVACY.md)
- Samsung TV / Smart Monitor: aşağıdaki kurulum.

## Samsung TV / Smart Monitor'e kurulum (mağazasız)

Bir kez kurulur; sonraki sürümler uygulamaya kendiliğinden gelir.

1. **TV'de Geliştirici Modu:** Uygulamalar ekranını aç, kumandada sırayla `1 2 3 4 5` tuşla. Açılan pencerede
   Geliştirici Modu'nu **Açık** yap ve kurulumu yapacağın bilgisayarın ya da telefonun IP adresini yaz. TV'yi kapatıp aç.
2. **Apps2Samsung'u kur** (ücretsiz, açık kaynak; Windows, Mac, Linux ve Android):
   [indirme sayfası](https://github.com/Apps2Samsung/Apps2Samsung/releases). Bilgisayar ya da telefon TV ile aynı ağda olmalı.
3. **Noktelo'yu ekle:** [bu bağlantıya tıkla](https://apps2samsung.com/source?url=https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/samsung/noktelo.json). Apps2Samsung açılır ve
   Noktelo listede görünür. Bağlantı açılmazsa Apps2Samsung'da *Kaynak ekle* deyip şu adresi yapıştır:
   `https://raw.githubusercontent.com/aidreamfactory/noktelo-releases/main/samsung/noktelo.json`
4. **Kur:** TV'ni seç, Noktelo'da *Kur*'a bas. İlk kurulumda Samsung hesabınla bir kez giriş yaparsın; Apps2Samsung bununla
   TV'ne özel imza sertifikasını kendisi üretir.

Yeni sürümler için yeniden kurman gerekmez: Noktelo açılışta kendini günceller.
