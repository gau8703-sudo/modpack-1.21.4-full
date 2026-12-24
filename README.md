# Aether Rift — Modpack

Fabric 1.21.4, Java 21. Полный комплект содержит 61 проверенный JAR, включая Aether Rift 2.0.43 Survival Edition.

## Установка

1. Скачайте репозиторий целиком в отдельную папку.
2. Перенесите `mods`, `resourcepacks`, `shaderpacks` и `config` в отдельную игровую директорию Legacy.
3. Не смешивайте комплект со старыми версиями Aether Rift и не копируйте сохранения.

`manifest.json` находится в корне репозитория и содержит точные имена, версии и SHA-256 всех 61 JAR. `МОДЫ.txt` содержит официальные источники.

Для установки из папки с JAR используйте `install-local.ps1`:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-local.ps1 -SourceMods "D:\путь\к\mods" -Destination "D:\AetherRiftProfile"
```

Скрипт создаёт пустой профиль, копирует только JAR из манифеста и проверяет SHA-256 каждого файла. Проверка в чистой временной папке успешно установила **61/61** JAR.

Aether Rift 2.0.43 уже включён в локальный комплект. Если вы собираете профиль вручную, получите файл `Aether-Rift-2.0.43 (Survival Edition).jar` из разрешённой копии и проверьте SHA-256 из `manifest.json`.

Требования: Minecraft 1.21.4, Fabric Loader, Java 21. Основную игровую директорию и сохранения не изменяйте.
