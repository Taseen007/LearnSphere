# Setup Guide — LearnSphere (Initial Scaffold)

This guide explains the minimal steps to get the LearnSphere scaffold built locally.

Prerequisites
- Java 17+ and Maven 3.8+
- Node.js 18+ and npm
- Docker & Docker Compose (optional, for running everything in containers)
- Git

Windows (PowerShell) quick run

1. From repository root, run the setup script:

```powershell
.\setup.ps1
```

What `setup.ps1` does (safe defaults)
- Performs quick environment checks (Java, Maven, Node)
- Builds the backend module (if Maven available) with `mvn -B -DskipTests package`
- Runs `npm install` in the frontend skeleton (if present)

Manual build steps

Backend (from repo root):

```powershell
cd backend\learnsphere-platform
mvn -B -DskipTests package
```

Frontend (from repo root):

```powershell
cd frontend\learnsphere-web
npm install
npm run dev # for Vite-based dev server (if scaffolded)
```

Docker (optional)

If a `docker-compose.yml` is present in `infrastructure/docker`, bring up services with:

```powershell
cd infrastructure\docker
docker-compose up -d --build
```

Troubleshooting
- If Java/Maven/Node not found, install the missing runtime and re-run the script.
- For permission issues on Windows, run PowerShell as Administrator where required.

Next steps for me
- Create the backend `pom.xml`, a minimal Spring Boot application class, `application.yml`, and `Dockerfile`.
- Create the frontend skeleton files (Vite + React minimal setup).
