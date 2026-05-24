import { Counter } from "./_components/counter";

export default function HomePage() {
  return (
    <main style={{ padding: "2rem", fontFamily: "system-ui, sans-serif" }}>
      <h1>App</h1>
      <p>
        Combined Next.js app: UI, API routes, and Supabase live in this single
        package.
      </p>
      <Counter />
      <p>
        Try the API: <code>GET /api/health</code>
      </p>
    </main>
  );
}
