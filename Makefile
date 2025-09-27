# Makefile for ToDo API backend

.PHONY: build run test clean install dev

# Build the application
build:
	go build -o bin/todo-api cmd/todo/main.go

# Run the application
run:
	go run cmd/todo/main.go

# Run in development mode with hot reload
dev:
	air

# Run tests
test:
	go test ./...

# Run tests with coverage
test-coverage:
	go test -coverprofile=coverage.out ./...
	go tool cover -html=coverage.out

# Clean build artifacts
clean:
	rm -rf bin/
	rm -f coverage.out

# Install dependencies
install:
	go mod tidy
	go mod download

# Format code
fmt:
	go fmt ./...

# Lint code
lint:
	golangci-lint run

# Generate API documentation
docs:
	swag init -g cmd/todo/main.go

# Run database migrations (when implemented)
migrate:
	# Add migration commands here
