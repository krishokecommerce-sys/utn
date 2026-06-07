# 📖 Quick Reference Guide

Fast lookup guide for common deployment tasks.

## 🚀 Deploy in 5 Minutes

```bash
# 1. Get Supabase credentials from https://supabase.com/dashboard
# 2. Create .env.local with credentials
cp .env.example .env.local
# Edit with your values

# 3. Test locally
npm run dev

# 4. Push to GitHub
git add netlify.toml .env.example .gitignore README.md *.md verify-deployment.sh
git commit -m "Add Netlify deployment configuration"
git push origin main

# 5. Go to https://app.netlify.com
# - Connect repository
# - Add environment variables from .env.example
# - Deploy!
```

## 📋 Environment Variables Needed

### For Netlify Dashboard
```
VITE_SUPABASE_URL = https://your-project.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY = eyJ0eXAi...
VITE_SUPABASE_PROJECT_ID = your-project-id
SUPABASE_URL = https://your-project.supabase.co
SUPABASE_PUBLISHABLE_KEY = eyJ0eXAi...
SUPABASE_SERVICE_ROLE_KEY = eyJ0eXAi... (mark as secret)
SUPABASE_PROJECT_ID = your-project-id
```

### Where to Get Them
1. Go to [supabase.com/dashboard](https://supabase.com/dashboard)
2. Select your project
3. Go to **Settings → API**
4. Copy values to Netlify Site Settings → Environment

## 🔗 Key URLs

| What | URL |
|------|-----|
| Netlify Dashboard | https://app.netlify.com |
| Supabase Dashboard | https://supabase.com/dashboard |
| Your Supabase API | Check .env.example SUPABASE_URL |
| Your Live Site | https://your-site.netlify.app |

## 🔧 Common Tasks

### Check Deployment Status
→ Go to Netlify Dashboard → **Deploys** tab

### View Build Logs
→ Netlify Dashboard → **Deploys** → Your Deployment → **Deploy Log**

### Update Environment Variables
→ Netlify Dashboard → **Site Settings** → **Build & Deploy** → **Environment**

### View Function Logs
→ Netlify Dashboard → **Functions** tab → select function

### Rollback Deployment
→ Netlify Dashboard → **Deploys** → select old deploy → **Publish Deploy**

## 🐛 Debug Checklist

If something's not working:

```bash
# 1. Check local env variables
cat .env.local  # (but don't commit!)

# 2. Check build locally
npm run build

# 3. Preview build
npm run preview

# 4. Run verification
./verify-deployment.sh

# 5. Check Netlify logs (in dashboard)
# 6. Check browser console (F12)
# 7. Check Supabase logs (Supabase Dashboard)
```

## 📱 Test in Production

After deployment:
1. Visit your Netlify URL
2. Open browser DevTools (F12)
3. Check Console tab (no errors?)
4. Check Network tab (all requests successful?)
5. Test each feature (auth, database, etc.)

## 🔐 Security Checklist

✅ Before going live:
- [ ] `SUPABASE_SERVICE_ROLE_KEY` is marked as secret in Netlify
- [ ] `.env` files are in `.gitignore`
- [ ] No credentials in source code
- [ ] HTTPS enabled (automatic on Netlify)
- [ ] Supabase RLS policies configured

## 📊 File Reference

```
netlify.toml               ← Netlify config
.env.example              ← Env variables template
verify-deployment.sh      ← Verification script
README.md                 ← Project overview
DEPLOYMENT.md             ← Deployment guide
SUPABASE_SETUP.md         ← Supabase guide
DEPLOYMENT_CHECKLIST.md   ← Pre-deploy checklist
SETUP_COMPLETE.md         ← This setup summary
QUICK_REFERENCE.md        ← This file
```

## 🎯 Deployment Flow

```
1. Connect GitHub to Netlify
        ↓
2. Add environment variables
        ↓
3. Netlify auto-detects netlify.toml
        ↓
4. Runs: npm run build
        ↓
5. Publishes dist/ folder
        ↓
6. Your site is live! 🎉
```

## 💡 Pro Tips

### Monitor Performance
- Netlify Dashboard → **Analytics**
- Set up budget alerts

### Custom Domain
- Netlify Dashboard → **Domain Settings**
- Add your custom domain (requires DNS config)

### Branch Deploys
- Netlify Dashboard → **Deploy Settings**
- Enable "Deploy previews" for pull requests

### Automatic Deploys
- Enabled by default when connected to GitHub
- Push to main = automatic deploy

### Cache Management
- Production: assets cached 1 year (hash in filename)
- HTML: not cached (always fresh)
- Configure in netlify.toml if needed

## 🔔 Important Reminders

⚠️ **NEVER:**
- Commit `.env` files
- Share `SUPABASE_SERVICE_ROLE_KEY`
- Expose secrets in client code (browser-side)

✅ **ALWAYS:**
- Use Netlify dashboard for secrets
- Keep service role key server-side only
- Use VITE_ prefix for public values only
- Test in production after deploy

## 📞 Quick Help

### "Build fails"
→ Check Netlify deploy log

### "Auth doesn't work"
→ Check Supabase URL config has your Netlify domain

### "Database errors"
→ Check Supabase service role key in Netlify env

### "Environment variables not loading"
→ Redeploy after adding variables

### "CORS errors"
→ Check Netlify headers in netlify.toml

## 🚀 Next Steps

1. ✅ Read DEPLOYMENT.md
2. ✅ Read SUPABASE_SETUP.md
3. ✅ Get Supabase credentials
4. ✅ Set .env.local locally
5. ✅ Test with npm run dev
6. ✅ Push to GitHub
7. ✅ Connect to Netlify
8. ✅ Add env variables
9. ✅ Deploy!
10. ✅ Test production

---

**All set?** Check [DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md) before going live!
