FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive

# Install NGINX
RUN apt-get update && \
    apt-get install -y nginx && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Remove Ubuntu's default NGINX site config so mysite.conf takes effect
RUN rm -f /etc/nginx/sites-enabled/default /etc/nginx/sites-available/default

# Copy index.html and mysite.conf into the image
COPY index.html /var/www/mysite/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

# Expose port 80
EXPOSE 80

# Run NGINX service in the foreground as container Entrypoint
ENTRYPOINT ["nginx", "-g", "daemon off;"]
