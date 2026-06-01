CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS document_chunk (
    id BIGSERIAL PRIMARY KEY,
    resume_id BIGINT NOT NULL,
    chunk_text TEXT NOT NULL,
    chunk_index INT NOT NULL,
    embedding vector(1536)
);

CREATE TABLE IF NOT EXISTS knowledge_template (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    category VARCHAR(50),
    embedding vector(1536)
);

CREATE INDEX IF NOT EXISTS idx_chunk_embedding
    ON document_chunk USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);

CREATE INDEX IF NOT EXISTS idx_template_embedding
    ON knowledge_template USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);
