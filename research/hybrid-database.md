
# Hybrid Database Research - IntelliStudy

**Status:** Proposed database architecture

## 1. Introduction

IntelliStudy requires structured storage for users,
documents, chats and citations, along with vector-based
storage and retrieval for the RAG system.

A hybrid database architecture is proposed to support
both relational data management and semantic search.

## 2. Database Requirements

- User authentication data
- Document ownership and metadata
- Extracted document text
- Text chunks
- Numerical vector embeddings
- Chat history
- Source citations
- Page and highlighting coordinates
- Keyword and semantic retrieval
- Document access control

## 3. Database Technologies

### PostgreSQL

PostgreSQL is proposed for structured relational data,
transactions, relationships and metadata management.

### pgvector

pgvector is a PostgreSQL extension that provides vector
storage and similarity search within PostgreSQL.

It supports exact and approximate nearest-neighbor
search techniques.

### Qdrant

Qdrant is a dedicated vector search engine supporting
vector similarity, metadata filtering and hybrid queries.

### ChromaDB

Chroma provides document storage, embeddings,
metadata filtering and retrieval capabilities.

### FAISS

FAISS is a library for vector similarity search.
It requires complementary storage and application
components for complete database functionality.

## 4. Technology Comparison

| Option | Advantage | Limitation |
|---|---|---|
| PostgreSQL + pgvector | Integrated relational and vector storage | Requires vector index tuning |
| PostgreSQL + Qdrant | Dedicated vector search capabilities | Multiple services and synchronization |
| PostgreSQL + ChromaDB | Convenient document retrieval | Additional integration complexity |
| PostgreSQL + FAISS | Efficient similarity search | Custom persistence and metadata management |
| Relational DB only | Simple structured storage | No native embedding retrieval without additional capabilities |

## 5. Proposed Architecture - Version 1

A single PostgreSQL instance with pgvector and
native full-text search is proposed.

### Relational Layer

- Users
- Documents
- Document versions
- Pages
- Source blocks
- Chats
- Messages
- Citations

### Vector Layer

- Chunk embeddings
- Embedding model identifier
- Vector similarity indexes

### Keyword Search Layer

- Searchable chunk text
- Full-text indexes

### File Storage Layer

Original PDF files will be stored in private
file storage. PostgreSQL will maintain storage
references and document metadata.

## 6. Alternative Architecture - Version 2

If future requirements demand separate vector search
infrastructure, PostgreSQL and Qdrant may be evaluated.

PostgreSQL would manage application records, while
Qdrant would manage searchable vectors.

This architecture requires synchronization between
both services, consistent authorization and
coordinated document deletion.

## 7. Hybrid Search Strategy

Hybrid search combines keyword-based retrieval with
vector similarity-based retrieval.

### Keyword Search

PostgreSQL full-text search will be evaluated for
finding exact and linguistically related terms.

### Vector Search

pgvector will be evaluated for retrieving passages
based on semantic similarity.

### Rank Fusion

Reciprocal Rank Fusion may be used to combine ranked
keyword and semantic search results.

RRF combines result rankings rather than directly
comparing incompatible raw search scores.

### Reranking

A reranking component may be added to improve
the relevance of retrieved evidence.

## 8. Vector Dimensions

The proposed all-MiniLM-L6-v2 baseline generates
384-dimensional embeddings.

The initial schema may use VECTOR(384).

Actual dimensions and model compatibility must be
verified before implementation.

## 9. Indexing Strategy

| Index Type | Proposed Purpose |
|---|---|
| B-tree | Identifiers and document ownership |
| GIN | PostgreSQL full-text search |
| HNSW | Approximate vector similarity search |
| IVFFlat | Alternative approximate vector index |

Exact vector search will be used as an initial
quality baseline before evaluating approximate indexes.

## 10. Security and Data Isolation

- Restrict all document retrieval to authorized users.
- Store hashed passwords instead of plaintext passwords.
- Apply ownership filters to keyword and vector search.
- Validate access before returning any source citation.
- Delete document metadata and associated embeddings
  when the corresponding document is removed.
- Protect database credentials and original PDF files.

## 11. Spring Boot Integration

- Spring Data JPA for relational application entities.
- PostgreSQL JDBC driver for database connectivity.
- Spring AI for embedding and vector search integration.
- Custom repository queries or JdbcTemplate for
  hybrid retrieval and rank fusion.

The default Spring AI vector-store schema and a custom
application-managed schema will be evaluated before
finalizing implementation details.

## 12. Research Evaluation Plan

Compare database options using:

- Ease of integration with Java and Spring Boot.
- Retrieval accuracy.
- Query response latency.
- Memory consumption.
- Storage requirements.
- Metadata filtering.
- Document update and deletion consistency.
- Deployment and maintenance complexity.

## 13. Proposed Decision

PostgreSQL with pgvector and native full-text search
is recommended for the initial IntelliStudy version.

It provides the required relational and vector
capabilities without maintaining separate database
services during initial development.

PostgreSQL with Qdrant remains an alternative if
the mentor requires physically separate databases
or future benchmarks justify the additional service.

## 14. References

1. PostgreSQL Full-Text Search
   https://www.postgresql.org/docs/current/textsearch.html

2. pgvector
   https://github.com/pgvector/pgvector

3. Qdrant Hybrid Queries
   https://qdrant.tech/documentation/search/hybrid-queries/

4. Chroma Documentation
   https://docs.trychroma.com/docs/overview/introduction

5. FAISS
   https://github.com/facebookresearch/faiss

6. Spring AI PGvector
   https://docs.spring.io/spring-ai/reference/api/vectordbs/pgvector.html

## 15. Current Status

Database alternatives have been researched and an
initial architecture has been proposed.

Database installation, schema execution and
performance benchmarking are pending.

Final software versions will be selected after
compatibility verification.
