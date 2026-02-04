#!/bin/bash

# Initialize local development environment using docker-compose
# This script starts all services with project name "local"

set -e

echo "Starting local development environment..."

docker compose -p local up -d

echo ""
echo "Services started successfully!"
echo ""
echo "Available services:"
echo "  - PostgreSQL: localhost:5432"
echo "  - Redis: localhost:6379"
echo "  - Mongo: localhost:27017"
echo "    Connection string: mongodb://localhost:27017/?replicaSet=rs0&directConnection=true"
echo "    Or simple: mongodb://localhost:27017"
echo "  - pgAdmin: http://localhost:5050"
echo "  - NATS: localhost:4222 (client), localhost:8222 (monitoring)"
echo "  - MinIO:"
echo "    API: http://localhost:9000"
echo "    Console: http://localhost:9001"
echo ""
echo "pgAdmin credentials:"
echo "  Email: admin@admin.com"
echo "  Password: admin"
echo ""
echo "MinIO credentials:"
echo "  Access Key: minioadmin"
echo "  Secret Key: minioadmin"
echo ""
echo "To view logs: docker compose -p local logs -f"
echo "To stop services: docker compose -p local down"
