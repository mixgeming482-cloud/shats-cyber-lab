# SHATS CYBER lab

[cyber.shats.uz](https://cyber.shats.uz) uchun bepul amaliy laboratoriya. Hech narsa o'rnatish shart emas: GitHub Codespaces sizga brauzer ichida haqiqiy Linux kompyuter beradi, uning ichida esa [OWASP Juice Shop](https://github.com/juice-shop/juice-shop) — o'quv uchun ataylab zaif qilib yozilgan onlayn do'kon ishlaydi.

[![Codespaces'da ochish](https://github.com/codespaces/badge.svg)](https://codespaces.new/mixgeming482-cloud/shats-cyber-lab?quickstart=1)

## Qanday boshlanadi

1. GitHub'da bepul hisob oching (yoki kiring).
2. Yuqoridagi **Open in GitHub Codespaces** tugmasini bosing va **Create codespace** ni tanlang. Birinchi marta 2–3 daqiqa tayyorlanadi.
3. [cyber.shats.uz](https://cyber.shats.uz) → **CTF** → **Juice Shop** bo'limida «Juice Shop'ni ishga tushiring» kartasini oching va shaxsiy kalitingizni nusxalang.
4. Codespace ichidagi terminalga yozing:

   ```bash
   lab juice KALITINGIZ
   ```

5. Juice Shop brauzerning yangi oynasida ochiladi. Har bir topshiriq yechilganda yashil xabarda 40 belgili kod chiqadi — uni cyber.shats.uz ga kiriting.

## Buyruqlar

| Buyruq | Nima qiladi |
|---|---|
| `lab juice KALIT` | Juice Shop'ni shaxsiy kalitingiz bilan ishga tushiradi |
| `lab juice` | Oxirgi kalit bilan qayta ishga tushiradi |
| `lab toxtat` | Juice Shop'ni to'xtatadi |
| `lab holat` | Ishlayaptimi-yo'qmi |
| `lab log` | Juice Shop'ning oxirgi xabarlari |

Juice Shop har ishga tushganda boshlang'ich holatga qaytadi. Kalit o'zgarmagani uchun cyber.shats.uz dagi ballaringiz saqlanib qoladi.

## Bepul limit

GitHub'ning bepul hisobi har oy Codespaces uchun cheklangan bepul vaqt beradi (2 yadroli muhitda taxminan 60 soat). Vaqtni tejash uchun:

- ishni tugatgach codespace'ni to'xtating: github.com/codespaces → **⋯** → **Stop codespace**;
- ishlatmayotgan codespace'larni o'chiring;
- codespace 30 daqiqa harakatsiz qolsa, o'zi to'xtaydi.

## Xavfsizlik qoidalari

- Faqat **o'z codespace'ingizdagi** Juice Shop'ga hujum qiling. Boshqa sayt, server yoki tarmoqni tekshirish, skanerlash yoki buzishga urinish taqiqlanadi — bu qonunga va GitHub qoidalariga zid.
- **Ports** bo'limida 3000-port **Private** bo'lib turishi shart. Uni **Public** qilmang: Juice Shop ataylab zaif ilova.
- Kalitingizni hech kimga bermang. Kodlar shu kalitdan hosil bo'ladi.
- Bu repo'ga parol yoki boshqa maxfiy ma'lumot qo'ymang.

Batafsil: [SECURITY.md](SECURITY.md).

## Texnik tafsilotlar

- Juice Shop versiyasi qat'iy belgilangan (20.2.0) va yuklab olingan fayl SHA-256 orqali tekshiriladi. Mos kelmasa, ishga tushirilmaydi.
- `NODE_ENV=ctf` rejimida Juice Shop flag kodini `HMAC-SHA1(CTF_KEY, topshiriq nomi)` sifatida ko'rsatadi. cyber.shats.uz ham xuddi shunday tekshiradi.
- Juice Shop © Bjoern Kimminich va OWASP Juice Shop hissachilari, MIT litsenziyasi.
