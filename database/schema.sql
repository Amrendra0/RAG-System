-- IntelliStudy Database Schema Update
-- PostgreSQL + pgvector
-- Design draft: execution and testing pending.

BEGIN;

CREATE EXTENSION IF NOT EXISTS vector;

-- 1. Users

CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,

    email VARCHAR(255) UNIQUE NOT NULL
        CHECK (
            email = lower(btrim(email))
            AND email <> ''
        ),

    password_hash TEXT NOT NULL,

    role VARCHAR(20) NOT NULL DEFAULT 'USER'
        CHECK (role IN ('USER', 'ADMIN')),

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
        CHECK (status IN ('ACTIVE', 'DISABLED')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. Documents

CREATE TABLE documents (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    owner_id BIGINT NOT NULL
        REFERENCES users(id) ON DELETE CASCADE,

    title VARCHAR(255) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id, owner_id)
);

-- 3. Document Versions

CREATE TABLE document_versions (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    document_id BIGINT NOT NULL,

    owner_id BIGINT NOT NULL,

    version_no INTEGER NOT NULL
        CHECK (version_no > 0),

    file_name VARCHAR(255) NOT NULL,

    mime_type VARCHAR(255) NOT NULL
        DEFAULT 'application/octet-stream',

    storage_key TEXT NOT NULL UNIQUE,

    sha256 CHAR(64) NOT NULL,

    file_size BIGINT NOT NULL
        CHECK (file_size >= 0),

    status VARCHAR(20) NOT NULL DEFAULT 'UPLOADED'
        CHECK (status IN (
            'UPLOADED',
            'PROCESSING',
            'READY',
            'FAILED'
        )),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (document_id, owner_id)
        REFERENCES documents(id, owner_id)
        ON DELETE CASCADE,

    UNIQUE (document_id, version_no),

    UNIQUE (id, owner_id)
);

-- 4. PDF Pages

CREATE TABLE pages (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    version_id BIGINT NOT NULL
        REFERENCES document_versions(id)
        ON DELETE CASCADE,

    page_number INTEGER NOT NULL
        CHECK (page_number > 0),

    page_width REAL NOT NULL
        CHECK (page_width > 0),

    page_height REAL NOT NULL
        CHECK (page_height > 0),

    rotation INTEGER NOT NULL DEFAULT 0
        CHECK (rotation IN (0, 90, 180, 270)),

    UNIQUE (version_id, page_number),

    UNIQUE (id, version_id)
);

-- 5. Source Blocks / Paragraphs

CREATE TABLE source_blocks (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    page_id BIGINT NOT NULL,

    version_id BIGINT NOT NULL,

    block_number INTEGER NOT NULL
        CHECK (block_number >= 0),

    content TEXT NOT NULL,

    bounding_box JSONB,

    FOREIGN KEY (page_id, version_id)
        REFERENCES pages(id, version_id)
        ON DELETE CASCADE,

    UNIQUE (page_id, block_number),

    UNIQUE (id, version_id)
);

-- 6. Text Chunks

CREATE TABLE chunks (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    version_id BIGINT NOT NULL
        REFERENCES document_versions(id)
        ON DELETE CASCADE,

    chunk_number INTEGER NOT NULL
        CHECK (chunk_number >= 0),

    content TEXT NOT NULL,

    token_count INTEGER
        CHECK (token_count >= 0),

    search_text TSVECTOR GENERATED ALWAYS AS
        (to_tsvector('english'::regconfig, content)) STORED,

    UNIQUE (version_id, chunk_number),

    UNIQUE (id, version_id)
);

-- 7. Chunk-to-Source Mapping

CREATE TABLE chunk_sources (
    chunk_id BIGINT NOT NULL,

    block_id BIGINT NOT NULL,

    version_id BIGINT NOT NULL,

    position INTEGER NOT NULL
        CHECK (position >= 0),

    PRIMARY KEY (chunk_id, block_id, version_id),

    FOREIGN KEY (chunk_id, version_id)
        REFERENCES chunks(id, version_id)
        ON DELETE CASCADE,

    FOREIGN KEY (block_id, version_id)
        REFERENCES source_blocks(id, version_id)
        ON DELETE CASCADE
);

-- 8. Vector Embeddings

CREATE TABLE embeddings (
    chunk_id BIGINT PRIMARY KEY
        REFERENCES chunks(id)
        ON DELETE CASCADE,

    model_name VARCHAR(150) NOT NULL,

    model_version VARCHAR(100),

    embedding VECTOR(384) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 9. Chat Sessions

CREATE TABLE chats (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    user_id BIGINT NOT NULL
        REFERENCES users(id)
        ON DELETE CASCADE,

    title VARCHAR(255),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id, user_id)
);

-- 10. Selected Chat Documents

CREATE TABLE chat_documents (
    chat_id BIGINT NOT NULL,

    version_id BIGINT NOT NULL,

    user_id BIGINT NOT NULL,

    PRIMARY KEY (chat_id, version_id),

    FOREIGN KEY (chat_id, user_id)
        REFERENCES chats(id, user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (version_id, user_id)
        REFERENCES document_versions(id, owner_id)
        ON DELETE CASCADE
);

-- 11. Questions and Answers

CREATE TABLE messages (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    chat_id BIGINT NOT NULL
        REFERENCES chats(id)
        ON DELETE CASCADE,

    role VARCHAR(20) NOT NULL
        CHECK (role IN ('USER', 'ASSISTANT')),

    content TEXT NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id, chat_id)
);

-- 12. Answer Citations

CREATE TABLE citations (
    message_id BIGINT NOT NULL,

    chat_id BIGINT NOT NULL,

    version_id BIGINT NOT NULL,

    chunk_id BIGINT NOT NULL,

    block_id BIGINT NOT NULL,

    PRIMARY KEY (message_id, chunk_id, block_id),

    FOREIGN KEY (message_id, chat_id)
        REFERENCES messages(id, chat_id)
        ON DELETE CASCADE,

    FOREIGN KEY (chat_id, version_id)
        REFERENCES chat_documents(chat_id, version_id)
        ON DELETE CASCADE,

    FOREIGN KEY (chunk_id, block_id, version_id)
        REFERENCES chunk_sources(chunk_id, block_id, version_id)
        ON DELETE CASCADE
);

-- 13. User Feedback

CREATE TABLE feedback (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    message_id BIGINT NOT NULL,

    chat_id BIGINT NOT NULL,

    user_id BIGINT NOT NULL,

    rating SMALLINT NOT NULL
        CHECK (rating IN (-1, 1)),

    comment TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (message_id, chat_id)
        REFERENCES messages(id, chat_id)
        ON DELETE CASCADE,

    FOREIGN KEY (chat_id, user_id)
        REFERENCES chats(id, user_id)
        ON DELETE CASCADE,

    UNIQUE (message_id, user_id)
);

-- Relational indexes

CREATE INDEX documents_owner_idx
    ON documents(owner_id);

CREATE INDEX document_versions_owner_idx
    ON document_versions(owner_id, created_at DESC);

CREATE INDEX chats_user_updated_idx
    ON chats(user_id, updated_at DESC);

CREATE INDEX messages_chat_idx
    ON messages(chat_id, created_at, id);

CREATE INDEX chat_documents_version_idx
    ON chat_documents(version_id, user_id);

CREATE INDEX chunk_sources_block_idx
    ON chunk_sources(block_id, version_id);

-- Full-text search index

CREATE INDEX chunks_search_idx
    ON chunks USING GIN(search_text);

-- Optional approximate vector index.
-- Enable only after evaluating exact vector search.

-- CREATE INDEX embeddings_hnsw_idx
--     ON embeddings USING hnsw (embedding vector_cosine_ops);

COMMIT;