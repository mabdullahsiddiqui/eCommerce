# Pushing nopCommerce to Your Own GitHub Repository

## ✅ License Compliance

**IMPORTANT**: nopCommerce is licensed under **nopCommerce Public License v4.0**, which is based on **GNU AGPL v3.0**. This means:

1. ✅ You CAN push this code to your own GitHub repository
2. ✅ The repository MUST remain open source (public)
3. ✅ You MUST include the original nopCommerce license
4. ⚠️ The "Powered by nopCommerce" attribution must remain visible on all pages
5. ❌ You CANNOT make it private unless you purchase a commercial license

## 📋 Current Status

- ✅ Repository cloned from nopCommerce
- ✅ Installation completed successfully
- ✅ Documentation files committed locally
- ✅ Current branch: `develop`
- ✅ Remote: Points to nopCommerce repository

## 🚀 Steps to Push to Your Own GitHub Repository

### Step 1: Create a New GitHub Repository

1. Go to https://github.com/new
2. Create a new public repository (must be public due to AGPL license)
3. Don't initialize it with README, .gitignore, or license (we already have these)
4. Copy the repository URL (e.g., `https://github.com/yourusername/nopcommerce-custom.git`)

### Step 2: Add Your GitHub Repository as a New Remote

```powershell
# Add your repository as a new remote (use a different name to keep the original)
git remote add myrepo https://github.com/yourusername/nopcommerce-custom.git

# Verify both remotes
git remote -v
```

You should now see:
- `origin` → points to nopCommerce repository
- `myrepo` → points to your repository

### Step 3: Push to Your Repository

```powershell
# Push the current branch to your repository
git push myrepo develop

# If you want to push to main branch instead:
git push myrepo develop:main
```

## 📝 Optional: Create and Push a Main Branch

If you want to create a `main` branch in your repository:

```powershell
# Create a new main branch from develop
git checkout -b main

# Push main branch to your repository
git push myrepo main
```

## 🔄 Continuous Updates

When nopCommerce releases updates, you can:

1. **Pull updates from official nopCommerce:**
   ```powershell
   git pull origin develop
   ```

2. **Push your changes to your repository:**
   ```powershell
   git push myrepo develop
   ```

## ⚠️ Important Considerations

### What You CAN Do:
- ✅ Fork and customize nopCommerce
- ✅ Use it for commercial projects (if open source)
- ✅ Add your own plugins and themes
- ✅ Modify the code for your needs
- ✅ Contribute back to the nopCommerce project

### What You MUST Do:
- ⚠️ Keep the repository public (unless you have a commercial license)
- ⚠️ Include the nopCommerce license in your repo
- ⚠️ Keep "Powered by nopCommerce" attribution
- ⚠️ Share your modifications if you distribute the code

### What You CANNOT Do:
- ❌ Remove the "Powered by nopCommerce" text without a commercial license
- ❌ Make the repository private without a commercial license
- ❌ Relicense the code under a different license

## 💰 Commercial License Option

If you want to:
- Make your repository private
- Remove "Powered by nopCommerce" text
- Use nopCommerce in proprietary software without sharing source code

**Then you need to purchase a commercial license:**
- Visit: https://www.nopcommerce.com/pricing
- Contact: https://www.nopcommerce.com/contact-us

## 📚 Additional Information

- **nopCommerce License**: https://www.nopcommerce.com/license
- **GNU AGPL v3.0**: https://www.gnu.org/licenses/agpl-3.0.html
- **Commercial License FAQ**: https://www.nopcommerce.com/nopcommerce-copyright-removal-key

## 🎯 Next Steps

1. Create your GitHub repository (public)
2. Add the remote using the commands above
3. Push your code
4. Continue developing and customizing!

---

**Note**: Always verify that sensitive files (like database settings) are in `.gitignore` before pushing. The nopCommerce .gitignore already excludes these files by default.

