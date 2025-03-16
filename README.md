# Setting Up Ubuntu Server VM and Installing Docker

## Steps

### 1. Create a Virtual Machine
1. Open **Oracle VirtualBox**.
2. Create a new virtual machine.
3. Attach the Ubuntu Server ISO and install the OS.

### 2. Enable SSH Access
To access the VM from Windows terminal:
1. In VirtualBox, go to **Settings > Network > Advanced > Port Forwarding**.
2. Add a new rule:
   - **Protocol:** TCP
   - **Host Port:** 22
   - **Guest Port:** 22
3. Connect to the VM using SSH:
   ```bash
   ssh 'username'@localhost
   ```

### 3. Update and Install Dependencies
```bash
sudo apt-get update && sudo apt-get upgrade -y
sudo apt-get install ca-certificates curl
```

### 4. Install Docker
1. Followed documentation of docker website.
   ```bash
    # Add Docker's official GPG key:
    sudo apt-get update
    sudo apt-get install ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc

    # Add the repository to Apt sources:
    echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
    sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update
   ```
   ```bash
   sudo apt-get update
   sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
   ```

### 5. Verify Docker Installation
```bash
docker --version
```
To check if Docker is running:
```bash
sudo systemctl status docker
```



## Task Completed
Ubuntu Server is now set up with Docker installed and accessible via SSH
