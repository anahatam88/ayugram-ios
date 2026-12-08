# Сборка форка

## Что требуется

- macOS и версия Xcode из `versions.json`;
- Bazel из `versions.json`;
- собственные `TELEGRAM_API_ID` и `TELEGRAM_API_HASH` с `my.telegram.org`;
- уникальный bundle ID;
- Apple Team ID для подписи устройства.

Windows не может локально собрать iOS-приложение. GitHub Actions может запустить
сборку только на runner, где установлена требуемая версия Xcode.

## GitHub Secrets

Добавьте в Settings → Secrets and variables → Actions:

- `TELEGRAM_API_ID`;
- `TELEGRAM_API_HASH`;
- `APPLE_TEAM_ID`;
- `APP_BUNDLE_ID` (например, `com.example.ayugram`).

Не присылайте эти значения в чат и не сохраняйте их в файлах репозитория.

## Runner

Workflow `.github/workflows/ayugram-ios.yml` ожидает label runner в переменной
репозитория `AYUGRAM_RUNNER`. Upstream по умолчанию использует `xcode-27`.
Если GitHub-hosted runner с нужным Xcode недоступен, нужен внешний macOS runner
или Mac. Без него можно запускать только независимые Swift-тесты.

## Запуск

Откройте Actions → AyuGram iOS → Run workflow. Полученный `.ipa` появляется в
Artifacts и хранится три дня. Для установки на устройство файл должен быть
подписан вашим Apple ID/Developer Team.

