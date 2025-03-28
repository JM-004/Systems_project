# Task 8: Rate Limiting in Nginx

## Overview
This task focuses on implementing and testing rate limiting in Nginx to control the number of requests a client can make within a specified time frame. Rate limiting helps prevent abuse, DDoS attacks, and excessive load on the server.

## Configuration
To enable rate limiting, the following configuration is used in `nginx.conf`:

```nginx
http {
    limit_req_zone $binary_remote_addr zone=one:10m rate=5r/s;

    upstream rails_app {
        ip_hash;
        server iris-system-rec-rails-app-1:3000;
        server iris-system-rec-rails-app-2:3000;
        server iris-system-rec-rails-app-3:3000;
    }

    server {
        listen 80;
        server_name localhost;

        location /users/sign_in {
            limit_req zone=one burst=10 nodelay;
            
            proxy_pass http://rails_app;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }

        location / {
            proxy_pass http://rails_app;
        }
    }
}
```

### Explanation of Parameters
- `limit_req_zone $binary_remote_addr zone=one:10m rate=5r/s;`  
  Defines a shared memory zone `one` (10MB) to store request limits. Limits requests from each unique IP to **5 requests per second**.
- `limit_req zone=one burst=10 nodelay;`  
  Allows temporary bursts of up to **10** requests beyond the defined rate limit, but without delay.
- `proxy_pass http://rails_app;`  
  Forwards requests to the backend Rails application.

## Testing Rate Limiting
To verify the rate limiting configuration, use the following methods:

### 1. cURL Loop
```sh
for i in {1..50}; do curl -I http://localhost/users/sign_in; done
```
- Check for `HTTP/1.1 503 Service Temporarily Unavailable` in the output.




