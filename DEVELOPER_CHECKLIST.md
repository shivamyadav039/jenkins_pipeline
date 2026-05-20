# Developer Checklist

Use this checklist to set up and verify your Jenkins + SonarQube environment.

## ✅ Pre-Flight Check

- [ ] Docker Desktop installed and running
- [ ] Docker Compose available (`docker-compose --version`)
- [ ] Ports 8080, 9000, 5432 are available
- [ ] At least 4GB RAM available for Docker
- [ ] Git installed (optional, for version control)

## 🚀 Initial Setup

### Start Services
- [ ] Run `docker-compose up -d`
- [ ] Wait 60 seconds for services to initialize
- [ ] Verify containers are running: `docker-compose ps`

### Verify Jenkins
- [ ] Open http://localhost:8080 in browser
- [ ] Login with `admin:admin123`
- [ ] See Jenkins dashboard
- [ ] Change admin password immediately

### Verify SonarQube
- [ ] Open http://localhost:9000 in browser
- [ ] See SonarQube login page
- [ ] Change admin password immediately
- [ ] Create a new project

### Verify PostgreSQL
- [ ] Check logs: `docker-compose logs postgres`
- [ ] Should see "database system is ready to accept connections"

## 🔧 Jenkins Configuration

- [ ] Manage Jenkins → Manage Plugins
  - [ ] Look for suggested plugins
  - [ ] Install any recommended plugins
  - [ ] Search for "SonarQube Scanner" plugin
  - [ ] Install SonarQube Scanner plugin

- [ ] Manage Jenkins → Manage Credentials
  - [ ] Add new credential type "Secret text"
  - [ ] Paste SonarQube token (from SonarQube)
  - [ ] Give it a meaningful ID like "sonarqube-token"

- [ ] Manage Jenkins → Configure System
  - [ ] Find "SonarQube servers" section
  - [ ] Click "Add SonarQube"
  - [ ] Set Name: `SonarQube`
  - [ ] Set Server URL: `http://sonarqube:9000`
  - [ ] Set Server authentication token: (select your token)
  - [ ] Click "Save"

## 🔐 SonarQube Configuration

- [ ] Log in to SonarQube (http://localhost:9000)
- [ ] Go to User Profile (top right) → My Account
  - [ ] Change password immediately
  - [ ] Go to Security tab
  - [ ] Generate new token
  - [ ] Copy token (you'll need it for Jenkins)

- [ ] Create a new project
  - [ ] Click "Create project"
  - [ ] Set project key (e.g., "my-app")
  - [ ] Click "Create"

- [ ] Get project token
  - [ ] In the project, go to Administration → Security
  - [ ] Generate project token
  - [ ] This is for your build pipeline

## 📝 Pipeline Setup

- [ ] Update your Jenkinsfile with:
  - [ ] Your actual build commands
  - [ ] Correct project key for SonarQube
  - [ ] Deployment steps (if needed)

Example for Maven project:
```groovy
stage('Build') {
    steps {
        sh 'mvn clean package'
    }
}

stage('SonarQube Analysis') {
    steps {
        withSonarQubeEnv('SonarQube') {
            sh 'mvn sonar:sonar -Dsonar.projectKey=my-app'
        }
    }
}
```

Example for Node.js project:
```groovy
stage('Build') {
    steps {
        sh 'npm install && npm run build'
    }
}

stage('SonarQube Analysis') {
    steps {
        withSonarQubeEnv('SonarQube') {
            sh 'npx sonar-scanner -Dsonar.projectKey=my-app'
        }
    }
}
```

## 🔗 Create Your First Job

- [ ] Click "Create a job" in Jenkins
- [ ] Enter job name (e.g., "my-pipeline")
- [ ] Select "Pipeline"
- [ ] Click "OK"

### Pipeline Configuration
- [ ] Under "Pipeline" section:
  - [ ] Select "Pipeline script from SCM"
  - [ ] Select "Git" as SCM
  - [ ] Enter repository URL
  - [ ] Select credentials (if private repo)
  - [ ] Set branch to build (e.g., */main)
  - [ ] Set script path to "Jenkinsfile"

OR use inline pipeline:
- [ ] Select "Pipeline script"
- [ ] Paste your Jenkinsfile content

- [ ] Click "Save"
- [ ] Click "Build Now" to test

## 📊 Monitor Your Pipeline

- [ ] View build logs: Click build number → "Console Output"
- [ ] Check SonarQube results: http://localhost:9000
- [ ] View quality gates: In your project → Quality Gates
- [ ] Enable email notifications (optional)

## 🔍 Troubleshooting

### If services won't start:
- [ ] Run `docker-compose logs` to see errors
- [ ] Run `docker-compose down -v` then `docker-compose up -d`
- [ ] Check Docker Desktop has enough memory

### If Jenkins is slow:
- [ ] Check container logs: `docker-compose logs jenkins`
- [ ] Increase Docker memory allocation
- [ ] Restart Jenkins: `docker-compose restart jenkins`

### If SonarQube won't start:
- [ ] Check PostgreSQL is running: `docker-compose ps`
- [ ] Check logs: `docker-compose logs sonarqube`
- [ ] Wait 2+ minutes for initialization
- [ ] Check database: `docker-compose logs postgres`

### If SonarQube shows "database is not accessible":
- [ ] Wait another minute
- [ ] Restart SonarQube: `docker-compose restart sonarqube`
- [ ] Check PostgreSQL health: `docker-compose ps`

## 📚 Documentation References

- [ ] Read `QUICKSTART.md` - 5-minute setup guide
- [ ] Read `README.md` - Full documentation
- [ ] Check `Jenkinsfile` - Sample pipeline structure
- [ ] Review `docker-compose.yml` - Service configuration

## 🎯 Testing Your Setup

### Test Jenkins Health
```bash
curl http://localhost:8080
```
Expected: HTTP 403 (Jenkins requires authentication)

### Test SonarQube Health
```bash
curl http://localhost:9000/api/system/health
```
Expected: HTTP 200 with status info

### Test Pipeline
- [ ] Create a simple test build
- [ ] Verify build completes
- [ ] Check SonarQube for analysis results

## 🚢 Ready to Deploy?

- [ ] All services running and healthy
- [ ] Jenkins and SonarQube accessible
- [ ] First build successful
- [ ] SonarQube analysis working
- [ ] Quality gates configured
- [ ] Notifications enabled (optional)

---

**Date Completed:** _______________

**Completed By:** _______________

**Notes:** _______________________________________________

---

Congratulations! 🎉 Your Jenkins + SonarQube setup is ready!
