# Supabase Configuration Guide

This guide explains how to properly set up and configure Supabase for production deployment on Netlify.

## 📌 Overview

The project is already integrated with Supabase through:
- Client-side auth: `src/integrations/supabase/client.ts`
- Server-side admin: `src/integrations/supabase/client.server.ts`
- Middleware: `src/integrations/supabase/auth-middleware.ts`
- Type definitions: `src/integrations/supabase/types.ts`

## 🚀 Setting Up Supabase

### Step 1: Create a Supabase Project

1. Go to [supabase.com](https://supabase.com)
2. Sign in with GitHub or create an account
3. Click "New Project"
4. Fill in project details:
   - **Name:** (e.g., "utn-style-hub")
   - **Database Password:** Create a strong password
   - **Region:** Choose closest to your users
   - **Pricing Plan:** Choose appropriate tier

### Step 2: Get Your Project Credentials

Once your project is created:

1. Go to **Settings** → **API**
2. You'll see:
   - **Project URL** - Your Supabase endpoint
   - **anon public** - Public API key (safe for browser)
   - **service_role secret** - Admin key (keep secret!)

Example credentials layout:
```
Project URL:              https://your-project-id.supabase.co
Anon Key (public):        eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Service Role Key (secret):eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Project ID:               your-project-id (from URL)
```

### Step 3: Configure Project Credentials

#### Local Development (.env.local)

Create `.env.local` file:
```env
SUPABASE_PROJECT_ID=your-project-id
SUPABASE_PUBLISHABLE_KEY=your_anon_key
SUPABASE_URL=https://your-project-id.supabase.co
VITE_SUPABASE_PROJECT_ID=your-project-id
VITE_SUPABASE_PUBLISHABLE_KEY=your_anon_key
VITE_SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
```

**Important:** Never commit `.env.local` to Git. Use `.env.example` as template.

#### Production (Netlify Dashboard)

1. Go to Netlify Site Settings
2. Navigate to **Build & Deploy** → **Environment**
3. Add these variables:

**Public Variables (visible in build):**
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_PUBLISHABLE_KEY`
- `VITE_SUPABASE_PROJECT_ID`
- `SUPABASE_URL`
- `SUPABASE_PUBLISHABLE_KEY`
- `SUPABASE_PROJECT_ID`

**Secret Variables (hidden, server-side only):**
- `SUPABASE_SERVICE_ROLE_KEY` - ⚠️ Mark as secret!

## 🔐 Security Best Practices

### Environment Variables Classification

```
┌─────────────────────────────────────────────┐
│           ENVIRONMENT VARIABLES              │
├─────────────────────────────────────────────┤
│ PUBLIC (can be in browser)                  │
│  - VITE_SUPABASE_URL                       │
│  - VITE_SUPABASE_PUBLISHABLE_KEY           │
│  - VITE_SUPABASE_PROJECT_ID                │
├─────────────────────────────────────────────┤
│ PRIVATE (server-side only)                  │
│  - SUPABASE_SERVICE_ROLE_KEY ⚠️            │
│  - SUPABASE_URL                            │
│  - SUPABASE_PUBLISHABLE_KEY                │
│  - SUPABASE_PROJECT_ID                     │
└─────────────────────────────────────────────┘
```

### Key Security Rules

✅ **DO:**
- Use `process.env` for server-side only code
- Mark `SUPABASE_SERVICE_ROLE_KEY` as secret in Netlify
- Rotate service role keys periodically
- Use Row Level Security (RLS) policies
- Validate all input data

❌ **DON'T:**
- Expose `SUPABASE_SERVICE_ROLE_KEY` in client code
- Commit `.env` files with real credentials
- Use `VITE_` prefix for secret variables
- Bypass RLS policies in server code
- Share credentials via email or chat

## 🛡️ Setting Up Row Level Security (RLS)

RLS ensures users can only access their own data:

### Enable RLS on Tables

In Supabase dashboard:

1. Go to **SQL Editor**
2. Run SQL for each table:

```sql
-- Example: Enable RLS on products table
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Example: Enable RLS on orders table
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- Example: Enable RLS on customers table
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
```

### Create RLS Policies

```sql
-- Allow users to view their own orders
CREATE POLICY "Users can view their own orders"
  ON orders
  FOR SELECT
  USING (user_id = auth.uid());

-- Allow users to insert their own orders
CREATE POLICY "Users can insert their own orders"
  ON orders
  FOR INSERT
  WITH CHECK (user_id = auth.uid());

-- Admin policy (if needed)
CREATE POLICY "Admins can view all orders"
  ON orders
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM admin_users
      WHERE admin_users.user_id = auth.uid()
    )
  );
```

## 🔐 Authentication Setup

### Enable Auth Providers

1. Go to Supabase Dashboard → **Authentication** → **Providers**
2. Enable desired providers:
   - Email/Password (default)
   - OAuth (Google, GitHub, etc.)
   - Magic Link
   - SMS (with Twilio)

### Configure Auth URLs

In Supabase Dashboard → **Authentication** → **URL Configuration**:

Add your site URLs:
```
Site URL:        https://your-netlify-domain.netlify.app
Redirect URLs:   https://your-netlify-domain.netlify.app
                 https://your-netlify-domain.netlify.app/auth/callback
                 http://localhost:5173 (for local dev)
```

## 🗄️ Database Management

### Running Migrations

Migrations are in `supabase/migrations/`

With Supabase CLI:
```bash
# Install CLI
npm install -g supabase

# Link to project
supabase link --project-ref your-project-id

# Run migrations
supabase migration up
```

### Backup and Recovery

1. **Automatic Backups:** Supabase keeps automatic daily backups
2. **Manual Backup:**
   - Dashboard → **Backups** → **Create Manual Backup**
3. **Restore from Backup:**
   - Dashboard → **Backups** → select backup → **Restore**

## 📊 Monitoring and Logs

### Check Database Health

1. Dashboard → **Database** → **Logs**
2. Monitor:
   - Query performance
   - Error logs
   - Connection issues

### Authentication Logs

1. Dashboard → **Authentication** → **Users**
2. View:
   - User sign-ups
   - Login activity
   - Authentication errors

### API Usage

1. Dashboard → **Reports**
2. Monitor:
   - API calls
   - Storage usage
   - Real-time connections

## 🐛 Troubleshooting

### "Missing Supabase environment variables"

**Cause:** Environment variables not set in build/runtime

**Solution:**
1. Check Netlify Site Settings → Environment
2. Verify all required variables are set
3. Trigger a new deploy
4. Check deploy logs

### "CORS Error" when connecting

**Cause:** Your Netlify domain not added to Supabase allowed URLs

**Solution:**
1. Go to Supabase → Authentication → URL Configuration
2. Add your Netlify domain:
   ```
   https://your-site.netlify.app
   ```
3. Save and redeploy

### "RLS policies preventing access"

**Cause:** Row Level Security denying valid requests

**Solution:**
1. Check RLS policies: Dashboard → SQL Editor
2. Verify `auth.uid()` is set correctly
3. Test with admin client (`SUPABASE_SERVICE_ROLE_KEY`) first
4. Debug in browser console

### Service role key not working in server functions

**Cause:** Server-side code isn't accessing environment variables correctly

**Solution:**
```typescript
// ✓ Correct - Uses process.env (server-side)
const client = createClient(
  process.env.SUPABASE_URL,
  process.env.SUPABASE_SERVICE_ROLE_KEY
);

// ✗ Wrong - Uses import.meta.env (client-side)
const client = createClient(
  import.meta.env.VITE_SUPABASE_URL,
  import.meta.env.VITE_SUPABASE_SERVICE_ROLE_KEY
);
```

## 🔄 Updating Credentials

If you need to rotate credentials:

1. **Generate new keys:**
   - Dashboard → Settings → API → Regenerate
   - ⚠️ This invalidates old keys!

2. **Update environment variables:**
   - Local: Update `.env.local`
   - Production: Update Netlify environment variables
   - Redeploy after updating

3. **Verify connections:**
   - Test auth flow
   - Test database queries
   - Check admin operations

## 📚 Additional Resources

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase CLI Docs](https://supabase.com/docs/guides/cli)
- [Authentication Guide](https://supabase.com/docs/guides/auth)
- [RLS Guide](https://supabase.com/docs/guides/auth/row-level-security)
- [Database Guide](https://supabase.com/docs/guides/database/overview)

## ✅ Deployment Checklist

Before going live:

- [ ] Supabase project created and configured
- [ ] Environment variables set in Netlify dashboard
- [ ] Netlify domain added to Supabase allowed URLs
- [ ] RLS policies configured on all tables
- [ ] Authentication providers enabled
- [ ] Database migrations applied
- [ ] Tested authentication flow
- [ ] Tested database operations
- [ ] Tested admin operations
- [ ] Backup and recovery plan in place
- [ ] Monitoring and logging configured

---

For more help, see:
- [DEPLOYMENT.md](DEPLOYMENT.md) - Netlify deployment guide
- [README.md](README.md) - Project overview
- [.env.example](.env.example) - Environment variables reference
