# Сборка форка

## Что требуется

- macOS и версия Xcode из `versions.json`;
- Bazel из `versions.json`;
- собственные `TELEGRAM_API_ID` и `TELEGRAM_API_HASH` с `my.telegram.org`;
- уникальный bundle ID;
- Apple Team ID нужен только для собственной платной подписи; unsigned-сборка
  использует безопасный placeholder и затем переподписывается SideStore/AltStore.

Windows не может локально собрать iOS-приложение. GitHub Actions может запустить
сборку только на runner, где установлена требуемая версия Xcode.

## GitHub Secrets

Добавьте в Settings → Secrets and variables → Actions:

- `TELEGRAM_API_ID`;
- `TELEGRAM_API_HASH`;
- `APPLE_TEAM_ID` — необязательно для unsigned-сборки;
- `APP_BUNDLE_ID` — необязательно, по умолчанию `com.anahatam88.ayugram`.

Не присылайте эти значения в чат и не сохраняйте их в файлах репозитория.

## Runner

Workflow `.github/workflows/ayugram-ios.yml` использует официальный GitHub-hosted
runner `xcode-27`, где установлен Xcode 27.1. При необходимости label можно
переопределить переменной репозитория `AYUGRAM_RUNNER`.

## Запуск

Откройте Actions → AyuGram iOS → Run workflow. Полученный `.ipa` появляется в
Artifacts и хранится три дня. Для установки на устройство файл должен быть
подписан вашим Apple ID/Developer Team.

