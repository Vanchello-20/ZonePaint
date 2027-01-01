# ZonePaint · S.T.A.L.K.E.R. 2 — Heart of Chornobyl

[Русский](#русский) · [English](#english) · [Nexus Mods](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715) · [Скачать / Download 25.2](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715?tab=files)

**Steam · Windows x64 · UE4SS · Python 3.13 x64 · pyooz 0.0.8**

> Для Vortex скачайте полный архив с Nexus. В ZIP исходного кода GitHub нет текстур и изображений интерфейса.  
> Download the full Nexus archive for Vortex. GitHub’s source ZIP omits textures and UI images.

## Русский

**Новое в 25.2** — автоматический выбор языка. При русском языке текста игры панель и названия расцветок отображаются на русском. При любом другом языке текста — на английском. Язык озвучки на выбор не влияет.

У техника можно примерить две расцветки, бесплатно нанести одну из них или вернуть заводскую. Даже два одинаковых пистолета можно покрасить по-разному. Рисунок виден в руках, в инвентаре и в меню улучшений.

Например, для «Сайги Д-12» доступны «Медная патина» и «Слоновая кость». Окраска сохраняет прочность, патроны, улучшения и обвесы. Оружие NPC не меняется.

### 01   Установка

Закройте игру. Сохраните резервную копию сохранений. Уберите прежнюю ручную установку ZonePaint, если она есть. Потребуется около 2 ГБ для загрузки и 4,4 ГБ для распаковки плюс временные файлы Vortex.

**1.** В [Vortex](https://www.nexusmods.com/about/vortex/) выберите Games → S.T.A.L.K.E.R. 2 → Manage. Установите [UE4SS + UEHelpers](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3096?tab=files) для вашей версии игры (Full install). Если загрузчик уже работает, пропустите этот шаг.

**2.** Установите [Python 3.13 x64](https://www.python.org/downloads/release/python-31312/) через Windows installer (64-bit). Выберите Install Now, оставьте pip и стандартную папку текущего пользователя. Если такая версия уже есть, переходите к шагу 3.

**3.** Для чтения сохранений нужен [pyooz 0.0.8](https://pypi.org/project/pyooz/0.0.8/). Откройте PowerShell и выполните все четыре строки по порядку в одном окне.

~~~powershell
$p = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
if (!(Test-Path $p)) { $p = "$env:ProgramFiles\Python313\python.exe" }
& $p -I -m pip install --only-binary=:all: pyooz==0.0.8
& $p -I -c "import ooz; print('ZonePaint OK')"
~~~

Дождитесь **ZonePaint OK**. При ошибке прав доступа установите Python для текущего пользователя и повторите шаг 3. Не добавляйте --user к команде pip. Изолированный режим Python не видит такие пакеты.

**4.** Скачайте [ZonePaint 25.2](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715?tab=files) через Mod Manager Download. В Vortex нажмите Install → Enable → Deploy Mods. Для ручной загрузки используйте Mods → Install From File и выберите ZIP целиком. Проверьте UE4SS Load Order и запустите игру через Steam.

### 02   Первая окраска

Экипируйте оружие в слот 2, 3 или 4. Создайте сохранение и подождите несколько секунд.  
У техника откройте **Улучшения → оружие → Расцветки**. Нажмите на название для примерки.  
**Нанести** сохраняет выбор. **Закрыть** отменяет примерку. Чтобы снять окраску, выберите «Заводская» → «Нанести».

**После перестановки оружия** или загрузки старой игры сделайте новое сохранение. До этого расцветка может отображаться на другом экземпляре. Загрузка старого сохранения не откатывает выбор окраски.

### 03   Совместимость и данные

Steam, Windows x64. При русском языке текста игры панель и названия расцветок отображаются на русском. При любом другом языке текста — на английском. Язык озвучки на выбор не влияет. Game Pass, GOG и Epic не проверены. В каталоге 216 расцветок для 108 позиций. Доступность зависит от версии игры и DLC. Семь позиций пока не удалось сопоставить с игровыми прототипами. Нож, гранаты и подствольники не входят.

Lua запускает pythonw.exe на время игры. Скрипт локально читает последнее сохранение Steam, чтобы сопоставить оружие со слотами. Файлы .sav остаются без изменений.

%LOCALAPPDATA%\Stalker2\Saved  
ZonePaint-choices.txt — ваши расцветки  
ZonePaint-inventory.txt — оружие и слоты  
ZonePaint-sync-status.txt — журнал синхронизации

### 04   Если что-то пошло не так

**Нет панели.** Выберите поддерживаемое экипированное оружие. Проверьте UE4SS, Deploy Mods и перезапустите игру. В Stalker2\Binaries\Win64\ue4ss\UE4SS.log ищите «ZonePaint 25.2 ready».

**Окрашен другой экземпляр.** Сделайте новое сохранение и проверьте, появилась ли свежая запись synced в ZonePaint-sync-status.txt. Знаки % и ! в пути игры блокируют запуск синхронизатора.

**Окраска видна только в меню.** Проверьте наличие .pak, .utoc и .ucas в Stalker2\Content\Paks\~mods\ZZZ-ZonePaint-Eclipse и конфликты с заменами материалов.

**Камера не двигается.** Верните фокус игре через Alt+Tab или дважды нажмите Win.

При блокировке антивирусом проверьте журнал защиты и источник загрузки. Оставьте защиту включённой. Для отчёта укажите версии игры и UE4SS, оружие, слот и шаги воспроизведения. Скройте личные пути в журнале.

### 05   Обновление и удаление

Закройте игру. Оставляйте активной одну версию. В Vortex выберите Disable или Remove, затем Deploy Mods. Сохраните UE4SS для других модов. Для сброса расцветок переименуйте ZonePaint-choices.txt в ZonePaint-choices.bak.

### Исходники и проверка

Компиляция не нужна. Распакуйте версию 25.2 с Nexus. Папки для исходников указаны в таблице ниже относительно каталога мода. Оставьте 432 PNG и папку Stalker2/Content без изменений. Для Vortex поместите папку Stalker2 в корень ZIP. Лицензия GPL-3.0-or-later относится к отдельному скрипту чтения сохранений. См. [NOTICE.txt](NOTICE.txt).

---

## English

**New in 25.2 — English UI.** The panel and all 216 finish names use English unless the game text is set to Russian. Voice language has no effect.

Preview two finishes at a technician, apply one for free or restore the factory look. Even two identical pistols can have different finishes. You’ll see your choice in first person, in your inventory and on the upgrade screen.

Try Copper Patina or Ivory on the Saiga D-12. Painting preserves durability, ammunition, upgrades and attachments. NPC weapons stay unchanged.

### 01   Installation

Close the game, back up your saves and remove any previous manual copy of ZonePaint. Allow about 2 GB for the download and 4.4 GB for extracted files, plus Vortex temporary space.

**1.** In [Vortex](https://www.nexusmods.com/about/vortex/), select Games → S.T.A.L.K.E.R. 2 → Manage. Install [UE4SS + UEHelpers](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3096?tab=files) for your game version (Full install). Skip this step if a compatible loader is already working.

**2.** Install [Python 3.13 x64](https://www.python.org/downloads/release/python-31312/) using Windows installer (64-bit). Choose Install Now with pip and the default per-user folder. Skip this step if you already have this setup.

**3.** The save reader needs [pyooz 0.0.8](https://pypi.org/project/pyooz/0.0.8/). Run all four lines in order in the same PowerShell window.

~~~powershell
$p = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
if (!(Test-Path $p)) { $p = "$env:ProgramFiles\Python313\python.exe" }
& $p -I -m pip install --only-binary=:all: pyooz==0.0.8
& $p -I -c "import ooz; print('ZonePaint OK')"
~~~

Wait for **ZonePaint OK**. If access is denied, use a per-user Python installation and repeat step 3. Do not add --user to pip. Isolated Python cannot see those packages.

**4.** Download [ZonePaint 25.2](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715?tab=files) using Mod Manager Download. In Vortex, select Install → Enable → Deploy Mods. For manual downloads use Mods → Install From File and select the intact ZIP. Check UE4SS Load Order and start the game through Steam.

### 02   Paint your first weapon

Equip a weapon in slot 2, 3 or 4. Save the game and wait a few seconds.  
At a technician open Upgrades, select the weapon and click **Weapon Skins**. Click a name to preview it.  
**Apply** applies the finish. **Close** cancels the preview. To reset, choose **Factory** and click **Apply**.

**After swapping weapons** or loading an older save, make a fresh save. Until then, a finish may appear on the wrong weapon. Loading an older save does not revert your paint choices.

### 03   Compatibility and local data

Steam, Windows x64. The panel and all 216 finish names use English unless the game text is set to Russian. Voice language has no effect. Game Pass, GOG and Epic are untested. The catalog contains 216 finishes across 108 entries. Availability varies by patch and DLC. Seven entries remain unmatched to in-game prototypes. Knives, grenades and underbarrel launchers are excluded.

Lua starts pythonw.exe for the duration of the game. The helper reads the most recent Steam save locally to match weapons to slots. It leaves .sav files unchanged.

%LOCALAPPDATA%\Stalker2\Saved  
ZonePaint-choices.txt — your finishes  
ZonePaint-inventory.txt — weapon and slot mapping  
ZonePaint-sync-status.txt — sync status

### 04   Troubleshooting

**Missing panel.** Select a supported equipped weapon. Check UE4SS, deploy mods and restart the game. Look for “ZonePaint 25.2 ready” in Stalker2\Binaries\Win64\ue4ss\UE4SS.log.

**Wrong weapon painted.** Create a fresh save and look for a new synced entry in ZonePaint-sync-status.txt. The helper will not start if the game path contains % or !.

**Finish only visible in menus.** Check for .pak, .utoc and .ucas files in Stalker2\Content\Paks\~mods\ZZZ-ZonePaint-Eclipse and conflicts with material replacers.

**Camera stuck.** Refocus the game with Alt+Tab or press the Windows key twice.

If antivirus software blocks a file, check protection history and the download source. Keep protection enabled. When reporting bugs, include the game and UE4SS versions, weapon, slot and steps to reproduce. Redact personal paths in logs.

### 05   Updates and removal

Close the game. Keep only one version enabled. In Vortex select Disable or Remove, then Deploy Mods. Keep UE4SS if other mods need it. To reset finishes, rename ZonePaint-choices.txt to ZonePaint-choices.bak.

### Source layout and verification

No compilation is needed. Unpack the 25.2 Nexus release and place the scripts at the paths below, relative to the mod folder. Keep all 432 PNGs and Stalker2/Content unchanged. For Vortex, package Stalker2 at the ZIP root. The standalone save reader is GPL-3.0-or-later. See [NOTICE.txt](NOTICE.txt).

## Файлы / Files

`Stalker2/Binaries/Win64/ue4ss/Mods/ZonePaint/`

| Файлы / Files | Папка / Folder |
| --- | --- |
| main.lua | Scripts/ |
| sync.py, mapping.py, ptmread.py, NOTICE.txt, GPL-3.0.txt | Sync/ |
| enabled.txt | Корень мода / Mod root |

**SHA-256 · ZonePaint-25.2-Steam-Vortex.zip**

    23F8B9187D02C7FEAA72FC344BA2E75473CEFC4BF6CA360FCF800BC449917341
