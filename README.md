# Terraform for Deployment

This repository provides a simple deployment setup for a MySQL-backed hotel bookings service, combining:
- local database orchestration with Docker Compose
- SQL initialization and seed data
- backup and restore scripts
- Terraform infrastructure modules for development and production environments
w
## Project Overview

The repository is organized into three main areas:
- Database setup: SQL schema, seed data, and containerized MySQL
- Infrastructure as Code: Terraform modules and environment-specific configuration
- Operational scripts: backup and restore helpers for the local database

## Repository Structure

```text
.
├── Docker-compose.yml
├── init.sql
├── database/
│   ├── backups/
│   ├── indexes/
│   │   └── indexes.sql
│   ├── migrations/
│   │   └── 001_create_tables.sql
│   ├── restore/
│   └── seeds/
│       └── seed.sql
├── infra/
│   ├── envs/
│   │   ├── dev/
│   │   └── prod/
│   └── modules/
│       ├── ecs/
│       ├── network/
│       └── rds/
├── scripts/
│   ├── backup.sh
│   └── restore.sh
└── README.md
```

## Prerequisites

Before using this repository, ensure you have:
- Docker and Docker Compose installed
- Terraform installed if you plan to work with the infrastructure templates
- A terminal with access to Docker commands

## Local Database Setup

The MySQL service is defined in the Docker Compose file and will initialize the database from [init.sql](init.sql).

### Start the database

```bash
docker compose up -d
```

### Verify the container is running

```bash
docker ps
```

### Connect to MySQL

```bash
docker exec -it hotel_mysql_container mysql -u root -p
```

When prompted, use the password defined in the Compose file:
- root password: `rootpassword`

## Database Initialization

The initial schema is created by [init.sql](init.sql).

Seed data is available in [database/seeds/seed.sql](database/seeds/seed.sql) and can be loaded with:

```bash
docker exec -i hotel_mysql_container mysql -u root -p hotel_bookings_db < database/seeds/seed.sql
```

## Backup and Restore

### Backup the database

Run:

```bash
bash scripts/backup.sh
```

This creates a SQL dump in the database backups directory.

### Restore the database

Run:

```bash
bash scripts/restore.sh
```

This resets the local database environment and restores the latest backup.

## Terraform Infrastructure

The infrastructure code is stored under [infra](infra) and is organized by environment and reusable modules.

Typical Terraform usage:

```bash
cd infra/envs/dev
terraform init
terraform plan
terraform apply
```

## Notes

- The local database name is `hotel_bookings_db`
- The MySQL container name is `hotel_mysql_container`
- The seed data script is intended for local development and testing

## Next Steps

You can extend this project by:
- adding more database migrations
- expanding the seed dataset
- wiring the Terraform modules to your cloud account
- connecting the database to an application service
