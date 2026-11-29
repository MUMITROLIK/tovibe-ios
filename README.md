# Tovibe для iPhone

Плеер Tovibe на iPhone: музыка играет с ПК (Tovibe на ПК — сервер, порт 8417),
связь по QR-коду, вне дома через Tailscale.

- Проект описан в `project.yml` (XcodeGen), `.xcodeproj` генерируется в CI.
- Сборка — GitHub Actions на macOS: симулятор + скриншоты демо-режима
  (`-demo 1 -screen home|library|playlist|search|now|settings|pair`) и
  неподписанный `Tovibe.ipa`, который ставится через SideStore.
