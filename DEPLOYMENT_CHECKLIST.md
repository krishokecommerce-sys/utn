# Netlify & Supabase Deployment Checklist

Complete this checklist before deploying to Netlify.

## ✅ Pre-Deployment Setup

### Files Created/Updated
- [x] `netlify.toml` - Netlify build and deployment configuration
- [x] `.env.example` - Environment variables template
- [x] `DEPLOYMENT.md` - Netlify deployment guide
- [x] `SUPABASE_SETUP.md` - Supabase configuration guide
- [x] `README.md` - Project documentation
- [x] `.gitignore` - Updated with env and Netlify entries
- [x] `verify-deployment.sh` - Deployment verification script

### Project Configuration
- [x] TanStack Start framework configured
- [x] Nitro serverless runtime ready
- [x] Vite build optimization configured
- [x] TypeScript strict mode enabled
- [x] Supabase client integration ready
- [x] Supabase server-side integration ready

## 🔧 Supabase Setup

### Local Development
- [ ] Create Supabase account at https://supabase.com
- [ ] Create new Supabase project
- [ ] Get Project ID from project settings
- [ ] Get Project URL from Settings > API
- [ ] Get Anon Key (VITE_SUPABASE_PUBLISHABLE_KEY)
- [ ] Get Service Role Key (SUPABASE_SERVICE_ROLE_KEY)
- [ ] Create `.env.local` with all Supabase credentials
- [ ] Test local development: `npm run dev`
- [ ] Verify Supabase connection works

### Database Setup
- [ ] Run database migrations (if any)
- [ ] Create RLS policies (see SUPABASE_SETUP.md)
- [ ] Enable Row Level Security on tables
- [ ] Set up authentication providers
- [ ] Test database operations locally

## 🌐 Netlify Setup

### 1. Connect Repository
- [ ] Have GitHub account with repository
- [ ] Go to https://app.netlify.com
- [ ] Click "New site from Git"
- [ ] Connect GitHub and select repository
- [ ] Netlify auto-detects netlify.toml

### 2. Configure Build Settings
- [ ] Verify build command: `npm run build`
- [ ] Verify publish directory: `dist`
- [ ] Verify Node version: 20 (in netlify.toml)

### 3. Set Environment Variables

Go to **Site Settings → Build & Deploy → Environment** and add:

**Public Variables (can be in build):**
- [ ] `SUPABASE_PROJECT_ID` - From Supabase settings
- [ ] `SUPABASE_PUBLISHABLE_KEY` - Anon key
- [ ] `SUPABASE_URL` - Project URL
- [ ] `VITE_SUPABASE_PROJECT_ID` - Same as above
- [ ] `VITE_SUPABASE_PUBLISHABLE_KEY` - Same anon key
- [ ] `VITE_SUPABASE_URL` - Same project URL

**Secret Variables (server-side only):**
- [ ] `SUPABASE_SERVICE_ROLE_KEY` - **Mark as secret!**

### 4. Verify Deployment
- [ ] Trigger initial deploy
- [ ] Check deployment logs for errors
- [ ] Wait for deployment to complete
- [ ] Visit deployed site URL
- [ ] Check browser console for errors

## 🔐 Security Configuration

### Supabase Authentication URLs
1. Go to Supabase Dashboard
2. Go to **Authentication → URL Configuration**
3. Add these URLs:
   - [ ] Site URL: `https://your-site-name.netlify.app`
   - [ ] Redirect URLs: `https://your-site-name.netlify.app`
   - [ ] Include: `https://your-site-name.netlify.app/auth/callback`
   - [ ] Keep: `http://localhost:5173` for local dev

### Security Headers
- [x] CORS headers configured in netlify.toml
- [x] X-Content-Type-Options header configured
- [x] X-Frame-Options header configured
- [x] XSS protection headers configured
- [x] Cache control headers configured

## 🧪 Testing Checklist

### Functionality Tests
- [ ] Test home page loads
- [ ] Test product catalog
- [ ] Test shopping cart functionality
- [ ] Test checkout process
- [ ] Test user authentication (sign up, login)
- [ ] Test user account management
- [ ] Test admin panel access (if applicable)
- [ ] Test product management (if admin)
- [ ] Test order management (if admin)

### Performance Tests
- [ ] Check page load times
- [ ] Check Lighthouse scores
- [ ] Verify no console errors
- [ ] Verify no network errors
- [ ] Test on mobile devices

### Supabase Integration Tests
- [ ] Verify authentication works
- [ ] Verify database queries work
- [ ] Verify file storage (if used)
- [ ] Check Supabase logs for errors
- [ ] Verify RLS policies are enforced

### Netlify Specific Tests
- [ ] Test serverless functions work
- [ ] Test redirects work (SPA routing)
- [ ] Check Netlify analytics
- [ ] Verify environment variables are loaded
- [ ] Test both desktop and mobile

## 🚀 Production Readiness

### Code Quality
- [ ] Run linter: `npm run lint`
- [ ] Fix any linting issues
- [ ] No console errors in production
- [ ] No console warnings (minimize)
- [ ] All TypeScript types correct

### Performance Optimization
- [ ] Bundle size is reasonable
- [ ] Unused dependencies removed
- [ ] Images optimized
- [ ] CSS is minified
- [ ] JavaScript is tree-shaken

### Documentation
- [ ] README.md is updated
- [ ] DEPLOYMENT.md is complete
- [ ] SUPABASE_SETUP.md covers all steps
- [ ] .env.example has all variables
- [ ] Comments in code where needed

## 📊 Monitoring & Logging

### Netlify Monitoring
- [ ] Analytics enabled in Netlify dashboard
- [ ] Performance monitored
- [ ] Deployment logs checked regularly
- [ ] Function logs monitored

### Supabase Monitoring
- [ ] Database logs reviewed
- [ ] Authentication logs checked
- [ ] Query performance monitored
- [ ] Storage usage tracked

## 🔄 Continuous Deployment

### Git Workflow
- [ ] Commits follow naming conventions
- [ ] Pull requests reviewed before merge
- [ ] Main branch is always deployable
- [ ] Hotfixes have quick turnaround

### Deployment Process
- [ ] Merge to main triggers automatic deploy
- [ ] Check deploy logs immediately
- [ ] Verify production site works
- [ ] Monitor for errors in first 30 mins

## 🆘 Rollback Plan

- [ ] Know how to rollback Netlify deployment
- [ ] Have backup database credentials
- [ ] Know how to restore from Supabase backup
- [ ] Have communication plan for incidents
- [ ] Emergency contact list prepared

## 📋 Post-Deployment

### Day 1 After Deployment
- [ ] Monitor for errors and issues
- [ ] Check user feedback
- [ ] Verify analytics data
- [ ] Test all critical features
- [ ] Confirm backup status

### Weekly Checks
- [ ] Review performance metrics
- [ ] Check error logs
- [ ] Verify backup status
- [ ] Test recovery procedures
- [ ] Update monitoring alerts

### Monthly Reviews
- [ ] Analyze usage patterns
- [ ] Review security logs
- [ ] Update dependencies (if needed)
- [ ] Plan improvements
- [ ] Optimize performance

## 📞 Support Resources

- **Netlify Docs:** https://docs.netlify.com
- **Supabase Docs:** https://supabase.com/docs
- **TanStack Start:** https://tanstack.com/start/latest
- **Deployment Guide:** See [DEPLOYMENT.md](DEPLOYMENT.md)
- **Supabase Setup:** See [SUPABASE_SETUP.md](SUPABASE_SETUP.md)

## ✨ Quick Deploy Command Reference

```bash
# Local development
npm run dev

# Build for production
npm run build

# Preview production locally
npm run preview

# Lint code
npm run lint

# Format code
npm run format

# Verify deployment setup
./verify-deployment.sh
```

## 🎯 Final Steps

1. **Verify all checkboxes above are complete**
2. **Run verification script:** `./verify-deployment.sh`
3. **Push to GitHub:** `git push origin main`
4. **Watch Netlify deployment** in dashboard
5. **Test production site** thoroughly
6. **Monitor** for first 24 hours
7. **Document** any issues encountered
8. **Celebrate! 🎉**

---

**Last Updated:** 2026-06-06

**Next Review Date:** 

**Deployed By:** 

**Notes:**
