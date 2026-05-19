# SpendTrack – Deployment Guide
### Get the app on both your phones in ~20 minutes

---

## What you'll set up
- **GitHub** – stores your app code (free)
- **Supabase** – stores your spending data so both phones share it (free)
- **Vercel** – publishes the app at a real URL (free)

---

## STEP 1 — Create a GitHub account

1. Go to **github.com** and click **Sign up**
2. Choose a username, enter your email, create a password
3. Verify your email when they send you a confirmation

---

## STEP 2 — Upload the app to GitHub

1. Once logged in, click the **+** button (top right) → **New repository**
2. Name it `spendtrack`
3. Make sure it's set to **Private**
4. Click **Create repository**
5. On the next page, click **uploading an existing file**
6. Drag the entire `spendtrack` folder contents into the upload area
   *(upload all files: src folder, public folder, package.json, etc.)*
7. Click **Commit changes**

---

## STEP 3 — Set up Supabase (your database)

1. Go to **supabase.com** → click **Start your project** → sign up with GitHub
2. Click **New project**, give it a name like `spendtrack`, choose a region close to you
3. Wait ~2 minutes for it to set up
4. Click **SQL Editor** in the left sidebar
5. Copy the entire contents of `supabase-setup.sql` and paste it in
6. Click **Run** — you should see "Success"
7. Now go to **Settings → API** (left sidebar)
8. Copy these two values — you'll need them in Step 5:
   - **Project URL** (looks like `https://abc123.supabase.co`)
   - **anon public** key (long string of letters)

---

## STEP 4 — Deploy to Vercel

1. Go to **vercel.com** → click **Sign up** → choose **Continue with GitHub**
2. Click **Add New → Project**
3. Find your `spendtrack` repository and click **Import**
4. Leave all settings as-is and click **Deploy**
5. Wait ~1 minute — Vercel will give you a URL like `spendtrack.vercel.app`

---

## STEP 5 — Connect your database to the app

This is the last step — you're telling the app where your database is.

1. In Vercel, go to your project → **Settings → Environment Variables**
2. Add these two variables:

   | Name | Value |
   |------|-------|
   | `REACT_APP_SUPABASE_URL` | Your Project URL from Step 3 |
   | `REACT_APP_SUPABASE_ANON_KEY` | Your anon key from Step 3 |

3. Click **Save**
4. Go to **Deployments** tab → click the three dots on your latest deployment → **Redeploy**
5. Wait ~1 minute

---

## STEP 6 — Add to both home screens

**On iPhone:**
1. Open Safari (must be Safari, not Chrome)
2. Go to your Vercel URL (e.g. `spendtrack.vercel.app`)
3. Tap the **Share** button (box with arrow pointing up)
4. Scroll down and tap **Add to Home Screen**
5. Tap **Add** — done! 🎉

**On Android:**
1. Open Chrome
2. Go to your Vercel URL
3. Tap the three dots menu (top right)
4. Tap **Add to Home screen**
5. Tap **Add** — done! 🎉

---

## You're live! 🎉

Both you and your wife open the same URL → all data is shared in real time.
Add a transaction on your phone and she'll see it appear on hers within seconds.

---

## Troubleshooting

**App loads but shows no data / blank screen**
→ Double-check the two environment variables in Vercel (Step 5) and redeploy.

**"Error saving transaction"**
→ The SQL script in Step 3 may not have run fully — try running it again in Supabase.

**Can't find the SQL Editor in Supabase**
→ Look in the left sidebar, it may be under "Database → SQL Editor".

---

*Need help? Share the error message with Claude and I'll walk you through it.*
