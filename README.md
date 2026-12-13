# Полка.AI — расчёт закупки для малой розницы

Командный B2B-кейс магистратуры ИТМО × Яндекс Практикум (декабрь 2026): от исследования рынка до архитектуры, API, базы данных, стека, финмодели и защиты.

**Продукт.** Веб-сервис для несетевых магазинов у дома со скоропортом (150–300+ SKU). Владелец загружает выгрузку продаж и остатков, получает приоритетный список рисков и редактируемый черновик заявки поставщику — с объяснением «почему столько», учётом фасовки и минимальной суммы заказа. Решение остаётся за человеком. Экспорт: Excel и текст в мессенджер.

**Роль в этом репозитории.** Кулев Юрий Антонович — Tech Lead / Systems Analyst (Этап 2: архитектура, API, схема БД, стек, техблок One Page).

Команда: Иванов Даниил Сергеевич (Product), Алешков Арсений Андреевич (Research), Кулев Юрий Антонович (Tech), Сартаков Артём Олегович (Business).

---

## Для резюме (можно вставить)

**Tech Lead, B2B-кейс «Полка.AI»** — расчёт закупки скоропорта для магазинов у дома. Команда 4 человека, полный цикл: рынок → MVP → архитектура → экономика → питч.

- Спроектировал архитектуру первой версии: сайт + сервер + фоновый расчёт (отклонены микросервисы и serverless).
- Описал REST API и схему БД под сценарий «загрузка → проверка остатков → черновик заявки → Excel/мессенджер»; данные магазинов изолированы, личные данные из файлов отбрасываются.
- Сравнил стеки по 6 критериям и выбрал TypeScript (React + Node/Fastify + PostgreSQL); нейросеть в MVP не используется — количества считает программа по правилам.
- Зафиксировал продуктово-технические решения MVP (товар в пути, trial 30 дней, 1–2 формата выгрузки) и статьи затрат для финмодели (~14 тыс. ₽/мес облако, 0 ₽ на LLM).

**Стек (MVP):** React, TypeScript, Node.js, Fastify, PostgreSQL, S3-совместимое хранилище (РФ).

---

## English (LinkedIn / CV)

**Tech Lead — Polka.AI** (team B2B case, ITMO × Yandex Practicum). Replenishment assistant for independent convenience stores: upload sales/stock files, get an explainable order draft (Excel / messenger), human-in-the-loop.

Designed a modular monolith + background worker, REST API and PostgreSQL model for the cutoff-order flow; chose TypeScript full-stack; kept LLM out of MVP so quantities stay rule-based and cheap.

---

## Что внутри репозитория

| Папка | Содержание |
| --- | --- |
| [docs/from-drive/](docs/from-drive/) | **Актуальный снимок Google Drive** (Этапы 1–3, логи промптов, HTML-питч) |
| [docs/stage2/](docs/stage2/) | Короткие техматериалы Tech Lead |
| [docs/stage3/](docs/stage3/) | Питч, финмодель, GTM, скрипт выступления |
| [docs/final-archive/](docs/final-archive/) | Черновик комплекта сдачи |

Презентация команды: [docs/from-drive/root/Polka_AI_Presentation_Final.html](docs/from-drive/root/Polka_AI_Presentation_Final.html)

Исходная папка проекта: [Google Drive](https://drive.google.com/drive/folders/12E-kdnh2QqfbhchTtgZKFxyc-QgsXD4J)
