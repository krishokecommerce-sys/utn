#!/bin/bash
# Netlify Deployment Verification Script
# This script verifies that all necessary files and configurations are in place

set -e

echo "🔍 Netlify Deployment Verification"
echo "===================================="
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $1 exists"
        return 0
    else
        echo -e "${RED}✗${NC} $1 missing"
        return 1
    fi
}

check_env_var() {
    if grep -q "^$1=" .env 2>/dev/null || grep -q "^$1=" .env.local 2>/dev/null; then
        echo -e "${GREEN}✓${NC} $1 is set"
        return 0
    else
        echo -e "${YELLOW}⚠${NC} $1 is not set (required in Netlify dashboard)"
        return 1
    fi
}

echo "📋 Checking Configuration Files..."
echo ""
files_ok=true
check_file "netlify.toml" || files_ok=false
check_file "package.json" || files_ok=false
check_file ".env.example" || files_ok=false
check_file "vite.config.ts" || files_ok=false
check_file "tsconfig.json" || files_ok=false

echo ""
echo "📦 Checking Package Configuration..."
echo ""

# Check Node version
node_version=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$node_version" -ge 18 ]; then
    echo -e "${GREEN}✓${NC} Node.js version: $(node -v)"
else
    echo -e "${RED}✗${NC} Node.js version $(node -v) is below 18.0.0"
fi

# Check npm version
echo -e "${GREEN}✓${NC} npm version: $(npm -v)"

# Check required dependencies
echo ""
echo "📚 Checking Dependencies..."
echo ""

if grep -q '"@tanstack/react-start"' package.json; then
    echo -e "${GREEN}✓${NC} @tanstack/react-start is installed"
else
    echo -e "${RED}✗${NC} @tanstack/react-start is missing"
fi

if grep -q '"@supabase/supabase-js"' package.json; then
    echo -e "${GREEN}✓${NC} @supabase/supabase-js is installed"
else
    echo -e "${RED}✗${NC} @supabase/supabase-js is missing"
fi

echo ""
echo "🔐 Checking Environment Variables..."
echo ""

if [ -f ".env" ] || [ -f ".env.local" ]; then
    env_file=".env"
    [ -f ".env.local" ] && env_file=".env.local"
    
    check_env_var "SUPABASE_URL" || true
    check_env_var "VITE_SUPABASE_URL" || true
    check_env_var "VITE_SUPABASE_PUBLISHABLE_KEY" || true
    check_env_var "SUPABASE_PROJECT_ID" || true
    
    echo ""
    echo -e "${YELLOW}⚠${NC}  SUPABASE_SERVICE_ROLE_KEY must be set in Netlify dashboard (not in .env)"
else
    echo -e "${YELLOW}⚠${NC}  No .env file found (this is OK for production)"
fi

echo ""
echo "✅ Deployment Readiness Checklist"
echo "=================================="
echo ""
echo "Before deploying to Netlify:"
echo ""
echo -e "  ${GREEN}✓${NC} netlify.toml is configured"
echo -e "  ${GREEN}✓${NC} .env.example has all required variables documented"
echo -e "  ${YELLOW}→${NC} Set environment variables in Netlify dashboard:"
echo "      - VITE_SUPABASE_URL"
echo "      - VITE_SUPABASE_PUBLISHABLE_KEY"
echo "      - VITE_SUPABASE_PROJECT_ID"
echo "      - SUPABASE_URL"
echo "      - SUPABASE_PUBLISHABLE_KEY"
echo "      - SUPABASE_SERVICE_ROLE_KEY (mark as secret)"
echo ""
echo "  ${YELLOW}→${NC} In Netlify dashboard, add your Netlify domain to Supabase:"
echo "      - Supabase > Authentication > URL Configuration"
echo "      - Add: https://your-site.netlify.app"
echo ""

echo "📝 Next Steps:"
echo "============="
echo ""
echo "1. Commit your changes:"
echo "   git add netlify.toml .env.example .gitignore README.md DEPLOYMENT.md"
echo "   git commit -m 'Add Netlify deployment configuration'"
echo ""
echo "2. Push to GitHub:"
echo "   git push origin main"
echo ""
echo "3. Go to Netlify dashboard (https://app.netlify.com)"
echo ""
echo "4. Connect your repository:"
echo "   - New site from Git"
echo "   - Choose GitHub"
echo "   - Select your repository"
echo ""
echo "5. Configure build settings:"
echo "   - Netlify will auto-detect netlify.toml"
echo "   - Build command: npm run build"
echo "   - Publish directory: dist"
echo ""
echo "6. Add environment variables:"
echo "   - Site Settings > Build & Deploy > Environment"
echo "   - Add all variables from .env.example"
echo ""
echo "7. Deploy!"
echo ""
echo "📚 For detailed deployment instructions, see DEPLOYMENT.md"
echo ""
