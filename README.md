# Jenkins Pipeline with Docker Compose

A complete setup for running Jenkins with SonarQube integration using Docker Compose.

## 📋 Project Structure

```
jenkins_pipeline/
├── docker-compose.yml    # Docker Compose configuration with Jenkins and SonarQube
├── Jenkinsfile          # Jenkins pipeline definition
├── README.md            # This file
└── .gitignore           # Git ignore file
```

## 🚀 Services Included

### 1. **Jenkins** (Port 8080)
- Jenkins LTS (Long Term Support) image
- Admin credentials: `admin:admin123`
- Mounted Docker socket for Docker-in-Docker support
- Persistent volume for Jenkins home

### 2. **SonarQube** (Port 9000)
- SonarQube latest version for code quality analysis
- Default credentials: `admin:admin`
- PostgreSQL backend database

### 3. **PostgreSQL** (Port 5432)
- Database backend for SonarQube
- Automatic creation of sonarqube database

## 📦 Prerequisites

- Docker ([Download](https://www.docker.com/products/docker-desktop))
- Docker Compose (usually included with Docker Desktop)
- Git (optional, for version control)

## 🔧 Installation & Setup

### Step 1: Clone or Navigate to the Project

```bash
cd /Users/shivamyadav/jenkins_pipeline
```

### Step 2: Start Services

Start all services with Docker Compose:

```bash
docker-compose up -d
```

This will:
- Download required Docker images
- Create and start all containers
- Set up volumes for persistent data
- Create a custom bridge network

### Step 3: Wait for Services to Start

Services may take 30-60 seconds to fully initialize. Check the status:

```bash
docker-compose logs -f
```

Check individual service health:

```bash
# Jenkins
curl http://localhost:8080

# SonarQube
curl http://localhost:9000
```

### Step 4: Access Services

#### Jenkins
- **URL:** http://localhost:8080
- **Username:** `admin`
- **Password:** `admin123`

#### SonarQube
- **URL:** http://localhost:9000
- **Username:** `admin`
- **Password:** `admin` (default, change on first login)

## 🔄 Common Commands

### View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f jenkins
docker-compose logs -f sonarqube
docker-compose logs -f postgres
```

### Stop Services
```bash
docker-compose down
```

### Stop and Remove All Data (Clean Reset)
```bash
docker-compose down -v
```

### Restart Services
```bash
docker-compose restart
```

### View Running Containers
```bash
docker-compose ps
```

### Execute Commands in Container
```bash
# Access Jenkins container
docker-compose exec jenkins bash

# Access SonarQube container
docker-compose exec sonarqube bash

# Access PostgreSQL
docker-compose exec postgres psql -U sonarqube -d sonarqube
```

## 🔐 Security Recommendations

⚠️ **Important:** The credentials in this setup are for development/testing only!

For production use:
1. Change default passwords in `docker-compose.yml`
2. Use environment variables or `.env` files
3. Enable HTTPS/TLS
4. Use Docker secrets for sensitive data
5. Implement proper access controls

## 📝 Jenkins Pipeline Configuration

The included `Jenkinsfile` contains:
- **Checkout Stage:** Clone your repository
- **Build Stage:** Compile/build your application
- **SonarQube Analysis:** Run code quality analysis
- **Quality Gate:** Check SonarQube quality gates
- **Deploy Stage:** Deploy your application

### Customize Your Pipeline

Edit the `Jenkinsfile` to:
- Add your build commands (Maven, Gradle, npm, etc.)
- Configure SonarQube parameters
- Add deployment steps
- Include testing and artifact management

## 🔗 Jenkins-SonarQube Integration

### Configure SonarQube Server in Jenkins

1. Go to Jenkins → Manage Jenkins → Configure System
2. Find "SonarQube servers" section
3. Click "Add SonarQube"
4. Set URL to: `http://sonarqube:9000`
5. Add authentication credentials

### Generate SonarQube Token

1. Log in to SonarQube (http://localhost:9000)
2. Go to User Profile → Security
3. Generate a new token
4. Add it to Jenkins credentials

## 📊 Using SonarQube

### First Time Setup

1. Log in with default credentials: `admin:admin`
2. Change password immediately
3. Create a project
4. Generate project token
5. Run analysis using sonar-scanner CLI

### Example SonarQube Scan Command

```bash
sonar-scanner \
  -Dsonar.projectKey=my-project \
  -Dsonar.sources=. \
  -Dsonar.host.url=http://localhost:9000 \
  -Dsonar.login=your-token-here
```

## 🐛 Troubleshooting

### Container fails to start
```bash
# Check logs
docker-compose logs
# Rebuild images
docker-compose up -d --build
```

### Port already in use
```bash
# Find process using the port
lsof -i :8080
lsof -i :9000

# Kill the process or change ports in docker-compose.yml
```

### Database connection errors
```bash
# Ensure postgres is healthy
docker-compose ps
# Check postgres logs
docker-compose logs postgres
```

### Jenkins not responding
```bash
# Restart Jenkins
docker-compose restart jenkins
```

### SonarQube shows "database is not accessible"
```bash
# Wait longer for postgres to initialize
# Check postgres logs
docker-compose logs postgres
# Restart all services
docker-compose down && docker-compose up -d
```

## 📚 Useful Resources

- [Jenkins Official Docs](https://www.jenkins.io/doc/)
- [SonarQube Documentation](https://docs.sonarqube.org/)
- [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)
- [Jenkinsfile Syntax](https://www.jenkins.io/doc/book/pipeline/jenkinsfile/)

## 📄 License

This project is open source and available under the MIT License.

## ✨ Tips

- Use `docker-compose.override.yml` to customize configuration locally without modifying the main file
- Mount your source code as a volume for development
- Use Jenkins Blue Ocean for better pipeline visualization
- Enable Jenkins email notifications for build status updates
- Set up webhooks from Git repositories to trigger builds automatically

---

**Happy Building! 🎉**
# jenkins_pipeline
