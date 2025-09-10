#!/usr/bin/env zsh

# Playwright Setup Script for zsh
# This script will fully configure Playwright for your project

set -e  # Exit on any error

echo "🎭 Setting up Playwright..."

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 is not installed. Please install Python3 first."
    exit 1
fi

# Check if npm is available
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed. Please install Node.js and npm first."
    echo "   Install with: https://nodejs.org/"
    exit 1
fi

# Check if uv is available
if ! command -v uv &> /dev/null; then
    echo "❌ uv is not installed. Please install uv first."
    echo "   Install with: curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

echo "✅ Python3, npm, and uv are available"

# Install Playwright via npm (locally)
echo "📦 Installing Playwright via npm (locally)..."
npm install playwright

# Install Playwright Python package
echo "📦 Installing Playwright Python package..."
uv pip install playwright

# Install Playwright Chrome browser only
echo "🌐 Installing Playwright Chrome browser..."
python3 -m playwright install chromium

# Install system dependencies (for Linux/macOS)
echo "🔧 Installing system dependencies..."
python3 -m playwright install-deps

# Create a simple test script to verify installation
echo "🧪 Creating Playwright test script..."
cat > playwright-test.py << 'EOF'
#!/usr/bin/env python3
"""
Simple Playwright test to verify installation
"""
import asyncio
from playwright.async_api import async_playwright

async def test_playwright():
    async with async_playwright() as p:
        # Launch browser
        browser = await p.chromium.launch(headless=True)
        page = await browser.new_page()
        
        # Navigate to a simple page
        await page.goto("https://example.com")
        
        # Get page title
        title = await page.title()
        print(f"✅ Playwright is working! Page title: {title}")
        
        # Close browser
        await browser.close()

if __name__ == "__main__":
    asyncio.run(test_playwright())
EOF

# Make the test script executable
chmod +x playwright-test.py

echo "🎉 Playwright setup complete!"
echo ""
echo "📋 What was installed:"
echo "  • Playwright via npm (local installation)"
echo "  • Playwright Python package"
echo "  • Chromium browser (Chrome driver)"
echo "  • System dependencies for browser automation"
echo ""
echo "🧪 To test your installation, run:"
echo "  uv run playwright-test.py"
echo ""
echo "📚 Useful Playwright commands:"
echo "  • uv run python -m playwright --help"
echo "  • uv run python -m playwright install --help"
echo "  • uv run python -m playwright codegen https://example.com"
echo ""
echo "🔧 If you encounter issues:"
echo "  • Run: uv run python -m playwright install-deps"
echo "  • Check: https://playwright.dev/python/docs/troubleshooting"
