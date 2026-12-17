
# Data Preparation Research - IntelliStudy

**Status:** Proposed research and design

## 1. Introduction

Data preparation converts raw PDF documents into
structured information suitable for Retrieval-Augmented
Generation.

The quality of document preparation directly affects
retrieval relevance, citation accuracy and answer grounding.

## 2. Objectives

- Extract readable information from PDF documents.
- Preserve document and page-level source information.
- Remove unnecessary text without changing its meaning.
- Divide large documents into meaningful chunks.
- Prepare document metadata for citation and retrieval.
- Generate embeddings for semantic search.

## 3. Proposed Data Preparation Pipeline

Raw PDF
    -> PDF validation
    -> Text extraction
    -> Data cleaning
    -> Text chunking
    -> Metadata generation
    -> Embedding generation
    -> Hybrid database storage

## 4. PDF Text Extraction Research

| Technology | Description | Proposed Decision |
|---|---|---|
| Apache PDFBox | Java-based PDF processing | Selected for initial evaluation |
| Apache Tika | Multi-format document parsing | Alternative |
| Spring AI PDF Reader | Spring AI document ingestion | Integration candidate |
| Tesseract OCR | Image-based text recognition | Future enhancement |
| PyMuPDF | Python-based PDF processing | Not selected initially |

Apache PDFBox is suitable for the proposed Java backend.

Spring AI's PDF document reader can simplify ingestion,
while custom PDFBox processing may be required to preserve
precise text positions for highlighting.

Scanned PDFs require OCR processing when no usable text
layer is available.

## 5. Data Cleaning

The proposed cleaning process includes:

- Remove unnecessary whitespace.
- Normalize line breaks.
- Identify repeated headers and footers.
- Handle invalid or unreadable characters.
- Preserve technical terms, formulas and code.
- Maintain the mapping between cleaned text and
  original document locations.

Cleaning must not remove information that is necessary
for accurate answers or citations.

## 6. Text Chunking

Chunking divides extracted document text into smaller
passages suitable for retrieval and embedding generation.

### Chunking Techniques

| Technique | Advantage | Limitation |
|---|---|---|
| Fixed-size | Simple implementation | May split related concepts |
| Sentence-based | Preserves sentence boundaries | Variable chunk size |
| Paragraph-based | Preserves paragraph context | Uneven passage length |
| Recursive | Flexible hierarchical splitting | Requires configuration |
| Semantic | Groups related concepts | Higher processing complexity |

### Proposed Chunking Strategy

Start with paragraph-aware, token-limited chunking.

Evaluate chunk sizes of approximately 150, 200 and
250 tokens with a small overlap where appropriate.

Actual settings must respect the selected embedding
model's token limit.

Final chunking parameters will be selected based on
retrieval and citation evaluation.

## 7. Metadata Design

| Field | Purpose |
|---|---|
| document_id | Identifies the original document |
| chunk_id | Identifies an individual passage |
| file_name | Name of source PDF |
| page_number | Physical PDF page number |
| section_title | Related heading or topic |
| content | Extracted passage |
| bounding_box | Text coordinates for highlighting |
| embedding_model | Model used for vector generation |

Page numbers and text coordinates must be preserved
for accurate source highlighting.

## 8. Embedding Generation

An embedding model transforms text into numerical
vectors representing semantic information.

Document chunks and user questions must be encoded
using compatible embedding configurations.

Embedding model selection will be researched separately.

## 9. Data Validation

- Check PDF readability.
- Detect missing or empty page text.
- Validate page references.
- Verify chunk boundaries.
- Detect duplicate passages.
- Check extracted text against original documents.
- Verify that metadata is complete.
- Identify scanned pages requiring OCR.

## 10. Database Storage

Prepared text, document metadata and vector embeddings
will be stored using a proposed PostgreSQL and pgvector
architecture.

The database selection and complete schema will be
documented separately.

## 11. Expected Outcome

Structured document passages with traceable source
metadata, suitable for semantic retrieval, hybrid search,
answer generation and PDF source highlighting.

## 12. References

1. Apache PDFBox documentation
   https://pdfbox.apache.org/

2. Apache Tika documentation
   https://tika.apache.org/

3. Spring AI ETL Pipeline
   https://docs.spring.io/spring-ai/reference/api/etl-pipeline.html

## 13. Current Status

Data preparation techniques have been identified
and shortlisted.

The automated extraction, chunking and embedding
pipeline has not yet been implemented or evaluated.
