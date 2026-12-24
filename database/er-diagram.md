
# IntelliStudy - Database ER Diagram

## Database Architecture

PostgreSQL + pgvector

## Entity Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ DOCUMENTS : owns
    DOCUMENTS ||--o{ DOCUMENT_VERSIONS : contains
    DOCUMENT_VERSIONS ||--o{ PAGES : contains
    PAGES ||--o{ SOURCE_BLOCKS : contains
    DOCUMENT_VERSIONS ||--o{ CHUNKS : contains
    CHUNKS ||--o{ CHUNK_SOURCES : maps
    SOURCE_BLOCKS ||--o{ CHUNK_SOURCES : supports
    CHUNKS ||--o| EMBEDDINGS : has
    USERS ||--o{ CHATS : creates
    CHATS ||--o{ CHAT_DOCUMENTS : selects
    DOCUMENT_VERSIONS ||--o{ CHAT_DOCUMENTS : selected
    CHATS ||--o{ MESSAGES : contains
    MESSAGES ||--o{ CITATIONS : includes
    CHAT_DOCUMENTS ||--o{ CITATIONS : authorizes_source
    CHUNK_SOURCES ||--o{ CITATIONS : provides_evidence
    MESSAGES ||--o{ FEEDBACK : receives
    USERS ||--o{ FEEDBACK : provides
```

## Schema Design Decisions

- Document versioning preserves source consistency.
- Page and source block records support citations.
- Chunk-source mapping preserves original evidence.
- Relational constraints prevent mismatched documents
  in chat selections and citation records.
- pgvector stores 384-dimensional baseline embeddings.
- Full-text search supports keyword retrieval.
- Original PDF files remain in private file storage.
- Passwords must be securely hashed by the backend.
- Application-level authorization is still required.

## Highlighting Coordinate Convention

Source block coordinates should use a documented
coordinate system based on the unrotated PDF crop box.

Multiple line rectangles may be stored using JSONB
for more accurate highlighting.

Viewer coordinates will be calculated according to
page rotation and zoom.

## Design Limitations

- The schema is a proposed custom application schema.
- Compatibility with the Spring AI default vector-store
  schema must be evaluated before implementation.
- One active embedding is supported per chunk initially.
- Model changes may require re-embedding and reindexing.
- Database deletion must be coordinated with physical
  file deletion and retained chat content.
- Database execution and testing are pending.

## Schema Updates

### User Accounts

- Added role with USER and ADMIN values.
- Added status with ACTIVE and DISABLED values.
- Added email normalization constraint.

### Document Versions

- Added MIME type.
- Made file size mandatory.
- Updated processing statuses to UPLOADED,
  PROCESSING, READY and FAILED.

### Conversations

- Added updated_at to support recent conversation
  ordering and conversation activity.

### Indexing

- Added document owner and upload-time index.
- Added user and conversation update-time index.
- Improved message chronological retrieval index.
- Added indexes for reverse document and source mappings.

### Design Status

The existing 13-table entity relationships remain unchanged.

Embedding dimension, database execution, physical file
deletion and source citation retention require further
validation before backend integration.