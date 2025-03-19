# 🚀 Task 4: Nginx Reverse Proxy for Rails App

## 📌 Overview
This document outlines the steps taken to **Launch an Nginx container, and configure it as a reverse proxy to the rails application**.

---

## 📌 Steps Taken

### 1️⃣ Pulling the Nginx Docker Image:
```sh
docker pull nginx:latest
```

---

### 2️⃣ Creating an Nginx Configuration File
- Created a directory for Nginx configuration:

```sh
mkdir nginx-config
```

- Created nginx.conf file inside nginx-config
```
nano nginx-config/nginx.conf
```

- Added configuration:
```
events { }

http {
    upstream rails_app {
        server my-rails-container:3000; # Define the backend Rails server
    }

    server {
        listen 80;  # Listen for HTTP traffic on port 80

        location / {
            proxy_pass http://rails_app;  # Forward requests to the Rails container
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
    }
}

```

---

### 3️⃣ Running Nginx container
- Running it on my_app_network that i created during task 3
```
docker run -d --name nginx_proxy \
    --network my_app_network \
    -p 80:80 \
    -v ~/iris-system-rec/nginx-config/nginx.conf:/etc/nginx/nginx.conf:ro \
    nginx:latest

```

---
### 4️⃣ Starting Rails and MySQL container
```
docker start my-rails-container
docker start mysql-db
```
![Screenshot 2025-03-19 224537](https://github.com/user-attachments/assets/aa7925a1-c63c-478c-b862-bcba0092c6ab)

---
### 5️⃣ Testing the Setup
Rails app can now be accessed through
```
http://localhost:80
```
---
### 6️⃣ The website is up and running
---
![Screenshot 2025-03-19 224815](https://github.com/user-attachments/assets/7bdb7d04-45a6-4699-a52d-ebfbc8e806c7)

- Post that i created in a previous task can be seen here:

![Screenshot 2025-03-19 224826](https://github.com/user-attachments/assets/7cb8d883-7947-4c40-bfce-8562ee7a05ba)



