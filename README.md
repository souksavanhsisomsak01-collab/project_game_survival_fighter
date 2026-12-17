# ⚔️ Survival Fighter (ເກມຕໍ່ສູ້ເອົາຕົວລອດ)

**ວິຊາ:** ພັດທະນາແອັບພິເຄຊັນເທິງມືຖື (Mobile App Development)  
**ຫົວຂໍ້:** ການພັດທະນາແອັບພລິເຄຊັນດ້ວຍ Basic Flutter Widgets  
**ສະຖາບັນ:** ວິທະຍາໄລ ລາວ-ທ໊ອບ (Lao-Top College) - ພະແນກ ICT (App Year 2)  
**ອາຈານຜູ້ສອນ:** ສົມປະສົງ ວົງຖາວອນ  

---

## 👥 ສະມາຊິກໃນກຸ່ມ ແລະ ໜ້າທີ່ຮັບຜິດຊອບ

1. **ທ້າວ ສຸກສະຫວັນ ສີສົມສັກ**
   * **ໜ້າທີ່ຮັບຜິດຊອບ:** ອອກແບບ ແລະ ພັດທະນາລະບົບ Game Logic & State Management, ອອກແບບໜ້າຈໍ UI, ລະບົບສະແດງຜົນກຣາຟິກ CustomPainter ແລະ HUD, ພັດທະນາລະບົບຄວບຄຸມເທິງມືຖື TouchControls, ການຕັ້ງຄ່າເກມ ແລະ ເອກະສານ  (`game_controller.dart`, `game_models.dart`,`game_screen.dart`, `game_painter.dart`, `hud.dart`,`mobile_controls.dart`, `game_settings.dart`, `README.md`)
2. **ນາງ ພັນມະຫາ**
3. **ນາງ ນ້ຳຝົນ**
  

---

## 💡 1. ແນວຄວາມຄິດຂອງແອັບ (App Idea)

* **ບັນຫາທີ່ຕ້ອງການແກ້ໄຂ:** ໃຊ້ໂປຮເຈັກນີ້ພັດທະນາທັກສະໂຕເອງ ເປັນການສຶກສາ ເພື່ອພັດທະນາເກມ.
* **ເປົ້າໝາຍ:** ຢາກເປັນຜູ້ພັດທະນາເກມ ທີ່ 'ຕຶງທີ່ສຸດໃນປະເທດ'
* **ວິທີການໃຊ້ງານໂດຍຫຍໍ້:** ຜູ້ຫຼິ້ນຈະບັງຄັບຕົວລະຄອນ (ວົງມົນສີຂຽວ) ໃຫ້ເຄື່ອນທີ່ຫຼົບຫຼີກ ແລະ ໂຈມຕີສັດຕູ (ວົງມົນສີແດງ) ທີ່ເກີດຂຶ້ນມາຈາກຂອບຈໍທັງ 4 ດ້ານເປັນລະລອກ (Waves). ເມື່ອກຳຈັດສັດຕູໄດ້ຈະໄດ້ຮັບຄະແນນ ແລະ ລະດັບຄວາມຍາກ (Wave) ຈະເພີ່ມຂຶ້ນເລື້ອຍໆ ຈົນກວ່າພະລັງຊີວິດ (HP) ຂອງຜູ້ຫຼິ້ນຈະໝົດ.

---

## 🖥️ 2. ລາຍການໜ້າຈໍ (Screens) ແລະ Widget ຫຼັກທີ່ໃຊ້

ແອັບພລິເຄຊັນນີ້ປະກອບມີ 1 ໜ້າຈໍຫຼັກ (`GameScreen`) ທີ່ປ່ຽນສະຖານະການສະແດງຜົນ (Overlay States) ໄດ້ 3 ຮູບແບບຄື: **ໜ້າເລີ່ມເກມ (Ready)**, **ໜ້າກຳລັງຫຼິ້ນ (Playing)** ແລະ **ໜ້າຈົບເກມ (Game Over)** ໂດຍແບ່ງໂຄງສ້າງ UI ແລະ Widget ດັ່ງນີ້:

1. **ໜ້າຈໍຫຼັກ ແລະ ໜ້າຕ່າງສະຖານະ (`lib/ui/game_screen.dart`):**
   * **ໜ້າທີ່:** ເປັນໂຄງສ້າງຫຼັກຂອງເກມ ຈັດການຂະໜາດສະໜາມຕາມໜ້າຈໍ, ຮັບຄ່າການກົດປຸ່ມຄີບອດ ແລະ ສະແດງໜ້າຕ່າງ Start / Game Over.
   * **Widget ຫຼັກທີ່ໃຊ້:** `Scaffold`, `LayoutBuilder`, `Focus`, `Stack`, `Positioned.fill`, `Center`, `Card`, `Padding`, `Column`, `Text`, `SizedBox`, `FilledButton.icon`, `Icon`.
2. **ສະໜາມແຂ່ງຂັນ ແລະ ຕົວລະຄອນ (`lib/ui/game_painter.dart`):**
   * **ໜ້າທີ່:** ແຕ້ມພື້ນຫຼັງຕາໜ່າງ (Grid), ຕົວລະຄອນຜູ້ຫຼິ້ນ, ສັດຕູ ແລະ ລັດສະໝີການໂຈມຕີ.
   * **Widget ຫຼັກທີ່ໃຊ້:** `CustomPaint` ຮ່ວມກັບ `CustomPainter` (`Canvas`, `Paint`).
3. **ແຖບສະແດງສະຖານະດ້ານເທິງ (`lib/ui/hud.dart`):**
   * **ໜ້າທີ່:** ສະແດງຫຼອດພະລັງຊີວິດ (HP), ຄະແນນປັດຈຸບັນ (Score) ແລະ ລະດັບ Wave.
   * **Widget ຫຼັກທີ່ໃຊ້:** `SafeArea`, `Padding`, `Row`, `Expanded`, `Column`, `Text`, `LinearProgressIndicator`, `SizedBox`.
4. **ປຸ່ມຄວບຄຸມສຳລັບມືຖື (`lib/ui/mobile_controls.dart`):**
   * **ໜ້າທີ່:** ສະແດງປຸ່ມທິດທາງ (W, A, S, D) ແລະ ປຸ່ມໂຈມຕີ (Attack) ອັດຕະໂນມັດເມື່ອຄວາມກວ້າງໜ້າຈໍນ້ອຍກວ່າ `760px`.
   * **Widget ຫຼັກທີ່ໃຊ້:** `Align`, `Padding`, `Row`, `SizedBox`, `Stack`, `Positioned`, `GestureDetector`, `Container`, `Icon`.

---

## 🔄 3. ການໄຫຼຂອງຂໍ້ມູນ ແລະ ຜູ້ໃຊ້ (User Flow)

1. **ເປີດແອັບ (`main.dart` -> `app.dart`):** ລະບົບໂຫຼດ `SurvivalFighterApp` ດ້ວຍ Dark Theme ແລະ ເປີດໜ້າ `GameScreen` ໃນສະຖານະ `GameStatus.ready`.
2. **ເລີ່ມຕົ້ນຫຼິ້ນ:** ຜູ້ໃຊ້ເຫັນໜ້າຕ່າງ `Card` ແນະນຳວິທີຫຼິ້ນ ແລະ ກົດປຸ່ມ **`START GAME`** (`game.start()`).
3. **ລະຫວ່າງການຫຼິ້ນ (`GameStatus.playing`):**
   * ຜູ້ໃຊ້ບັງຄັບທິດທາງຜ່ານຄີບອດ (`W`, `A`, `S`, `D`) ຫຼື ກົດປຸ່ມທິດທາງເທິງໜ້າຈໍມືຖື (`TouchControls`).
   * ຜູ້ໃຊ້ກົດໂຈມຕີ (ປຸ່ມ `P` ເທິງຄີບອດ ຫຼື ປຸ່ມສາຍຟ້າເທິງໜ້າຈໍ) ເພື່ອສ້າງຄວາມເສຍຫາຍໃຫ້ສັດຕູໃນລັດສະໝີ `92.0 px`.
   * ຂໍ້ມູນຕຳແໜ່ງ, HP, Score ແລະ Wave ຖືກອັບເດດທຸກໆ 16ms (~60 FPS) ແລະ ສົ່ງຄ່າໄປສະແດງຜົນທີ່ `GamePainter` ແລະ `Hud` ທັນທີ.
4. **ຈົບເກມ (`GameStatus.gameOver`):** ເມື່ອ `player.health <= 0` ລະບົບຈະຢຸດການເຄື່ອນໄຫວ, ສະແດງໜ້າຕ່າງ `GAME OVER` ພ້ອມຄະແນນລວມ ແລະ ມີປຸ່ມ **`PLAY AGAIN`** ເພື່ອເລີ່ມຫຼິ້ນໃໝ່.

---

## 🗄️ 4. ການຈັດການຂໍ້ມູນ / ຖານຂໍ້ມູນ (Database)

* **ຮູບແບບທີ່ເລືອກໃຊ້:** **ບໍ່ໃຊ້ຖານຂໍ້ມູນພາຍນອກ** — ເລືອກໃຊ້ການເກັບຂໍ້ມູນຊົ່ວຄາວໃນໜ່ວຍຄວາມຈຳ (In-Memory State Management) ຜ່ານ Class `GameController` ທີ່ສືບທອດມາຈາກ `ChangeNotifier` ຮ່ວມກັບ `List<Enemy>` ແລະ `Set<LogicalKeyboardKey>`.
* **ເຫດຜົນ:** ເນື່ອງຈາກເກມເປັນຮູບແບບ Arcade ທີ່ເນັ້ນການປະມວນຜົນຕຳແໜ່ງ ແລະ ການຕໍ່ສູ້ແບບ Real-time (60 ເຟຣມຕໍ່ວິນາທີ) ການເກັບຂໍ້ມູນໄວ້ໃນ RAM ໂດຍກົງຊ່ວຍໃຫ້ອ່ານ-ຂຽນຂໍ້ມູນໄດ້ໄວທີ່ສຸດ ບໍ່ມີອາການກະຕຸກ (Lag) ແລະ ບໍ່ຈຳເປັນຕ້ອງບັນທຶກຂໍ້ມູນຖາວອນ.

---

## ⚙️ 5. ຫຼັກການເຮັດວຽກຂອງໂປຣແກຣມ (Program Logic)

ໂຄງສ້າງໂຄ້ດຖືກແບ່ງອອກເປັນ 4 ສ່ວນຫຼັກຢ່າງຊັດເຈນ:

1. **ການຕັ້ງຄ່າຄ່າຄົງທີ່ (`lib/settings/game_settings.dart`):**
   * ເກັບຄ່າສີ (Theme Colors), ພະລັງຊີວິດສູງສຸດ (`maxHealth = 100.0`), ຄວາມໄວຜູ້ຫຼິ້ນ (`playerSpeed = 260.0`), ໄລຍະໂຈມຕີ (`attackRange = 92.0`), ເວລາ Cooldown (`0.42s`) ແລະ ຄວາມໄວສັດຕູ (`enemySpeed = 48.0`).
2. **ໂມເດວຂໍ້ມູນ (`lib/models/game_models.dart`):**
   * `Fighter` ແລະ `Enemy`: ເກັບຕຳແໜ່ງ (`Offset position`), ຂະໜາດລັດສະໝີ (`radius`) ແລະ ພະລັງຊີວິດ (`health`).
   * `moveTowards()`: ຄຳນວນ Vector ການເຄື່ອນທີ່ຂອງສັດຕູໃຫ້ຍ່າງເຂົ້າຫາຜູ້ຫຼິ້ນຢ່າງຕໍ່ເນື່ອງ.
   * `spawnAtEdge()`: ສຸ່ມຈຸດເກີດຂອງສັດຕູຈາກຂອບຈໍທັງ 4 ດ້ານ (ເທິງ, ຂວາ, ລຸ່ມ, ຊ້າຍ).
3. **ລະບົບຄວບຄຸມເກມ (`lib/logic/game_controller.dart`):**
   * **Game Loop (`Timer.periodic`):** ເຮັດວຽກທຸກໆ `16 milliseconds` ເພື່ອຄຳນວນ `dt` (Delta Time) ເຮັດໃຫ້ຄວາມໄວເກມສະໝ່ຳສະເໝີໃນທຸກອຸປະກອນ.
   * **ການເຄື່ອນທີ່ແບບ Normalized Vector:** ປັບຄ່າ Vector ການເຄື່ອນທີ່ເມື່ອກົດ 2 ປຸ່ມພ້ອມກັນ (ເຊັ່ນ: W+D ຍ່າງສະຫຼຽງ) ເພື່ອບໍ່ໃຫ້ຕົວລະຄອນຍ່າງໄວກວ່າປົກກະຕິ ແລະ ໃຊ້ `.clamp()` ປ້ອງກັນບໍ່ໃຫ້ຍ່າງທະລຸຂອບຈໍ.
   * **ລະບົບ Wave & ຄວາມຍາກ:** ທຸກໆ 100 ຄະແນນ ລະດັບ `wave` ຈະເພີ່ມຂຶ້ນ (`1 + score ~/ 100`) ເຮັດໃຫ້ສັດຕູເກີດຖີ່ຂຶ້ນ ແລະ ຫຼາຍຂຶ້ນ.
   * **ການອັບເດດ UI:** ເອີ້ນໃຊ້ `notifyListeners()` ເພື່ອສົ່ງສັນຍານໃຫ້ `GameScreen` ເອີ້ນ `setState()` ແຕ້ມໜ້າຈໍໃໝ່.

---

## 📁 6. ໂຄງສ້າງໂຟນເດີຂອງໂປຣເຈັກ (Project Structure)

```text
lib/
├── main.dart                  # ຈຸດເລີ່ມຕົ້ນຂອງແອັບ (Entry Point)
├── app.dart                   # ຕັ້ງຄ່າ MaterialApp ແລະ Theme
├── settings/
│   └── game_settings.dart     # ຄ່າຄົງທີ່, ສີ ແລະ ສະຖິຕິພື້ນຖານຂອງເກມ
├── models/
│   └── game_models.dart       # Class ຕົວລະຄອນ, ສັດຕູ ແລະ ຟັງຊັນຄຳນວນ Vector
├── logic/
│   └── game_controller.dart   # ລະບົບຄວບຄຸມເກມ, Game Loop, ການໂຈມຕີ ແລະ ຄະແນນ
└── ui/
    ├── game_screen.dart       # ໜ້າຈໍຫຼັກ, ຮັບຄ່າ Keyboard ແລະ ໜ້າຕ່າງ Overlay
    ├── game_painter.dart      # ລະບົບແຕ້ມກຣາຟິກສະໜາມ ແລະ ຕົວລະຄອນດ້ວຍ Canvas
    ├── hud.dart               # ແຖບສະແດງ HP, Score ແລະ Wave
    └── mobile_controls.dart   # ປຸ່ມກົດຄວບຄຸມເທິງໜ້າຈໍສຳລັບມືຖື

    ## 🤖 7. ບັນທຶກການນຳໃຊ້ AI (Prompt Log)

| ລຳດັບ | ວັນ-ເວລາ | ເຄື່ອງມື AI | Prompt (ຂໍ້ຄວາມທີ່ພິມ) | ຈຸດປະສົງ/ຜົນທີ່ໄດ້ |
| :--- | :--- | :--- | :--- | :--- |
| 1 | *[4/12/26]* | ChatGPT (Codex) | "ຊ່ວຍພັດທະນາ project Flutter ຊື່ survival_fighter ໃຫ້ເປັນເກມ survival fighting ທີ່ພ້ອມ deploy ຂຶ້ນ cloud..." (ພ້ອມລາຍລະອຽດ 10 ຂໍ້: ແຍກໂຄງສ້າງໄຟລ໌, WASD, attack, health, score, wave, responsive UI, ບໍ່ໃຊ້ package ພາຍນອກ, test ແລະ build web) | ສ້າງໂຄງສ້າງໂປຣເຈັກ Flutter ທັງໝົດ (`main.dart`, `app.dart`, `game_settings.dart`, `game_models.dart`, `game_controller.dart`, `game_screen.dart`, `game_painter.dart`, `hud.dart`, `mobile_controls.dart`), ທົດສອບ `flutter analyze` & `flutter test` ຜ່ານ ແລະ build web ສຳເລັດ |
| 2 | *[4/12/26]* | ChatGPT (Codex) | "ໂຈມຕີຈັງໃດ" | ຮູ້ວິທີກົດປຸ່ມໂຈມຕີໃນເກມ (Desktop ກົດ `E` ຫຼື ປຸ່ມໃນໂຄ້ດ, Mobile ກົດປຸ່ມ `ATTACK`) |
| 3 | *[5/12/26]* | ChatGPT (Codex) | "ອະທິບາຍໂຄ້ດພື້ນຖານ" | ເຂົ້າໃຈຫຼັກການເຮັດວຽກຂອງແຕ່ລະໄຟລ໌, ການເຮັດວຽກຂອງ `GameController` (`ChangeNotifier`), method `attack()` ແລະ ລຳດັບການເຊື່ອມຕໍ່ UI |
| 4 | *[ຕື່ມວັນ-ເວລາ]* | ChatGPT (Codex) | "ໂຄງສ້າງໂຄດ ແຕ່ລະໂຄດເຮັດຫນ້າທີ່ຫຍັງ" | ໄດ້ຄຳອະທິບາຍໜ້າທີ່ລະອຽດຂອງທັງ 14 ໄຟລ໌ໃນໂປຣເຈັກ ເພື່ອກຽມຂຽນເອກະສານ ແລະ ຕອບຄຳຖາມສຳພາດ |
| 5 | *[13/12/26]* | ChatGPT (Codex) | "ແຖວ41ຫາ... ເຮັດຫນ້າທີ່ຫຍັງ" (ພ້ອມວາງໂຄ້ດ `Focus`, `onKeyEvent`, `Stack`, `CustomPaint`, `Hud`, `_overlay`, `TouchControls`) | ເຂົ້າໃຈການຮັບຄ່າ Keyboard input (`Focus` / `onKeyEvent`) ແລະ ການຈັດວາງຊັ້ນ UI ໃນໜ້າ `game_screen.dart` |
| 6 | 17/12/2026 | Gemini | ແນບໄຟລ໌ `lib.zip` & `pubspec.zip` ແລະ ສົ່ງລິ້ງ/ບັນທຶກ AI ເພື່ອໃຫ້ຊ່ວຍຮ່າງເອກະສານ `README.md` ແລະ ຈັດຕາຕະລາງ Prompt Log | ກວດສອບຄວາມຖືກຕ້ອງຂອງໂຄ້ດຈິງ (ພົບຈຸດປຸ່ມ `E` vs `P`), ສ້າງໄຟລ໌ `README.md` ແລະ ຕາຕະລາງ Prompt Log ທີ່ສົມບູນຕາມເກນອາຈານ |