# AWS DevOps Starter Project

Ye ek starter template hai jisse tum seekh sakte ho: **Node.js app → Docker → GitHub Actions → AWS EC2** ka pura automated pipeline.

## Local pe test karna

```bash
npm install
npm start
# Browser mein kholo: http://localhost:3000
```

## Docker se local test

```bash
docker build -t aws-devops-starter .
docker run -p 3000:3000 aws-devops-starter
```

## AWS EC2 par pehli baar manual setup (one-time)

1. EC2 instance launch karo (Ubuntu, t2.micro, security group mein port 22, 80 allow karo)
2. SSH karke Docker install karo:
   ```bash
   sudo apt update
   sudo apt install docker.io -y
   sudo systemctl enable docker
   sudo systemctl start docker
   sudo usermod -aG docker $USER
   ```
3. Logout/login karo taaki docker group apply ho jaye

## GitHub Secrets Setup (automation ke liye zaroori)

Apne GitHub repo mein jao: **Settings → Secrets and variables → Actions → New repository secret**

In secrets ko add karo:

| Secret Name          | Value kya dalna hai                                    |
|-----------------------|--------------------------------------------------------|
| `DOCKERHUB_USERNAME`  | Tumhara Docker Hub username                            |
| `DOCKERHUB_TOKEN`     | Docker Hub → Account Settings → Security → New Access Token |
| `EC2_HOST`            | EC2 instance ka Public IP address                      |
| `EC2_USERNAME`        | Ubuntu instance ke liye: `ubuntu`                       |
| `EC2_SSH_KEY`         | Tumhari `.pem` file ka poora content (private key)      |

## Kaise use karo

1. Is project ko apne GitHub repo mein push karo:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin <tumhare-repo-ka-url>
   git branch -M main
   git push -u origin main
   ```
2. Upar wale secrets add karo
3. Ab jab bhi tum `main` branch pe push karoge, GitHub Actions automatically:
   - Docker image build karega
   - Docker Hub par push karega
   - EC2 par SSH karke naya container run karega
4. Actions tab mein jaake progress dekh sakte ho (green tick = success)

## Verify karna

Deploy hone ke baad browser mein kholo:
```
http://<tumhara-ec2-public-ip>
```
