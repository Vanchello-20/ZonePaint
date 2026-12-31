# ZonePaint — Weapon Customization and Skins

[Download ZonePaint 25.1 on Nexus Mods](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715?tab=files) · [Installation and screenshots](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715)

Free weapon painting at technicians in S.T.A.L.K.E.R. 2 — Heart of Chornobyl. Preview a finish, apply it to an individual weapon or restore its factory appearance. The catalog contains 216 finishes across 108 entries. Availability depends on game version and DLC. Windows x64, Steam, Russian UI.

**Use the Nexus ZIP for Vortex.** GitHub's automatic source ZIP contains the runtime scripts only. The inventory and technician images and cooked Unreal assets are in the Nexus package.

## Установка 25.1

1. Закройте игру. Установите [Vortex](https://www.nexusmods.com/about/vortex/) и включите управление S.T.A.L.K.E.R. 2.
2. Установите [UE4SS с UEHelpers](https://www.nexusmods.com/stalker2heartofchornobyl/mods/3096?tab=files) для своей версии игры. Если совместимый загрузчик уже есть, пропустите шаг.
3. Установите [Python 3.13 x64](https://www.python.org/downloads/release/python-31312/) через Windows installer (64-bit) с pip в папку по умолчанию для текущего пользователя. В PowerShell установите [pyooz](https://pypi.org/project/pyooz/0.0.8/) и проверьте импорт.

~~~powershell
$p = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
if (!(Test-Path $p)) { $p = "$env:ProgramFiles\Python313\python.exe" }
& $p -I -m pip install --only-binary=:all: pyooz==0.0.8
& $p -I -c "import ooz; print('ZonePaint OK')"
~~~

4. После сообщения ZonePaint OK скачайте основной архив с Nexus через Mod Manager Download. В Vortex выберите Install → Enable → Deploy Mods. Проверьте UE4SS Load Order и запустите игру через Steam.

## Использование

Экипируйте оружие и сделайте сохранение. У техника откройте «Улучшения» → оружие → «Расцветки». Выберите вариант и нажмите «Нанести». «Закрыть» отменяет примерку. Чтобы снять окраску, нанесите «Заводскую».

После перестановки оружия или загрузки старой игры сделайте новое сохранение и подождите несколько секунд. До синхронизации привязка к экземпляру может быть устаревшей.

## Runtime and data

UE4SS runs main.lua, which starts the installed pythonw.exe with -I -B and sync.py --game. The helper reads the newest Steam save and follows the game process lifetime. It does not modify .sav files. Local state is stored in %LOCALAPPDATA%\Stalker2\Saved under ZonePaint-choices.txt, ZonePaint-inventory.txt and ZonePaint-sync-status.txt. Disable ZonePaint and deploy in Vortex with the game closed to stop using it. Choices persist separately.

## Source layout and verification

No compilation is needed. The scripts here are extracted from the 25.1 release. To reproduce the install tree, unpack the Nexus release and use the following paths under Stalker2/Binaries/Win64/ue4ss/Mods/ZonePaint/.

| Files | Location |
| --- | --- |
| main.lua | Scripts/ |
| sync.py, mapping.py, ptmread.py, NOTICE.txt, GPL-3.0.txt | Sync/ |
| enabled.txt | Mod root |

Keep the 432 PNG files and the Stalker2/Content directory from Nexus unchanged. For Vortex, package the Stalker2 directory at the root of the ZIP. The separate save reader is GPL-3.0-or-later as described in NOTICE.txt. Python and pyooz are external dependencies.

Original ZonePaint-25.1-Steam-Vortex.zip SHA-256

    FD3D64F1E3A5421D838F98D370DA5E0A6F6CDEE6330F59E5D9F7FAF6DC6EE4B4

For bug reports include the game and UE4SS versions, weapon, slot and reproduction steps. Remove personal paths from logs. Do not post save files.
