# new-fastapi

Scaffold a new FastAPI microservice project.

## Usage
`/new-fastapi <project-name>`

## Structure to create

```
<project-name>/
├── app/
│   ├── __init__.py
│   ├── main.py          # FastAPI app + lifespan
│   ├── config.py        # pydantic-settings BaseSettings
│   ├── routers/
│   │   └── __init__.py
│   ├── models/
│   │   └── __init__.py
│   ├── schemas/
│   │   └── __init__.py
│   └── dependencies.py
├── tests/
│   ├── __init__.py
│   └── test_main.py
├── .env.example
├── pyproject.toml
└── README.md
```

## Tech stack
- FastAPI + uvicorn + granian
- pydantic-settings for config
- sqlalchemy[asyncio] + alembic for DB
- pytest + pytest-asyncio for tests
- structlog for logging
- Dockerfile with multi-stage build

## After scaffold
- `conda activate backend`
- `pip install -e ".[dev]"`
- `uvicorn app.main:app --reload`
