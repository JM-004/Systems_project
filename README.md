# 🚀 BONUS TASK 1 - GitHub Actions: Build and Push Docker Image

## 🛠️ Setup Instructions

### 1️⃣ Prerequisites
- A **Docker Hub account**.
- A GitHub repository where this workflow runs.

### 2️⃣ Set Up Secrets in GitHub
You need to add **secrets** in your GitHub repository:

1. Go to **Settings** → **Secrets and variables** → **Actions**.
2. Click **New repository secret** and add:
   - `DOCKER_USERNAME` → Your Docker Hub username.
   - `DOCKER_PASSWORD` → Your Docker Hub password or access token.

### 3️⃣ Workflow File (`.github/workflows/docker-build.yml`)
```yaml
name: Build and Push Docker Image

on:
  push:
    branches:
      - bonus-1  
  pull_request:
    branches:
      - bonus-1
  workflow_dispatch: 

jobs:
  build-and-push:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Login to Docker Hub
        run: echo "${{ secrets.DOCKER_PASSWORD }}" | docker login -u "${{ secrets.DOCKER_USERNAME }}" --password-stdin

      - name: Build Docker Image
        run: |
          docker build -t ${{ secrets.DOCKER_USERNAME }}/rails-app:latest .
      
      - name: Push Docker Image to Docker Hub
        run: |
          docker push ${{ secrets.DOCKER_USERNAME }}/rails-app:latest
```

## 🏃 Running the Workflow
### ✅ Automatically (On Code Push)
- Push changes to the `bonus-1` branch:

### ✅ Manually Trigger via GitHub Actions
1. Go to your **GitHub repo** → **Actions**.
2. Select **"Build and Push Docker Image"**.
3. Click **"Run workflow"**.
![Screenshot 2025-03-29 184923](https://github.com/user-attachments/assets/2784ed2a-b9f4-419e-b14e-10bc7158d2be)


## 🔍 Verifying the Image in Docker Hub and pulling it 
![Screenshot 2025-03-29 185048](https://github.com/user-attachments/assets/426590fc-5614-453f-b29a-32b6852e80db)

![Screenshot 2025-03-29 185857](https://github.com/user-attachments/assets/e2c4f93f-1ec9-4715-bc49-93ee37e2854c)


