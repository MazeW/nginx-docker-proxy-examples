# Docker Nginx Proxy Setup
Run containers behind an Nginx Reverse Proxy.

## Quick Start

1. Run the setup: `make init`
2. Edit `.env` with your domain and email
3. Start services: `make up`

## Commands

- `make help` - Show all available commands
- `make up` - Start all services
- `make down` - Stop all services
- `make logs` - View logs
- `make clean` - Remove everything

## Adding New Apps

1. Create a new folder in `apps/`
2. Add docker-compose.yml with VIRTUAL_HOST and LETSENCRYPT_HOST
3. Update COMPOSE_FILE in .env
4. Run `make restart`
