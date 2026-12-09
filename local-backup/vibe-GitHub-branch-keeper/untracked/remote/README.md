# Branch Keeper Remote MCP

This is the server-backed edition for the official OpenAI Plugins Directory.
The regular Codex/Antigravity plugin remains local-first and continues to use
SQLite. The remote edition is opt-in and stores only the branch records that a
user saves through the authenticated MCP service.

## Local development

```bash
npm install
npm test
vercel dev
```

The preview can run with `BRANCH_KEEPER_STORAGE=memory` for protocol tests. It
is intentionally not suitable for production because serverless memory is not
persistent or isolated across deployments.

## Production configuration

Create the table from [`supabase/schema.sql`](./supabase/schema.sql), then set
these server-only environment variables in Vercel:

```text
BRANCH_KEEPER_STORAGE=supabase
SUPABASE_URL=https://<project>.supabase.co
SUPABASE_SERVICE_ROLE_KEY=<server-only-key>
BRANCH_KEEPER_PUBLIC_URL=https://<deployment-host>
```

The service implements OAuth 2.1 authorization-code + PKCE endpoints for the
OpenAI host. Users create an account in the service authorization page; the
MCP resource validates bearer tokens and scopes every record by user id.

Do not expose `SUPABASE_SERVICE_ROLE_KEY` to the browser, MCP client, GitHub,
or plugin package. The local plugin never calls this service unless the user
explicitly installs and authorizes the remote edition.

## Endpoint surface

- `GET /health`
- `POST /mcp`
- `GET /.well-known/oauth-protected-resource`
- `GET /.well-known/oauth-authorization-server`
- `POST /oauth/register`
- `GET|POST /oauth/authorize`
- `POST /oauth/token`

The endpoint is stateless at the HTTP layer. Durable identity, OAuth grants,
and branch records live in the configured Supabase store.
