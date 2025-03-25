# **IRIS Systems Recruitment - Task 7**

## **Task Description**
Use Docker Compose to bring up all containers together, instead of manually running `docker run` commands for each service.

## **Steps Taken**

### **1️⃣ Creating the `docker-compose.yml` File**
Defined all services (**MySQL, Rails App, and Nginx**) in `docker-compose.yml`:

```yaml
version: "3.8"

services:
  mysql-db:
    image: mysql:latest
    container_name: mysql-db
    restart: unless-stopped
    networks:
      - my_app_network
    environment:
      MYSQL_ROOT_PASSWORD: student
      MYSQL_DATABASE: rails_app_db
      MYSQL_USER: jyoti
      MYSQL_PASSWORD: jyoti
    volumes:
      - mysql_data:/var/lib/mysql

  rails-app:
    build: .
    deploy:
      replicas: 3  # Runs 3 instances of the Rails app
    restart: unless-stopped
    networks:
      - my_app_network
    environment:
      DATABASE_HOST: mysql-db
      DATABASE_USER: jyoti
      DATABASE_PASSWORD: jyoti
    depends_on:
      - mysql-db

  nginx:
    image: nginx:latest
    container_name: nginx_proxy
    restart: unless-stopped
    networks:
      - my_app_network
    ports:
      - "80:80"
    volumes:
      - ~/iris-system-rec/nginx-config/nginx.conf:/etc/nginx/nginx.conf:ro
    depends_on:
      - rails-app

volumes:
  mysql_data:

networks:
  my_app_network:
    driver: bridge
```

### **2️⃣ Running the Setup with Docker Compose**

Build the rails app
```
docker build -t my-rails-app .
```

Started all services together using:
```sh
docker compose up -d --build
```
✅ This command:
- **Builds the Rails app image** (if not already built).
- **Starts MySQL, Rails, and Nginx** services in detached mode.
- **Ensures dependencies are handled** (MySQL starts before Rails, Rails starts before Nginx).

Change containers name in nginx.conf after checking with `docker ps`

Restart the containers
```
docker compose down
docker compose up -d --build
```

Complete data migration
```
 docker compose exec rails-app rails db:migrate
```

### **3️⃣ Verifying That Everything Works**

#### ✅ **Checking Running Containers**
Check for running containers:
```sh
docker ps
```

#### ✅ **Testing the Application**
- **Visit Rails App on Port 80 via nginx**: `http://localhost:80`

## **Conclusion**
Docker Compose was successfully used to:
- **Automatically manage service dependencies** (MySQL → Rails → Nginx).
- **Run multiple Rails replicas for load balancing.**
- **Make the deployment process simpler and more efficient.**

