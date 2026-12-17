
# Data Source Identification - IntelliStudy

**Status:** Initial research draft

## 1. Introduction

The data source is the foundation of the IntelliStudy
Retrieval-Augmented Generation system.

The application uses uploaded PDF documents as its
external knowledge base to provide contextually relevant
and evidence-grounded answers.

## 2. Primary Data Source

The primary data source consists of PDF documents
uploaded by authorized users.

Examples include:

- Academic notes
- Programming tutorials
- Educational textbooks
- Research papers
- Technical documentation

## 3. Secondary Data Source

Secondary data sources will be used for development,
testing and evaluation.

- Self-authored study material
- Openly licensed educational resources
- Permission-based documents
- Open-access research material with suitable permissions

## 4. Proposed Development Dataset

| Subject | Document Type | Planned Quantity |
|---|---|---|
| Java | Programming Notes | 2 |
| DBMS | Academic Notes | 2 |
| Operating Systems | Academic Notes | 2 |
| Research Papers | Research Documents | 2 |
| OCR Testing | Scanned PDF | 1 |
| Structured Data | PDF with Tables | 1 |

Total planned documents: 10

These documents are proposed for initial testing.
Collection and validation are currently pending.

## 5. Data Source Selection Criteria

- Relevant educational content
- Reliable and accurate information
- Readable PDF format
- Clear page structure
- Appropriate usage permissions
- Diverse document layouts
- Availability of verifiable answers

## 6. Document Metadata Requirements

| Field | Description |
|---|---|
| document_id | Unique document identifier |
| file_name | Original PDF file name |
| file_size | Size of uploaded PDF |
| page_count | Total number of pages |
| source | Document origin |
| license | Usage and redistribution permissions |
| uploaded_by | Document owner |
| uploaded_at | Upload timestamp |
| document_type | Text-based or scanned PDF |
| processing_status | Current processing state |

## 7. Data Collection Process

1. Identify suitable educational documents.
2. Verify access and usage permissions.
3. Register document metadata.
4. Validate the PDF format.
5. Organize documents into testing categories.
6. Prepare question-answer evaluation samples.

## 8. Data Privacy

Uploaded documents must remain accessible only to
authorized users.

Private documents, personal information and copyrighted
materials without redistribution permission must not be
committed to the GitHub repository.

## 9. Reference Sources

- OpenStax:
  https://openstax.org/

- OpenStax Introduction to Python Programming,
  licensing information:
  https://openstax.org/books/introduction-python-programming/pages/preface

Each selected document's individual license and usage
conditions must be verified before redistribution.

## 10. Expected Outcome

A verified collection of PDF documents suitable for
testing extraction, chunking, semantic retrieval,
question answering and source citation.

## 11. Current Status

Data source categories and selection criteria have
been identified.

Actual document collection, extraction and evaluation
will be performed in subsequent tasks.
