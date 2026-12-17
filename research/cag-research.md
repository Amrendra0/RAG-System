
# Cache-Augmented Generation (CAG) Research

**Project:** IntelliStudy
**Status:** Research and alternative architecture study

## 1. Introduction

Cache-Augmented Generation is an alternative approach
for integrating external knowledge into a language model.

Instead of retrieving document passages at query time,
CAG preloads a bounded knowledge collection into the
model context and reuses its precomputed attention cache.

## 2. Research Background

Brian J. Chan et al. proposed CAG in the research paper
"Don't Do RAG: When Cache-Augmented Generation is
All You Need for Knowledge Tasks."

The initial preprint was submitted in December 2024
and the paper was accepted at The Web Conference 2025.

## 3. CAG Architecture

Document Collection
    -> Document Preparation
    -> Context Preloading
    -> KV Cache Generation
    -> User Question
    -> Cached Context Reuse
    -> LLM Response

## 4. Key-Value Cache

Transformer language models compute key and value
representations as part of their attention mechanism.

A KV cache stores these intermediate representations
so that previously processed context does not need to
be fully recomputed for each subsequent generation step.

CAG uses this mechanism to reuse previously processed
document knowledge across multiple questions.

## 5. Working Process

1. Collect the relevant knowledge documents.
2. Extract and organize their content.
3. Verify that the content fits the model context.
4. Preprocess the context using the language model.
5. Generate and store its KV cache.
6. Process user questions using the cached context.
7. Generate answers with supporting source references.
8. Refresh the cache when documents are updated.

## 6. Advantages

- Avoids per-question document retrieval.
- Can reduce repeated context preprocessing.
- Avoids some document retrieval errors.
- Suitable for bounded, relatively static knowledge.
- May simplify retrieval infrastructure.

## 7. Limitations

- Restricted by model context capacity.
- Potentially high KV cache memory requirements.
- Cache preparation introduces initial processing cost.
- Frequently changing documents require cache refresh.
- Large multi-user document collections can be complex.
- Long-context models may overlook relevant evidence.
- Source citation mapping requires explicit design.

CAG does not guarantee hallucination-free answers.

## 8. Possible Application in IntelliStudy

CAG may be useful for:

- Repeated questions from a small textbook.
- Fixed educational course material.
- A small selected document collection.
- Repeated revision sessions.

The model runtime must support appropriate KV cache reuse.

## 9. Data Security

Caches must be isolated according to user authorization
and document versions.

When documents are deleted, updated or access is revoked,
the affected cached context must be invalidated.

## 10. Reference

Chan, B. J., Chen, C. T., Cheng, J. H., and Huang, H. H.,
"Don't Do RAG: When Cache-Augmented Generation is
All You Need for Knowledge Tasks," WWW 2025.

https://arxiv.org/abs/2412.15605

## 11. Current Status

CAG has been studied as an alternative architecture.

No CAG model, cache infrastructure or benchmarking
experiment has been implemented.
