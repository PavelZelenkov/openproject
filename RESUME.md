# Изменения

## Индикатор загрузки
- [frontend/src/global_styles/content/_loading_indicator.sass]
Изменил цвет индикатора в столбце 78 и 89
Изменил форму индикатора в столбце 82 и 92

## Страница Hello World
- Добавил route: `get "/hello", to: "hello#index"` (`config/routes.rb`).
- Добавил controller/view: `app/controllers/hello_controller.rb`, `app/views/hello/index.html.erb`.
- Добавил на страницу: current user, current time, and links to Home/Projects/My profile.
- Ссылка на страницу: http://localhost:3000/hello.

## Отслеживание System launches
- Добавил таблицу`system_launches` через миграцию: `db/migrate/<timestamp>_create_system_launches.rb`.
- Добавил модель: `app/models/system_launch.rb`.
- Добавил initializer для записи при запуске системы: `config/initializers/system_launches.rb`.
