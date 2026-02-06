*This project has been created as part of the 42 curriculum by srakotoa.*

# Inception

## Description

Inception is a system administration and DevOps project from the 42 curriculum.
Its goal is to introduce containerization using **Docker** by building a complete and secure web infrastructure from scratch.

The project consists of deploying a **WordPress website** using multiple Docker containers, orchestrated with **docker-compose**. Each service runs in its own container and communicates through a dedicated Docker network.

The infrastructure includes:
- **Nginx** as a reverse proxy with TLS (HTTPS)
- **WordPress** with PHP-FPM
- **MariaDB** as the database

All images are built from **custom Dockerfiles**, configured using environment variables, and data persistence is ensured via Docker volumes/bind mounts.

---

## Project Architecture

```
Nginx (HTTPS :443)
   │
   ▼
WordPress (PHP-FPM :9000)
   │
   ▼
MariaDB (:3306)
```

---

## Docker and Design Choices

### Virtual Machines vs Docker

| Virtual Machines | Docker |
|------------------|--------|
| Full OS | Shared kernel |
| Heavy | Lightweight |
| Slow startup | Fast startup |

### Secrets vs Environment Variables

Environment variables are used in this project for simplicity and educational purposes.
Docker secrets are more secure but unnecessary for this scope.

### Docker Network vs Host Network

A Docker bridge network is used to ensure isolation and safe inter-container communication.

### Docker Volumes vs Bind Mounts

Bind mounts are used to persist data in `~/data`, as required by the subject.

---

## Instructions

### Requirements
- Docker
- Docker Compose
- Make

### Run

```bash
make up
```

### Access

https://localhost

---

## Resources

- https://docs.docker.com
- https://docs.docker.com/compose/
- https://nginx.org/en/docs/
- https://wordpress.org/support/
- https://mariadb.com/kb/en/

### AI Usage

AI tools were used to help understand Docker concepts, compare design choices, and assist with debugging.
All implementation decisions and code were written and validated by the student.

---

## Author

**srakotoa** – 42 Student
