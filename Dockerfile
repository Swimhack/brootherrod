FROM nginx:alpine

# Copy the static website files
COPY . /usr/share/nginx/html/

# Remove unnecessary files
RUN rm -f /usr/share/nginx/html/Dockerfile /usr/share/nginx/html/fly.toml

# Expose port 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]


