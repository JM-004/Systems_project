# 🚀 Task 3: Deploying Rails App with MySQL in Docker

## 📌 Overview
This document outlines the steps taken to **deploy a Rails application in a Docker container**, with a separate **MySQL database container**, ensuring **secure internal networking**.

---

## 📌 Steps Taken

### 1️⃣ Set Up Docker Network
Created a network to allow communication between the Rails app and MySQL:
```sh
docker network create my_app_network
```

---

### 2️⃣ Set Up MySQL in a Separate Docker Container
The MySQL database should **not be exposed to the host** and should be **accessible only within the Docker network**.

```sh
docker run --name mysql-db \
    --network my_app_network \
    -e MYSQL_ROOT_PASSWORD=student \
    -e MYSQL_DATABASE=rails_app_db \
    -e MYSQL_USER=jyoti \
    -e MYSQL_PASSWORD=jyoti \
    -d mysql:latest
```

---

### 3️⃣ Configure `database.yml` in Rails
Updated `config/database.yml` to match the MySQL container settings:

```yaml
default: &default
  adapter: mysql2
  encoding: utf8
  pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
  username: <%= ENV.fetch("DATABASE_USERNAME", "jyoti") %>
  password: <%= ENV.fetch("DATABASE_PASSWORD", "jyoti") %>
  host: <%= ENV.fetch("DATABASE_HOST", "mysql-db") %> 
  port: 3306
  database: <%= ENV.fetch("DATABASE_NAME", "rails_app_db") %>

development:
  <<: *default
```

---
### 4️⃣ Configure Gemfile 
Initially sqlite was mentioned, which i changed to mysql2
```yaml
gem "mysql2"
```
---
### 5️⃣ Add port in virtualBox
To access rails_app on host machine, i added port 8080 in virtualBox
![Screenshot 2025-03-17 201724](https://github.com/user-attachments/assets/87be9904-b23c-4742-aeb8-d29b83141c5b)


---

### 6️⃣ Build and Run the Rails App Container
First, build the Docker image for the Rails app:
```sh
docker build -t my-rails-app .
```

Then, start the Rails container, ensuring it **connects to MySQL internally**:
```sh
docker run --name my-rails-container \
    --network my_app_network \
    -p 8080:3000 \
    -e DATABASE_USERNAME=jyoti \
    -e DATABASE_PASSWORD=jyoti \
    -e DATABASE_HOST=mysql-db \
    -e DATABASE_NAME=rails_app_db \
    -d my-rails-app
```


👉 **Running on host machine:**
- Open `http://localhost:8080` in the browser to check if the Rails app is working.
---
### 7️⃣ Ensuring DB is not exposed to host/external network
![Screenshot 2025-03-17 194354](https://github.com/user-attachments/assets/26aa0a0f-638e-4066-866b-cb473ddbb6d0)
Ports of mysql container indicate its not exposed to host/external network

---

### 8️⃣ Migrated the Database
![WhatsApp Image 2025-03-16 at 03 01 44_76139824](https://github.com/user-attachments/assets/4baa1971-a91e-424f-9370-f7edef559d6b)

Since Rails had pending migrations, we ran:
```sh
docker exec -it my-rails-container bin/rails db:migrate
```
---
### 9️⃣ Using MySQL
To access MySQL, run
```sh
docker exec -it mysql-db mysql -u jyoti -p
```
![Screenshot 2025-03-17 202217](https://github.com/user-attachments/assets/4bdd9526-8d7e-4678-bafe-c5f25f272582)

Created an account and posted an image to test database

![Screenshot 2025-03-17 194859](https://github.com/user-attachments/assets/348424de-4768-4782-bf0d-4632b8ed53f8)
![Screenshot 2025-03-17 202323](https://github.com/user-attachments/assets/4eb8dfd9-8e1a-428d-8a71-316500760627)

To leave mysql :
```sh
exit
```
---

