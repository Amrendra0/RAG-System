
# Embedding Model Research - IntelliStudy

## 1. Introduction

Embeddings are numerical vector representations of
text that support semantic similarity and retrieval.

## 2. Role in IntelliStudy

- Convert PDF chunks into numerical vectors.
- Convert user questions into compatible vectors.
- Identify semantically relevant document passages.
- Support semantic search within the hybrid database.

## 3. Model Comparison

| Model | Dimensions | Proposed Role |
|---|---|---|
| all-MiniLM-L6-v2 | 384 | Baseline |
| BGE Small English v1.5 | 384 | Alternative |
| Nomic Embed Text v1.5 | 768 default | Alternative |

## 4. Model Selection Criteria

- Retrieval accuracy
- Input token limit
- Embedding dimensions
- Memory requirements
- Inference latency
- Model licensing
- Local execution support
- Java and Spring AI compatibility

## 5. Proposed Baseline

all-MiniLM-L6-v2 is proposed for initial experiments
because it provides compact embeddings for short
English text passages.

The published default input limit is 256 word pieces.

Chunk length must be verified against the tokenizer to
avoid unintended truncation.

Ollama and Spring AI will be evaluated as a possible
local integration approach.

## 6. Database Implications

The proposed baseline produces 384-dimensional vectors.

The initial pgvector schema can therefore be designed
using VECTOR(384), subject to runtime verification.

Changing the embedding model may require generating
new embeddings and migrating the vector index.

Model identifiers and versions should be recorded.

## 7. Evaluation Plan

Compare candidate models using:

- The same PDF collection.
- The same question set.
- Identical relevance judgments.
- Recall@K.
- Retrieval latency.
- Memory consumption.
- Citation correctness in downstream answers.

## 8. References

- https://huggingface.co/sentence-transformers/all-MiniLM-L6-v2
- https://huggingface.co/BAAI/bge-small-en-v1.5
- https://huggingface.co/nomic-ai/nomic-embed-text-v1.5
- https://docs.spring.io/spring-ai/reference/api/embeddings/ollama-embeddings.html
- https://ollama.com/library/all-minilm

## 9. Current Status

Candidate embedding models have been shortlisted.
No model has been installed, executed or benchmarked.
Final selection depends on experiment results.
