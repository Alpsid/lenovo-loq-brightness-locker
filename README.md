# Benim Lenovo LOQ cihazım yok. Arkadaşım bu problemi yaşıyor onun için yaptım onun yüzünden deniyemiyorum çalışmazsa özür dilerim.

# 💡 Lenovo LOQ Brightness Locker / Parlaklık Kilitleyici

![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011-0078D7?style=flat-square&logo=windows)
![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=flat-square&logo=python&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

**Dil / Language:** [🇹🇷 Türkçe](#-türkçe) | [🇬🇧 English](#-english)

---

## 🇹🇷 Türkçe

**Lenovo LOQ** (ve diğer Windows 10/11) laptoplarda ekran parlaklığının kendi kendine kısılmasını engelleyen, seçtiğiniz parlaklık seviyesini kilitleyen hafif bir masaüstü aracıdır.

### ✨ Özellikler
* 🔒 **Parlaklık Kilidi:** Seçtiğiniz yüzdeyi (`%0 - %100`) her saniye kontrol eder; Windows veya bir sürücü parlaklığı düşürdüğünde otomatik olarak geri yükseltir.
* 💾 **Ayar Hatırlama:** Kilitlediğiniz seviyeyi kaydeder (`%APPDATA%\loq_parlaklik_ayar.txt`). Uygulamayı bir sonraki açışınızda otomatik olarak o seviyeye kilitli başlar.
* 🛡️ **Yanlışlıkla Kapatma Koruması:** Kilit aktifken pencereyi kapatmaya çalışırsanız uyarı verir (arka planda çalışmaya devam etmesi için aşağı küçültmeniz yeterlidir).
* 📦 **Tek Dosya (.exe):** Arkadaşınıza veya başka bir bilgisayara attığınızda Python kurulumu gerektirmez.

---

### 🚀 Kurulum ve Kullanım

#### Yöntem 1: Hazır `.exe` ile Çalıştırma (Önerilen)
1. Sağ taraftaki **Releases** bölümünden **`LOQ_Parlaklik_Kilitle.exe`** dosyasını indirin.
2. Çift tıklayıp açın *(Windows SmartScreen uyarısı çıkarsa **Ek bilgi → Yine de çalıştır** deyin)*.
3. Çubuktan istediğiniz parlaklığı seçip **"Parlaklığı Kilitle"** butonuna basın ve pencereyi aşağı küçültün.

#### Yöntem 2: Tek Tıkla Kendi `.exe` Dosyanızı Oluşturma (`.bat`)
1. Bu repodaki **`kurulum.bat`** dosyasını indirin ve çift tıklayın.
2. Script; Python kurulu değilse otomatik kurar, gerekli kütüphaneleri indirir ve aynı klasörde **`LOQ_Parlaklik_Kilitle.exe`** dosyasını oluşturur.

#### Yöntem 3: Python ile Doğrudan Çalıştırma
```bash
pip install screen-brightness-control
python parlaklik_kilitle.py
```

---

### 💡 Ek Bilgi: Kalıcı Windows / Sürücü Ayarları
Eğer Windows parlaklık çubuğu sabit durduğu halde ekran koyu sahnelerde kendi kendine kararıyorsa şu ayarları da kapatmayı deneyebilirsiniz:
1. **Windows 11:** `Ayarlar > Sistem > Ekran > Parlaklık` altındaki oka tıklayın → **"Parlaklığı içeriğe göre değiştir"** seçeneğini **Kapalı** yapın.
2. **Intel Grafik Kontrol Merkezi:** `Sistem > Güç` → **"Ekran Güç Tasarrufu"** ayarını kapatın.
3. **AMD Software:** `Ayarlar > Ekran` → **"Vari-Bright"** özelliğini kapatın.

---

## 🇬🇧 English

A lightweight Windows GUI tool designed to stop **Lenovo LOQ** (and other Windows 10/11 laptops) from automatically lowering your screen brightness.

> **Note:** The application UI is currently in Turkish (*"Parlaklığı Kilitle"* = Lock Brightness, *"Kilidi Aç"* = Unlock).

### ✨ Features
* 🔒 **Brightness Lock:** Monitors your screen brightness every 1 second and immediately restores it if Windows or power-saving features dim it.
* 💾 **Remembers Your Setting:** Saves your locked brightness level in `%APPDATA%\loq_parlaklik_ayar.txt` and automatically re-locks on next launch.
* 🛡️ **Accidental Close Protection:** Prompts for confirmation if you try to close the window while the lock is active (simply minimize it to keep it running).
* 📦 **Standalone `.exe`:** No Python installation required on the target PC when using the compiled executable.

---

### 🚀 How to Use

#### Option 1: Download Pre-built `.exe` (Easiest)
1. Download **`LOQ_Parlaklik_Kilitle.exe`** from the **Releases** section.
2. Double-click to run *(if Windows SmartScreen appears, click **More info → Run anyway**)*.
3. Adjust the slider, click **Parlaklığı Kilitle** (Lock Brightness), and minimize the window.

#### Option 2: Build `.exe` Automatically with `.bat`
1. Download and run **`kurulum.bat`**.
2. It automatically installs Python (if missing), installs `screen-brightness-control` & `pyinstaller`, and generates a standalone **`LOQ_Parlaklik_Kilitle.exe`**.

#### Option 3: Run from Source
```bash
pip install screen-brightness-control
python parlaklik_kilitle.py
```

---

### 💡 Tip: Disable Adaptive Brightness (CABC / Power Saving)
If your screen dims dynamically during dark scenes even while the Windows brightness slider stays fixed:
1. **Windows 11:** Go to `Settings > System > Display > Brightness` → set **"Change brightness based on content"** to **Off**.
2. **Intel Graphics Command Center:** `System > Power` → disable **Display Power Savings**.
3. **AMD Software:** `Settings > Display` → disable **Vari-Bright**.

---

## 📄 Lisans / License
MIT License — Dilediğiniz gibi kullanabilir, paylaşabilir ve geliştirebilirsiniz.
