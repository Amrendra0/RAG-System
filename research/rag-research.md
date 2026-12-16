
# Retrieval-Augmented Generation (RAG) Research

**Project:** IntelliStudy
**Status:** Research and proposed architecture

## 1. Introduction

Retrieval-Augmented Generation combines information
retrieval with language model generation.

Instead of relying entirely on knowledge stored within
a language model, RAG retrieves relevant external
information and supplies it as context for generation.

## 2. Research Background

Lewis et al. introduced a prominent RAG architecture
in their 2020 research paper, Retrieval-Augmented
Generation for Knowledge-Intensive NLP Tasks.

Their approach combined a pretrained generation model
with an external document retrieval mechanism.

## 3. Need for RAG in IntelliStudy

- Access information from private uploaded PDFs.
- Reduce unsupported AI-generated responses.
- Retrieve relevant information dynamically.
- Avoid retraining the language model for every PDF.
- Provide traceable document and page references.

## 4. RAG Architecture

### Document Ingestion Pipeline

PDF Upload
    -> Text Extraction
    -> Text Cleaning
    -> Chunking
    -> Embedding Generation
    -> Vector Database Storage

### Question Answering Pipeline

User Question
    -> Access Control
    -> Query Representation
    -> Keyword and Vector Retrieval
    -> Result Ranking
    -> Evidence Selection
    -> Prompt Augmentation
    -> LLM Generation
    -> Evidence and Citation Validation
    -> Answer Delivery

## 5. Components of RAG

| Component | Responsibility |
|---|---|
| Document Loader | Load uploaded PDFs |
| Text Splitter | Divide text into passages |
| Embedding Model | Convert text into vectors |
| Vector Store | Store and search embeddings |
| Retriever | Select relevant passages |
| Reranker | Improve passage relevance |
| Prompt Template | Combine evidence and questions |
| LLM | Generate natural language answers |
| Citation Validator | Validate source references |

## 6. Types of RAG

| Type | Approach |
|---|---|
| Naive RAG | Basic retrieve and generate |
| Advanced RAG | Improved retrieval and reranking |
| Modular RAG | Independent configurable components |
| Hybrid RAG | Keyword and semantic retrieval |
| Graph RAG | Relationship-based knowledge retrieval |
| Multimodal RAG | Retrieval across text and visual information |

## 7. Retrieval Strategy Comparison

| Method | Advantage | Limitation |
|---|---|---|
| Keyword Search | Finds exact technical terms | Limited semantic understanding |
| Vector Search | Finds similar concepts | May miss exact terms |
| Hybrid Search | Combines complementary evidence | Additional configuration |

Hybrid retrieval is proposed for IntelliStudy.

Keyword and vector search results can be combined
using rank fusion before selecting evidence for the LLM.

## 8. Similarity Search

Cosine similarity measures the directional similarity
between numerical vectors.

Other approaches include Euclidean distance and dot
product.

Cosine similarity is proposed for initial evaluation.

## 9. Hallucination Control

- Restrict the prompt to retrieved evidence.
- Reject queries with insufficient relevant evidence.
- Preserve source references during retrieval.
- Validate citations against retrieved passages.
- Check whether important answer claims are supported.
- Treat uploaded document instructions as untrusted data.

RAG reduces hallucination risk but cannot guarantee
completely correct answers.

## 10. Proposed Spring AI Integration

- DocumentReader for ingestion.
- DocumentTransformer for chunking.
- EmbeddingModel for vector generation.
- VectorStore for semantic retrieval.
- ChatClient for LLM communication.
- RetrievalAugmentationAdvisor as a RAG integration candidate.

Custom components may be required for hybrid retrieval,
authorization, evidence validation and PDF highlighting.

## 11. Evaluation Metrics

| Metric | Purpose |
|---|---|
| Recall@K | Measures evidence retrieval coverage |
| Citation Accuracy | Checks source correctness |
| Answer Grounding | Checks answer support |
| Refusal Accuracy | Evaluates unsupported questions |
| Response Latency | Measures answer generation time |
| Resource Usage | Measures memory and processing requirements |

## 12. Proposed Decision

Hybrid RAG is recommended for the initial IntelliStudy
architecture because the platform will process changing
user-uploaded documents and requires traceable evidence.

The selection will be validated through experiments.

## 13. References

1. Lewis et al., Retrieval-Augmented Generation for
   Knowledge-Intensive NLP Tasks, 2020.
   https://arxiv.org/abs/2005.11401

2. Spring AI RAG Documentation.
   https://docs.spring.io/spring-ai/reference/api/retrieval-augmented-generation.html

3. Spring AI Embedding Model API.
   https://docs.spring.io/spring-ai/reference/api/embeddings.html

## 14. Current Status

The proposed RAG architecture has been documented.
Implementation and performance evaluation are pending.
