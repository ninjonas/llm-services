# LLM Services - Local Development Playground

> ⚠️ **Note**: This is a local development environment for learning and experimenting with LLMs. It is **NOT** intended for production use.

## Summary

This project provides a Docker-based boilerplate setup for learning about Large Language Models (LLMs) and building AI workflows. It combines several powerful tools:

- **Ollama** - Running on your host machine for optimal performance
- **Open WebUI** - A user-friendly web interface for interacting with LLMs
- **n8n** - A workflow automation platform for building LLM-powered workflows
- **PostgreSQL** - Database backend for Open WebUI and n8n
- **pgAdmin** (optional) - Database management interface

All services are configured to work together seamlessly, allowing you to experiment with LLMs, create automated workflows, and learn about AI integration patterns.

## Prerequisites

Before getting started, ensure you have the following installed:

### 1. Docker Desktop
Docker is required to run all the containerized services.

**Install via Homebrew:**
```bash
brew install --cask docker
```

After installation, launch Docker Desktop from your Applications folder and ensure it's running.

**Verify installation:**
```bash
docker --version
docker-compose --version
```

### 2. Ollama
Ollama runs on your host machine (not in Docker) for better performance and GPU access.

**Install via Homebrew:**
```bash
brew install ollama
```

**Start Ollama service:**
```bash
ollama serve
```

The Ollama service will run on `http://localhost:11434` and needs to be running before starting the containers.

**Pull some models to get started:**
```bash
# Lightweight model for testing
ollama pull llama3.2

# More capable models
ollama pull llama3.1
ollama pull mistral
```

**List available models:**
```bash
ollama list
```

## Setup

### 1. Clone and Configure

Clone this repository (or download it) and navigate to the project directory:
```bash
cd /path/to/llm-services
```

### 2. Create Environment File

Create a `.env` file in the project root with the following configuration:

```bash
POSTGRES_USER=postgres
POSTGRES_PASSWORD=password
OLLAMA_HOST=host.docker.internal
OPENWEBUI_PORT=80
N8N_PORT=81
PGADMIN_PORT=5050
```

**Environment Variables Explained:**
- `POSTGRES_USER` / `POSTGRES_PASSWORD` - Database credentials for PostgreSQL
- `OLLAMA_HOST` - Connection URL to Ollama running on your host machine
- `OPENWEBUI_PORT` - Port for Open WebUI interface (default: 80)
- `N8N_PORT` - Port for n8n workflow interface (default: 81)
- `PGADMIN_PORT` - Port for pgAdmin database manager (default: 5050)

> 💡 **Tip**: You can customize the ports if they conflict with other services on your machine.

### 3. Initialize Data Directories

The mounted volumes will be created automatically when you start the containers:
- `./mnt/postgres/data` - PostgreSQL data
- `./mnt/n8n` - n8n configuration and workflows

## Starting the Services

### Start Main Services

Ensure Ollama is running on your host, then start the Docker services:

```bash
# Start Ollama first (in a separate terminal)
ollama serve

# Start all main services
docker-compose up -d
```

The services will start in the following order:
1. **PostgreSQL** - Database starts first
2. **Open WebUI** - Starts after PostgreSQL is healthy
3. **n8n** - Starts after Open WebUI is healthy

### Monitor Startup Progress

Watch the logs to ensure everything starts correctly:
```bash
docker-compose logs -f
```

Press `Ctrl+C` to stop following logs (services will continue running).

## Accessing the Services

Once all services are running and healthy:

| Service | URL | Description |
|---------|-----|-------------|
| **Open WebUI** | http://localhost:80 | Chat interface for interacting with LLMs |
| **n8n** | http://localhost:81 | Workflow automation platform |
| **PostgreSQL** | `localhost:5432` | Database (use credentials from `.env`) |

### First Time Setup

**Open WebUI:**
1. Navigate to http://localhost:80
2. Create an admin account on first visit
3. Select models from Ollama to use in the interface

**n8n:**
1. Navigate to http://localhost:81
2. Create an owner account on first visit
3. Start building AI-powered workflows

## Optional: pgAdmin (Database Management)

pgAdmin is configured but not started by default. Use it when you need to inspect or manage the PostgreSQL databases.

### Start pgAdmin

```bash
# Start pgAdmin in foreground
docker-compose --profile manual up pgadmin

# Start pgAdmin in background (headless)
docker-compose --profile manual up -d pgadmin
```

### Access pgAdmin

Navigate to http://localhost:5050

- **Default Email**: `admin@admin.com` (or value from `PGADMIN_EMAIL`)
- **Default Password**: `admin` (or value from `PGADMIN_PASSWORD`)

The PostgreSQL server connection is pre-configured and will appear in the sidebar.

### Stop pgAdmin

```bash
docker-compose stop pgadmin
```

## Managing the Stack

### Stop All Services
```bash
docker-compose down
```

### Restart a Specific Service
```bash
docker-compose restart openwebui
docker-compose restart n8n
```

### View Logs for a Specific Service
```bash
docker-compose logs -f openwebui
docker-compose logs -f n8n
```

### Rebuild After Configuration Changes
```bash
docker-compose down
docker-compose up -d --force-recreate
```
