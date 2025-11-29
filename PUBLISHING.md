# Publishing Guide for shopify_flutter_proxy

## Prerequisites

1. **Pub.dev Account**
   - Create account at https://pub.dev
   - Verify your email

2. **Update Package Info**
   - Update `homepage`, `repository`, and `issue_tracker` URLs in `pubspec.yaml`
   - Replace `yourusername` with your actual GitHub username

3. **Create GitHub Repository**
   ```bash
   # Create a new repo on GitHub named: shopify_flutter_proxy
   # Then push this package:
   cd packages/shopify_flutter_proxy
   git init
   git add .
   git commit -m "Initial commit: shopify_flutter with proxy support"
   git branch -M main
   git remote add origin https://github.com/yourusername/shopify_flutter_proxy.git
   git push -u origin main
   ```

## Pre-Publishing Checklist

### 1. Update pubspec.yaml

```yaml
name: shopify_flutter_proxy
description: A modified version of shopify_flutter with proxy support to bypass ISP restrictions.
version: 1.0.0
homepage: https://github.com/YOURUSERNAME/shopify_flutter_proxy
repository: https://github.com/YOURUSERNAME/shopify_flutter_proxy
issue_tracker: https://github.com/YOURUSERNAME/shopify_flutter_proxy/issues
```

### 2. Validate Package

```bash
cd packages/shopify_flutter_proxy
flutter pub publish --dry-run
```

This will check for:
- ✅ Valid package structure
- ✅ All required files present
- ✅ No publishing blockers
- ✅ Correct dependencies

### 3. Test the Package

```bash
# Run tests (if you have any)
flutter test

# Test the example app
cd example
flutter pub get
flutter run
```

### 4. Review Files

Ensure these files are present and correct:
- ✅ `README.md` - Comprehensive documentation
- ✅ `CHANGELOG.md` - Version history
- ✅ `LICENSE` - MIT License
- ✅ `pubspec.yaml` - Correct metadata
- ✅ `lib/shopify_config.dart` - Modified with proxy support
- ✅ `example/` - Working example app

## Publishing Steps

### Step 1: Dry Run

```bash
cd packages/shopify_flutter_proxy
flutter pub publish --dry-run
```

Review the output carefully. Fix any warnings or errors.

### Step 2: Publish

```bash
flutter pub publish
```

You'll be asked to:
1. Confirm the package details
2. Authenticate with Google (first time only)
3. Confirm publication

### Step 3: Verify

After publishing:
1. Visit https://pub.dev/packages/shopify_flutter_proxy
2. Check that all information is correct
3. Test installation in a new project

## Post-Publishing

### Update Your Main App

In your main app's `pubspec.yaml`:

```yaml
dependencies:
  shopify_flutter_proxy: ^1.0.0
```

Or use as an override:

```yaml
dependencies:
  shopify_flutter: ^2.6.0

dependency_overrides:
  shopify_flutter:
    git:
      url: https://github.com/yourusername/shopify_flutter_proxy.git
      ref: main
```

### Promote Your Package

1. Add topics/tags on pub.dev
2. Share on Flutter community forums
3. Add to awesome-flutter lists
4. Write a blog post about the proxy feature

## Version Updates

When releasing new versions:

1. Update `CHANGELOG.md`
2. Bump version in `pubspec.yaml`
3. Commit changes
4. Create git tag:
   ```bash
   git tag v1.0.1
   git push origin v1.0.1
   ```
5. Publish:
   ```bash
   flutter pub publish
   ```

## Troubleshooting

### "Package already exists"
- Choose a different name in `pubspec.yaml`
- Try: `shopify_flutter_proxy`, `shopify_proxy_flutter`, etc.

### "Invalid homepage URL"
- Ensure GitHub repo is public
- URL must be accessible

### "Missing required files"
- Ensure README.md, CHANGELOG.md, and LICENSE exist
- Check file names are exact (case-sensitive)

### "Dependency issues"
- Run `flutter pub get` to resolve dependencies
- Ensure all dependencies are available on pub.dev

## Alternative: GitHub-Only Distribution

If you don't want to publish to pub.dev, users can install directly from GitHub:

```yaml
dependencies:
  shopify_flutter_proxy:
    git:
      url: https://github.com/yourusername/shopify_flutter_proxy.git
      ref: main
```

## Support

After publishing, monitor:
- GitHub Issues
- Pub.dev package page
- Email notifications from pub.dev

Respond to issues and questions promptly to build community trust.
