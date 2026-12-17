
import { useState } from "react";

const questions = [
  {
    question: "What is inheritance in Java?",
    answer:
      "Inheritance allows a child class to inherit accessible members from a parent class. Java uses the extends keyword for class inheritance.",
    page: 1,
    section: "Inheritance",
  },
  {
    question: "What is an exception?",
    answer:
      "An exception is an event that disrupts the normal flow of program execution.",
    page: 2,
    section: "Exception",
  },
  {
    question: "What is Spring Boot?",
    answer:
      "The selected document does not contain sufficient information to answer this question.",
    page: null,
    section: null,
  },
];

const pages = {
  1: {
    title: "Java Programming Fundamentals",
    sections: [
      {
        heading: "Introduction to Java",
        text: "Java is a general-purpose programming language. Java programs are compiled into bytecode, which can execute on a compatible Java Virtual Machine.",
      },
      {
        heading: "Class and Object",
        text: "A class defines the structure and behavior of objects. An object is an instance of a class.",
      },
      {
        heading: "Inheritance",
        text: "Inheritance allows a child class to inherit accessible members from a parent class. Java uses the extends keyword for class inheritance.",
      },
    ],
  },
  2: {
    title: "Java Exception Handling",
    sections: [
      {
        heading: "Exception",
        text: "An exception is an event that disrupts the normal flow of program execution.",
      },
      {
        heading: "Try and Catch",
        text: "The try block contains code that may throw an exception. The catch block handles a matching exception.",
      },
    ],
  },
};

function App() {
  const [selected, setSelected] = useState(0);
  const [page, setPage] = useState(1);

  const result = questions[selected];

  return (
    <div className="app">
      <header className="topbar">
        <div className="brand">
          <div className="logo">IS</div>
          <div>
            <h1>IntelliStudy</h1>
            <p>AI-powered document learning</p>
          </div>
        </div>

        <span className="prototype-label">UI Prototype</span>
      </header>

      <main className="workspace">
        <aside className="sidebar">
          <h2>Document Library</h2>

          <div className="document">
            <div className="file-tag">PDF</div>
            <div>
              <strong>java-basics.pdf</strong>
              <small>2 pages · Sample document</small>
            </div>
          </div>

          <h3>Try a sample question</h3>

          {questions.map((item, index) => (
            <button
              key={item.question}
              className={`question-button ${
                selected === index ? "active" : ""
              }`}
              onClick={() => setSelected(index)}
            >
              {item.question}
            </button>
          ))}

          <div className="sidebar-note">
            Demonstration mode. No documents are sent
            to an AI service.
          </div>
        </aside>

        <section className="chat-panel">
          <div className="panel-heading">
            <h2>Study Assistant</h2>
            <p>Explore answers with supporting sources.</p>
          </div>

          <div className="conversation">
            <div className="user-message">
              <small>Your question</small>
              <p>{result.question}</p>
            </div>

            <div className="answer">
              <div className="assistant-name">
                <div className="ai-icon">AI</div>
                <strong>IntelliStudy Assistant</strong>
              </div>

              <p>{result.answer}</p>

              {result.page !== null ? (
                <button
                  className="citation"
                  onClick={() => setPage(result.page)}
                >
                  View source · Page {result.page}
                </button>
              ) : (
                <div className="warning">
                  Insufficient document evidence
                </div>
              )}
            </div>
          </div>

          <div className="chat-footer">
            Select a sample question from the
            document library to test the prototype.
          </div>
        </section>

        <section className="preview-panel">
          <div className="panel-heading">
            <h2>Source Preview</h2>
            <p>java-basics.pdf</p>
          </div>

          <div className="page-controls">
            <button
              onClick={() => setPage(page - 1)}
              disabled={page === 1}
            >
              Previous
            </button>

            <span>Page {page} of 2</span>

            <button
              onClick={() => setPage(page + 1)}
              disabled={page === 2}
            >
              Next
            </button>
          </div>

          <article className="paper">
            <h2>{pages[page].title}</h2>

            {pages[page].sections.map((section) => (
              <section key={section.heading}>
                <h3>{section.heading}</h3>

                <p
                  className={
                    result.page === page &&
                    result.section === section.heading
                      ? "highlighted"
                      : ""
                  }
                >
                  {section.text}
                </p>
              </section>
            ))}
          </article>

          <p className="preview-note">
            Simulated document preview for UI research.
          </p>
        </section>
      </main>
    </div>
  );
}

export default App;
