# Quick Start Guide

Get up and running with Jenkins and SonarQube in 5 minutes!

## ⚡ Super Quick Start

```bash
# 1. Navigate to project directory
cd /Users/shivamyadav/jenkins_pipeline

# 2. Start all services
docker-compose up -d

# 3. Wait 30-60 seconds for services to initialize

# 4. Access the services:
# Jenkins: http://localhost:8080 (admin:admin123)
# SonarQube: http://localhost:9000 (admin:admin)
```

## 🎯 Using the Management Script

The `manage.sh` script makes it easy to control your services:

```bash
# Run the interactive management script
./manage.sh
```

Then select from the menu:
- **Option 1:** Start services
- **Option 8:** Open Jenkins in browser
- **Option 9:** Open SonarQube in browser

## 📋 Initial Setup Checklist

### Jenkins Setup (after starting)

- [ ] Navigate to http://localhost:8080
- [ ] Log in with `admin:admin123`
- [ ] Change default password
- [ ] Install recommended plugins (wait for Jenkins to suggest)
- [ ] Create a new pipeline job
- [ ] Point it to this repository

### SonarQube Setup (after starting)

- [ ] Navigate to http://localhost:9000
- [ ] Log in with default credentials (see logs for details)
- [ ] Change admin password immediately
- [ ] Create a new project
- [ ] Generate a project token
- [ ] Configure Jenkins SonarQube server settings

### Jenkins-SonarQube Integration

1. **In Jenkins:**
   - Go to Manage Jenkins → Manage Credentials
   - Add SonarQube token as a "Secret text" credential
   - Go to Manage Jenkins → Configure System
   - Add SonarQube server: `http://sonarqube:9000`

2. **In Your Jenkinsfile:**
   ```groovy
   stage('SonarQube Analysis') {
       steps {
           withSonarQubeEnv('SonarQube') {
               sh 'sonar-scanner -Dsonar.projectKey=my-project ...'
           }
       }
   }
   ```

## 🔍 Verification Commands

```bash
# Check if containers are running
docker-compose ps

# Test Jenkins connectivity
curl http://localhost:8080

# Test SonarQube connectivity
curl http://localhost:9000/api/system/health

# View logs
docker-compose logs -f
```

## 🚨 Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| Services won't start | Run `docker-compose up -d --build` |
| Port 8080 already in use | Change Jenkins port in docker-compose.yml |
| Can't reach SonarQube | Wait 60+ seconds, then check `docker-compose logs` |
| Jenkins not responding | Run `docker-compose restart jenkins` |
| Memory issues | Increase Docker memory allocation |

## 📚 Next Steps

1. **Add Your Repository:** 
   - Fork this project or create your own Git repository
   - Add the webhook to trigger builds automatically

2. **Customize Jenkinsfile:**
   - Update build commands for your project
   - Add testing stages
   - Configure deployment steps

3. **Configure SonarQube:**
   - Import your project
   - Set quality gates
   - Configure notifications

4. **Enable Notifications:**
   - Email notifications
   - Slack integration
   - GitHub status checks

## 💡 Pro Tips

- Use `docker-compose.override.yml` for local customizations
- Mount your source code as a volume for development
- Use Jenkins Blue Ocean UI for better visualization
- Set up GitHub webhooks to trigger builds on push
- Configure email notifications for build failures
- Use SonarQube quality gates to block bad code

---

**Questions?** Check the main README.md for detailed documentation.
