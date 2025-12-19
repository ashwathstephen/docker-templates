# Multi-stage Dockerfile for Go applications
# Produces minimal scratch-based image

# Stage 1: Build
FROM golang:1.21-alpine AS builder

WORKDIR /app

# Install build dependencies
RUN apk add --no-cache git ca-certificates tzdata

# Copy go mod files first for layer caching
COPY go.mod go.sum ./
RUN go mod download && go mod verify

# Copy source code
COPY . .

# Build static binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build \
    -ldflags="-w -s -extldflags '-static'" \
    -o /app/main .

# Stage 2: Runtime (scratch)
FROM scratch AS runtime

# Copy CA certificates for HTTPS
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/

# Copy timezone data
COPY --from=builder /usr/share/zoneinfo /usr/share/zoneinfo

# Copy binary
COPY --from=builder /app/main /main

# Expose port
EXPOSE 8080

# Run application
ENTRYPOINT ["/main"]

# Alternative: Use distroless for debugging capability
# FROM gcr.io/distroless/static-debian12 AS runtime-debug
# COPY --from=builder /app/main /main
# EXPOSE 8080
# ENTRYPOINT ["/main"]

