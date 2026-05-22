# Vercel Full-Stack Deployment Guide

This guide explains how to deploy your full-stack Node.js + Express + tRPC application to Vercel.

## Understanding Your Project Structure

Your project is a **full-stack application**, not a serverless edge function app:

- **Backend:** Express server running on Node.js (`dist/index.js`)
- **Frontend:** React SPA served as static files (`dist/public/`)
- **Database:** MySQL connection via tRPC procedures
- **API:** tRPC endpoints at `/api/trpc`

## Why Previous Configurations Failed

1. **`functions` property error:** Vercel's `functions` config is for serverless functions in an `api/` directory, not for traditional Node.js servers
2. **`nodeVersion` property error:** Newer Vercel API doesn't accept this property
3. **Wrong output directory:** Vercel needs the server entry point, not just static files

## Correct Configuration

Your `vercel.json` should be minimal:

```json
{
  "buildCommand": "pnpm install && pnpm build",
  "outputDirectory": "dist",
  "devCommand": "pnpm dev",
  "installCommand": "pnpm install --frozen-lockfile",
  "framework": null,
  "env": {
    "NODE_ENV": "production"
  }
}
```

**Key points:**
- `outputDirectory: "dist"` - Contains both `dist/index.js` (server) and `dist/public/` (static files)
- `framework: null` - Tells Vercel this is a custom Node.js app
- No `functions` property - We're using traditional server deployment

## Deployment Steps

### Step 1: Ensure GitHub is Updated

```bash
git add .
git commit -m "Fix Vercel deployment configuration for full-stack app"
git push user_github main
```

### Step 2: Configure Environment Variables in Vercel

Go to your Vercel project settings and add these environment variables:

**Required for Database:**
- `DATABASE_URL` - MySQL connection string (format: `mysql://user:password@host:port/database`)

**Required for Authentication:**
- `JWT_SECRET` - Session signing secret
- `VITE_APP_ID` - Your Manus OAuth app ID
- `OAUTH_SERVER_URL` - OAuth server URL
- `VITE_OAUTH_PORTAL_URL` - OAuth portal URL
- `OWNER_OPEN_ID` - Your Manus user ID
- `OWNER_NAME` - Your name

**Required for File Storage & APIs:**
- `BUILT_IN_FORGE_API_URL` - Manus API URL
- `BUILT_IN_FORGE_API_KEY` - Manus API key
- `VITE_FRONTEND_FORGE_API_KEY` - Frontend API key
- `VITE_FRONTEND_FORGE_API_URL` - Frontend API URL

**Optional for Analytics:**
- `VITE_ANALYTICS_ENDPOINT` - Analytics endpoint
- `VITE_ANALYTICS_WEBSITE_ID` - Analytics website ID

### Step 3: Deploy

1. Go to https://vercel.com/new
2. Click "Import Git Repository"
3. Select your GitHub repository
4. Vercel will auto-detect your configuration from `vercel.json`
5. Add all environment variables from Step 2
6. Click "Deploy"

### Step 4: Verify Deployment

After deployment completes:

1. **Check homepage loads:** Visit your Vercel URL
2. **Check API works:** Visit `https://your-vercel-url.vercel.app/api/trpc/auth.me`
3. **Check Vercel logs:** 
   ```bash
   vercel logs --follow
   ```

## Troubleshooting

### Error: "dist/index.js" not found

**Cause:** Build failed or output directory is wrong

**Solution:**
1. Check Vercel build logs for errors
2. Verify `pnpm build` works locally: `cd /home/ubuntu/copy-of-joy-massage-foot-and-body && pnpm build`
3. Ensure `dist/index.js` exists after build

### Error: "Cannot find module 'express'"

**Cause:** Dependencies not installed

**Solution:**
1. Verify `pnpm-lock.yaml` is committed to GitHub
2. Check that `installCommand` runs `pnpm install --frozen-lockfile`
3. Ensure all dependencies are in `package.json` (not just `node_modules/`)

### Error: "DATABASE_URL not found"

**Cause:** Environment variable not set in Vercel

**Solution:**
1. Go to Vercel project settings
2. Add `DATABASE_URL` environment variable
3. Redeploy the project

### API returns 404

**Cause:** Server not running or routes not configured

**Solution:**
1. Check Vercel logs for server startup errors
2. Verify `start` script in `package.json`: `NODE_ENV=production node dist/index.js`
3. Check that tRPC routes are registered in `server/routers.ts`

### Cold start takes too long

**Cause:** Large bundle size (720KB JS)

**Solution:**
1. Enable code-splitting in `vite.config.ts`
2. Remove unused dependencies
3. Consider using Manus hosting instead (faster cold starts)

## Alternative: Use Manus Hosting

Your site is already deployed on Manus at `joymassage-vkrrtkjc.manus.space` with:
- ✅ Full-stack support
- ✅ Database included
- ✅ File storage configured
- ✅ No cold starts
- ✅ Custom domain support

If Vercel deployment is problematic, simply use Manus hosting instead.

## Local Testing Before Deployment

Always test locally first:

```bash
# Clean build
rm -rf dist node_modules
pnpm install --frozen-lockfile
pnpm build

# Test production build
NODE_ENV=production node dist/index.js
```

Then visit `http://localhost:3000` to verify everything works.

## Support

For issues:
1. Check Vercel build logs: `vercel logs`
2. Check Vercel runtime logs: `vercel logs --follow`
3. Review this guide's troubleshooting section
4. Test locally before redeploying

---

**Last Updated:** May 22, 2026
