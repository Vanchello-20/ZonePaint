ZonePaint Studio 27.0 | Windows x64 | S.T.A.L.K.E.R. 2 Steam
RU ниже / English below

РУССКИЙ

Для авторов расцветок. Игрокам Studio не нужна. Распакуйте ZIP в отдельную доступную для записи папку вне игры и Vortex. Не запускайте из архива.
1. Установите Python 3.13 x64 с pip и Python Launcher для Windows.
https://www.python.org/downloads/release/python-31312/
2. Возьмите версии для Windows x64 из Releases. Поместите retoc.exe и repak.exe непосредственно в папку tools рядом с prepare.py (tools\retoc.exe и tools\repak.exe).
https://github.com/trumank/retoc/releases/tag/v0.1.5
https://github.com/trumank/repak/releases/tag/v0.2.3
Для чтения сжатых данных retoc может загрузить библиотеку Oodle при первом обращении. Нужен интернет. При наличии совместимой библиотеки oo2core_9_win64.dll из вашей установки инструментов положите её рядом с retoc.exe.
3. Откройте PowerShell в распакованной папке с prepare.py. Выполните по очереди команды из блока SETUP ниже. Вместо D:\Games\STALKER2 укажите свою папку с Stalker2.exe. В Steam откройте управление игрой и просмотр локальных файлов.
4. Дождитесь Available. При SKIP проверьте наличие DLC и версию игры. Без части ресурсов редактор показывает только доступные модели. После обновления игры переименуйте папку data и повторите подготовку. При последующих запусках выполняйте только START. Для остановки нажмите Ctrl+C в PowerShell.
5. Скачайте исходную PNG и UV-сетку выбранного материала. В графическом редакторе сохраните непрозрачный PNG исходного размера без сетки. Загрузите карту, проверьте модель и спрайты. Для других материалов повторите импорт.
6. Задайте ID пакета (начните со строчной латинской буквы), автора и версию. Для каждой расцветки задайте собственный ID и названия RU и EN. В ID используйте a-z, 0-9, _ и - до 40 знаков. Нажмите «Добавить в пакет» перед сменой модели. Список временный. «Собрать ZIP» включает список и текущий импорт. Максимум 2048 расцветок и 32 ГиБ входных данных. При обновлении увеличьте версию, сохранив ID.
7. В exports появится ZIP для Vortex. Установите его вместе с ZonePaint Core 27 и зависимостями ядра. Chromatic Fallout необязательна. Проверьте у техника, в инвентаре и в руках. Публикуйте только созданный ZIP с указанием зависимости от Core. Не распространяйте data и файлы игры.

SETUP
py -3.13 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --only-binary=:all: -r requirements.txt
.\.venv\Scripts\python.exe prepare.py "D:\Games\STALKER2"

START
.\.venv\Scripts\python.exe studio.py

ENGLISH

Creator tool only. Extract into a writable folder outside the game and Vortex. Install Python 3.13 x64 with pip and the Windows launcher. Download Windows x64 retoc 0.1.5 and repak 0.2.3 from the links above. Put tools\retoc.exe and tools\repak.exe next to the scripts in their tools folder. Internet access is required for dependencies. retoc may download Oodle on first use. If you already have a compatible oo2core_9_win64.dll from your tools installation, place it next to retoc.exe.
Open PowerShell in the folder containing prepare.py. Run SETUP above, replacing the example path with the folder containing Stalker2.exe. In Steam use Manage → Browse local files. Wait for Available. Missing DLC or incompatible game data may cause individual models to be skipped. Rename data and rerun preparation after game updates. Run START to open the local editor. For subsequent launches use only START. Stop with Ctrl+C.
Select English in the header. Download the original PNG and UV grid. Import an opaque PNG at the original size without the grid for each edited material. Inspect the 3D model and both sprites. Enter a unique pack ID starting with a lowercase letter, author and version. Give every skin its own ID and both titles. Use a-z, 0-9, _ and - for IDs, up to 40 characters. Add to pack before switching weapons. The list is temporary. Build ZIP includes the list and the active import. Limit of 2048 skins and 32 GiB of input. Increase the version but keep IDs on updates.
Install the ZIP from exports with Vortex alongside ZonePaint Core 27 and its dependencies. Chromatic Fallout is optional. Check the technician, inventory and first-person view. Publish only your exported ZIP and list Core as a requirement. Do not redistribute data or game files.
