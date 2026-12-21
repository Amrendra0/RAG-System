
import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import { Toaster } from "react-hot-toast";
import { AuthProvider } from "./context/AuthContext";

import App from "./App.jsx";
import "./index.css";

async function enableMocking() {
  if (!import.meta.env.DEV) {
    return;
  }

  const { worker } = await import("./mocks/browser");

  return worker.start({
    onUnhandledRequest: "bypass",
  });
}

enableMocking()
  .then(() => {
    createRoot(document.getElementById("root")).render(
      <StrictMode>
        <AuthProvider>
          <App />
        </AuthProvider>

        <Toaster
          position="top-right"
          toastOptions={{
            style: {
              background: "#1e293b",
              color: "#ffffff",
              border: "1px solid #334155",
            },
          }}
        />
      </StrictMode>
    );
  })
  .catch((error) => {
    console.error("Application initialization failed:", error);

    document.getElementById("root").textContent =
      "Application initialization failed. Check the console.";
  });
