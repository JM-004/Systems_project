# **Task 2: Dockerizing the Rails Application**

## **📌 Overview**
This task involves containerizing a **Ruby on Rails application** using Docker. The goal is to create a **Dockerfile**, build a **Docker image**, and run the Rails app inside a container while making it accessible from a browser.

---

## **⚙️ Setting Up the Dockerized Rails App**

### **1️⃣ Create a `Dockerfile`**
Create a file named `Dockerfile` in the project root with the following content:

```
FROM ruby:3.4.2

RUN apt-get update -qq && apt-get install -y \
    nodejs \
    libxml2-dev \
    libxslt-dev \
    sqlite3 \
    libsqlite3-dev \
    tzdata \
    git \
    build-essential

RUN gem install bundler:2.3.3

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN bundle _2.3.3_ install

COPY . .

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]

```

---

### **2️⃣ Create a `.dockerignore` File**
This prevents unnecessary files from being copied into the Docker image:

```
.git
.github
```  

---

### **3️⃣ Build the Docker Image**
Run the following command to build the image:
```bash
docker build -t myrailsapp .
```

---

### **4️⃣ Run the Container**
Start the Rails application container:
```bash
docker run -d -p 3000:3000 myrailsapp
```
This will start the Rails app inside Docker and expose it on port 3000 of VirtualMachine.

![Screenshot 2025-03-16 013211](https://github.com/user-attachments/assets/aa581e7b-65ba-43e6-9350-121a374829ef)


---

## **🌍 Accessing the Rails App from a Browser**

### **Using VirtualBox Port Forwarding (For NAT Network)**
![Screenshot 2025-03-16 014559](https://github.com/user-attachments/assets/7a2f2ad5-2e5b-499a-ac65-c48a2ae04d27)

   ```
   http://localhost:3000
   ```
![Screenshot 2025-03-16 014335](https://github.com/user-attachments/assets/729b1878-1039-4ac6-84e6-2297fa8aaef5)


---
### **🔹 Tasks completed:**
✅ Dockerized a Rails application  
✅ Built and ran a Rails container  
✅ Configured VirtualBox networking to access Rails from Windows  

