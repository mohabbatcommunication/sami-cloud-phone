# ☁️ Sami Cloud Phone — apna khud ka free cloud phone system

2 asli Android phone, browser me chalte hain. Koi kiraya nahi — system tumhara apna hai.

## Pehle sach samajh lo

- **Muse ke cloud me asli Android nahi chal sakta** — wahan phone chalane wali taqat (KVM/Docker) nahi hai. Isliye phone ek alag free server par chalega, aur tum use browser se chalaoge. Bilkul Clousd jaisa, bas system tumhara apna.
- **Server bilkul free hai** (Oracle Cloud Always Free), lekin account banate time **card verification** lagta hai. Limit ke andar raho to **paisa nahi kat-ta**.
- **Har phone ka alag IP** chahiye to har phone ko ek proxy dena padega — proxy free nahi hota, lagbhag **₹350 mahina per IP**, matlab 2 phone ke **₹700 mahina**. Bina proxy ke kharcha **₹0** hai, lekin dono phone ka IP server wala **ek hi** hoga.
- **Play Store** ke liye GApps wala Android image chahiye aur har phone me **alag Google account** login karna hoga — login tum khud karoge, apna password kisi ko mat do.

## Kharcha saaf-saaf

| Cheez | Kharcha |
|---|---|
| Server (Oracle Always Free) | ₹0 |
| 2 Android phone (redroid) | ₹0 |
| Browser panel | ₹0 |
| Har phone ka alag IP (proxy, marzi hai) | ~₹700/mahina (2 IP) |
| **Total bina alag IP** | **₹0** |
| **Total alag IP ke saath** | **~₹700/mahina** |

## Step 1 — Free server banao (Oracle Cloud)

1. [oracle.com/cloud/free](https://www.oracle.com/cloud/free/) par jao, "Start for free" dabao.
2. Apni email, naam, desh (India) bharo. **Card verification** aayega — card lagana padega pehchan ke liye, lekin Always Free limit me rehne par paisa nahi kat-ta.
3. Account ban jaye to Console me **Compute → Instances → Create instance** dabao.
4. Image: **Ubuntu 24.04**, Shape: **Ampere A1.Flex — 2 OCPU, 12 GB RAM** (yehi free limit hai, isse zyada mat lena warna paisa lagega).
5. SSH key download karke sambhal lo. Instance bante hi uska **Public IP** note kar lo.
6. **Networking → Security List** me ye port kholo (Ingress rules): `8000` (panel), `5555`, `5556` (phone).

> Laptop par chalana hai to Step 1 chhodo — apne laptop me Ubuntu/Docker laga kar seedha Step 2 karo. Laptop band to phone bhi band, bas ye farak hai.

## Step 2 — Server par phone lagao (ek command)

Server me SSH se ghuso, phir ye chalao:

```bash
git clone https://github.com/mohabbatcommunication/sami-cloud-phone.git
cd sami-cloud-phone
bash install.sh
```

Ye khud Docker lagayega, Android ke kernel module chalu karega, aur **2 phone + browser panel** start kar dega. 2 minute me phone boot ho jayenge.

## Step 3 — Browser me 2 phone kholo

1. Is repo ki `index.html` panel page kholo (ya seedha `http://SERVER-IP:8000`).
2. Upar apne server ka IP daalo, **"Phone Kholo"** dabao.
3. Dono phone ki screen side-by-side aa jayegi — mouse ya finger se tap/swipe karke chalao, bilkul asli phone jaisa.

## Step 4 — Har phone ka alag IP (marzi hai, ~₹700/mahina)

1. Kisi proxy company se 2 static residential IP lo (India wala, lagbhag $4/IP/mahina).
2. `docker-compose.yml` me har phone ke neeche proxy wali line kholo aur apna proxy daalo:
   `androidboot.redroid_net_proxy=http://USER:PASS@PROXY-IP:PORT`
3. `docker compose up -d` dobara chalao. Ab Phone 1 ka IP alag, Phone 2 ka IP alag.
4. Bina proxy ke ye step chhod do — kharcha ₹0, lekin dono ka IP ek hi (server wala) rahega.

## Step 5 — Play Store aur Google account

1. Play Store chahiye to GApps wala redroid image use karo (`docker-compose.yml` me image badal kar GApps wala variant lagao — guide ke hisaab se jo image mile).
2. Phone khulne par Play Store kholo aur **har phone me alag Google account** se khud login karo.
3. Kuch apps emulator pehchan kar ruk sakti hain — ye har cloud phone ki limit hai, Clousd wale ki bhi.

## Roz ka istemal

- Phone band/chalu: `docker compose stop` / `docker compose up -d`
- Phone ka data `data/phone1` aur `data/phone2` folder me save rehta hai — server restart ho to bhi data nahi udta.
- Phone reset karna ho to us phone ka data folder khaali karke dobara chalu karo.

## Limit saaf-saaf

- Free server par 2 phone **dheere** chalenge (2 core, 12GB RAM) — video/app chalega, heavy game nahi.
- Oracle free server kabhi-kabhi "capacity nahi hai" bolta hai — kuch ghante baad dobara try karna padta hai.
- Alag IP bina proxy ke nahi hoga, aur proxy free nahi hai.
- Play Store ke liye GApps image + apna Google login zaroori hai.
