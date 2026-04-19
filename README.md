# app-ads.txt hosting (AdMob + Google Play)

This folder is a **tiny static site** whose only job is to serve `app-ads.txt` at:

`https://<your-github-user>.github.io/<repo-name>/app-ads.txt`

## What you do (about 5 minutes)

### 1. Create an empty GitHub repository

1. Open https://github.com/new  
2. Repository name: e.g. `geeta-saar-app-ads` (must match `REPO` in the script if you use it).  
3. **Public**.  
4. **Do not** add README, .gitignore, or license (keep the repo empty).

### 2. Push this folder

From your machine (replace `YOUR_USER` and repo name if different):

```bash
cd hosting/app-ads-site
export GITHUB_USER=YOUR_USER
export REPO=geeta-saar-app-ads
chmod +x publish.sh
./publish.sh
```

Then follow the two `git` lines the script prints (remote + push).

### 3. Turn on GitHub Pages

1. Repo on GitHub → **Settings** → **Pages**  
2. **Build and deployment** → Source: **Deploy from a branch**  
3. Branch: **main**, folder: **/ (root)** → Save  

Wait 1–2 minutes, then open:

`https://YOUR_USER.github.io/geeta-saar-app-ads/app-ads.txt`

You should see a single line starting with `google.com, pub-`.

### 4. Google Play Console

App → **Grow** → **Store presence** → **Main store listing** (or **Contact details**) → **Website**

Set to (no trailing slash is fine):

`https://YOUR_USER.github.io/geeta-saar-app-ads`

Save. This must match the host where `app-ads.txt` lives.

### 5. AdMob

Open your app in AdMob and run **Crawl / verify** for `app-ads.txt` again.

---

## Optional: GitHub CLI

If you install `gh` and run `gh auth login`, you can create the repo from the terminal:

`gh repo create geeta-saar-app-ads --public --source=. --remote=origin --push`

(run from this folder after `git init` and commit — or use `publish.sh` which prepares commits).
