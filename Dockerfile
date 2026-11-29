# Use lightweight Nginx image
FROM nginx:alpine

# Metadata
LABEL maintainer="Himanshu Thakur"
LABEL project="my-portfolio-website"
LABEL description="Portfolio website deployed via Jenkins CI/CD"

# Remove default Nginx page
RUN rm -rf /usr/share/nginx/html/*

# Copy only website files
COPY index.html /usr/share/nginx/html/

# Expose port
EXPOSE 80

# Healthcheck - Container zinda hai ya nahi, ye check karega
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
