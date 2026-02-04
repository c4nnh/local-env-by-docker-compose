# Local Development Environment

A Docker Compose setup for local development with PostgreSQL, Redis, MongoDB, pgAdmin, NATS, and MinIO.

## Prerequisites

- Docker Desktop (or Docker Engine + Docker Compose)
- Bash shell (macOS/Linux) or Git Bash (Windows)
- OpenSSL (for generating MongoDB keyfile)

## Quick Start

### 1. Make the script executable (first time only)

```bash
chmod +x init-env.sh
```

### 2. Run the initialization script

```bash
./init-env.sh
```

This will start all services in detached mode with the project name "local".

## Available Services

### PostgreSQL 17

- **Port**: `5432`
- **Username**: `postgres`
- **Password**: `postgres`
- **Database**: `agri_hub`
- **Connection**: `postgresql://postgres:postgres@localhost:5432/agri_hub`

### Redis 7

- **Port**: `6379`
- **Connection**: `redis://localhost:6379`
- **Features**: AOF (Append Only File) persistence enabled

### MongoDB 7

- **Port**: `27017`
- **Replica Set**: `rs0`
- **Connection String (with replica set)**: `mongodb://localhost:27017/?replicaSet=rs0&directConnection=true`
- **Connection String (simple)**: `mongodb://localhost:27017`
- **Note**: No authentication required for local development. Use `directConnection=true` when connecting from localhost to a single-node replica set.

### pgAdmin 8

- **URL**: http://localhost:5050
- **Email**: `admin@admin.com`
- **Password**: `admin`
- **Note**: PostgreSQL server is pre-configured in pgAdmin

### NATS

- **Client Port**: `4222`
- **Monitoring Port**: `8222`
- **Cluster Port**: `6222`
- **Features**: JetStream enabled
- **Connection**: `nats://localhost:4222`
- **Monitoring**: http://localhost:8222

### MinIO

- **API Endpoint**: http://localhost:9000
- **Console**: http://localhost:9001
- **Access Key**: `minioadmin`
- **Secret Key**: `minioadmin`
- **Note**: S3-compatible object storage

## Common Commands

### View service logs

```bash
docker compose -p local logs -f
```

### View logs for a specific service

```bash
docker compose -p local logs -f postgres
docker compose -p local logs -f redis
docker compose -p local logs -f mongo
docker compose -p local logs -f pgadmin
docker compose -p local logs -f nats
docker compose -p local logs -f minio
```

### Stop all services

```bash
docker compose -p local down
```

### Stop and remove volumes (⚠️ deletes all data)

```bash
docker compose -p local down -v
```

### Restart a specific service

```bash
docker compose -p local restart postgres
```

### Check service status

```bash
docker compose -p local ps
```

### Start services without the script

```bash
docker compose -p local up -d
```

### Stop services

```bash
docker compose -p local stop
```

### Start stopped services

```bash
docker compose -p local start
```

## Project Structure

```
.
├── docker-compose.yml    # Main Docker Compose configuration
├── init-env.sh          # Initialization script
├── pgadmin/
│   └── servers.json     # pgAdmin server configuration
└── README.md           # This file
```

## Troubleshooting

### Port already in use

If you get a port conflict error, check which process is using the port:

```bash
# macOS/Linux
lsof -i :5432

# Then stop the conflicting service or change the port in docker-compose.yml
```

### Services not starting

Check the logs to see what went wrong:

```bash
docker compose -p local logs
```

### MongoDB replica set not initialized

MongoDB replica set initialization happens automatically via healthcheck. If it fails, you can manually initialize:

```bash
docker exec -it mongo mongosh --eval "rs.initiate({_id:'rs0',members:[{_id:0,host:'mongo:27017'}]})"
```

### Reset everything

To completely reset the environment (⚠️ deletes all data):

```bash
docker compose -p local down -v
./init-env.sh
```

## Data Persistence

All service data is persisted in Docker volumes:

- `postgres-data`: PostgreSQL data
- `redis-data`: Redis data
- `mongo-data`: MongoDB data
- `mongo-config`: MongoDB configuration
- `pgadmin-data`: pgAdmin data
- `nats-data`: NATS data
- `minio-data`: MinIO data

Volumes persist even when containers are stopped. To remove volumes, use `docker compose -p local down -v`.

## Network

All services are connected to a bridge network named `local`. Services can communicate with each other using their service names:

- `postgres` (not `localhost` from within containers)
- `redis`
- `mongo`
- `pgadmin`
- `nats`
- `minio`
