@echo off
cd /d "%~dp0"
title LOQ Parlaklik Kilitleyici Kurulum

echo ==================================================
echo   LOQ Parlaklik Kilitleyici - Kurulum Basliyor
echo ==================================================
echo.

set "PY="
py -3 -c "import tkinter" >nul 2>&1 && set "PY=py"
if defined PY goto :PYTHON_HAZIR

python -c "import tkinter" >nul 2>&1 && set "PY=python"
if defined PY goto :PYTHON_HAZIR

if exist "%LocalAppData%\Programs\Python\Python313\python.exe" set "PY=%LocalAppData%\Programs\Python\Python313\python.exe"
if exist "%LocalAppData%\Programs\Python\Python312\python.exe" set "PY=%LocalAppData%\Programs\Python\Python312\python.exe"
if exist "%LocalAppData%\Programs\Python\Python311\python.exe" set "PY=%LocalAppData%\Programs\Python\Python311\python.exe"
if exist "%ProgramFiles%\Python313\python.exe" set "PY=%ProgramFiles%\Python313\python.exe"
if exist "%ProgramFiles%\Python312\python.exe" set "PY=%ProgramFiles%\Python312\python.exe"
if exist "%ProgramFiles%\Python311\python.exe" set "PY=%ProgramFiles%\Python311\python.exe"
if defined PY goto :PYTHON_HAZIR

echo [1/4] Python kuruluyor (1-2 dakika surebilir, bekleyin)...
winget install -e --id Python.Python.3.12 --silent --accept-package-agreements --accept-source-agreements

py -3 -c "import tkinter" >nul 2>&1 && set "PY=py"
if exist "%LocalAppData%\Programs\Python\Python312\python.exe" set "PY=%LocalAppData%\Programs\Python\Python312\python.exe"
if exist "%ProgramFiles%\Python312\python.exe" set "PY=%ProgramFiles%\Python312\python.exe"

if not defined PY goto :PYTHON_HATA

:PYTHON_HAZIR
echo [1/4] Python hazir: %PY%
echo.
echo [2/4] Gerekli kutuphaneler kuruluyor...
"%PY%" -m pip install --upgrade pip >nul 2>&1
"%PY%" -m pip install screen-brightness-control pyinstaller
if errorlevel 1 goto :PIP_HATA

echo.
echo [3/4] Uygulama kodu hazirlaniyor...
set "BAT_DOSYA=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c = Get-Content -LiteralPath $env:BAT_DOSYA; $i = ($c | Select-String -Pattern '^###PYTHON_KODU###' | Select-Object -First 1).LineNumber; $c[$i..($c.Length-1)] | Set-Content -LiteralPath 'parlaklik_kilitle.py' -Encoding ASCII"

echo.
echo [4/4] Tek dosya EXE olusturuluyor (lutfen bekleyin)...
"%PY%" -m PyInstaller --onefile --noconsole --collect-submodules screen_brightness_control --hidden-import wmi --name "LOQ_Parlaklik_Kilitle" parlaklik_kilitle.py

if not exist "dist\LOQ_Parlaklik_Kilitle.exe" goto :EXE_HATA

move /y "dist\LOQ_Parlaklik_Kilitle.exe" "LOQ_Parlaklik_Kilitle.exe" >nul
rmdir /s /q build dist >nul 2>&1
del /q LOQ_Parlaklik_Kilitle.spec parlaklik_kilitle.py >nul 2>&1

echo.
echo ==================================================
echo   TAMAMLANDI!
echo   "LOQ_Parlaklik_Kilitle.exe" olusturuldu!
echo   Arkadasina SADECE bu .exe dosyasini gonder.
echo ==================================================
pause
exit /b 0

:PYTHON_HATA
echo.
echo HATA: Python otomatik kurulamadi!
echo python.org adresinden Python indirip "Add Python to PATH" kutusunu isaretleyerek kurun.
pause
exit /b 1

:PIP_HATA
echo.
echo HATA: Kutuphaneler yuklenemedi. Internet baglantinizi kontrol edin.
pause
exit /b 1

:EXE_HATA
echo.
echo HATA: EXE olusturulamadi! Yukaridaki hata mesajina bakin.
pause
exit /b 1

###PYTHON_KODU###
import os
import tkinter as tk
from tkinter import ttk, messagebox
import screen_brightness_control as sbc

AYAR_DOSYASI = os.path.join(os.getenv("APPDATA", os.path.expanduser("~")), "loq_parlaklik_ayar.txt")


class ParlaklikKilitleyici:
    def __init__(self, root):
        self.root = root
        self.root.title("LOQ Parlakl\u0131k Kilitleyici")
        self.root.geometry("360x245")
        self.root.resizable(False, False)

        kayitli = self.ayari_oku()
        if kayitli is not None:
            self.hedef_parlaklik = kayitli
            self.kilitli = True
        else:
            self.hedef_parlaklik = self.mevcut_parlaklik_al()
            self.kilitli = False

        self.baslik_label = tk.Label(
            root, text="Sabitlenecek Parlakl\u0131k Seviyesi:", font=("Segoe UI", 10, "bold")
        )
        self.baslik_label.pack(pady=(15, 4))

        self.deger_label = tk.Label(
            root, text=f"%{self.hedef_parlaklik}", font=("Segoe UI", 20, "bold"), fg="#0078D7"
        )
        self.deger_label.pack()

        self.slider = ttk.Scale(
            root,
            from_=0,
            to=100,
            orient="horizontal",
            length=280,
        )
        self.slider.set(self.hedef_parlaklik)
        self.slider.config(command=self.slider_degisti)
        self.slider.pack(pady=10)

        self.buton = tk.Button(
            root,
            text="Parlakl\u0131\u011f\u0131 Kilitle",
            font=("Segoe UI", 10, "bold"),
            bg="#0078D7",
            fg="white",
            activebackground="#005A9E",
            activeforeground="white",
            relief="flat",
            width=22,
            height=1,
            command=self.kilit_degistir,
        )
        self.buton.pack(pady=5)

        self.durum_label = tk.Label(
            root, text="Durum: Kilitsiz (Serbest)", font=("Segoe UI", 9, "bold"), fg="gray"
        )
        self.durum_label.pack(pady=(6, 2))

        self.uyari_label = tk.Label(
            root,
            text="Not: Kilit aktifken pencereyi kapatma, a\u015fa\u011f\u0131 (_) k\u00fc\u00e7\u00fclt.",
            font=("Segoe UI", 8),
            fg="#555555",
        )
        self.uyari_label.pack(pady=(2, 0))

        if self.kilitli:
            self.arayuzu_kilitle_durumuna_getir()
            try:
                sbc.set_brightness(self.hedef_parlaklik, display=0)
            except Exception:
                pass

        self.root.protocol("WM_DELETE_WINDOW", self.kapatma_onayi)
        self.kontrol_dongusu()

    def ayari_oku(self):
        try:
            if os.path.exists(AYAR_DOSYASI):
                with open(AYAR_DOSYASI, "r", encoding="utf-8") as f:
                    val = int(f.read().strip())
                    if 0 <= val <= 100:
                        return val
        except Exception:
            pass
        return None

    def ayari_kaydet(self, deger):
        try:
            with open(AYAR_DOSYASI, "w", encoding="utf-8") as f:
                f.write(str(deger))
        except Exception:
            pass

    def ayari_sil(self):
        try:
            if os.path.exists(AYAR_DOSYASI):
                os.remove(AYAR_DOSYASI)
        except Exception:
            pass

    def mevcut_parlaklik_al(self):
        try:
            deger = sbc.get_brightness(display=0)
            if isinstance(deger, list):
                return int(deger[0])
            return int(deger)
        except Exception:
            return 80

    def arayuzu_kilitle_durumuna_getir(self):
        self.buton.config(text="Kilidi A\u00e7 (Durdur)", bg="#D93025", activebackground="#A50E0E")
        self.durum_label.config(
            text=f"Durum: %{self.hedef_parlaklik} seviyesine kilitlendi", fg="green"
        )

    def slider_degisti(self, val):
        yeni_deger = int(float(val))
        self.hedef_parlaklik = yeni_deger
        self.deger_label.config(text=f"%{yeni_deger}")
        if self.kilitli:
            self.durum_label.config(
                text=f"Durum: %{self.hedef_parlaklik} seviyesine kilitlendi", fg="green"
            )
            self.ayari_kaydet(yeni_deger)
        try:
            sbc.set_brightness(yeni_deger, display=0)
        except Exception:
            pass

    def kilit_degistir(self):
        if not self.kilitli:
            try:
                sbc.set_brightness(self.hedef_parlaklik, display=0)
                self.kilitli = True
                self.ayari_kaydet(self.hedef_parlaklik)
                self.arayuzu_kilitle_durumuna_getir()
            except Exception as e:
                messagebox.showerror("Hata", f"Parlakl\u0131k ayarlanamad\u0131:\n{e}")
        else:
            self.kilitli = False
            self.ayari_sil()
            self.buton.config(text="Parlakl\u0131\u011f\u0131 Kilitle", bg="#0078D7", activebackground="#005A9E")
            self.durum_label.config(text="Durum: Kilitsiz (Serbest)", fg="gray")

    def kapatma_onayi(self):
        if self.kilitli:
            cevap = messagebox.askyesno(
                "Parlakl\u0131k Kilidi Aktif",
                "Parlakl\u0131k kilidi \u015fu an \u00e7al\u0131\u015f\u0131yor.\nKapat\u0131rsan ekran parlakl\u0131\u011f\u0131 tekrar k\u0131s\u0131labilir.\n\nYine de kapat\u0131ls\u0131n m\u0131?",
            )
            if not cevap:
                return
        self.root.destroy()

    def kontrol_dongusu(self):
        if self.kilitli:
            try:
                mevcut = self.mevcut_parlaklik_al()
                if mevcut != self.hedef_parlaklik:
                    sbc.set_brightness(self.hedef_parlaklik, display=0)
            except Exception:
                pass
        self.root.after(1000, self.kontrol_dongusu)


if __name__ == "__main__":
    root = tk.Tk()
    app = ParlaklikKilitleyici(root)
    root.mainloop()