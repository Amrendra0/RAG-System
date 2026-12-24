# IntelliStudy Dataset - Starter Version 1

## Purpose

This educational starter corpus supports document ingestion, source mapping,
multi-document retrieval and evaluation of answer grounding. It is not
a model training dataset or a production-scale benchmark.

## Source documents

| ID | Subject | File | Expected pages |
|---|---|---|---:|
| DOC001 | Java | java-basics.pdf | 2 |
| DOC002 | DBMS | dbms-basics.pdf | 2 |
| DOC003 | Operating Systems | os-basics.pdf | 2 |
| DOC004 | Computer Networks | network-basics.pdf | 2 |

All source texts are original project study samples. The existing Java PDF and
HTML are retained; the other three PDFs and corresponding editable HTML sources
were newly prepared for this starter dataset. The three new PDFs each have two
pages and their extracted text was checked against the section records.
The Java HTML was checked against the manual records, but confirm the actual
Java PDF page numbers locally before running citation evaluation.

## Processed examples

- processed/sample-chunks.json: seven manual Java section chunks. Original CH001
  and CH002 identifiers retain their meanings.
- processed/dbms-basics-chunks.json: eight manual section chunks.
- processed/os-basics-chunks.json: eight manual section chunks.
- processed/network-basics-chunks.json: eight manual section chunks.

Each record includes a document ID, chunk ID, page number, section title and
source text. These are manually prepared examples, not automated PDF extraction
or a selected token-based chunking implementation. Bounding boxes and embeddings
remain null until actual extraction and embedding generation are implemented.
The textual chunk IDs are dataset reference identifiers; future database
insertion will map them to generated numeric primary keys.

## Evaluation dataset

evaluation/questions.json contains:

- 12 single-document questions.
- 4 multiple-document questions.
- 4 unanswerable questions scoped to selected source documents.

Each question records selected document IDs, an expected answer where supported,
and reference document, page, section and chunk IDs. For unanswerable questions,
expected_answer is null and the expected behavior is to report insufficient
information rather than guess from general knowledge.

This reference set has not been tested against a RAG system.

## Proposed evaluation procedure

1. Upload the four PDFs and perform real ingestion when implemented.
2. Retrieve only passages from the selected, authorized documents for each
   question.
3. Compare retrieved passages against the expected source sections.
4. Evaluate whether answers are supported by those passages and whether citations
   point to the correct document and page.
5. Measure retrieval coverage, answer correctness, unsupported-answer behavior,
   citation accuracy and response latency. For multi-document questions, record
   whether all required sources were retrieved.
6. Compare keyword, exact vector and hybrid retrieval before evaluating HNSW.

## Limitations

This is a small controlled prototype dataset. It excludes scanned PDFs,
complex tables and long documents. Automated extraction, chunking, bounding-box
detection and embeddings are pending. Expand the corpus and evaluation set
after initial validation. Do not use sensitive documents in the public demo.
