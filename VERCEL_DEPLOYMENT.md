# Vercel Deployment Guide for Joy Massage Website

This guide explains how to deploy your full-stack Joy Massage website to Vercel.

## Prerequisites

- Vercel account (https://vercel.com)
- GitHub repository with your code pushed
- Environment variables configured

## Step 1: Push Code to GitHub

First, ensure all changes are committed and pushed to GitHub:

```bash
git add .
git commit -m "Add Vercel deployment configuration"
git push user_github main
```

## Step 2: Configure Environment Variables on Vercel

Before deploying, you need to set up environment variables in Vercel. These are **critical** for your full-stack app to work.

### Required Environment Variables

Add these in Vercel Project Settings → Environment Variables:

```
DATABASE_URL=your_mysql_database_url
JWT_SECRET=your_jwt_secret_key
VITE_APP_ID=your_manus_app_id
OAUTH_SERVER_URL=your_oauth_server_url
VITE_OAUTH_PORTAL_URL=your_oauth_portal_url
OWNER_OPEN_ID=your_owner_open_id
OWNER_NAME=your_owner_name
BUILT_IN_FORGE_API_URL=your_forge_api_url
BUILT_IN_FORGE_API_KEY=your_forge_api_key
VITE_FRONTEND_FORGE_API_KEY=your_frontend_forge_key
VITE_FRONTEND_FORGE_API_URL=your_frontend_forge_url
VITE_ANALYTICS_ENDPOINT=your_analytics_endpoint
VITE_ANALYTICS_WEBSITE_ID=your_analytics_website_id
```

**Note:** These values should be provided by your Manus project dashboard. You can find them in the Secrets section of your project.

## Step 3: Deploy on Vercel

### Option A: Via GitHub Integration (Recommended)

1. Go to https://vercel.com/new
2. Click "Import Git Repository"
3. Select your GitHub repository: `wurenke/copy-of-joy-massage-foot-and-body`
4. Configure project settings:
   - **Framework Preset**: Other
   - **Build Command**: `pnpm install && pnpm build`
   - **Output Directory**: `dist`
   - **Install Command**: `pnpm install --frozen-lockfile`
5. Add all environment variables (see Step 2)
6. Click "Deploy"

### Option B: Via Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Login to Vercel
vercel login

# Deploy
vercel --prod
```

## Step 4: Configure Database

After deployment, your Vercel app needs a MySQL database connection. Options:

### Option 1: Use Manus Database (Recommended)
- Your database is already set up in Manus
- Use the `DATABASE_URL` from your Manus project

### Option 2: Use External Database
- PlanetScale (MySQL-compatible)
- AWS RDS
- DigitalOcean Managed Database

## Step 5: Verify Deployment

After deployment completes:

1. Visit your Vercel deployment URL
2. Check that the home page loads correctly
3. Test API endpoints:
   - Visit `/api/trpc/auth.me` to verify backend is working
4. Check Vercel logs for any errors:
   - Go to Vercel Dashboard → Your Project → Deployments → Logs

## Troubleshooting

### Build Fails with "pnpm install exited with 254"

**Solution:** This is usually due to missing environment variables or dependency conflicts.

1. Ensure all environment variables are set in Vercel
2. Check that `pnpm-lock.yaml` is committed to GitHub
3. Verify Node.js version is 22.x or compatible

### Database Connection Errors

**Solution:** Verify your `DATABASE_URL` is correct and the database is accessible from Vercel:

1. Check the connection string format: `mysql://user:password@host:port/database`
2. Ensure your database allows connections from Vercel's IP ranges
3. Test the connection locally first

### API Endpoints Return 404

**Solution:** Ensure the server is properly configured:

1. Check that `dist/index.js` exists after build
2. Verify `start` script in `package.json` runs `NODE_ENV=production node dist/index.js`
3. Check Vercel logs for server startup errors

### OAuth Login Not Working

**Solution:** Verify OAuth environment variables:

1. Ensure `VITE_OAUTH_PORTAL_URL` is set correctly
2. Check that `VITE_APP_ID` matches your Manus app ID
3. Verify redirect URIs are configured in Manus OAuth settings

## Performance Optimization

Your current bundle size is ~720KB (201KB gzipped). To optimize:

1. **Enable code splitting** in `vite.config.ts`:
   ```ts
   build: {
     rollupOptions: {
       output: {
         manualChunks: {
           vendor: ['react', 'react-dom'],
         }
       }
     }
   }
   ```

2. **Lazy load routes** using React.lazy()

3. **Remove unused dependencies** from `package.json`

## Alternative: Use Manus Hosting

**Recommendation:** Instead of Vercel, consider using Manus's built-in hosting:

- ✅ Already deployed at `joymassage-vkrrtkjc.manus.space`
- ✅ Full-stack support with database included
- ✅ File storage integrated
- ✅ No additional configuration needed
- ✅ Custom domain support available

To use Manus hosting, simply click "Publish" in the Manus Management UI.

## Support

For deployment issues:
1. Check Vercel logs: `vercel logs <deployment-url>`
2. Review this guide's troubleshooting section
3. Check GitHub issues for similar problems
4. Contact Vercel support if infrastructure issues persist

---

**Last Updated:** May 22, 2026
