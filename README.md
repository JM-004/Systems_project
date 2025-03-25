# **IRIS Systems Recruitment - Task 6**

## **Task Description**
Enable persistence for the **database (MySQL) data** and **Nginx configuration files** so that they are available even when the containers go down.

## **Steps Taken**

### **1️⃣ Enabling Persistence for MySQL Database**

Created a **Docker volume** to persist MySQL data:
```sh
 docker volume create mysql_data
```
Started sql container with the following command
```
docker run --name mysql-db \
    --network my_app_network \
    -e MYSQL_ROOT_PASSWORD=student \
    -e MYSQL_DATABASE=rails_app_db \
    -e MYSQL_USER=jyoti \
    -e MYSQL_PASSWORD=jyoti \
    -v mysql_data:/var/lib/mysql \
    -d mysql:latest
```

### **2️⃣ Enabling Persistence for Nginx Configuration**
Use bind mount while starting nginx container
```
docker run -d --name nginx_proxy \
    --network my_app_network \
    -p 80:80 \
    -v ~/iris-system-rec/nginx-config/nginx.conf:/etc/nginx/nginx.conf:ro \
    nginx:latest
```

### **3️⃣ Verification**

#### ✅ **Checking MySQL Persistence**
1. Inserted test data into MySQL.
2. Stopped the sql container and removed it.
3. Ran it again with the same volume,
4. Data that i entered earlier still exists


![Screenshot 2025-03-23 193922](https://github.com/user-attachments/assets/5f6c87e3-39aa-4bf9-b8e6-8f141171b7f7)

#### ✅ **Checking Nginx Configuration Persistence**
1. Added an extra line to nginx.conf file to check persistence.
2. Stopped and removed the container.
3. Added a new nginx container using bind mount.
```
docker run -d --name nginx_proxy \
    --network my_app_network \
    -p 80:80 \
    -v ~/iris-system-rec/nginx-config/nginx.conf:/etc/nginx/nginx.conf:ro \
    nginx:latest
```
5. ran the following command to check nginx.conf

```
docker exec -it nginx_proxy cat /etc/nginx/nginx.conf
```
5. The extra line added is still there, proving nginx is persistent

![Screenshot 2025-03-23 194142](https://github.com/user-attachments/assets/4b993e92-14d7-4f81-8e25-2a987c8db33b)
![Screenshot 2025-03-23 194154](https://github.com/user-attachments/assets/178c737d-46f0-4b3f-af5b-ea7f60262c65)


## **Conclusion**
Persistence was successfully implemented for **MySQL database data** and **Nginx configuration files** using **Docker volumes and bind mounts**, ensuring that data is retained even when containers are stopped or removed.

