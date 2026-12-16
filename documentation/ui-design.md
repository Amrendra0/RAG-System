
# IntelliStudy - User Interface Design

## 1. Objective

Design a responsive and user-friendly interface
for document-based AI learning.

## 2. Proposed Technology

- React.js
- Vite
- CSS
- PDF.js for future PDF viewer integration

## 3. Planned Application Pages

| Page | Functionality |
|---|---|
| Landing Page | Project introduction |
| Login | User authentication |
| Registration | New user accounts |
| Dashboard | Documents and recent sessions |
| Study Workspace | Document-based question answering |
| PDF Viewer | Source navigation and highlighting |
| History | Previous conversations |
| Settings | User preferences |

## 4. Main Workspace Layout

The workspace will contain three sections:

### Left Panel
- Document library
- Document upload
- Processing status
- Chat history

### Center Panel
- Question input
- AI-generated answers
- Source citations
- Answer feedback

### Right Panel
- PDF preview
- Page navigation
- Zoom controls
- Highlighted source passages

## 5. User Interaction Flow

Select Document
    -> Ask Question
    -> View Answer
    -> Click Source Citation
    -> Open Relevant PDF Page
    -> View Highlighted Evidence

## 6. Design Requirements

- Responsive desktop and mobile layout
- Consistent colors and typography
- Clear navigation
- Accessible buttons and text
- Visible processing and error states
- Clear distinction between answers and source evidence

## 7. Initial Prototype Scope

The initial React prototype will demonstrate the
workspace layout, sample questions, sample answers,
page navigation and simulated source highlighting.

The data will be based on a controlled Java PDF example.

No actual authentication, LLM, API or database
integration is included in this UI milestone.

## 8. Future Integration

The frontend will communicate with the Spring Boot
backend through REST APIs.

PDF.js integration will be evaluated for rendering
the original PDF and highlighting source coordinates.
