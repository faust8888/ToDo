# ToDo API Backend

A RESTful API backend for a to-do application built with Go to learn the language and explore modern web development practices.

## Project Overview

This is a learning project designed to help understand Go programming concepts, including:
- Go syntax and idioms
- Package management
- Error handling
- Concurrency patterns
- Testing
- RESTful API development
- HTTP server implementation
- Middleware patterns
- Data persistence

## Base Functionality

### Core API Endpoints

#### 1. Task Management
- **GET /api/tasks** - Retrieve all tasks with optional filtering
- **POST /api/tasks** - Create a new task
- **GET /api/tasks/{id}** - Retrieve a specific task
- **PUT /api/tasks/{id}** - Update an existing task
- **DELETE /api/tasks/{id}** - Delete a task
- **PATCH /api/tasks/{id}/complete** - Mark task as complete/incomplete

#### 2. Task Properties
- **Title**: Short description of the task
- **Description**: Detailed information about the task
- **Status**: Pending, In Progress, Completed
- **Priority**: Low, Medium, High
- **Created Date**: When the task was created
- **Updated Date**: When the task was last modified
- **Due Date**: Optional deadline for the task
- **Tags**: Categorize tasks with custom labels

#### 3. API Features
- **Filtering**: Filter tasks by status, priority, tags, or due date
- **Sorting**: Sort tasks by creation date, due date, priority, or alphabetical
- **Search**: Search tasks by title or description content
- **Pagination**: Paginated results for large task lists
- **Bulk Operations**: Update or delete multiple tasks

#### 4. Data Persistence
- **Local Storage**: Save tasks to a local JSON file
- **Data Export**: Export tasks to JSON or CSV format
- **Data Import**: Import tasks from external files
- **Backup/Restore**: Create backups of task data

#### 5. API Features
- **RESTful Design**: Standard HTTP methods and status codes
- **JSON API**: All requests and responses in JSON format
- **CORS Support**: Cross-origin resource sharing for frontend integration
- **Request Validation**: Input validation and error handling
- **Logging**: Request/response logging and error tracking

### Planned Advanced Features

#### Phase 2 - Enhanced Functionality
- **Authentication**: User authentication and authorization
- **Recurring Tasks**: Set up repeating tasks (daily, weekly, monthly)
- **Task Dependencies**: Link tasks that depend on each other
- **Time Tracking**: Track time spent on tasks
- **Statistics**: View productivity metrics and task completion rates
- **Categories/Projects**: Organize tasks into different projects or categories

#### Phase 3 - Advanced Features
- **Database Integration**: SQLite or PostgreSQL support
- **Real-time Updates**: WebSocket support for live updates
- **File Attachments**: Attach files to tasks
- **Comments**: Add comments to tasks
- **Notifications**: Email or push notifications
- **API Rate Limiting**: Prevent API abuse
- **Caching**: Redis integration for performance

## Getting Started

### Prerequisites
- Go 1.24.4 or later
- Git (for version control)

### Installation
```bash
# Clone the repository
git clone https://github.com/faust8888/ToDo.git
cd ToDo

# Install dependencies
go mod tidy

# Build the application
make build

# Run the application
make run
```

### API Usage Examples
```bash
# Get all tasks
curl http://localhost:8080/api/tasks

# Create a new task
curl -X POST http://localhost:8080/api/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn Go basics","description":"Complete Go tutorial","priority":"high"}'

# Update a task
curl -X PUT http://localhost:8080/api/tasks/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn Go basics - Updated","status":"completed"}'

# Delete a task
curl -X DELETE http://localhost:8080/api/tasks/1

# Mark task as complete
curl -X PATCH http://localhost:8080/api/tasks/1/complete
```

## Project Structure
```
ToDo/
├── cmd/
│   └── todo/
│       └── main.go              # Application entry point
├── internal/
│   ├── api/                     # HTTP API layer
│   │   ├── routes.go           # Route definitions
│   │   ├── handlers.go         # HTTP handlers
│   │   └── responses.go        # Response structures
│   ├── middleware/             # HTTP middleware
│   │   ├── cors.go            # CORS middleware
│   │   └── logging.go         # Logging middleware
│   ├── server/                # HTTP server
│   │   ├── server.go          # Server setup
│   │   └── config.go         # Server configuration
│   ├── models/                # Data models
│   │   ├── task.go           # Task model
│   │   └── priority.go       # Priority enumeration
│   ├── storage/              # Data persistence
│   │   ├── interface.go     # Storage interface
│   │   └── file_storage.go  # File storage implementation
│   └── handlers/             # Business logic
│       ├── task_handler.go  # Task business logic
│       └── validation.go    # Input validation
├── pkg/
│   └── utils/                # Utility functions
│       ├── json.go          # JSON utilities
│       └── validation.go    # Common validation
├── tests/                   # Test files
├── docs/                    # API documentation
├── data/                    # Data storage
│   └── todos.json          # Task data file
├── go.mod                   # Go module file
├── go.sum                   # Go module checksums
├── config.yaml              # Configuration file
├── Makefile                 # Build commands
├── .gitignore               # Git ignore rules
└── README.md                # This file
```

## Learning Goals

Through this project, I aim to learn and practice:

1. **Go Fundamentals**
   - Variables, functions, and control structures
   - Structs, interfaces, and methods
   - Error handling patterns
   - Package organization

2. **Web Development with Go**
   - HTTP server implementation
   - RESTful API design
   - Middleware patterns
   - Request/response handling
   - JSON serialization/deserialization

3. **Advanced Go Concepts**
   - Goroutines and channels
   - Context package
   - Reflection
   - Testing and benchmarking

4. **Development Practices**
   - Clean code principles
   - Test-driven development
   - Git workflow
   - API documentation

5. **Tools and Libraries**
   - Gin or Echo web framework
   - Viper configuration
   - Testify testing library
   - Go modules
   - Swagger/OpenAPI documentation

## Contributing

This is a personal learning project, but suggestions and feedback are welcome!

## License

This project is for educational purposes. Feel free to use it as a reference for your own learning.
