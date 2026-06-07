# Netlify Deployment Guide

This guide explains how to deploy the UTN Style Hub application to Netlify with full Supabase integration.

## Prerequisites

- Netlify account (https://netlify.com)
- GitHub repository connected to your Netlify account
- Supabase project already created
- Supabase credentials (Project ID, URL, Publishable Key, Service Role Key)

## Deployment Steps

### 1. Connect to Netlify

#### Option A: GitHub Integration (Recommended)
1. Go to [Netlify](https://netlify.com)
2. Click "Add new site" > "Import an existing project"
3. Select "GitHub" and authorize Netlify
4. Choose your repository (`utn-style-hub`)
5. Netlify will automatically detect the build settings from `netlify.toml`

#### Option B: CLI Deployment
```bash
npm install -g netlify-cli
netlify login
netlify init
```

### 2. Configure Environment Variables

In your Netlify dashboard:

1. Navigate to **Site Settings** > **Build & Deploy** > **Environment**
2. Add the following environment variables:

#### Public Variables (Client-side)
```
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=eyJ0eXAiOiJKV1QiLCJhbGc... (your anon key)
VITE_SUPABASE_PROJECT_ID=your_project_id
```

#### Secret Variables (Server-side)
```
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_PUBLISHABLE_KEY=eyJ0eXAiOiJKV1QiLCJhbGc... (your anon key)
SUPABASE_SERVICE_ROLE_KEY=eyJ0eXAiOiJKV1QiLCJhbGc... (your service role key - KEEP SECRET)
SUPABASE_PROJECT_ID=your_project_id
```

### 3. Get Your Supabase Credentials

1. Go to your [Supabase dashboard](https://supabase.com/dashboard)
2. Select your project
3. Go to **Settings** > **API**
4. Copy:
   - `Project URL` → SUPABASE_URL / VITE_SUPABASE_URL
   - `anon public` key → SUPABASE_PUBLISHABLE_KEY / VITE_SUPABASE_PUBLISHABLE_KEY
   - `service_role secret` key → SUPABASE_SERVICE_ROLE_KEY (⚠️ KEEP SECRET)
   - `Project ID` from the URL

### 4. Trigger Deployment

Once environment variables are set, the next push to your main branch will trigger a deployment.

Or manually trigger:
1. In Netlify dashboard: **Deploys** > **Trigger deploy** > **Deploy site**

### 5. Verify Deployment

After deployment completes:
1. Check the Netlify URL provided in the dashboard
2. Verify that the application loads correctly
3. Test Supabase integration:
   - Check authentication flow
   - Verify database operations work
   - Test admin endpoints if applicable

## Troubleshooting

### Build Failures
- Check **Deploys** tab > latest deploy > **Deploy log**
- Ensure all environment variables are set correctly
- Verify Node.js version is 18+ (set in netlify.toml)

### Runtime Errors
- Check browser console and Netlify function logs
- Verify Supabase environment variables are correctly set
- Ensure Supabase URL is accessible from Netlify's servers

### Authentication Issues
- Verify VITE_SUPABASE_PUBLISHABLE_KEY is correct
- Check Supabase Auth settings allow your Netlify domain
- Add your Netlify URL to Supabase Auth allowed URLs:
  - Supabase Dashboard > **Authentication** > **URL Configuration**
  - Add: `https://your-netlify-domain.netlify.app`

## Configuration Files

- `netlify.toml` - Build and deployment configuration
- `.env.example` - Template for environment variables
- `vite.config.ts` - Vite build configuration
- `tsconfig.json` - TypeScript configuration

## Environment Variables Security

⚠️ **Important:** Never commit the real `.env` file to version control.

- ✅ The `SUPABASE_SERVICE_ROLE_KEY` must be set in Netlify as a secret variable only
- ✅ Never expose it in your code or browser
- ✅ Use Netlify's environment variable system to keep it secure
- ✅ GitHub Actions or other CI/CD should also use secrets

## Production Best Practices

1. **Enable Netlify Analytics** - Monitor performance and usage
2. **Set up Netlify Edge Functions** - For better performance
3. **Configure Custom Domain** - For professional appearance
4. **Enable HTTPS** - Automatic with Netlify
5. **Set up Branch Deploys** - Deploy from pull requests
6. **Configure Redirects** - Already done in netlify.toml
7. **Monitor Supabase** - Check database performance and auth logs

## Useful Resources

- [Netlify Documentation](https://docs.netlify.com)
- [Netlify Function Docs](https://docs.netlify.com/functions/overview/)
- [Supabase Documentation](https://supabase.com/docs)
- [TanStack Start Documentation](https://tanstack.com/start/latest)

## Support

For issues:
1. Check Netlify deployment logs: **Deploys** > Your Deploy > **Deploy Log**
2. Check Netlify function logs: **Functions** tab in Netlify dashboard
3. Check browser console for client-side errors
4. Review Supabase logs in Supabase dashboard

## Next Steps

After successful deployment:
1. Test all features on production
2. Set up monitoring and error tracking
3. Configure custom domain if needed
4. Set up automatic deploys from Git
5. Review Netlify analytics regularly
