# **IRIS Systems Recruitment - Task 5**

## **Task Description**
Launch 2 more containers of rail application.All three containers should be able to connect to a single database container. Configure Nginx container to load balance incoming requests between the three containers.
.

## **Steps Taken**
### **1️⃣ Deploying Three Rails Application Containers**

Launched two more Rails app containers on the same network with the same image "my-rails-app":
```sh
docker run -d --name rails-app-2 --network my_app_network my-rails-app
docker run -d --name rails-app-3 --network my_app_network my-rails-app
```

### **2️⃣Configure Nginx container to load balance incoming requests between the three containers**

Edited `nginx.conf` to distribute traffic among the Rails app containers:
I have used ip hash method for load balancing.
```
events { }

http {
    upstream rails_app {
        ip_hash;
        server my-rails-container:3000;
        server rails-app-2:3000;
        server rails-app-3:3000;
    }

    server {
        listen 80;

        location / {
            proxy_pass http://rails_app;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
    }
}
```

### **3️⃣ Migrating data on the 2 new rail containers**


```
docker exec -it rails-app-2 rails db:migrate
docker exec -it rails-app-3 rails db:migrate

```

### **4️⃣ Verification**
- We can access the website on
```
localhost:80
```


## **Conclusion**
Task 5 was successfully completed with:
- **3 Rails containers** connected to a **single MySQL container**.
- **Nginx as a load balancer**.

