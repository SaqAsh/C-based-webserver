# Use Alpine Linux for a small, secure base image
FROM alpine:latest

# Install build dependencies
RUN apk add --no-cache gcc musl-dev

# Set working directory
WORKDIR /app

# Copy source files
COPY src/ ./src/
COPY include/ ./include/

# Copy frontend files to the root directory for easier access
COPY src/frontend/ ./frontend/

# Compile the webserver
RUN gcc -Wall -Wextra -O2 -std=c11 src/main.c -o webserver

# Create a non-root user for security
RUN adduser -D -s /bin/sh webserver

# Change ownership of the webserver binary
RUN chown webserver:webserver webserver

# Switch to non-root user
USER webserver

# Expose port 8080
EXPOSE 8080

# Run the webserver
CMD ["./webserver"]