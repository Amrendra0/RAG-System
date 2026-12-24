# IntelliStudy Database Design

## Overview

IntelliStudy uses a proposed hybrid database based on
PostgreSQL and the pgvector extension.

PostgreSQL manages relational data, while pgvector
supports vector storage and semantic search.

## Database Version

Schema updated

Status: Design draft - runtime validation pending.

## Database Tables

| Table | Purpose |
|---|---|
| users | User accounts, roles and account status |
| documents | Document ownership and metadata |
| document_versions | File versions, storage and processing status |
| pages | PDF pages and dimensions |
| source_blocks | Paragraphs and highlighting coordinates |
| chunks | Processed text chunks |
| chunk_sources | Mapping between chunks and source blocks |
| embeddings | Vector embeddings |
| chats | Conversation sessions |
| chat_documents | Documents selected for a conversation |
| messages | User questions and assistant answers |
| citations | Answer-to-source references |
| feedback | Answer evaluation and user feedback |

## User Management

The system supports two account roles:

- USER
- ADMIN

New registered accounts receive the USER role by default.

Account status:

- ACTIVE
- DISABLED

The backend must enforce role-based authorization and
account status checks.

Email addresses are normalized before storage.
Passwords must be securely hashed before persistence.

The ADMIN role must not be available through public
user registration.

## Document Management

Multiple documents can belong to a single user.

Document metadata includes:

- File name
- MIME type
- File size
- Storage key
- SHA-256 checksum
- Version number
- Processing status

Document processing lifecycle:

UPLOADED -> PROCESSING -> READY / FAILED

Uploading a file does not guarantee that its format
is supported by the RAG processing pipeline.

Original files are stored in private file storage.
The database stores metadata and storage references.

## Hybrid Retrieval

The proposed retrieval approach combines:

1. Keyword-based retrieval using PostgreSQL full-text search.
2. Semantic retrieval using pgvector embeddings.

The initial embedding dimension is 384.

The final embedding model and vector dimension must be
confirmed before actual RAG implementation.

Exact vector search will be evaluated as the baseline.
HNSW indexing may be enabled after performance testing.

## Conversation Management

The database supports:

- Multiple conversations per user
- Multiple document versions per conversation
- User and assistant messages
- Conversation title updates
- Recent conversation ordering
- Answer citations

The backend must update the chat's updated_at timestamp
when a conversation is renamed or receives a new message.

## Document Deletion

The current schema uses cascading deletes.

Deleting a document version removes its related pages,
chunks, embeddings, document selections and citation links.

Conversation messages may remain after document deletion.

Historical citation retention and physical file deletion
must be finalized before backend implementation.

## Learning Analytics

Analytics can be calculated from existing tables.

A separate analytics table is not required at this stage.

## Changes from Version 1

- Added USER and ADMIN roles.
- Added account activation status.
- Added email normalization constraint.
- Added MIME type and required file size.
- Updated document processing statuses.
- Added conversation update timestamp.
- Strengthened timestamp and ordinal constraints.
- Added indexes for common queries.

## Pending Validation

- Finalize PostgreSQL and pgvector versions.
- Execute schema on a development database.
- Test primary and foreign key constraints.
- Verify database indexes.
- Confirm embedding model and dimension.
- Validate Spring Boot and Spring AI integration.
- Finalize document deletion and citation retention.
- Evaluate retrieval performance.

## References

- PostgreSQL documentation:
  https://www.postgresql.org/docs/current/

- pgvector:
  https://github.com/pgvector/pgvector