# Aether Rift — Modpack

Minecraft 1.21.4 · Fabric · Java 21. Комплект содержит 61 JAR, включая Aether Rift 2.0.43.

## Установка на Windows

1. [Скачайте архив сборки](https://github.com/gau8703-sudo/modpack-1.21.4-full/archive/refs/heads/main.zip) и распакуйте его.
2. Откройте PowerShell в распакованной папке и выполните:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\install.ps1 -Destination "$env:USERPROFILE\AetherRift-1.21.4"
```

3. В лаунчере создайте отдельный профиль Minecraft 1.21.4 с Fabric Loader 0.19.5 или новее и укажите игровую папку `AetherRift-1.21.4` в своём профиле Windows. Используйте Java 21. Основную игровую папку не выбирайте.

Установщик скачивает точные версии 60 сторонних модов и трёх дополнительных пакетов с Modrinth, сверяет SHA-256 и добавляет Aether Rift из этого архива. Настройки берутся из `config`. Нужен доступ к интернету. Для повторной установки выберите новую пустую папку.

`manifest.json` содержит имена и SHA-256 всех 61 JAR. `downloads.json` и `assets.json` содержат официальные ссылки и SHA-256. Сохранения, аккаунты и токены в комплект не входят.

