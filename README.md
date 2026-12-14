# EdgeAI beta
Static preview: open public/index.html. Live AI requires configuration. This is a starter, not a production-ready subscription service.
1. Create a Supabase project, enable email confirmation, run schema.sql in SQL editor. Configure production SMTP, CAPTCHA and auth rate limits before public signup.
2. Install Node.js, run `npx wrangler login` in this directory.
3. Set each value using `npx wrangler secret put NAME`: SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_KEY, AI_API_KEY, AI_MODEL, AI_BASE_URL (OpenAI-compatible API root, typically ending /v1). Never put service or AI keys in frontend code. Verify provider commercial terms and set a hard spend limit.
4. Run `npx wrangler deploy`. Configure Supabase site URL and email redirect URLs to the deployed site. Test confirmation, sign-in, quota and AI responses.
5. Keep beta private until abuse controls, global spend limits, security review, privacy policy, terms, deletion flows and support are implemented. Monthly quota is atomic per user, but does not stop multiple-account abuse. Failed AI attempts count. All assistants are single-turn text tools, not autonomous agents. No history, files, browsing or admin UI yet.
6. Billing is intentionally disabled. Choose a payment provider approved for your Indian business and implement signed webhook verification, idempotency, subscription expiry/cancellation and server-side entitlement updates before enabling checkout. Never grant paid access from a browser callback. Plans are illustrative. Do not collect money until the service is tested.
