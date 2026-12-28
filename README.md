<p align="center">
  <img src="docs/assets/branding/hero.png" alt="DigidonSmooth — док и настройки Smooth Five" width="100%">
</p>

<p align="center"><a href="README.md">Русский</a> · <a href="README.en.md">English</a></p>

<p align="center">
  <a href="https://github.com/damet-dev/DigidonSmooth/releases/latest"><img src="https://img.shields.io/github/v/release/damet-dev/DigidonSmooth?label=Release&color=8b82f8" alt="Последний релиз"></a>
  <img src="https://img.shields.io/badge/Windows-11%20x64-537ed5" alt="Windows 11 x64">
  <img src="https://img.shields.io/badge/License-GPLv3-6355ac" alt="GPLv3">
  <img src="https://img.shields.io/badge/Language-Rust-dea584" alt="Rust">
</p>

<h1 align="center">DigidonSmooth</h1>
<p align="center">Рабочий стол в плавном ритме</p>
<p align="center"><a href="https://github.com/damet-dev/DigidonSmooth/releases/latest"><strong>↓ Скачать последнюю версию</strong></a></p>
<p align="center">
  <a href="#возможности">Возможности</a> · <a href="#галерея">Галерея</a> · <a href="#установка">Установка</a> · <a href="#быстрый-старт">Быстрый старт</a> · <a href="#faq">FAQ</a>
</p>

<p align="center"><img src="docs/assets/screenshots/dock.png" alt="Панели дока DigidonSmooth" width="100%"></p>

## О приложении

DigidonSmooth — настраиваемый док для Windows 11. Он объединяет запуск приложений, системные индикаторы и быстрые инструменты в компактных панелях. Островок показывает напоминания, таймеры и управление медиа, когда проигрыватель передаёт данные Windows.

Проект разработан на Rust на основе [Smooth от fursonek](https://github.com/fursonek/smooth). DigidonSmooth поддерживается независимо от Microsoft.

## Возможности

### Панели и Smooth Five

<img src="docs/assets/screenshots/settings-five.png" alt="Редактор панелей Smooth Five" width="720">

Редактор показывает выбранную панель в предпросмотре. Настраивайте ширину, интервалы и порядок блоков под свой экран. Например, уменьшите островок и оставьте больше места для приложений. В разделе «Панели» можно перетаскивать строки за название и блокировать расположение.

### Островок и медиа

<img src="docs/assets/screenshots/palm.png" alt="Островок с управлением треком" width="414">

Островок показывает трек и кнопки управления при наличии медиасессии. Наведите курсор для управления, прокрутите колесо для изменения громкости. В разделе «Островок» можно оставить только пальму или задать текст напоминания до трёх строк.

<details>
<summary>Настройки островка</summary>
<img src="docs/assets/screenshots/island-settings.png" alt="Настройки островка" width="600">
</details>

### Настройка внешнего вида

<img src="docs/assets/screenshots/palette.png" alt="Палитра акцентного цвета" width="510">

Откройте «Внешний вид → Акцентный цвет» и выберите радужный круг. Палитра поддерживает HEX, RGB и HSL. Нажмите «Применить», чтобы сохранить цвет.

<details>
<summary>Светлая тема</summary>
<img src="docs/assets/screenshots/settings-light.png" alt="Smooth Five в светлой теме" width="720">
</details>

### Быстрые системные инструменты

<img src="docs/assets/screenshots/quick.png" alt="Быстрые настройки системы" width="420">

Откройте системный блок дока для доступа к сети, Bluetooth, звуку и питанию. В быстрых настройках доступны ползунки яркости и громкости. Например, раскройте звук, чтобы настроить громкость отдельных приложений.

<details>
<summary>Предупреждение о низком заряде</summary>
<img src="docs/assets/screenshots/charge.png" alt="Предупреждение о заряде мыши" width="380">
<p>Включите опрос Bluetooth и HID в уведомлениях. Предупреждение появляется ниже 15%, если устройство сообщает уровень заряда.</p>
</details>

### Календарь и часы

<img src="docs/assets/screenshots/months.png" alt="Выбор месяца в календаре" width="480">

<img src="docs/assets/screenshots/alarm.png" alt="Инструменты часов и будильник" width="480">

Нажмите на дату для календаря, затем на название месяца для выбора месяца и года. Через островок доступны будильник, таймер и секундомер. Например, заведите таймер для рабочего перерыва. Для сигнала оставьте приложение запущенным.

<details>
<summary>Панель времени</summary>
<img src="docs/assets/screenshots/time-only.png" alt="Панель времени" width="300">
</details>

### Погода

<img src="docs/assets/screenshots/weather.png" alt="Прогноз погоды" width="450">

Нажмите на погоду, выберите день и прокрутите часы. Города добавляются в настройках «Погода и аккаунты». ПКМ по погоде открывает ссылки на внешние сервисы для выбранного города. Встроенный прогноз использует Open-Meteo.

### Загрузки

<img src="docs/assets/screenshots/fan.png" alt="Веер последних загрузок" width="414">

ЛКМ по значку открывает папку загрузок, ПКМ — последние файлы веером. Путь можно изменить в Smooth Five. Индикатор прогресса зависит от доступности данных загрузки в поддерживаемом браузере.

<img src="docs/assets/screenshots/transfer.png" alt="Индикатор загрузки на доке" width="440">

### Временная полка

<img src="docs/assets/screenshots/shelf.png" alt="Окно временной полки" width="480">

Сочетание **Win+Shift+V** открывает полку для временного хранения файлов и текста. Перетащите материал в окно, чтобы сохранить его под рукой. Очистка полки удаляет её копии, исходные файлы остаются на месте.

## Галерея

Изображения показывают интерфейс приложения с демонстрационными данными, отрисованный встроенным режимом предпросмотра.

| Островок | Календарь | Загрузки |
| --- | --- | --- |
| <img src="docs/assets/screenshots/palm.png" alt="Островок" width="250"> | <img src="docs/assets/screenshots/date-only.png" alt="Дата" width="250"> | <img src="docs/assets/screenshots/fan.png" alt="Загрузки" width="250"> |
| Погода | Список приложений | Настройки |
| <img src="docs/assets/screenshots/weather.png" alt="Погода" width="250"> | <img src="docs/assets/screenshots/list-start.png" alt="Список приложений" width="250"> | <img src="docs/assets/screenshots/settings-five.png" alt="Настройки" width="250"> |

## Установка

Требуется Windows 11 x64. Откройте [последний релиз](https://github.com/damet-dev/DigidonSmooth/releases/latest) и скачайте ZIP со сборкой Island 2. Закройте предыдущую копию через меню выхода, распакуйте архив в отдельную папку и запустите `DigidonSmooth.exe`.

При обновлении удалять старую копию не требуется. Настройки общие для сборок. Перед переносом можно экспортировать их в разделе «Общие → Управление настройками».

## Быстрый старт

1. Откройте настройки значком шестерёнки на доке.
2. В Smooth Five выберите панель и настройте её ширину.
3. В «Панелях» настройте расположение и включите блокировку, когда закончите.
4. Для быстрого доступа к полке используйте **Win+Shift+V**.

## FAQ

**Почему не видно трек?** Проигрыватель должен публиковать медиасессию Windows. Проверьте воспроизведение и управление медиа в самом проигрывателе.

**Почему нет процента загрузки?** Приложению нужны данные о размере и прогрессе загрузки. При неизвестном размере отображается дуга, а при отсутствии распознаваемой загрузки индикатор скрыт.

**Как удалить программу?** Закройте док и используйте `Uninstall-Dock.bat` из распакованной сборки. Скрипт удаляет также общие локальные данные, включая заметки и историю. Сохраните нужное заранее. Команда `Uninstall-Dock.bat --check` выполняет проверку без удаления.

**Как выбрать старую версию?** Все сборки доступны в [списке релизов](https://github.com/damet-dev/DigidonSmooth/releases). Подробности Island 2 сохранены в [заметках](docs/island-2-notes.md).

## Разработка

Проект использует Rust и Windows API. Для сборки нужны Windows, Rust 1.90+ и инструменты линковки для выбранного Rust toolchain. Из корня исходников выполните

```powershell
cargo build --release --locked -p smooth-shell
cargo test --locked --workspace
```

Исполняемый файл появится в `target/release`. Исходники доступны в архивах релизов и в репозитории.

## Обратная связь и лицензия

Сообщить об ошибке или предложить улучшение можно в [Issues](https://github.com/damet-dev/DigidonSmooth/issues). Укажите версию Windows, версию сборки и шаги воспроизведения.

Лицензия GNU GPL v3. См. [LICENSE](LICENSE). Спасибо [автору Smooth](https://github.com/fursonek/smooth) и участникам исходного проекта.

<p align="center"><a href="#">Наверх ↑</a></p>
