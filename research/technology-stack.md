
# IntelliStudy - Technology Stack

## Technology Selection

| Layer | Technology | Purpose |
|---|---|---|
| Frontend | React.js | Responsive user interface |
| Build Tool | Vite | Frontend development and build |
| Backend | Java 21 and Spring Boot | REST services and business logic |
| AI Framework | Spring AI | LLM and embedding integration |
| ORM | Spring Data JPA / Hibernate | Relational database operations |
| Database | PostgreSQL | Structured application data |
| Vector Storage | pgvector | Embedding storage and retrieval |
| Keyword Search | PostgreSQL Full-Text Search | Keyword retrieval |
| PDF Processing | Apache PDFBox | PDF text extraction |
| PDF Viewer | PDF.js | Document rendering and highlighting |
| Embedding Model | all-MiniLM-L6-v2 | Proposed baseline |
| LLM Runtime | Ollama | Proposed local model execution |
| Authentication | Spring Security | User authentication and authorization |
| Build Management | Maven | Java dependency management |
| Version Control | Git and GitHub | Team collaboration |

## Selection Justification

Spring Boot is proposed for modular backend development.

Spring AI provides integration capabilities for language
models, embedding models and vector stores.

PostgreSQL with pgvector supports the proposed hybrid
relational and vector database architecture.

React.js provides the interactive document learning
workspace.

## Environment Status

- Java 21 LTS: available
- Maven: available
- Git: available
- Node.js and npm: available
- Vite 8.4.4: frontend build verified
- PostgreSQL and pgvector: proposed, not configured
- Spring Boot and Spring AI: implementation pending
- LLM and embedding models: shortlisted, not executed

Exact backend and database versions will be selected
after compatibility verification.

