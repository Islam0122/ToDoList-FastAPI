
# ToDolistFASTAPi

Простой проект на **FastAPI** для управления задачами (ToDo List) с использованием **PostgreSQL** и **SQLAlchemy**.  
Проект поддерживает создание, получение, обновление и удаление задач.

---

## Структура проекта

```

.
├── Dockerfile
├── README.md
├── alembic/               # Миграции базы данных
├── alembic.ini
├── app/                   # Основной код приложения
│   ├── config.py          # Настройки проекта
│   ├── database.py        # Подключение к базе данных
│   ├── main.py            # FastAPI приложение
│   ├── models.py          # SQLAlchemy модели
│   ├── routers/tasks.py   # Роуты для задач
│   └── schemas.py         # Pydantic схемы
├── docker-compose.yml
└── requirements.txt

````

---

## Установка и запуск

1. Клонируем репозиторий:

```bash
git clone <repo-url>
cd ToDolistFASTAPi
````

2. Создаём и активируем виртуальное окружение:

```bash
python -m venv .venv
source .venv/bin/activate  # Mac/Linux
.venv\Scripts\activate     # Windows
```

3. Устанавливаем зависимости:

```bash
pip install -r requirements.txt
```

4. Настройка базы данных:
   В `app/config.py` нужно указать свой `DATABASE_URL` для PostgreSQL.

Пример:

```python
DATABASE_URL = "postgresql+asyncpg://user:password@localhost:5432/todolist_db"
```

5. Применяем миграции:

```bash
alembic upgrade head
```

6. Запускаем приложение:

```bash
uvicorn app.main:app --reload
```

Приложение будет доступно по адресу: `http://127.0.0.1:8000`.

---

## API Endpoints

### Задачи

| Метод  | Путь          | Описание              |
| ------ | ------------- | --------------------- |
| POST   | `/tasks/`     | Создать новую задачу  |
| GET    | `/tasks/`     | Получить список задач |
| GET    | `/tasks/{id}` | Получить задачу по ID |
| PUT    | `/tasks/{id}` | Обновить задачу       |
| DELETE | `/tasks/{id}` | Удалить задачу        |

### Пример запроса

Создание задачи:

```bash
POST /tasks/
Content-Type: application/json

{
    "title": "Купить продукты",
    "description": "Молоко, хлеб, яйца",
    "status": "created"
}
```

---

## Docker

Для запуска через Docker:

```bash
docker-compose up --build
```

---

## Зависимости

* FastAPI
* SQLAlchemy (async)
* asyncpg
* Alembic
* Pydantic
* Uvicorn

---
