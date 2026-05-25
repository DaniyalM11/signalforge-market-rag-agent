# SignalForge — Local-LLM Market Signal RAG Agent

SignalForge ingests real-time market data via Kafka, enriches it with a retrieval-augmented generation (RAG) pipeline backed by Qdrant, and surfaces actionable trade signals through a FastAPI service — all running against a local LLM so no data leaves your machine.

## Architecture

```
Market feeds → Kafka → Feature engineering → Qdrant (vector store)
                                 ↓
                         LangGraph agent ←→ Postgres (state/signals)
                                 ↓
                           FastAPI (REST)
```

## Stack

| Layer | Technology |
|---|---|
| Message bus | Apache Kafka (KRaft) |
| Vector store | Qdrant |
| Relational DB | PostgreSQL 16 |
| Agent framework | LangGraph |
| API | FastAPI + Uvicorn |
| Local LLM | Ollama (bring your own) |
| Runtime | Python 3.12 |

## Quick Start

```bash
cp .env.example .env          # fill in any overrides
make up                       # start all infrastructure
make logs                     # tail logs
make down                     # stop everything
```

## Development

```bash
make install     # install Python deps (uv)
make test        # run pytest
make lint        # ruff + mypy
```

## Project Layout

```
signalforge-market-rag-agent/
├── app/                # Python package (agent, api, ingestion)
├── db/                 # SQL migrations / init scripts
├── docs/               # Design docs
├── examples/           # Sample payloads
├── docker-compose.yml
├── Makefile
└── pyproject.toml
```

## Prerequisites

- Docker ≥ 24 with Compose V2
- Python 3.12 (for local dev)
- [uv](https://github.com/astral-sh/uv) (`pip install uv`)
- Ollama running locally with a model pulled (e.g. `ollama pull mistral`)
