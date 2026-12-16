
# RAG vs CAG - Comparative Research

## 1. Objective

Compare Retrieval-Augmented Generation and
Cache-Augmented Generation to identify an appropriate
architecture for IntelliStudy.

## 2. Comparison Table

| Parameter | RAG | CAG |
|---|---|---|
| Full Form | Retrieval-Augmented Generation | Cache-Augmented Generation |
| Knowledge Access | Dynamic retrieval | Preloaded context |
| Query Processing | Retrieves relevant passages | Reuses cached knowledge |
| Vector Database | Commonly required | Not inherently required |
| Embeddings | Commonly used | Not inherently required |
| Chunking | Commonly required | Optional depending on context preparation |
| Initial Processing | Document indexing | Context prefill and cache generation |
| Retrieval Latency | Present | Avoided |
| Knowledge Size | Large indexed collections | Context and cache limited |
| Document Updates | Index updates | Cache refresh or rebuild |
| Memory Requirement | Depends on index and context | Depends on KV cache and model |
| Dynamic Documents | Generally suitable | Additional cache invalidation |
| Static Documents | Suitable | Potentially advantageous |
| Source Citation | Passage-level provenance | Explicit context provenance |
| Hallucination | Possible | Possible |

## 3. Architectural Differences

RAG retrieves selected document passages for each
question and supplies them to a language model.

CAG precomputes the model state for a bounded document
collection and reuses this state during question answering.

## 4. Performance Considerations

CAG avoids retrieval latency but still requires
cache preparation, context handling and generation.

RAG introduces retrieval overhead but can limit
the amount of context processed by the language model.

Neither approach is universally faster or more
accurate. Performance depends on the dataset,
model, retrieval configuration and available hardware.

## 5. IntelliStudy Requirements

- Dynamic user-uploaded PDFs.
- Multiple document collections.
- Page-level citations.
- Paragraph highlighting.
- Document update and deletion.
- User-specific access control.
- Evidence-grounded answers.
- Support for increasing document collections.

## 6. Architecture Selection

RAG is recommended as the initial architecture
for IntelliStudy.

Reasons:

1. Uploaded documents may change frequently.
2. Each user may have different document collections.
3. Retrieval can be restricted to authorized documents.
4. Passage-level provenance supports citation tracking.
5. Large document collections can be indexed.
6. Hybrid keyword and semantic retrieval can be evaluated.

CAG remains an alternative for smaller, relatively
static knowledge collections used repeatedly.

## 7. Proposed Experimental Design

### Dataset

Use the same authorized test PDFs and manually verified
question-answer pairs for both approaches.

The evaluation set should include:

- Direct factual questions.
- Paraphrased questions.
- Multi-paragraph questions.
- Cross-document questions.
- Unanswerable questions.

Only documents that fit the chosen CAG context capacity
should be included in a directly comparable experiment.

### Controlled Variables

- Same language model where supported.
- Same document versions.
- Same question set.
- Same generation settings.
- Same hardware where possible.
- Comparable answer instructions.

### Evaluation Metrics

| Metric | RAG | CAG |
|---|---|---|
| Answer Accuracy | Pending | Pending |
| Citation Accuracy | Pending | Pending |
| Answer Grounding | Pending | Pending |
| Unsupported Answer Rate | Pending | Pending |
| Cold-start Latency | Pending | Pending |
| Warm-query Latency | Pending | Pending |
| Memory Usage | Pending | Pending |
| Preparation Time | Pending | Pending |

RAG-specific retrieval measures such as Recall@K will
also be recorded separately.

## 8. Future Research Direction

Evaluate a hybrid routing strategy:

- RAG for large and frequently changing collections.
- CAG for bounded and repeatedly accessed documents.

Routing decisions must consider document size,
privacy, model support and measured performance.

## 9. Conclusion

RAG is proposed as the initial IntelliStudy architecture
because it aligns with dynamic PDF ingestion and
source-level evidence retrieval requirements.

CAG is a promising research alternative that may
benefit selected fixed-knowledge learning sessions.

This conclusion is based on architecture suitability,
not on completed project-specific benchmarks.

## 10. References

1. Lewis et al., Retrieval-Augmented Generation for
   Knowledge-Intensive NLP Tasks, 2020.
   https://arxiv.org/abs/2005.11401

2. Chan et al., Don't Do RAG: When Cache-Augmented
   Generation is All You Need for Knowledge Tasks, 2025.
   https://arxiv.org/abs/2412.15605
