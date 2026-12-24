import { Outlet, useNavigate } from "react-router-dom";
import { Moon, Sun } from "lucide-react";
import toast from "react-hot-toast";

import AdminSidebar from "../components/layout/AdminSidebar";

import useAuth from "../hooks/useAuth";
import useTheme from "../hooks/useTheme";

export default function AdminLayout() {
  const { user, logout } = useAuth();
  const { theme, toggleTheme } = useTheme();

  const navigate = useNavigate();

  const name = user?.name || "Administrator";

  const initials = name
    .trim()
    .split(/\s+/)
    .slice(0, 2)
    .map((word) => word.charAt(0))
    .join("")
    .toUpperCase();

  const today = new Date().toLocaleDateString("en-IN", {
    weekday: "long",
    day: "numeric",
    month: "short",
  });

  async function handleLogout() {
    try {
      await logout();

      toast.success("Logged out successfully");

      navigate("/login", { replace: true });
    } catch {
      toast.error("Unable to sign out. Please try again.");
    }
  }

  return (
    <div
      data-theme={theme}
      className="dashboard-theme flex min-h-screen flex-col transition-colors duration-200 lg:flex-row"
    >
      {/* Sidebar */}

      <AdminSidebar onLogout={handleLogout} />

      {/* Main workspace */}

      <div className="min-w-0 flex-1">

        {/* Header */}

        <header className="sticky top-0 z-30 flex items-center justify-between gap-4 border-b border-[var(--workspace-border)] bg-[var(--workspace-surface)] px-4 py-4 sm:px-6 lg:px-8">

          <div>
            <h2 className="font-semibold">
              Administration
            </h2>

            <p className="mt-1 text-xs text-[var(--workspace-muted)]">
              {today}
            </p>
          </div>

          <div className="flex items-center gap-3 sm:gap-4">

            {/* Theme toggle */}

            <button
              type="button"
              onClick={toggleTheme}
              aria-label={
                theme === "dark"
                  ? "Switch to light theme"
                  : "Switch to dark theme"
              }
              title={
                theme === "dark"
                  ? "Switch to light theme"
                  : "Switch to dark theme"
              }
              className="flex h-10 w-10 items-center justify-center rounded-xl border border-[var(--workspace-border)] text-[var(--workspace-muted)] transition-colors hover:bg-[var(--workspace-hover)]"
            >
              {theme === "dark" ? (
                <Sun size={20} />
              ) : (
                <Moon size={20} />
              )}
            </button>

            <div className="hidden h-8 w-px bg-[var(--workspace-border)] sm:block" />

            {/* Administrator account */}

            <div className="flex items-center gap-3">

              <div className="hidden text-right sm:block">
                <p className="text-sm font-semibold">
                  {name}
                </p>

                <p className="mt-1 text-xs text-[var(--workspace-muted)]">
                  Admin account
                </p>
              </div>

              <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-indigo-500/10 text-sm font-semibold text-[var(--workspace-accent)]">
                {initials}
              </div>

            </div>

          </div>
        </header>

        {/* Page content */}

        <main className="mx-auto w-full max-w-[1600px] p-4 sm:p-6 lg:p-8">
          <Outlet />
        </main>

      </div>
    </div>
  );
}