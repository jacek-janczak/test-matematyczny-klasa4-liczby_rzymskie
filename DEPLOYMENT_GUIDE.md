# 🚀 Quick Deployment Guide - GitHub Pages

## ⏱️ Total time: ~5 minutes

---

## Step 1: Run the deployment script

Open Terminal and run:

```bash
cd "/Users/jacek.janczak/matematyka kuba/sprawdzian_3"
chmod +x deploy_to_github.sh
./deploy_to_github.sh
```

This will prepare all files for GitHub.

---

## Step 2: Create GitHub Repository

1. **Go to:** https://github.com/new

2. **Fill in:**
   - Repository name: `test-matematyczny-klasa4-liczby_rzymskie`
   - Description: `Test Matematyczny Klasa 4 - Liczby Rzymskie (1-3999)`
   - ✅ **Public** (must be public for GitHub Pages)
   - ❌ **DON'T** check "Add a README file"
   - ❌ **DON'T** add .gitignore or license

3. **Click:** "Create repository"

---

## Step 3: Push to GitHub

In Terminal, run:

```bash
git push -u origin main
```

**First time?** You'll need to authenticate:
- GitHub will ask for username and password
- **Password:** Use Personal Access Token (not your GitHub password!)
  - Create token: https://github.com/settings/tokens
  - Click "Generate new token (classic)"
  - Select scope: `repo` (full control)
  - Copy the token and use it as password

---

## Step 4: Enable GitHub Pages

1. **Go to:** https://github.com/jacek-janczak/test-matematyczny-klasa4-liczby_rzymskie/settings/pages

2. **Configure:**
   - Source: **Deploy from a branch**
   - Branch: **main**
   - Folder: **/ (root)**

3. **Click:** "Save"

4. **Wait:** 1-2 minutes for deployment

---

## ✅ DONE!

Your test is now live at:

### 🌐 https://jacek-janczak.github.io/test-matematyczny-klasa4-liczby_rzymskie/test_rzymskie.html

---

## 📱 Share with students

You can share:
- **Direct link:** https://jacek-janczak.github.io/test-matematyczny-klasa4-liczby_rzymskie/test_rzymskie.html
- **QR Code:** (Use any QR generator online)
- **Short link:** (use bit.ly or tinyurl.com)

---

## 🔄 How to update later

When you make changes to the test:

```bash
cd "/Users/jacek.janczak/matematyka kuba/sprawdzian_3"
git add test_rzymskie.html
git commit -m "Updated test"
git push
```

Changes will be live in 1-2 minutes!

---

## ❓ Troubleshooting

### "Permission denied" when pushing?
- Make sure you're using Personal Access Token, not password
- Create token: https://github.com/settings/tokens

### "Repository not found"?
- Make sure you created the repository on GitHub first
- Check the repository name is exactly: `test-matematyczny-klasa4-liczby_rzymskie`

### Page shows 404?
- Wait 2-3 minutes after enabling GitHub Pages
- Check Settings → Pages shows green checkmark
- Make sure repository is Public

### Need help?
- GitHub Pages docs: https://docs.github.com/en/pages
- Or ask me! 😊

---

**Good luck! 🍀**

