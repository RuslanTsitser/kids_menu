# Меню малыша

Демо к открытому уроку OTUS «ИИ проверяет iOS- и Android-интерфейс Flutter-приложения в браузере».

Родитель указывает возраст и аллергии ребёнка, приложение собирает меню на неделю и список покупок. Учебный пример, не медицинская рекомендация.

## Запуск

Flutter 3.50.3 (закреплён в `.fvmrc`).

```bash
fvm flutter pub get
scripts/web_run.sh ios 8100
scripts/web_run.sh android 8101
```

После правки кода нажмите `r` в терминале.

## Структура

```text
lib/
  core/
    app_platform/     iOS или Android, клавиатура в браузере
    services/         камера (телефон и заглушка для веба), хранилище
    design_system/    общие виджеты
  features/           menu, shopping, profile, camera
    <фича>/
      presentation/   экраны
      state_manager/  ChangeNotifier и модели
  app.dart
  main.dart
```

`device_preview` подключён с коммита из [PR 301](https://github.com/aloisdeniel/flutter_device_preview/pull/301): релиз 3.0.0 не собирается на Flutter 3.50.3.

## Ворктри

Каждая ветка живёт в своей папке `../kids_menu_worktrees/<ветка>` и запускается на своём порту. Скрипты запускать из корня проекта.

```bash
scripts/worktree_create.sh feature/menu-screen    # создать папку
scripts/worktree_deps.sh feature/menu-screen      # flutter pub get
scripts/worktree_web.sh feature/menu-screen 8102  # запустить веб
scripts/worktree_devtools.sh feature/menu-screen  # открыть DevTools
scripts/worktree_remove.sh feature/menu-screen    # удалить папку
```

## Задача для ИИ-агента

```text
Подготовь ворктри: scripts/worktree_create.sh fix/flow,
затем scripts/worktree_deps.sh fix/flow и scripts/worktree_web.sh fix/flow 8104.
Открой http://localhost:8104 и пройди сценарий как родитель:
укажи аллергию ребёнка, посмотри меню, открой покупки.
Найди, что работает неправильно, и исправь.
Пройди сценарий заново и приложи скриншоты до и после.
Добавь тест на найденный баг. Другие ветки не трогай.
Когда закончишь, останови сервер и удали ворктри: scripts/worktree_remove.sh fix/flow.
```
