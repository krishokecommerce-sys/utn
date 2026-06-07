# UTN Style Hub

A full-featured e-commerce platform built with TanStack Start, React, TypeScript, and Supabase.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ 
- npm or bun
- Supabase account

### Local Development

1. Clone the repository:
```bash
git clone <your-repo-url>
cd utn-style-hub
```

2. Install dependencies:
```bash
npm install
# or
bun install
```

3. Set up environment variables:
```bash
cp .env.example .env.local
# Edit .env.local with your Supabase credentials
```

4. Start the development server:
```bash
npm run dev
# or
bun dev
```

The application will be available at `http://localhost:5173`

## 📦 Project Structure

```
src/
├── components/        # Reusable UI components
│   ├── admin/        # Admin-specific components
│   ├── shop/         # Shop layout components
│   └── ui/           # UI library components
├── routes/           # Application routes
├── integrations/     # Third-party integrations (Supabase)
├── lib/              # Utilities and helpers
├── hooks/            # Custom React hooks
└── assets/           # Static assets
```

## 🔧 Configuration

### Environment Variables

Copy `.env.example` to `.env.local` and fill in your values:

```env
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=your_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
```

See [.env.example](.env.example) for all available variables.

## 🌐 Deployment

### Netlify Deployment

This project is fully configured for Netlify deployment. See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed instructions.

**Quick Deploy:**
1. Connect your GitHub repository to Netlify
2. Netlify automatically uses `netlify.toml` configuration
3. Add environment variables in Netlify dashboard
4. Deploy!

**Key Features:**
- ✅ Automatic serverless function deployment
- ✅ SPA routing configuration
- ✅ Security headers included
- ✅ Optimized caching strategy
- ✅ Environment variable management

See [DEPLOYMENT.md](DEPLOYMENT.md) for comprehensive deployment guide.

## 🗄️ Database

This project uses **Supabase** as the backend database and authentication provider.

### Supabase Setup

1. Create a project at [supabase.com](https://supabase.com)
2. Get your credentials from **Settings > API**
3. Configure environment variables (see above)
4. Run migrations if needed

### Database Migrations

Migrations are located in `supabase/migrations/`. To apply migrations:

```bash
# Using Supabase CLI (if installed)
supabase migration up
```

## 🔐 Security

- Environment variables are never committed to Git
- Service role keys are kept secret and server-side only
- All sensitive operations use server-side authentication
- CORS and security headers are configured

## 📝 Available Scripts

```bash
npm run dev          # Start development server
npm run build        # Build for production
npm run build:dev    # Build in development mode
npm run preview      # Preview production build locally
npm run lint         # Run ESLint
npm run format       # Format code with Prettier
```

## 🛠️ Technology Stack

- **Frontend:** React 19, TypeScript, TailwindCSS
- **Framework:** TanStack Start, TanStack Router
- **Backend:** Supabase, Nitro (serverless)
- **Database:** PostgreSQL (via Supabase)
- **Authentication:** Supabase Auth
- **Build Tool:** Vite
- **UI Components:** Radix UI + custom components
- **Form Handling:** React Hook Form + Zod validation
- **State Management:** React Query (TanStack Query)

## 📦 Key Dependencies

- `@tanstack/react-start` - Full-stack React framework
- `@tanstack/react-router` - Type-safe routing
- `@supabase/supabase-js` - Supabase client
- `zod` - Schema validation
- `react-hook-form` - Form management
- `recharts` - Data visualization
- `lucide-react` - Icon library

## 🎨 Styling

- TailwindCSS for utility-first styling
- Custom CSS in `src/styles.css`
- Component-based design with Radix UI primitives

## 🚀 Performance

- Optimized client-side bundle with tree-shaking
- Server-side rendering (SSR) for faster initial loads
- Automatic code splitting per route
- Efficient asset caching strategy

## 📋 Features

- **Shop Management** - Product catalog and shopping cart
- **Admin Panel** - Product, order, and customer management
- **Authentication** - Secure user authentication via Supabase
- **Responsive Design** - Mobile-first approach
- **Dashboard** - Admin analytics and reporting
- **Coupon System** - Discount and promotion management

## 🐛 Troubleshooting

### Build Issues
- Clear `.output` and `dist` directories: `rm -rf .output dist`
- Reinstall dependencies: `rm -rf node_modules && npm install`
- Check Node version: `node --version` (should be 18+)

### Supabase Connection Issues
- Verify environment variables are set correctly
- Check Supabase project is active and accessible
- Ensure firewall allows outbound HTTPS to Supabase

### Deployment Issues
- See [DEPLOYMENT.md](DEPLOYMENT.md) troubleshooting section
- Check Netlify deployment logs for build errors

## 📚 Documentation

- [Deployment Guide](DEPLOYMENT.md)
- [Environment Variables](.env.example)
- [TanStack Start Docs](https://tanstack.com/start/latest)
- [Supabase Docs](https://supabase.com/docs)
- [Netlify Docs](https://docs.netlify.com)

## 📄 License

[Add your license here]

## 🤝 Contributing

Contributions are welcome! Please feel free to submit pull requests.

## 📞 Support

For issues and questions:
1. Check the documentation files
2. Review troubleshooting sections
3. Open an issue on GitHub

---

**Made with ❤️ for e-commerce**
