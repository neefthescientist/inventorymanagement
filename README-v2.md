# Inventra – README Documentation Overview

## Summary of What's Included

The README serves as the primary technical and developer onboarding document for Inventra. It introduces the platform, explains its architecture and technology stack, documents its core capabilities, and provides instructions for setting up, running, and testing the application.

## 1. Executive Overview & Product Differentiators

Inventra is a multi-tenant, cloud-based Software-as-a-Service (SaaS) inventory and asset management platform designed to simplify inventory tracking through artificial intelligence, smart tagging, and hierarchical storage management.

Key differentiators include:

- AI-powered photo recognition and automated item identification.
- NFC, QR code, and barcode-based smart tagging.
- Hierarchical inventory and storage tracking.
- Support for both bulk inventory and individually serialized assets.
- Secure, independent organizational workspaces.
- Centralized inventory management through web and mobile applications.

## 2. Core Platform Capabilities

### 2.1 AI Camera & Computer Vision

- C++ image preprocessing using OpenCV.
- ONNX Runtime for AI model inference.
- Integration with cloud-based AI inference services.
- Automated item recognition and categorization.
- Mandatory human verification before AI-generated information becomes an inventory record.

### 2.2 Multi-Tenant Security

- PostgreSQL 16 Row-Level Security (RLS) for organizational data isolation.
- Role-Based Access Control (RBAC).
- Support for the following eight proposed user roles:

| Role | Description |
|---|---|
| Super Admin | Platform-wide administration |
| Owner | Organization ownership |
| Admin | Organization administration |
| Manager | Inventory management |
| Staff | Standard operational access |
| Volunteer | Limited operational access |
| Auditor | Audit and compliance access |
| Viewer | Read-only access |

- TLS 1.2+ encryption for network communications.
- Server-side authentication and authorization.
- Organization-level data separation.

### 2.3 Smart Tagging & Identification

Inventra will support multiple physical inventory identification technologies.

**NFC Technology**
- NDEF tag reading and writing.
- NFC tag association with inventory records.
- NFC-based item identification.

**QR Codes**
- QR code generation.
- QR code scanning.
- Association of QR codes with inventory records.

**Barcode Scanning**
- UPC and EAN barcode decoding.
- ZXing-C++ integration.
- Barcode-based inventory identification.

### 2.4 Storage Hierarchy & Inventory Ledger

Inventra will support hierarchical storage management using the following structure:

```text
Facilities
    |
    +-- Buildings
          |
          +-- Rooms
                |
                +-- Shelves
                      |
                      +-- Bins / Containers
```

The inventory ledger will support:

- Quantity-based bulk stock.
- Individually serialized assets.
- Inventory receipts and distributions.
- Transfers between storage locations.
- Quantity adjustments.
- Item condition tracking.
- Historical transaction records.
- Inventory movement and audit history.

## 3. Architecture & Technology Stack

The README will include an architecture diagram explaining how the platform components communicate.

### 3.1 Proposed Technology Stack

| Component | Technology |
|---|---|
| Mobile Application | React Native |
| Web Application | Next.js |
| Backend | C++20 / Drogon |
| Database | PostgreSQL 16 |
| Image Processing | OpenCV |
| AI Inference | ONNX Runtime / Cloud AI |
| Barcode Processing | ZXing-C++ |
| Infrastructure | Docker / Terraform |
| Backend Testing | GoogleTest |
| Frontend Testing | Jest |

### 3.2 High-Level System Architecture

```text
                 INVENTRA PLATFORM
                         |
              +----------+----------+
              |                     |
         MOBILE APP              WEB PORTAL
        React Native              Next.js
              |                     |
              +----------+----------+
                         |
                    REST API
                         |
                  C++20 / Drogon
                      Backend
                         |
             +-----------+-----------+
             |           |           |
         PostgreSQL   AI Vision   Smart Tagging
            16         Services    Processing
             |           |           |
             +-----------+-----------+
                         |
                 Inventory Ledger
                  & Audit History
```

### 3.3 Architecture Overview

**Mobile Application**
- Provides mobile inventory management.
- Supports camera-based item recognition.
- Supports NFC scanning on compatible devices.
- Supports QR code and barcode scanning.

**Web Application**
- Provides centralized inventory management.
- Supports organization and user administration.
- Provides inventory dashboards and reporting.

**Backend**
- Handles application business logic.
- Provides REST API endpoints.
- Enforces authentication and authorization.
- Manages inventory transactions.
- Coordinates AI processing and smart tagging operations.

**Database**
- Stores organizational information.
- Maintains inventory records and quantities.
- Stores location hierarchies.
- Maintains transaction and audit history.
- Enforces organizational data isolation.

**AI Vision Services**
- Processes submitted inventory photographs.
- Identifies potential items.
- Generates item descriptions and categories.
- Returns suggestions for human verification.

## 4. Repository Directory Layout

The README will document the modular repository structure.

```text
inventra/
│
├── backend/
│   ├── src/
│   ├── include/
│   ├── tests/
│   ├── CMakeLists.txt
│   └── vcpkg.json
│
├── web/
│   ├── app/
│   ├── components/
│   ├── lib/
│   ├── public/
│   └── package.json
│
├── mobile/
│   ├── src/
│   ├── components/
│   ├── screens/
│   └── package.json
│
├── infra/
│   ├── docker/
│   ├── terraform/
│   └── docker-compose.yml
│
├── docs/
│   ├── architecture/
│   ├── api/
│   └── requirements/
│
├── .gitignore
├── .gitattributes
└── README.md
```

### Directory Descriptions

| Directory | Purpose |
|---|---|
| `backend/` | C++20 backend services using Drogon |
| `web/` | Next.js web application |
| `mobile/` | React Native mobile application |
| `infra/` | Docker configurations and Terraform infrastructure |
| `docs/` | Architecture, API, and product documentation |
| `.gitignore` | Excludes secrets, environment files, and generated files |
| `.gitattributes` | Enforces consistent Git line endings |

## 5. Developer Quickstart Setup

The README will provide step-by-step terminal instructions for configuring a local development environment.

### 5.1 Prerequisites

Developers will need the following tools:

- Git
- C++20-compatible compiler
- CMake
- vcpkg
- Node.js and npm
- Docker and Docker Compose
- PostgreSQL 16
- React Native development dependencies

### 5.2 Clone the Repository

```bash
git clone <repository-url>
cd inventra
```

### 5.3 Configure Backend Dependencies

```bash
cd backend

# Install C++ dependencies using vcpkg
vcpkg install

# Configure the CMake project
cmake -B build -S .

# Build the backend
cmake --build build
```

### 5.4 Start the Database

From the repository root:

```bash
docker compose -f infra/docker-compose.yml up -d
```

This starts the local PostgreSQL development database and other configured infrastructure services.

### 5.5 Start the Backend

```bash
cd backend
./build/inventra-server
```

The backend will start using the configured local environment settings.

### 5.6 Start the Web Application

```bash
cd web

# Install dependencies
npm install

# Start the development server
npm run dev
```

### 5.7 Start the Mobile Application

```bash
cd mobile

# Install dependencies
npm install

# Start the React Native development environment
npm start
```

Note: Additional native iOS and Android setup may be required depending on the development environment.

## 6. Git Hygiene & Security Protocols

The repository will follow consistent Git standards and security practices to protect source code and sensitive information.

### 6.1 .gitignore

The `.gitignore` file must prevent the following from being committed:

- Environment files (`.env`, `.env.local`).
- API keys and credentials.
- Database passwords.
- Private certificates and keys.
- Build artifacts.
- Temporary files.
- Dependency directories.
- Generated application files.

Example:

```gitignore
# Environment variables and secrets
.env
.env.*
!.env.example

# Dependencies
node_modules/
vcpkg_installed/

# Build directories
build/
dist/
out/

# Logs
*.log

# IDE and editor files
.vscode/
.idea/

# OS-generated files
.DS_Store
Thumbs.db
```

### 6.2 .gitattributes

The `.gitattributes` file will enforce consistent line endings across development environments.

Example:

```gitattributes
# Normalize text files to LF
* text=auto eol=lf

# Preserve Windows-specific scripts
*.bat text eol=crlf
*.cmd text eol=crlf
```

These settings help prevent unnecessary Git changes caused by differences between Windows, Linux, and macOS line endings.

## 7. Automated Testing & Validation

Inventra will include automated testing to validate backend functionality, frontend components, and application behavior.

### 7.1 C++ Backend Testing

GoogleTest will be used to validate:

- Backend business logic.
- API functionality.
- Inventory transaction processing.
- Authentication and authorization.
- Database operations.
- Inventory quantity calculations.

Example commands:

```bash
cd backend

# Build the backend and test targets
cmake --build build

# Execute automated tests
cd build
ctest --output-on-failure
```

### 7.2 Web Application Testing

Jest will be used to validate:

- React components.
- UI behavior.
- Frontend business logic.
- Application functionality.

Example commands:

```bash
cd web

# Install dependencies
npm install

# Execute tests
npm test
```

### 7.3 Mobile Application Testing

Jest will also be used for React Native component and application testing.

Example commands:

```bash
cd mobile

# Install dependencies
npm install

# Execute tests
npm test
```

## 8. Documentation Goals

The README should provide developers with a clear understanding of:

1. What Inventra is and what problems it solves.
2. The platform's core capabilities and differentiators.
3. The overall system architecture and technology stack.
4. How the mobile application, web portal, backend, database, and AI services communicate.
5. How the repository is organized.
6. How to configure and launch the development environment.
7. How to follow Git and security standards.
8. How to execute automated tests and validate changes.

## Conclusion

The Inventra README will serve as the central technical reference for developers contributing to the platform.

Its primary goal is to establish a consistent development foundation, simplify onboarding, document architectural decisions, and ensure that contributors understand how to build, run, test, and maintain the Inventra ecosystem.

**Note:** The technologies, commands, directory structures, and configurations described in this document represent the proposed development approach. They should be validated against the actual repository implementation and updated as development progresses.
